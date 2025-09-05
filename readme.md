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
