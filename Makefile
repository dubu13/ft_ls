NAME = ft_ls

CC = cc
CFLAGS = -Wall -Wextra -Werror -I./inc

LIBFT_DIR = libft
LIBFT_A = $(LIBFT_DIR)/libft.a

BINDIR = bin

SRCS = 

OBJS = $(SRCS:%.c=$(BINDIR)/%.o)

all: $(NAME)

.SILENT:

$(NAME): $(LIBFT_A) $(OBJS)
	$(CC) $(CFLAGS) $(OBJS) $(LIBFT_A) -o $(NAME)
	echo $(GREEN)"Linking $(NAME)"$(DEFAULT)

$(LIBFT_A):
	$(MAKE) -C $(LIBFT_DIR)

$(BINDIR):
	echo $(GREEN)"Creating $(BINDIR) directory"$(DEFAULT)
	mkdir -p $(BINDIR)

$(BINDIR)/%.o: %.c | $(BINDIR)
	mkdir -p $(dir $@)
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -f $(BINDIR)/**/*.o
	$(MAKE) -C $(LIBFT_DIR) clean
	echo $(RED)"Cleaning object files"$(DEFAULT)

fclean: clean
	rm -f $(NAME)
	rm -rf $(BINDIR)
	$(MAKE) -C $(LIBFT_DIR) fclean
	echo $(RED)"Removing $(NAME) and $(BINDIR) directory"$(DEFAULT)

re: fclean all

.PHONY: all clean fclean re

# Colours
DEFAULT = "\e[0;37m"
GREEN   = "\e[0;32m"
RED     = "\e[0;31m"