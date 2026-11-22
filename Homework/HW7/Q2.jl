# ISE 555 HW7 Question 2: bus driver shifts (set covering)
# Run from the repo root:  julia Homework/HW7/Q2.jl
using JuMP, HiGHS

# ---- Data from the handout ----
# Times are on a 24-hour clock (1:00 pm = 13, 5:00 pm = 17).
#             shift:  1      2      3      4      5      6      7
shift_names = ["9-1", "9-11", "12-3", "12-5", "2-5", "1-4", "4-5"]
start_time  = [ 9,     9,      12,     12,     14,    13,    16  ]
end_time    = [13,    11,      15,     17,     17,    16,    17  ]
cost        = [60,    36,      42,     76,     40,    44,    18  ]

# Need at least one driver on duty for every hour from 9:00 to 5:00.
# A shift covers the hour block starting at h when start_time <= h < end_time.
#
# Coverage table (which shifts are on duty each hour):
#   9-10 : 1, 2
#  10-11 : 1, 2
#  11-12 : 1
#  12-1  : 1, 3, 4
#   1-2  : 3, 4, 6
#   2-3  : 3, 4, 5, 6
#   3-4  : 4, 5, 6
#   4-5  : 4, 5, 7

m = Model(HiGHS.Optimizer)

# ---- Decision variables ----
# x[i] = number of drivers assigned to shift i, i = 1..7
@variable(m, x[i=1:7] >= 0)

# ---- Objective ----
# minimize z = 60x1 + 36x2 + 42x3 + 76x4 + 40x5 + 44x6 + 18x7
@objective(m, Min, sum(cost[i] * x[i] for i in 1:7))

# ---- Constraints ----
# One covering constraint per hour: shifts on duty that hour must add to at least 1
@constraint(m, x[1] + x[2]               >= 1)   #  9-10
@constraint(m, x[1] + x[2]               >= 1)   # 10-11
@constraint(m, x[1]                      >= 1)   # 11-12
@constraint(m, x[1] + x[3] + x[4]        >= 1)   # 12-1
@constraint(m, x[3] + x[4] + x[6]        >= 1)   #  1-2
@constraint(m, x[3] + x[4] + x[5] + x[6] >= 1)   #  2-3
@constraint(m, x[4] + x[5] + x[6]        >= 1)   #  3-4
@constraint(m, x[4] + x[5] + x[7]        >= 1)   #  4-5

# ---- Solve and report ----
print(m)          # check the model reads the way you wrote it on paper
optimize!(m)
println(termination_status(m))
println("Total cost: \$", objective_value(m))

X = round.(Int, value.(x))
for i in 1:7
    println("Shift ", i, " (", shift_names[i], "): ", X[i], " drivers")
end

println()
println("Hour         On duty                Shift(s) Active")
for h in 9:16
    clock = h > 12 ? h - 12 : h                        # 24-hour -> 12-hour clock
    on_duty = [i for i in 1:7 if X[i] > 0 && start_time[i] <= h < end_time[i]]
    names = join(["Shift $i ($(shift_names[i]))" for i in on_duty], ", ")
    println(rpad("$clock:00", 13), rpad(names, 23), join(on_duty, ", "))
end
