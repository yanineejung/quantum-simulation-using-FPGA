This flie describe about Interface part of qcs. There are 2 parts contains

1. Universal Asynchronous Receiver and Transmitter (UART) is used for communication between FPGA and orther devices. 
This protocol is asynchronous, It means recieving and transmitting data without clk of each devices. 
So, It must have clk generator (or baudrate generator) for generating clk to sync together.
    - Transmitter
    - Reciever
    - Baudrate Generator

2. Data collector is used for converting data ,from UART (8-bits format) to Intel hex format, and collecting it to program memory.
    - Data converter
    - Program memory
