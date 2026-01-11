c = gcc
c = gcc
AS = as
RUSTC = cargo

SRC_D = src
OBJ_D = obj
BIN_D = bin
TARGET_D = target
RUST_DIR = rust_test_func

FUNC_SRC = $(SRC_D)/func.s
C_MAIN   = $(SRC_D)/main_c.c
A_MAIN   = $(SRC_D)/main_a.s
P_MAIN   = $(SRC_D)/main_py.py

OBJ_FUNC = $(OBJ_D)/func.o
OBJ_C    = $(OBJ_D)/main_c.o
OBJ_A    = $(OBJ_D)/main_a.o

BIN_C = $(BIN_D)/call_from_c.bin
BIN_A = $(BIN_D)/call_from_s.bin
BIN_P = $(BIN_D)/call_from_p.py

LIB_FUNC = libfunc.so

all: $(BIN_C) $(BIN_A) $(BIN_P) $(LIB_FUNC)

$(OBJ_FUNC): $(FUNC_SRC)
	@mkdir -p $(OBJ_D)
	$(AS) $< -o $@

$(OBJ_C): $(C_MAIN)
	@mkdir -p $(OBJ_D)
	$(c) -c $< -o $@

$(OBJ_A): $(A_MAIN)
	@mkdir -p $(OBJ_D)
	$(AS) $< -o $@

$(BIN_C): $(OBJ_C) $(OBJ_FUNC)
	@mkdir -p $(BIN_D)
	$(c) $^ -o $@

$(BIN_A): $(OBJ_A) $(OBJ_FUNC)
	@mkdir -p $(BIN_D)
	$(c) $^ -o $@

$(LIB_FUNC): $(OBJ_FUNC)
	gcc -shared -fPIC -o $@ $<

$(BIN_P): $(P_MAIN)
	@mkdir -p $(BIN_D)
	cp $< $@

$(RUST_DIR):
	@cargo new $(RUST_DIR) --quiet
	@echo "Rust project folder created."

rust_test: libfunc.so $(RUST_DIR)
	@cd $(RUST_DIR) && \
		LD_LIBRARY_PATH=../$(BIN_D) \
		cargo test --quiet -- --nocapture

run_r: $(LIB_FUNC)
	cp libfunc.so src/
	cd src && LD_LIBRARY_PATH=. cargo test -- --show-output
	rm -f src/libfunc.so

run_c: $(BIN_C)
	./$(BIN_C)

run_a: $(BIN_A)
	./$(BIN_A)

run_p: $(BIN_P) $(LIB_FUNC)
	@LD_LIBRARY_PATH=$(BIN_D) python3 $(BIN_P)

.PHONY: all clean run_c run_a run_p run_r rust_test

clean:
	rm -rf $(OBJ_D) $(BIN_D) $(RUST_DIR) $(LIB_FUNC) ${TARGET_D} Cargo.lock