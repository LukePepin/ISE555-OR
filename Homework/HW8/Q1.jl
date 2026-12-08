# ISE 555 HW8 Question 1: woodshop, branch and bound by hand, one LP per node

using JuMP, Cbc

m = Model(Cbc.Optimizer)

# Data (handout):
#   max z = 100x1 + 150x2 + 200x3 + 400x4
#   s.t. 10x1 + 12x2 + 25x3 + 20x4 <= 5000
#         2x1 +  4x2 +  8x3 + 12x4 <= 1500
#        x1, x2, x3, x4 >= 0
#   (handout prints the last objective term as 400x3; read it as 400x4)

# TODO: variables (continuous; no Int, since each B&B node is an LP relaxation)

# TODO: objective

# TODO: constraints

# TODO: branching constraints for the node you are solving, e.g. x[1] <= 3

optimize!(m)
println()
println("objective value: ", objective_value(m))
