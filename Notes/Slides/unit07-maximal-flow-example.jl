# This Julia program uses the CBC MILP solver to solve the Maximal Flow linear program

using JuMP, Cbc

m = Model(Cbc.Optimizer)

@variable(m, 0<=x12<=12)
@variable(m, 0<=x13<=15)
@variable(m, 0<=x23<=8)
@variable(m, 0<=x24<=10)
@variable(m, 0<=x32<=8)
@variable(m, 0<=x35<=13)
@variable(m, 0<=x45<=8)
@variable(m, 0<=x46<=16)
@variable(m, 0<=x56<=13)
@variable(m, x61>=0)

@objective(m, Max, x61)

@constraint(m, x12+x13-x61 == 0)
@constraint(m, x23+x24-x12-x32 == 0)
@constraint(m, x32+x35-x13-x23 == 0)
@constraint(m, x45+x46-x24 == 0)
@constraint(m, x56-x35-x45 == 0)
@constraint(m, x61-x46-x56 == 0)

print(m)
println("")
optimize!(m)
println()
println("objective value: ", objective_value(m))
println("x12 = ", value(x12))
println("x13 = ", value(x13))
println("x23 = ", value(x23))
println("x24 = ", value(x24))
println("x32 = ", value(x32))
println("x35 = ", value(x35))
println("x45 = ", value(x45))
println("x56 = ", value(x56))
println("x61 = ", value(x61))