# ISE 555 HW8 Question 1: woodshop, branch and bound by hand, one LP per node

using JuMP, Cbc

m = Model(Cbc.Optimizer)

@variable(m, x[1:4] >= 0)  # continuous -- each B&B node is just an LP

@objective(m, Max, 100x[1] + 150x[2] + 200x[3] + 400x[4])  # handout prints last term as 400x3; read as 400x4

@constraint(m, 10x[1] + 12x[2] + 25x[3] + 20x[4] <= 5000)
@constraint(m, 2x[1] + 4x[2] + 8x[3] + 12x[4] <= 1500)

# Uncomment the node you want to check; see main.tex for the full tree.
# S1: x4<=62   S2: x4>=63
# @constraint(m, x[4] <= 62)
# S4: x2>=3   S3: x2<=2
# @constraint(m, x[2] >= 3)
# S5: x1<=372   S6: x1>=373
# @constraint(m, x[1] <= 372)
# S7: x2<=3   S8: x2>=4
# @constraint(m, x[2] <= 3)

optimize!(m)
if is_solved_and_feasible(m)
    println("x = ", value.(x))
    println()
    println("objective value: ", objective_value(m))
else
    println("INFEASIBLE -- termination status: ", termination_status(m))
end
