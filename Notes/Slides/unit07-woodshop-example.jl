# This Julia program uses the CBC MILP solver to solve the Woodshop linear program

using JuMP, Cbc

m = Model(Cbc.Optimizer)

@variable(m, x1>=0)
@variable(m, x2>=0)
@variable(m, x3>=0)
@variable(m, x4>=0)

@objective(m, Max, 100x1+150x2+200x3+400x4)

@constraint(m, 10x1+12x2+25x3+20x4 <= 5000)
@constraint(m, 2x1+4x2+8x3+12x4 <= 1500)

print(m)
println("")
optimize!(m)
println()
println("objective value: ", objective_value(m))
println("x1 = ", value(x1))
println("x2 = ", value(x2))
println("x3 = ", value(x3))
println("x4 = ", value(x4))