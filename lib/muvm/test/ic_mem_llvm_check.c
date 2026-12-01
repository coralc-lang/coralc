int main() {
    long long a[12];
    for (int i = 0; i < 3; i++)
        for (int j = 0; j < 4; j++)
            a[i*4+j] = i*4+j;
    long long s = 0;
    for (int k = 0; k < 12; k++) s += a[k];
    return (int)s;
}
