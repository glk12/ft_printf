NAME =	libftprintf.a 

SRCS = ft_printf.c \
	ft_putstr.c \
	ft_putnbr.c \
	ft_putchar.c \
	ft_putnbr_unsigned.c

OBJS = $(SRCS:.c=.o)

CFLAGS = -Wall -Wextra -Werror

%.o: %.c
	cc $(CFLAGS) -c $< -o $@

all: $(NAME)

$(NAME): $(OBJS)
	ar -rcs $(NAME) $(OBJS)
clean:
	rm -rf $(OBJS)
fclean: clean
	rm -rf $(NAME)

re: fclean all

.PHONY: all fclean clean re
