# Simulation and Analysis of Bacterial Population Growth

## 1. Introduction

The purpose of this project is to simulate and analyze bacterial population growth using the discrete logistic growth model in MATLAB. The model describes how a population grows over time while being limited by environmental resources.

The initial population is 100 cells, the growth rate is 0.3, and the carrying capacity is 5,000 cells. The simulation covers 48 hours.

## 2. Mathematical Model

The following discrete logistic equation is used:


N(t+1) = N(t) + rN(t) (1 - (N(t)/K)


Where:

- \(N(t)\): Population at the current hour.
- \(r\): Population growth rate.
- \(K\): Carrying capacity of the environment.

A MATLAB function was created to calculate population growth over time. A `for` loop was used to update and store population values in a vector.

## 3. Simulation and Analysis

The project consists of six parts:

1. **Population Simulation:** The bacterial population was simulated over 48 hours and displayed in a table and a graph.
2. **90% Capacity:** An `if` statement was used to identify the first hour when the population reached 90% of the carrying capacity.
3. **Growth Rate Comparison:** Three growth rates (0.1, 0.3, and 0.6) were compared on the same graph.
4. **Food Reduction:** At hour 24, the carrying capacity was reduced from 5,000 to 2,500 cells to simulate a decrease in available food.
5. **Final Results:** The final population values for both constant and reduced food conditions were displayed.
6. **Growth Rate Analysis:** The time required for each growth rate to reach 90% of carrying capacity was calculated and compared.

## 4. Results

The simulation produced the following results:

| Measurement | Result |
|---|---:|
| Initial population | 100 cells |
| Carrying capacity | 5,000 cells |
| 90% of carrying capacity | 4,500 cells |
| Time to reach 90% with r = 0.3 | 22 hours |
| Final population with constant capacity | 4,999.96 cells |
| Final population after food reduction | 2,500.17 cells |

The growth rate comparison showed that:

- With \(r=0.1\), the population did not reach 90% of carrying capacity within 48 hours.
- With \(r=0.3\), it reached the target at hour 22.
- With \(r=0.6\), it reached the target at hour 11.

## 5. Conclusion

This project demonstrated how the discrete logistic growth model can be implemented in MATLAB to simulate and analyze bacterial population growth. The results showed that higher growth rates allow populations to reach carrying capacity more quickly. The food reduction experiment also demonstrated how changes in environmental resources affect population growth and its final equilibrium.

The project provided practical experience with MATLAB functions, loops, conditional statements, vectors, tables, and data visualization.
