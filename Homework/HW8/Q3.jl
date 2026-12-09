# ISE 555 HW8 Question 3: cutting stock, 100-inch sheets

using JuMP, Cbc

m = Model(Cbc.Optimizer)

# Patterns j=1..9 (40-in cuts, 24-in cuts, 18-in cuts, scrap); see main.tex for the table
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
