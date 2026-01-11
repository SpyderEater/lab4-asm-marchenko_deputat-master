use std::os::raw::{c_double, c_int, c_ulong};

#[link(name = "func", kind = "dylib")]

unsafe extern "C" {
    fn func(
        input_array: *const c_int,
        size: c_ulong,
        min: *mut c_int,
        max: *mut c_int,
        mean: *mut c_double,
        variance: *mut c_double,
    );
}

unsafe fn run_func(arr: &[c_int]) -> (c_int, c_int, c_double, c_double) {
    let mut min = 0;
    let mut max = 0;
    let mut mean = 0.0;
    let mut var = 0.0;
    func(arr.as_ptr(), arr.len() as c_ulong, &mut min, &mut max, &mut mean, &mut var);
    (min, max, mean, var)
}

#[test]
fn test_normal_case() {
    unsafe {
        let arr = [1, 2, 3];
        let (min, max, mean, var) = run_func(&arr);
        assert_eq!(min, 1);
        assert_eq!(max, 3);
        assert!((mean - 2.0).abs() < 1e-6);
        assert!((var - 2.0/3.0).abs() < 1e-6);
        println!("test_normal_case: min = {}, max = {}, mean = {}, var = {}", min, max, mean, var);
    }
}

#[test]
fn test_empty_case() {
    unsafe {
        let arr: [c_int; 0] = [];
        let (min, max, mean, var) = run_func(&arr);
        assert_eq!(min, 0);
        assert_eq!(max, 0);
        assert_eq!(mean, 0.0);
        assert_eq!(var, 0.0);
        println!("test_empty_case: min = {}, max = {}, mean = {}, var = {}", min, max, mean, var);
    }
}


