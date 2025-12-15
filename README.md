*This project has been created as part of the 42 curriculum by glopes-a.*

## Description

The ft_printf project is a recreation of the standard C library function `printf`.

The project includes support for the following conversion specifiers:
- `%c` - Print a single character
- `%s` - Print a string
- `%p` - Print a pointer address in hexadecimal format
- `%d` and `%i` - Print a signed decimal integer
- `%u` - Print an unsigned decimal integer
- `%x` - Print an unsigned integer in lowercase hexadecimal
- `%X` - Print an unsigned integer in uppercase hexadecimal
- `%%` - Print a literal percent sign

## Instructions

To compile the project, use:

```bash
make
```
This will create a static library `libftprintf.a` containing all the necessary functions.


Compile your program with:
```bash
cc -Werror -Wextra -Wall -I includes ft_printf.c libftprintf.a
```
## Resources

- [C Standard Library - printf family](https://en.cppreference.com/w/c/io/fprintf)
- [42 Cursus Guide - ft_printf](https://42-cursus.gitbook.io/guide/1-rank-01/ft_printf)

