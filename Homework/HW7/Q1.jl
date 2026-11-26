# ISE 555 HW7 Question 1: nurse staffing, solved with the CBC MILP solver

using JuMP, Cbc

m = Model(Cbc.Optimizer)

# x[shift][dept]: shift 1/2/3 = First/Second/Third, dept 1/2/3 = Emergency/Intensive Care/Pediatrics
@variable(m, 6<=x11<=8)
@variable(m, 11<=x12<=12)
@variable(m, 7<=x13<=12)
@variable(m, 4<=x21<=6)
@variable(m, 11<=x22<=12)
@variable(m, 7<=x23<=12)
@variable(m, 2<=x31<=4)
@variable(m, 10<=x32<=12)
@variable(m, 5<=x33<=7)

@objective(m, Min, x11+x12+x13+x21+x22+x23+x31+x32+x33)

@constraint(m, x11+x21+x31 >= 13)   # Emergency minimum
@constraint(m, x12+x22+x32 >= 32)   # Intensive Care minimum
@constraint(m, x13+x23+x33 >= 22)   # Pediatrics minimum
@constraint(m, x11+x12+x13 >= 26)   # First shift minimum
@constraint(m, x21+x22+x23 >= 24)   # Second shift minimum
@constraint(m, x31+x32+x33 >= 19)   # Third shift minimum

print(m)
println("")
optimize!(m)
println()
println("objective value: ", objective_value(m))
println("x11 = ", value(x11))
println("x12 = ", value(x12))
println("x13 = ", value(x13))
println("x21 = ", value(x21))
println("x22 = ", value(x22))
println("x23 = ", value(x23))
println("x31 = ", value(x31))
println("x32 = ", value(x32))
println("x33 = ", value(x33))
