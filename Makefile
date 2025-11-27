NAME =	libftprintf.a 

INCLUDE = ft_printf.h

SRCS = ft_printf.c \
	ft_putstr.c \
	ft_putnbr.c \
	ft_putchar.c

OBJS = $(SRCS:.c=.o)

CFLAGS = -Wall -Wextra -Werror

.c.o:
	cc $(CFLAGS) -c $< -o $@ $(INCLUDE)

all: $(NAME)

$(NAME): $(OBJS)
	ar -rcs $(NAME) $(OBJS)
clean:
	rm -rf $(OBJS)
fclean: clean
	rm -rf $(NAME)

re: fclean all

.PHONY: all fclean clean re
