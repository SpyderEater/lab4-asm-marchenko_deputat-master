import ctypes
from ctypes import c_int32, c_double, POINTER
print(f"Running with Python")
lib = ctypes.CDLL("./libfunc.so")

lib.func.argtypes = [
    POINTER(c_int32),  # input_array
    ctypes.c_size_t,   # size
    POINTER(c_int32),  # min
    POINTER(c_int32),  # max
    POINTER(c_double), # mean
    POINTER(c_double)  # variance
]
lib.func.restype = None  

def test_case(name, arr):
    print(f"\nCase: {name}")

    size = len(arr)
    if size > 0:
        arr_c = (c_int32 * size)(*arr)
    else:
        arr_c = None
    minv = c_int32(0)
    maxv = c_int32(0)
    mean = c_double(0.0)
    var = c_double(0.0)

    lib.func(arr_c, size, ctypes.byref(minv), ctypes.byref(maxv), ctypes.byref(mean), ctypes.byref(var))

    print(f"min: {minv.value}")
    print(f"max: {maxv.value}")
    print(f"mean: {mean.value}")
    print(f"var: {var.value}")

test_case("normal", [1, 2, 3])
test_case("empty", [])
test_case("same elements", [1, 1, 1, 1])