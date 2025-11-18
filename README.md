# Lab 11 - Counters and Dividers

# Group 3 - Gage Magras, Randy Bauer

In this lab, we learned how to make clock dividers from two types of counters.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Lab Questions

Summary - In this lab we implemented two kinds of counters in order to divide a clock signal which we tethered to a button on our Basys3 board. The ripple counter implementation used T flip-flops chained together to divide our clock signal by a factor of 2 for every flip-flop in the chain. Our modulo-counter implementation used a mix of D flip-flops, adders, and a comparator to count to a specified value, wrap around, and toggle our output state. Each toggle represents half a cycle so to divide our clock signal by an arbitrary number (12 in our case), the modulo counter only has to count to half that amount since two iterations equal a full cycle of the output state.

### 1 - Why does the Modulo Counter actually divide clocks by 2 * Count?

The modulo counter counts from 0 up to the specified count number before it triggers a synchronous reset mechanism, toggles our output, and wraps back around to 0. It then takes "count" number of clock cycles to flip the output back which represents (2 * Count) clock cycles.

### 2 - Why does the ring counter's output go to all 1s on the first clock cycle?

The ring counter output going to 1's on the first cycle is to initialize to counter so that we don't begin in a invalid state '0000'. Initializing to '1111' starts us in a valid state so that a '1' bit can begin circulating through the bits. 

### 3 - What width of ring counter would you use to get to an output of ~1KHz?

Assuming our 100MHz clock, we can divide our clock speed by the desired frequency (~1KHz) to find the desired width. 100MHz / 1KHz = 100,000 width ring counter.