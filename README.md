# smokingplaya's nasm std
this repository contains a bunch of ready-to-use asm functions for [The Netwide Assembler](nasm.us)

![respect](./.github/assets/respect.png)

## examples
> [!NOTE]
> This examples was only tested on Windows x64 MSYS2
- [`universal_print`](./examples/universal_print/) (`make && ./universal_print.exe`)

## platform support table

| platform name | is supported | note |
|---|---|---|
| Windows x32   | ❌ | |
| Windows x64   | ✔️ | |
| Linux x32   | ❌ | |
| Linux x64   | ❌ | |
| nasway Enterprise | 🚽 |  |
| [anusVM™](https://github.com/smokingplaya/anusvm) | ❌ | Ok |

## absolutety stupidest description of global functions
| function identifier | description | arguments | returns | note |
|---|---|---|---|---|
| `smoking_print` [`win64`](./src/platform/win64/print.asm) | Prints a string | `rcx` - string ptr | `None` | |
| `smoking_panic` [`win64`](./src/platform/win64/panic.asm) | Prints a string | `None` | `None` | Hi |
| [`smoking_len`](./src/string.asm) | Returns len of string | `rcx` - string ptr | `rax` - length | |
| [`smoking_inttostr`](./src/string.asm) | Converts int to string | `rcx` - int | `rax` - string ptr | not done yet |

---

<div align="center">
  <img src="https://media1.tenor.com/m/FalROutCtHwAAAAC/2204355-chicken.gif" width="50%"/>

  ` 2/3`
</div>

---
<!-- ALWAYS should be in the end of the file -->
<div align="center">
  <img src="./.github/assets/authors.png" width="90%"/>
</div>