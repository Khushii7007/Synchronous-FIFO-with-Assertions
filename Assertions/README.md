# FIFO Assertions

This folder contains SystemVerilog Assertions (SVA)
used to verify the synchronous FIFO design.

Planned checks:
- FIFO should not allow writing when full.
- FIFO should not allow reading when empty.
- Read and write pointers should update correctly.
- FIFO status flags should behave correctly.
- Data should be read in the correct order.
