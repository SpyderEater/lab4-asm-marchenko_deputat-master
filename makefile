FUNC1_DIR = func_1
FUNC2_DIR = func_2

all:
	$(MAKE) -C $(FUNC1_DIR)
	$(MAKE) -C $(FUNC2_DIR)

build_func1:
	$(MAKE) -C $(FUNC1_DIR)

build_func2:
	$(MAKE) -C $(FUNC2_DIR)

run_func1_py:
	$(MAKE) -C $(FUNC1_DIR) run_p

run_func2_py:
	$(MAKE) -C $(FUNC2_DIR) run_p

run_func1_rust:
	$(MAKE) -C $(FUNC1_DIR) run_r

run_func2_rust:
	$(MAKE) -C $(FUNC2_DIR) run_r

run_func1_c:
	$(MAKE) -C $(FUNC1_DIR) run_c

run_func1_a:
	$(MAKE) -C $(FUNC1_DIR) run_a

run_func2_c:
	$(MAKE) -C $(FUNC2_DIR) run_c

run_func2_a:
	$(MAKE) -C $(FUNC2_DIR) run_a


run_all_py: run_func1_py run_func2_py
run_all_rust: run_func1_rust run_func2_rust
run_all_c: run_func1_c run_func2_c
run_all_a: run_func1_a run_func2_a

clean:
	$(MAKE) -C $(FUNC1_DIR) clean
	$(MAKE) -C $(FUNC2_DIR) clean

.PHONY: all build_func1 build_func2 \
        run_func1_py run_func2_py \
        run_func1_rust run_func2_rust \
        run_func1_c run_func1_a run_func2_c run_func2_a \
        run_all_py run_all_rust run_all_c run_all_a clean