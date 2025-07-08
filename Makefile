NAME = push_swap

SRC = srcs/push_swap.c \
		srcs/check_input.c \
		srcs/utils.c \
		srcs/create_stack.c \
		srcs/basic_moves.c \
		srcs/rotate_moves.c \
		srcs/complex_moves.c \
		srcs/complex_moves_prep.c \
		srcs/complex_moves_do.c

OBJS = ${SRC:.c=.o}

CC = cc
RM = rm -f
CFLAGS = -Wall -Wextra -Werror -g
INCLUDE = -I includes

.c.o:
		${CC} ${CFLAGS} ${INCLUDE} -c $< -o ${<:.c=.o}

$(NAME): ${OBJS}
		${CC} ${CFLAGS} ${INCLUDE} ${OBJS} -o ${NAME}

all:	${NAME}

clean:
		${RM} ${OBJS}

fclean: clean
		${RM} ${NAME}

re: fclean all

.PHONY: all clean fclean re
