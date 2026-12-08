# This Julia program uses the CBC MILP solver to solve an Integer verion of the Woodshop problem
using JuMP, Cbc

m = Model(Cbc.Optimizer)

@variable(m, x[i=1:2] >= 0, Int)

@objective(m, Max, 35x[1]+60x[2])

@constraint(m, 8x[1]+3x[2] <= 92)
@constraint(m, 14x[1]+26x[2] <= 190)

println("")
print(m)
println("")
optimize!(m)
println()
println("objective value: ", objective_value(m))
println("x = ", value(x))
