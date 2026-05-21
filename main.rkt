#!/usr/bin/env racket
#lang racket
(require (only-in "lib/system.rkt" get-os-name get-cpu-info))
(require (only-in "lib/structs.rkt" cpu-name cpu-speeds-max))
(displayln (string-append "System: " (get-os-name)))
(displayln (string-append "CPU: " (cpu-name (get-cpu-info))))
