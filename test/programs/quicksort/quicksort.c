// simplified qsort from the K&R pg 120
void qsort(int v[], int left, int right, int (*comp)(int, int)) {
	int i, last;
	void swap(int v[], int, int);

	if (left >= right)
		return;
	swap(v, left, (left + right)/2);
	last = left;
	for (i = left+1; i <= right; i++)
		if ((*comp)(v[i], v[left]) < 0)
			swap(v, ++last, i);
	swap(v, left, last);
	qsort(v, left, last-1, comp);
	qsort(v, last+1, right, comp);
}

void swap(int v[], int i, int j) {
	int temp;
	temp = v[i];
	v[i] = v[j];
	v[j] = temp;
}

int intcmp(int v1, int v2) {
	if (v1 < v2)
		return -1;
	else if (v1 > v2)
		return 1;
	else
		return 0;
}

int main() {
	int v[] = {7, 21, 8, 5, 19};
	qsort(v, 0, 4, intcmp);
}
