# ISE 555 HW8 Question 2: job shop (2 products, 4 machines), minimize makespan

using JuMP, Cbc

m = Model(Cbc.Optimizer)

# Data (handout):
#   Product A machine order: 4, 2, 1, 3
#   Product B machine order: 1, 2, 3, 4
#   Times on machine 1, 2, 3, 4:  A = 2, 5, 3, 2   B = 3, 5, 2, 6

# Handout table is indexed by machine column: A's times are 2,5,3,2 on
# machines 1,2,3,4 respectively (not in A's visiting order 4,2,1,3).
pA = Dict(1=>2, 2=>5, 3=>3, 4=>2)
pB = Dict(1=>3, 2=>5, 3=>2, 4=>6)

@variable(m, t[p=["A","B"], k=1:4] >= 0)  # t[p,k] = start time of product p on machine k
@variable(m, y[1:4], Bin)                 # y[k] = 1 if B runs before A on machine k
@variable(m, z >= 0)

@objective(m, Min, z)

# Precedence: A follows machine order 4->2->1->3; B follows 1->2->3->4
@constraint(m, t["A",2] >= t["A",4] + pA[4])
@constraint(m, t["A",1] >= t["A",2] + pA[2])
@constraint(m, t["A",3] >= t["A",1] + pA[1])
@constraint(m, t["B",2] >= t["B",1] + pB[1])
@constraint(m, t["B",3] >= t["B",2] + pB[2])
@constraint(m, t["B",4] >= t["B",3] + pB[3])

# Large M value for non-overlap constraints (sum of all processing times):
M = sum(values(pA)) + sum(values(pB))  # 28

# Non-overlap: one pair (A,B) per machine
for k in 1:4
    @constraint(m, t["A",k] - t["B",k] >= pB[k] - M*(1 - y[k]))
    @constraint(m, t["B",k] - t["A",k] >= pA[k] - M*y[k])
end

# Makespan: z >= finish time of each product's last task
@constraint(m, z >= t["A",3] + pA[3])
@constraint(m, z >= t["B",4] + pB[4])

optimize!(m)
if is_solved_and_feasible(m)
    println("makespan z = ", value(z))
    println()
    for p in ["A", "B"]
        for k in 1:4
            println("t[", p, ",", k, "] = ", value(t[p, k]), "  (finishes at ", value(t[p, k]) + (p == "A" ? pA[k] : pB[k]), ")")
        end
    end
else
    println("INFEASIBLE -- termination status: ", termination_status(m))
end
