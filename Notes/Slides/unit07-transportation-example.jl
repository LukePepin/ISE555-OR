# This Julia program uses the CBC MILP solver to solve the Transportation linear program

using JuMP, Cbc

m = Model(Cbc.Optimizer)

@variable(m,x13>=0)
w13 = 1500
@variable(m,x14>=0)
w14 = 2700
@variable(m,x15>=0)
w15 = 3200
@variable(m,x23>=0)
w23 = 1800
@variable(m,x24>=0)
w24 = 3000
@variable(m,x25>=0)
w25 = 2500

vars = [x13,x14,x15,x23,x24,x25]
wts = [w13,w14,w15,w23,w24,w25]

@objective(m, Max, sum(wts.*vars))
# alternative form if you add LinearAlgebra to the "using" command is dot(wts,vars)  

@constraint(m, x13+x14+x15 == 10000)
@constraint(m, x23+x24+x25 == 15000)
@constraint(m, -x13-x23 == -5000)
@constraint(m, -x14-x24 == -12000)
@constraint(m, -x15-x25 == -8000)

print(m)
println("")
optimize!(m)
println()
println("objective value: ", objective_value(m))
println("x13 = ", value(x13))
println("x14 = ", value(x14))
println("x15 = ", value(x15))
println("x23 = ", value(x23))
println("x24 = ", value(x24))
println("x25 = ", value(x25))
