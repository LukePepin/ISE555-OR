# ISE 555 HW7 Question 3: critical path as a linear program (activity on arc)
# Run from the repo root:  julia Homework/HW7/Q3.jl
using JuMP, HiGHS

# ---- Data from the handout ----
activities  = ["A", "B", "C", "D", "E", "F", "G"]
duration    = [ 4,   7,   2,   7,   9,   7,   4 ]     # days
predecessor = [ [],              # A: none
                [],              # B: none
                ["D", "E"],      # C
                ["A", "B"],      # D
                ["B", "F"],      # E
                ["A"],           # F
                ["B", "C", "F"]  # G (C already needs B and F, so G only has to wait for C)
              ]

# ---- Network: arcs are activities, nodes are events ----
# Node j = the moment everything listed has finished:
#   1: start   2: A   3: A, B   4: A, B, F   5: D, E   6: C   7: G (finish)
# Dummy arcs (0 days) carry "finished" information forward:
#   dummy1 (2->3) lets D wait for A as well as B
#   dummy2 (3->4) lets E wait for B as well as F
#        name      from  to  days
arcs = [("A",       1,   2,   4),
        ("B",       1,   3,   7),
        ("dummy1",  2,   3,   0),
        ("F",       2,   4,   7),
        ("dummy2",  3,   4,   0),
        ("D",       3,   5,   7),
        ("E",       4,   5,   9),
        ("C",       5,   6,   2),
        ("G",       6,   7,   4)]
nodes = 1:7

m = Model(HiGHS.Optimizer)

# ---- Decision variables ----
# t[j] = time (days) at which event j happens
@variable(m, t[nodes] >= 0)

# ---- Objective ----
# project starts at day 0; minimize the finish time
@constraint(m, t[1] == 0)
@objective(m, Min, t[7])

# ---- Constraints ----
# one per arc (i -> j, d days): event j can't happen until the activity on that arc is done
#   t[j] >= t[i] + d
@constraint(m, arc[k = eachindex(arcs)], t[arcs[k][3]] >= t[arcs[k][2]] + arcs[k][4])

# ---- Solve and report ----
print(m)          # check the model reads the way you wrote it on paper
optimize!(m)
println(termination_status(m))
println("Project length: ", objective_value(m), " days")

println()
println("Event times")
for j in nodes
    println("  t[$j] = ", value(t[j]))
end

# Critical arcs: a tight constraint alone is not enough (an event off the critical path can
# land on a tight value by chance). The dual value is 1 exactly on the arcs of the longest
# start-to-finish chain, so use that instead.
println()
println("Arc       From  To  Days  Dual  Critical")
for k in eachindex(arcs)
    name, i, j, d = arcs[k]
    y = abs(round(dual(arc[k]), digits = 2))          # abs() clears -0.0
    println(rpad(name, 10), rpad(i, 6), rpad(j, 4), rpad(d, 6), rpad(y, 6), y > 0.5 ? "yes" : "")
end

critical = [arcs[k][1] for k in eachindex(arcs)
            if dual(arc[k]) > 0.5 && !startswith(arcs[k][1], "dummy")]
println()
println("Critical path: ", join(critical, " -> "))
