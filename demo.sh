#!/bin/bash

source ./microbasic.sh   # load BASIC-like functions

CLS                      # clear screen
INK 2                    # set ink = green
PAPER 4                  # set paper = blue
LOCATE 5 5               # move cursor (col 5, row 5)
PRINT_ "CIAO "           # print without newline
NAME=$(INPUT "COME TI CHIAMI?")   # ask for input

LOCATE 0 7
PRINT "PIACERE, $NAME"   # print greeting with name

# show paper colors 0–7
for i in {0..7}; do
  PAPER $i
  PRINT_ " "             # print colored space
done
PRINT ""                 # newline at the end
