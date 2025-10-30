This flie describes about Calculator part of qcs. This part is used for marix-matrix multiplication or matrix-vector multiplication. 
The matrix-vector multiplication is compared as acting the operator (matrix or quantum gate) on input (vector or quantum state). 
There are 2 types of multiplication
1. marix-matrix multiplication (m-m)
2. matrix-vector multiplication (m-v)

In my design this module has matrix or/and vector and sel_m (selected signal for selecting m-m or m-v) as input and obtains result of multiplication as output.


Describing module 
    - Multiply.v is used for multiplying 2 complex numbers 
      - input:  complex number1 ( u = a + bi ) and complex number2 ( v = c + di ) (scalar)
      - output: product ( u.v =  (a.c - b.d) + (a.d - b.c)i ) 
