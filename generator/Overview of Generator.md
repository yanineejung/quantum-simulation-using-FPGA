This flie describes about Generator part of qcs. This part is used for generating marix (quantum gate or quantum operator)
and vector (quantum state)  There are 2 parts contains

1.  Vector generator is used for generating vector of complex number. 
    User or programer must define the number of qubit (n), then this module generates the vector of complex number size 2^n x 1
  
        * Related module: Vector generator.v
        * Related simulation: testVectorGenerator.v
    
2.  Matrix generator is user for generating matrix of complex number. 
    From program memory made up of instruction that describes operation of each operators (quantum gate) on each qubits (quantum state).
    This module gets that instruction from prog mem then generates matrixes are involved in operation. 
    In my experiment, I divide the generating matrix into 2 ways
    - Outer product way -> find tensor product of A and B directly

            * Related module: gen_outer_product.v
            * Related simulation: testgen_outer_product.v
   
        - Pros If the program no have many operators operate on 1 qubit, it can generates combination of all operator at the same time.
        - Con It may spend more cost for genarating.
        
        ![image](https://user-images.githubusercontent.com/69137361/145681938-8e11ccc2-6840-44db-ba55-8344b0f9cc3d.png)
        
        Example of finding outer product or Tensor product
        

    - YJ graph generator -> if It know about operator and qubit destination, It can generate matrix by using graph concept

            * Related module: 1Qtype -> X.v, Y.v, Z.v, H.v, S.v, T.v  
                              2Qtype -> CX.v, CY.v, CZ.v
                              3Qtype -> CCX.v
                              1Q1Ctype -> R.v (angle can be 0-90)
                              2Q1Ctype -> CR.v (angle can be 0-90)
            * Related simulation: 1Qtype -> test1Qtype.v
                                  2Qtype -> test2Qtype.v
                                  3Qtyoe -> test3Qtype.v
                                  1Q1Ctype -> test1Q1Ctype.v
                                  2Q1Ctype -> test2Q1Ctype.v

           
        - Pros It easy to generate and (may) save cost than first way. 
        - Con It can genearate at 1 operator per time.
