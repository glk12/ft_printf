NAME =	libftprintf.a 

SRCS = ft_printf.c \
	utils/ft_putstr.c \
	utils/ft_putnbr.c \
	utils/ft_putchar.c \
	utils/ft_putnbr_unsigned.c \
	utils/ft_putptr.c \
	utils/ft_puthex.c

OBJS = $(SRCS:.c=.o)

CFLAGS = -Wall -Wextra -Werror

INCLUDES = -I includes

%.o: %.c
		cc $(CFLAGS) $(INCLUDES) -c $< -o $@

all: $(NAME)

$(NAME): $(OBJS)
	ar -rcs $(NAME) $(OBJS)
clean:
	rm -rf $(OBJS)
fclean: clean
	rm -rf $(NAME)

re: fclean all

.PHONY: all fclean clean re
