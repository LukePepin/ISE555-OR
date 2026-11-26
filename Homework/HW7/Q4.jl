# ISE 555 HW7 Question 4: plants -> markets transportation problem, parts (a) and (b)
# Uses HiGHS, not CBC, because part (c) needs the reduced costs of the unused routes.
#
# Nodes: 1 Northwest, 2 Midwest, 3 Southeast (plants); 4 Southwest, 5 West, 6 East, 7 Northeast (markets)
# Supply and demand are in millions of cars. Distances (miles) double as part (a)'s costs.
# NOTE: the handout gives Northwest -> East as 8500 miles, far longer than any real US
# route (probably a typo for 850 or 2500), but it's used as given.

using JuMP, HiGHS

m = Model(HiGHS.Optimizer)

@variable(m, x14>=0)
@variable(m, x15>=0)
@variable(m, x16>=0)
@variable(m, x17>=0)
@variable(m, x24>=0)
@variable(m, x25>=0)
@variable(m, x26>=0)
@variable(m, x27>=0)
@variable(m, x34>=0)
@variable(m, x35>=0)
@variable(m, x36>=0)
@variable(m, x37>=0)

@constraint(m, x14+x15+x16+x17 <= 2.5)   # Northwest capacity
@constraint(m, x24+x25+x26+x27 <= 1.8)   # Midwest capacity
@constraint(m, x34+x35+x36+x37 <= 1.6)   # Southeast capacity
@constraint(m, x14+x24+x34 >= 1.2)       # Southwest demand
@constraint(m, x15+x25+x35 >= 2.0)       # West demand
@constraint(m, x16+x26+x36 >= 1.5)       # East demand
@constraint(m, x17+x27+x37 >= 1.2)       # Northeast demand

# ---- Part (a): cost = distance ----
@objective(m, Min, 1850x14+1200x15+8500x16+2250x17
                   +900x24+400x25+800x26+1400x27
                   +1000x34+800x35+1200x36+1100x37)
print(m)
println("")
optimize!(m)
println()
println("Part (a), objective value: ", objective_value(m))
println("x14 = ", value(x14)); println("x15 = ", value(x15)); println("x16 = ", value(x16)); println("x17 = ", value(x17))
println("x24 = ", value(x24)); println("x25 = ", value(x25)); println("x26 = ", value(x26)); println("x27 = ", value(x27))
println("x34 = ", value(x34)); println("x35 = ", value(x35)); println("x36 = ", value(x36)); println("x37 = ", value(x37))
println("reduced cost x14 = ", reduced_cost(x14)); println("reduced cost x15 = ", reduced_cost(x15))
println("reduced cost x16 = ", reduced_cost(x16)); println("reduced cost x17 = ", reduced_cost(x17))
println("reduced cost x24 = ", reduced_cost(x24)); println("reduced cost x25 = ", reduced_cost(x25))
println("reduced cost x26 = ", reduced_cost(x26)); println("reduced cost x27 = ", reduced_cost(x27))
println("reduced cost x34 = ", reduced_cost(x34)); println("reduced cost x35 = ", reduced_cost(x35))
println("reduced cost x36 = ", reduced_cost(x36)); println("reduced cost x37 = ", reduced_cost(x37))

# ---- Part (b): cost = distance^2 ----
@objective(m, Min, 1850^2*x14+1200^2*x15+8500^2*x16+2250^2*x17
                   +900^2*x24+400^2*x25+800^2*x26+1400^2*x27
                   +1000^2*x34+800^2*x35+1200^2*x36+1100^2*x37)
optimize!(m)
println()
println("Part (b), objective value: ", objective_value(m))
println("x14 = ", value(x14)); println("x15 = ", value(x15)); println("x16 = ", value(x16)); println("x17 = ", value(x17))
println("x24 = ", value(x24)); println("x25 = ", value(x25)); println("x26 = ", value(x26)); println("x27 = ", value(x27))
println("x34 = ", value(x34)); println("x35 = ", value(x35)); println("x36 = ", value(x36)); println("x37 = ", value(x37))
println("reduced cost x14 = ", reduced_cost(x14)); println("reduced cost x15 = ", reduced_cost(x15))
println("reduced cost x16 = ", reduced_cost(x16)); println("reduced cost x17 = ", reduced_cost(x17))
println("reduced cost x24 = ", reduced_cost(x24)); println("reduced cost x25 = ", reduced_cost(x25))
println("reduced cost x26 = ", reduced_cost(x26)); println("reduced cost x27 = ", reduced_cost(x27))
println("reduced cost x34 = ", reduced_cost(x34)); println("reduced cost x35 = ", reduced_cost(x35))
println("reduced cost x36 = ", reduced_cost(x36)); println("reduced cost x37 = ", reduced_cost(x37))
