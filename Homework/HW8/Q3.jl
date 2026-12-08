# ISE 555 HW8 Question 3: cutting stock, 100-inch sheets

using JuMP, Cbc

m = Model(Cbc.Optimizer)

# Data (handout):
#   Sheet width 100 in
#   Demand: 40 of 40 in, 60 of 24 in, 80 of 18 in

# TODO: list the patterns (pieces of each width + waste) as comments here

# TODO: variables x[j] = number of sheets cut with pattern j (integer)

# TODO: objective (minimize waste)

# TODO: demand constraints (one per width)

print(m)
println("")
optimize!(m)
println()
println("objective value: ", objective_value(m))
