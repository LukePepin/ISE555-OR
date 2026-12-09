# ISE 555 HW8 Question 3: cutting stock, 100-inch sheets

using JuMP, Cbc

m = Model(Cbc.Optimizer)

# Data (handout):
#   Sheet width 100 in
#   Demand: 40 of 40 in, 60 of 24 in, 80 of 18 in

# Patterns (40-in cuts, 24-in cuts, 18-in cuts, scrap), listed widest-piece-down:
#   j=1: (2,0,1) scrap 2    j=2: (1,2,0) scrap 12   j=3: (1,1,2) scrap 0
#   j=4: (1,0,3) scrap 6    j=5: (0,4,0) scrap 4    j=6: (0,3,1) scrap 10
#   j=7: (0,2,2) scrap 16   j=8: (0,1,4) scrap 4    j=9: (0,0,5) scrap 10
n40 = [2,1,1,1,0,0,0,0,0]
n24 = [0,2,1,0,4,3,2,1,0]
n18 = [1,0,2,3,0,1,2,4,5]
scrap = [2,12,0,6,4,10,16,4,10]

@variable(m, x[1:9] >= 0, Int)

@objective(m, Min, sum(scrap[j]*x[j] for j in 1:9))

@constraint(m, sum(n40[j]*x[j] for j in 1:9) >= 40)
@constraint(m, sum(n24[j]*x[j] for j in 1:9) >= 60)
@constraint(m, sum(n18[j]*x[j] for j in 1:9) >= 80)

optimize!(m)
if is_solved_and_feasible(m)
    println("x = ", value.(x))
    println()
    println("total scrap (in): ", objective_value(m))
else
    println("INFEASIBLE -- termination status: ", termination_status(m))
end
