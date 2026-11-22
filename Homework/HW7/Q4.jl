# ISE 555 HW7 Question 4: plants -> markets transportation problem
# Run from the repo root:  julia Homework/HW7/Q4.jl
using JuMP, HiGHS

# ---- Data from the handout ----
plants  = ["Northwest", "Midwest", "Southeast"]
markets = ["Southwest", "West", "East", "Northeast"]

# Distance in miles: rows = plant, columns = market (SW, W, E, NE)
# NOTE: Northwest -> East is 8500 in the handout. That's far longer than any real US
# route (probably a typo for 850 or 2500), but it's used as given.
dist = [1850 1200 8500 2250;
         900  400  800 1400;
        1000  800 1200 1100]

supply = [2_500_000, 1_800_000, 1_600_000]             # NW, MW, SE  (total 5.9 million)
demand = [1_200_000, 2_000_000, 1_500_000, 1_200_000]  # SW, W, E, NE (total 5.9 million)
# Total supply = total demand, so the problem is balanced: every plant ships everything.

# ---- Model ----
# x[p,k] = cars shipped from plant p to market k
# Minimize sum of cost[p,k] * x[p,k]
#   supply: each plant ships at most its capacity
#   demand: each market receives at least its demand
function solve_transport(cost)
    m = Model(HiGHS.Optimizer)
    set_silent(m)
    @variable(m, x[p=1:3, k=1:4] >= 0)
    @objective(m, Min, sum(cost[p,k] * x[p,k] for p in 1:3, k in 1:4))
    @constraint(m, [p=1:3], sum(x[p,k] for k in 1:4) <= supply[p])   # plant capacity
    @constraint(m, [k=1:4], sum(x[p,k] for p in 1:3) >= demand[k])   # market demand
    optimize!(m)
    return m, x
end

function report(title, m, x)
    X = round.(Int, value.(x))
    println("==== ", title, " ====")
    println(termination_status(m))
    println("Objective: ", objective_value(m))
    println(rpad("", 12), join([lpad(k, 12) for k in markets]))
    for p in 1:3
        println(rpad(plants[p], 12), join([lpad(X[p,k], 12) for k in 1:4]))
    end
    car_miles = sum(dist .* X)
    println("Total car-miles:           ", car_miles)
    println("Average miles per car:     ", round(car_miles / sum(X), digits = 1))
    println("Longest route used (miles): ", maximum(dist[p,k] for p in 1:3, k in 1:4 if X[p,k] > 0))
    # Reduced cost of an unused route = how much the total would rise per car sent on it.
    # All positive -> this plan is the only optimal one.
    println("Reduced costs (unused routes):")
    for p in 1:3, k in 1:4
        X[p,k] == 0 && println("  ", rpad("$(plants[p]) -> $(markets[k])", 26), round(reduced_cost(x[p,k])))
    end
    println()
    return X
end

# ---- Part (a): cost proportional to distance ----
ma, xa = solve_transport(dist)
Xa = report("Part (a): cost = distance", ma, xa)

# ---- Part (b): cost proportional to distance squared ----
mb, xb = solve_transport(dist .^ 2)
Xb = report("Part (b): cost = distance^2", mb, xb)

# ---- Part (c): what changed ----
println("==== Part (c): shipments that changed (b minus a) ====")
println(rpad("", 12), join([lpad(k, 12) for k in markets]))
for p in 1:3
    println(rpad(plants[p], 12), join([lpad(Xb[p,k] - Xa[p,k], 12) for k in 1:4]))
end
