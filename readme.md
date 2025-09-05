# microbasic.sh

A tiny **BASIC-like toolkit for Bash** using VT100 escape sequences.  
It provides commands such as `CLS`, `LOCATE`, `PRINT`, `INPUT`, `INK`, `PAPER`, `HIDE`, and `SHOW`, just like old home computers (ZX Spectrum, C64, MSX).  

## Features
- `CLS` — clear screen  
- `LOCATE x y` — move cursor (column, row)  
- `PRINT` — print text with newline  
- `PRINT_` — print text without newline  
- `INPUT "message"` — ask for input  
- `INK n` — set text (foreground) color  
- `PAPER n` — set background color  
- `HIDE` / `SHOW` — hide or show cursor  

Colors:  
`0=black, 1=red, 2=green, 3=yellow, 4=blue, 5=magenta, 6=cyan, 7=white`.

## Installation
Clone the repository and source the library in your Bash script:

```bash
git clone https://github.com/vroby65/microbasic
cd microbasic
source ./microbasic.sh
````

## Example

```bash
#!/bin/bash
source ./microbasic.sh

CLS
INK 2
PAPER 4
LOCATE 5 5
PRINT "Hello BASIC in Bash!"

NAME=$(INPUT "What's your name?")
LOCATE 5 7
PRINT "Nice to meet you, $NAME"

for i in {0..7}; do
  PAPER $i
  PRINT_ " "
done
PRINT ""
```

Run it in a real terminal (not Geany internal console) to see colors.

## License

MIT License

Copyright (c) 2025 vroby65

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.


