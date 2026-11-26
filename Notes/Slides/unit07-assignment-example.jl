# This Julia program uses the CBC MILP solver to solve the Assignment linear program

using JuMP, Cbc

m = Model(Cbc.Optimizer)

@variable(m,x14>=0)
w14 = 11
@variable(m,x15>=0)
w15 = 5
@variable(m,x16>=0)
w16 = 2
@variable(m,x24>=0)
w24 = 15
@variable(m,x25>=0)
w25 = 12
@variable(m,x26>=0)
w26 = 8
@variable(m,x34>=0)
w34 = 3
@variable(m,x35>=0)
w35 = 1
@variable(m,x36>=0)
w36 = 10

vars = [x14,x15,x16,x24,x25,x26,x34,x35,x36]
wts = [w14,w15,w16,w24,w25,w26,w34,w35,w36]

@objective(m, Max, sum(wts.*vars))
# alternative form if you add LinearAlgebra to the "using" command is dot(wts,vars)  

@constraint(m, x14+x15+x16 == 1)
@constraint(m, x24+x25+x26 == 1)
@constraint(m, x34+x35+x36 == 1)
@constraint(m, -x14-x24-x34 == -1)
@constraint(m, -x15-x25-x35 == -1)
@constraint(m, -x16-x26-x36 == -1)

print(m)
println("")
optimize!(m)
println()
println("objective value: ", objective_value(m))
println("x14 = ", value(x14))
println("x15 = ", value(x15))
println("x16 = ", value(x16))
println("x24 = ", value(x24))
println("x25 = ", value(x25))
println("x26 = ", value(x26))
println("x34 = ", value(x34))
println("x35 = ", value(x35))
println("x36 = ", value(x36))