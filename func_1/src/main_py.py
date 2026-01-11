import ctypes
from ctypes import c_int32, POINTER, c_size_t, c_uint8

lib = ctypes.CDLL("./libfunc.so")

lib.func.argtypes = [
    POINTER(c_int32),  # arr1
    POINTER(c_int32),  # arr2
    POINTER(c_uint8),  # result
    c_size_t          # size
]
lib.func.restype = None

def test_case(name, arr1, arr2):
    print(f"\nCase: {name}")

    size = len(arr1)
    if size > 0:
        arr1_c = (c_int32 * size)(*arr1)
        arr2_c = (c_int32 * size)(*arr2)
        result_c = (c_uint8 * size)()
    else:
        arr1_c = None
        arr2_c = None
        result_c = None

    lib.func(arr1_c, arr2_c, result_c, size)

    print("result:", [result_c[i] for i in range(size)])

test_case("normal", [1, 2, 3], [2, 2, 1])
test_case("empty", [], [])
test_case("same elements", [1, 1, 1], [1, 1, 1])
test_case("zero division", [3, 0, 5], [6, 2, 3])
