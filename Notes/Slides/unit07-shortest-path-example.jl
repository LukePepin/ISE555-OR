# This Julia program uses the CBC MILP solver to solve the Shortest Path linear program

using JuMP, Cbc

m = Model(Cbc.Optimizer)

@variable(m,x12>=0)
w12 = 16
@variable(m,x14>=0)
w14 = 5
@variable(m,x21>=0)
w21 = 12
@variable(m,x23>=0)
w23 = 11
@variable(m,x32>=0)
w32 = 13
@variable(m,x36>=0)
w36 = 15
@variable(m,x45>=0)
w45 = 9
@variable(m,x47>=0)
w47 = 8
@variable(m,x52>=0)
w52 = 7
@variable(m,x54>=0)
w54 = 11
@variable(m,x56>=0)
w56 = 8
@variable(m,x63>=0)
w63 = 8
@variable(m,x65>=0)
w65 = 10
@variable(m,x68>=0)
w68 = 12
@variable(m,x79>=0)
w79 = 9
@variable(m,x86>=0)
w86 = 14
@variable(m,x811>=0)
w811 = 11
@variable(m,x910>=0)
w910 = 6
@variable(m,x109>=0)
w109 = 6
@variable(m,x1011>=0)
w1011 = 5
@variable(m,x118>=0)
w118 = 7
@variable(m,x1110>=0)
w1110 = 5

vars = [x12,x14,x21,x23,x32,x36,x45,x47,x52,x54,x56,x63,x65,x68,
        x79,x86,x811,x910,x109,x1011,x118,x1110]
wts = [w12,w14,w21,w23,w32,w36,w45,w47,w52,w54,w56,w63,w65,w68,
        w79,w86,w811,w910,w109,w1011,w118,w1110]

@objective(m, Min, sum(wts.*vars))
# alternative form if you add LinearAlgebra to the "using" command is dot(wts,vars)  

@constraint(m, x12+x14-x21 == 1)
@constraint(m, x21+x23-x12-x32-x52 == 0)
@constraint(m, x32+x36-x23-x63 == 0)
@constraint(m, x45+x47-x14-x54 == 0)
@constraint(m, x52+x54-x45-x65 == 0)
@constraint(m, x63+x65+x68-x36-x56-x86 == 0)
@constraint(m, x79-x47 == 0)
@constraint(m, x86+x811-x68-x118 == 0)
@constraint(m, x910-x79-x109 == 0)
@constraint(m, x109+x1011-x910-x1110 == 0)
@constraint(m, x118+x1110-x811-x1011 == -1)

print(m)
println("")
optimize!(m)
println()
println("objective value: ", objective_value(m))
println("vars = ", value(vars))
