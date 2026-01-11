#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#include <time.h>

void func(int32_t* a, int32_t* b, uint8_t* result, size_t size); // {
//     for (size_t i = 0; i < size; i++) {

//         if (a[i] == 0) {
//             result[i] = 0;
//             break;
//         }
//         result[i] = (-b[i] % a[i] == 0) ? 1 : 0;
//     }
// }

int main() {
    srand(time(NULL));
    // Call func6 with appropriate arguments
    int32_t* arr1 = (int32_t*) malloc(5 * sizeof(int32_t));
    int32_t* arr2 = (int32_t*) malloc(5 * sizeof(int32_t));
    for (size_t i = 0; i < 5; i++) {
        arr1[i] = rand() % 10;
        arr2[i] = rand() % 10;
    }
    uint8_t* result = (uint8_t*) malloc(5 * sizeof(uint8_t));

    func((int32_t*)arr1, (int32_t*)arr2, result, 5);
    printf("\n");
    for (size_t i = 0; i < 5; i++) {
        printf("%u ", arr1[i]);
    }
    printf("\n");
    for (size_t i = 0; i < 5; i++) {
        printf("%u ", arr2[i]);
    }
    printf("\n");
    for (size_t i = 0; i < 5; i++) {
        printf("%u ", result[i]);
    }
    
    printf("\n");
    free(result);
    free(arr1);
    free(arr2);
    return 0;
}
