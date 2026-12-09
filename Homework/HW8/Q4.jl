# ISE 555 HW8 Question 4: day-hike 0-1 knapsack, capacity 6 lb

using JuMP, Cbc

m = Model(Cbc.Optimizer)

items = ["DSLR camera", "Binoculars", "Extra shoes", "Raingear", "Extra snacks"]
r = [25, 20, 13, 12, 6]
w = [4, 3, 3, 2, 1]

@variable(m, x[1:5], Bin)

@objective(m, Max, sum(r[i]*x[i] for i in 1:5))

@constraint(m, sum(w[i]*x[i] for i in 1:5) <= 6)

print(m)
println("")
optimize!(m)
println()
println("objective value: ", objective_value(m))
println("chosen: ", [items[i] for i in 1:5 if value(x[i]) > 0.5])
