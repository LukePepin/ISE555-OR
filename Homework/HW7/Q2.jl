# ISE 555 HW7 Question 2: bus driver shifts (set covering), solved with the CBC MILP solver

using JuMP, Cbc

m = Model(Cbc.Optimizer)

# x_i = number of drivers assigned to shift i, numbered in the handout's order:
#   1: 9-1   2: 9-11   3: 12-3   4: 12-5   5: 2-5   6: 1-4   7: 4-5
@variable(m, x1>=0)
@variable(m, x2>=0)
@variable(m, x3>=0)
@variable(m, x4>=0)
@variable(m, x5>=0)
@variable(m, x6>=0)
@variable(m, x7>=0)

@objective(m, Min, 60x1+36x2+42x3+76x4+40x5+44x6+18x7)

@constraint(m, x1+x2 >= 1)          # 9-10
@constraint(m, x1+x2 >= 1)          # 10-11
@constraint(m, x1 >= 1)             # 11-12
@constraint(m, x1+x3+x4 >= 1)       # 12-1
@constraint(m, x3+x4+x6 >= 1)       # 1-2
@constraint(m, x3+x4+x5+x6 >= 1)    # 2-3
@constraint(m, x4+x5+x6 >= 1)       # 3-4
@constraint(m, x4+x5+x7 >= 1)       # 4-5

print(m)
println("")
optimize!(m)
println()
println("objective value: ", objective_value(m))
println("x1 = ", value(x1))
println("x2 = ", value(x2))
println("x3 = ", value(x3))
println("x4 = ", value(x4))
println("x5 = ", value(x5))
println("x6 = ", value(x6))
println("x7 = ", value(x7))
