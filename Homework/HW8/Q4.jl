# ISE 555 HW8 Question 4: day-hike 0-1 knapsack, capacity 6 lb

using JuMP, Cbc

m = Model(Cbc.Optimizer)

# Data (handout):
#   Item           Value  Weight (lb)
#   DSLR camera      25     4
#   Binoculars       20     3
#   Extra shoes      13     3
#   Raingear         12     2
#   Extra snacks      6     1

# TODO: r = [...] values, w = [...] weights

# TODO: binary variables

# TODO: objective

# TODO: capacity constraint

print(m)
println("")
optimize!(m)
println()
println("objective value: ", objective_value(m))
