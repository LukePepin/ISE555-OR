# ISE 555 HW8 Question 2: job shop (2 products, 4 machines), minimize makespan

using JuMP, Cbc

m = Model(Cbc.Optimizer)

# Data (handout):
#   Product A machine order: 4, 2, 1, 3
#   Product B machine order: 1, 2, 3, 4
#   Times on machine 1, 2, 3, 4:  A = 2, 5, 3, 2   B = 3, 5, 2, 6

# TODO: start-time variables t (one per task), binaries y, makespan z

# TODO: objective (minimize z)

# TODO: precedence constraints

# Large M value for non-overlap constraints:
# M =

# TODO: non-overlap constraints, one pair per machine

# TODO: makespan constraints (z >= finish time of each product's last task)

print(m)
println("")
optimize!(m)
println()
println("objective value: ", objective_value(m))
