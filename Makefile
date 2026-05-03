# === Compilation tools ===
CC			= gcc
CFLAGS		= -Wall -Wextra -Werror
CPPFLAGS	= -I./inc

# === Files and directories ===
SRC_DIR		= src
OBJ_DIR		= obj
NAME		= ft_ping

# === Automatically search for source files ===
SRC	= $(shell find $(SRC_DIR) -name '*.c')
OBJ	= $(patsubst $(SRC_DIR)/%, $(OBJ_DIR)/%, $(SRC:.c=.o))

# === Default target ===
all: $(NAME)

# === C files compilation ===
$(OBJ_DIR)/%.o: $(SRC_DIR)/%.c
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) $(CPPFLAGS) -c $< -o $@

$(NAME): $(OBJ)
	$(CC) $(CFLAGS) $(OBJ) -o $(NAME)

# === Cleaning ===
clean:
	rm -rf $(OBJ_DIR)

fclean: clean
	rm -f $(NAME)

re: fclean all

.PHONY: all clean fclean re