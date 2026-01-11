#include <stdio.h>
#include <stdint.h>


void func(int32_t *input_array, size_t size, int32_t *min, int32_t *max, double *mean, double *variance);

int main() {
	
	int32_t min;
	int32_t max;
	double mean;
	double variance;
	printf("\nCase 1: normal\n");
	int32_t arr1[] = {1, 2, 3};
	func(arr1, 3, &min, &max, &mean, &variance);
	printf("min: %d\n", min);
	printf("max: %d\n", max);
	printf("mean: %f\n", mean);
	printf("var: %f\n", variance);

	printf("\nCase 2: empty\n");
	int32_t arr2[] = {};
	func(arr2, 0, &min, &max, &mean, &variance);
	printf("min: %d\n", min);
	printf("max: %d\n", max);
	printf("mean: %f\n", mean);
	printf("var: %f\n", variance);

	printf("\nCase 3: same elements\n");
	int32_t arr3[] = {1,1,1,1};
	func(arr3, 4, &min, &max, &mean, &variance);
	printf("min: %d\n", min);
	printf("max: %d\n", max);
	printf("mean: %f\n", mean);
	printf("var: %f\n", variance);

	return 0;
}
