# ISE 555 HW8 Question 1: woodshop, branch and bound by hand, one LP per node

using JuMP, Cbc

m = Model(Cbc.Optimizer)

# Data (handout):
#   max z = 100x1 + 150x2 + 200x3 + 400x4
#   s.t. 10x1 + 12x2 + 25x3 + 20x4 <= 5000
#         2x1 +  4x2 +  8x3 + 12x4 <= 1500
#        x1, x2, x3, x4 >= 0
#   (handout prints the last objective term as 400x3; read it as 400x4)

@variable(m, x[1:4] >= 0)  # continuous: each B&B node is an LP relaxation

@objective(m, Max, 100x[1] + 150x[2] + 200x[3] + 400x[4])

@constraint(m, 10x[1] + 12x[2] + 25x[3] + 20x[4] <= 5000)
@constraint(m, 2x[1] + 4x[2] + 8x[3] + 12x[4] <= 1500)

# Branching constraints for the node you are solving. Uncomment the ones for
# the node you want to check; see main.tex for the full tree. Root (S0): none.
# S1: x4 <= 62          S2: x4 >= 63
# @constraint(m, x[4] <= 62)
# S4 (needs S1): x2 >= 3      S3 (needs S1): x2 <= 2
# @constraint(m, x[2] >= 3)
# S5 (needs S1,S4): x1 <= 372      S6 (needs S1,S4): x1 >= 373
# @constraint(m, x[1] <= 372)
# S7 (needs S1,S4,S5): x2 <= 3      S8 (needs S1,S4,S5): x2 >= 4
# @constraint(m, x[2] <= 3)

optimize!(m)
if is_solved_and_feasible(m)
    println("x = ", value.(x))
    println()
    println("objective value: ", objective_value(m))
else
    println("INFEASIBLE -- termination status: ", termination_status(m))
end
