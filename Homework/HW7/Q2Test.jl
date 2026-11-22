# ISE 555 HW7 Question 2 TEST: two forced shifts that overlap
# Not part of the submission. Same as Q2.jl except:
#   shift 1 runs 9-11 (was 9-1)  -> only shift on duty 9-10, so it is forced
#   shift 2 runs 10-12 (was 9-11) -> only shift on duty 11-12, so it is forced
#   both are on duty 10-11, so that hour gets 2 drivers (overlap)
# Run from the repo root:  julia Homework/HW7/Q2Test.jl
using JuMP, HiGHS

# ---- Data (shifts 1 and 2 changed) ----
#             shift:  1       2        3      4      5      6      7
shift_names = ["9-11", "10-12", "12-3", "12-5", "2-5", "1-4", "4-5"]
start_time  = [ 9,      10,      12,     12,     14,    13,    16  ]
end_time    = [11,      12,      15,     17,     17,    16,    17  ]
cost        = [60,      36,      42,     76,     40,    44,    18  ]

hours = 9:16          # hour blocks 9-10, 10-11, ..., 4-5 (start hour, 24-hour clock)

m = Model(HiGHS.Optimizer)

# x[i] = number of drivers assigned to shift i
@variable(m, x[i=1:7] >= 0)

@objective(m, Min, sum(cost[i] * x[i] for i in 1:7))

# Covering constraints, built from the start/end times instead of typed by hand:
# for each hour h, add up every shift on duty at h, and require at least 1.
# Change the data above and these update on their own.
@constraint(m, cover[h in hours],
    sum(x[i] for i in 1:7 if start_time[i] <= h < end_time[i]) >= 1)

print(m)
optimize!(m)
println(termination_status(m))
println("Total cost: \$", objective_value(m))

X = round.(Int, value.(x))
for i in 1:7
    println("Shift ", i, " (", shift_names[i], "): ", X[i], " drivers")
end

println()
println("Hour         On duty                            Shift(s) Active   Drivers   Extra")
for h in hours
    clock = h > 12 ? h - 12 : h
    on_duty = [i for i in 1:7 if X[i] > 0 && start_time[i] <= h < end_time[i]]
    names   = join(["Shift $i ($(shift_names[i]))" for i in on_duty], ", ")
    drivers = sum(X[i] for i in on_duty; init = 0)
    println(rpad("$clock:00", 13), rpad(names, 35), rpad(join(on_duty, ", "), 18),
            rpad(drivers, 10), drivers - 1)     # Extra = drivers above the required 1
end
