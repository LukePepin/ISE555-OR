# This Julia program uses the CBC MILP solver to solve the 0-1 Knapsack linear program

using JuMP, Cbc

m = Model(Cbc.Optimizer)

r = [10, 4, 9, 11]
w = [3, 8, 9, 8]

@variable(m, x[i=1:4], Bin)

@objective(m, Max, sum(r.*x))

@constraint(m, sum(w.*x) <=  20)

println("")
print(m)
println("")
optimize!(m)
println()
println("objective value: ", objective_value(m))
println("x = ", value(x))
