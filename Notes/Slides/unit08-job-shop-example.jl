# This Julia program uses the CBC MILP solver to solve the Job Shop linear program

using JuMP, Cbc

m = Model(Cbc.Optimizer)

@variable(m, t11>=0)
@variable(m, t12>=0)
@variable(m, t13>=0)
@variable(m, t21>=0)
@variable(m, t22>=0)
@variable(m, t23>=0)
@variable(m, t31>=0)
@variable(m, t32>=0)
@variable(m, y[i=1:14], Bin)
#@variable(m, y[i=1:14]>=0)
@variable(m, z>=0)

@objective(m, Min, z)

# Precedence Constraints
@constraint(m, t12 >= t11+3)
@constraint(m, t13 >= t12+2)
@constraint(m, t22 >= t21+2)
@constraint(m, t23 >= t22+1)
@constraint(m, t32 >= t31+4)

# Large M value for non-overlap constraints:
M = 100

# Non-overlap Constraints for Machine 1
@constraint(m, t11 + M*(1-y[1]) >= t21+2)
@constraint(m, t21 + M*(1-y[2]) >= t11+3)
@constraint(m, y[1]+y[2] == 1)

# Non-overlap Constraints for Machine 2
@constraint(m, t31 + M*(1-y[3]) >= t12+2)
@constraint(m, t12 + M*(1-y[4]) >= t31+4)
@constraint(m, y[3]+y[4] == 1)
@constraint(m, t23 + M*(1-y[5]) >= t31+4)
@constraint(m, t31 + M*(1-y[6]) >= t23+4)
@constraint(m, y[5]+y[6] == 1)
@constraint(m, t12 + M*(1-y[7]) >= t23+4)
@constraint(m, t23 + M*(1-y[8]) >= t12+2)
@constraint(m, y[7]+y[8] == 1)

# Non-overlap Constraints for Machine 3
@constraint(m, t22 + M*(1-y[9]) >= t13+2)
@constraint(m, t13 + M*(1-y[10]) >= t22+1)
@constraint(m, y[9]+y[10] == 1)
@constraint(m, t32 + M*(1-y[11]) >= t22+1)
@constraint(m, t22 + M*(1-y[12]) >= t32+3)
@constraint(m, y[11]+y[12] == 1)
@constraint(m, t13 + M*(1-y[13]) >= t32+3)
@constraint(m, t32 + M*(1-y[14]) >= t13+2)
@constraint(m, y[13]+y[14] == 1)

# Objective Constraints
@constraint(m, z >= t13+2)
@constraint(m, z >= t23+4)
@constraint(m, z >= t32+3)

print(m)
println("")
optimize!(m)
println()
println("objective value: ", objective_value(m))
println("t11 = ", value(t11))
println("t12 = ", value(t12))
println("t13 = ", value(t13))
println("t21 = ", value(t21))
println("t22 = ", value(t22))
println("t23 = ", value(t23))
println("t31 = ", value(t31))
println("t32 = ", value(t32))
