#lang racket
(require (only-in "systems/linux.rkt" linux-get-os-name linux-get-cpu-info))
(provide get-os-name get-cpu-info)
(define os-type (system-type 'os))

(define (get-os-name) (
    match os-type
    ['unix (linux-get-os-name)]
    [_ (error 'unknownsystem "Unimplemented system.")]
  ))

(define (get-cpu-info) (
    match os-type
    ['unix (linux-get-cpu-info)]
    [_ (error 'unknownsystem "Unimplemented system.")]
  ))
