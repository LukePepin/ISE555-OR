# ISE 555 HW7 Question 1: nurse staffing
# Run from the repo root:  julia Homework/HW7/Q1.jl
using JuMP, HiGHS

# ---- Data from the handout ----
depts  = ["Emergency", "Intensive Care", "Pediatrics"]
shifts = ["First", "Second", "Third"]

# Staffing bounds: rows = shift (First, Second, Third), columns = dept (E, IC, P)
L = [6 11  7;
     4 11  7;
     2 10  5]
U = [8 12 12;
     6 12 12;
     4 12  7]

dept_min  = [13, 32, 22]   # E, IC, P
shift_min = [26, 24, 19]   # First, Second, Third

m = Model(HiGHS.Optimizer)

# ---- Decision variables ----
# x[s,d] = nurses on shift s in department d
#   s: 1 = First, 2 = Second, 3 = Third
#   d: 1 = Emergency, 2 = Intensive Care, 3 = Pediatrics
# Staffing bounds from the chart: L[s,d] <= x[s,d] <= U[s,d], e.g. 6 <= x11 <= 8
@variable(m, L[s,d] <= x[s=1:3, d=1:3] <= U[s,d])

# ---- Objective ----
# minimize z = sum of all x[s,d]
@objective(m, Min, sum(x[s,d] for s in 1:3, d in 1:3))

# ---- Constraints ----
# Department minimums (sum down each column)
@constraint(m, x[1,1] + x[2,1] + x[3,1] >= 13)   # emergency:      x11 + x21 + x31 >= 13
@constraint(m, x[1,2] + x[2,2] + x[3,2] >= 32)   # intensive care: x12 + x22 + x32 >= 32
@constraint(m, x[1,3] + x[2,3] + x[3,3] >= 22)   # pediatrics:     x13 + x23 + x33 >= 22

# Shift minimums (sum across each row)
@constraint(m, x[1,1] + x[1,2] + x[1,3] >= 26)   # first shift:    x11 + x12 + x13 >= 26
@constraint(m, x[2,1] + x[2,2] + x[2,3] >= 24)   # second shift:   x21 + x22 + x23 >= 24
@constraint(m, x[3,1] + x[3,2] + x[3,3] >= 19)   # third shift:    x31 + x32 + x33 >= 19

# ---- Solve and report ----
print(m)          # check the model reads the way you wrote it on paper
optimize!(m)
println(termination_status(m))
println("Total nurses: ", objective_value(m))
println("Output [Emergency, Intensive, Pediatrics]")

X = value.(x)
for s in 1:3
    println(shifts[s], " shift: ", X[s,:])
end
