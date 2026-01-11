use std::os::raw::{c_int, c_uchar};

#[link(name = "func", kind = "dylib")]

unsafe extern "C" {
    fn func(a: *const c_int, b: *const c_int, result: *mut c_uchar, size: usize);
}

#[test]
fn test_func_basic() {
    unsafe {
        let a: [c_int; 4] = [1, 2, 3, 4];
        let b: [c_int; 4] = [2, 4, 6, 9];
        let mut result: [c_uchar; 4] = [0; 4];

        func(a.as_ptr(), b.as_ptr(), result.as_mut_ptr(), a.len());
        println!("test_func_basic: result = {:?}", result);
        assert_eq!(result, [1, 1, 1, 0]);
    }
}

#[test]
fn test_func_with_zero_divisor() {
    unsafe {
        let a: [c_int; 3] = [0, 2, 3];
        let b: [c_int; 3] = [10, 4, 7];
        let mut result: [c_uchar; 3] = [99; 3];

        func(a.as_ptr(), b.as_ptr(), result.as_mut_ptr(), a.len());
        println!("test_func_with_zero_divisor: result = {:?}", result);
        assert_eq!(result, [0, 1, 0]);
    }
}
