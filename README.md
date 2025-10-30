# qcs-using-FPGA
This repository is used to organize my Thesis. It is related to study and make quantum computing simulation using FPGA. 
In this project we divide the component of my simulation into 4 parts. 

![image](https://user-images.githubusercontent.com/69137361/145698488-77144bf2-02c6-4db4-bff5-7177a452177c.png)

Figure 1 Overview of Quantum Computing Simulation using FPGA

1. Interface 
2. Processor
  For our system the CPU is generally 32-bit: that is width of register, the size of each instruction word (and size of instruction memory locations), and the size of data memory locations. The 2 part of instruction format are:
    * Classical part
    ![image](https://user-images.githubusercontent.com/69137361/145826461-b311c7a2-e5ed-45ae-bb74-62d8da20dc43.png)

    * Quantum part
    ![image](https://user-images.githubusercontent.com/69137361/145826245-21ced577-b925-4790-9886-0c19dff277fe.png)

4. Generator Matrix
5. Calculator (Quantum ALU or Co-processor)

