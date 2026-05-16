#lang racket
(require (only-in "lib/system.rkt" get-os-name get-cpu-info cpu-name cpu-speeds-max))
(displayln (get-os-name))
(displayln (cpu-name (get-cpu-info)))
