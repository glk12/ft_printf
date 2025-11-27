/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   ft_printf.c                                        :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: glopes-a <glopes-a@student.42.fr>          +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2025/11/22 15:43:48 by glopes-a          #+#    #+#             */
/*   Updated: 2025/11/25 19:38:04 by glopes-a         ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#include "ft_printf.h"

static void	put_type(va_list args, char c)
{
	if (c == 'd')
		ft_putnbr(va_arg(args, int));
	if (c == 's')
		ft_putstr(va_arg(args, char *));
}

int	ft_printf(const char *s, ...)
{
	va_list	args;
	int	count;
	
	count = 0;
	va_start(args, s);
	while(*s)
	{
		if(*s == '%')
		{
			s++;
			if(*s != '%')
				put_type(args, *s);
		}
		else
			ft_putchar(*s);
		count++;
		s++;
	}
	return (count);
}

#include <stdio.h>
int main()
{
	printf("Ola");
	ft_printf("Ola");
	return (0);
}
