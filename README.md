# Number Theory: Addition

In this lab, you’ve learned about One Hot and Binary state machines and how to build them.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Name
Fernando Luna Anaya, Tyler Jones
## Summary
This lab focused on the practical design and execution of Finite State Machines (FSMs), specifically comparing One-Hot and Binary encoding methods. We mapped out a 5-state sequence (States A through E) to observe how state tables are converted into physical hardware, utilizing combinatorial logic for transitions and flip-flops for sequential data storage.
## Lab Questions

### Compare and contrast One Hot and Binary encodings
One hot uses simpler combinatorial logic for next state transitions and outputs as you only need to check a single bit to know the current state. Where Binary encoding uses more complex combinatorial logic to decode the state and determine the next state but is more hardware effecient. 
### Which method did your team find easier, and why?
One hot is easier to implement as each state has its own dedicated wire and can decode the next state by looking at the table and seeing which transition leads to each state. Binary encoding requires full k maps and is a bit more tedious to follow.
### In what conditions would you have to use one over the other? Think about resource utilization on the FPGA.
Use binary when you are resource constrained or when the number of states is large. One hot would be used when there are ample FPGA resources, it would be ideal up to a certain size.
