#lang racket
(provide cpu cpu-speeds cpu-name cpu-tcount cpu-cspeed cpu-speeds-min cpu-speeds-max cpu-speeds-avg)
(struct cpu (name tcount cspeed))
(struct cpu-speeds (min max avg))
