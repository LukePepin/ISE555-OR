# This Julia program uses the CBC MILP solver to solve a Cutting Stock linear programming problem

using JuMP, Cbc

m = Model(Cbc.Optimizer)

@variable(m, x[i=1:7] >= 0, Int)

objcoeff = [10, 7, 1, 10, 4, 16, 10]
@objective(m, Min, sum(objcoeff.*x))

c1coeff = [0, 1, 3, 2, 0, 3, 5]
c2coeff = [0, 1, 0, 3, 2, 1, 0]
c3coeff = [2, 1, 1, 0, 0, 0, 0]
@constraint(m, sum(c1coeff.*x) >= 175)
@constraint(m, sum(c2coeff.*x) >= 200)
@constraint(m, sum(c3coeff.*x) >= 150)

println("")
print(m)
println("")
optimize!(m)
println()
println("objective value: ", objective_value(m))
println("x = ", value(x))