#!/usr/bin/env racket
#lang racket
(require (only-in "lib/system.rkt" get-os-name get-cpu-info))
(require (only-in "lib/structs.rkt" cpu-name cpu-speeds-max))
(displayln (get-os-name))
(displayln (cpu-name (get-cpu-info)))
