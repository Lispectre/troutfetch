#lang racket
(require racket/list)
(provide get-os-name get-cpu-info) 
(define os-type (system-type 'os))


(define system-mem-info (file->string "/proc/meminfo"))
(define system-uptime-info (file->string "/proc/uptime"))


; OS info
(define system-os-info (file->string "/etc/os-release"))
(define (get-os-name)
        (define lines (string-split system-os-info "\n"))
        (define pretty (findf (lambda (l) (string-prefix? l "PRETTY_NAME")) lines))
        (match (regexp-match #rx"\"(.+)\"" pretty)
                [(list _ name) name] 
                [_ "unknown"]))


; CPU info
(provide cpu cpu-name cpu-tcount cpu-cspeed cpu-speeds-max)
(struct cpu (name tcount cspeed))
(struct cpu-speeds (min max avg))

; Finding frequencies in sysfs
(define (get-cpu-speeds)
        (define (file->number path) (string->number (string-trim (file->string path)))) ; Hacky without checking number?, but with files like these I suppose it's fine for standardized kernel file system.
        (define speeds (for/list ([i (in-range (processor-count))])
                (list
                        (file->number (format "/sys/devices/system/cpu/cpu~a/cpufreq/cpuinfo_min_freq" i))
                        (file->number (format "/sys/devices/system/cpu/cpu~a/cpufreq/cpuinfo_max_freq" i))
                        (file->number (format "/sys/devices/system/cpu/cpu~a/cpufreq/cpuinfo_avg_freq" i))
                )))
        (define mins (map first speeds))
        (define maxs (map second speeds))
        (define avgs (map third speeds))

        (define min-freq (first mins))
        (define max-freq (first maxs))
        (define avg-freq (quotient (apply + avgs) (length avgs)))


        (cpu-speeds min-freq max-freq avg-freq))



(define (get-cpu-name) 
        (define system-cpu-info (file->string "/proc/cpuinfo"))
        (define lines (string-split system-cpu-info "\n"))
        ; TODO: This finds first name in cpuinfo, but on systems with many CPUs it should keep searching for unique CPU names.
        (define name
                (second
                (string-split
                (findf
                      (lambda (s) (string-prefix? s "model name")) lines)
                       ": "))) 
        name)

(define (get-cpu-info)
        (cpu (get-cpu-name) (processor-count) (get-cpu-speeds)))
