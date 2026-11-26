# ISE 555 HW7 Question 5: Persian Gulf oil as a minimum-cost network flow problem
# Uses HiGHS, not CBC, because we need the shadow prices on the canal and pipeline capacity.
#
# Nodes: 1 Persian Gulf (supply 30), 2 Suez, 3 Port Said, 4 Alexandria (pass-through),
#        5 Rotterdam (demand 8), 6 Marseilles (demand 18), 7 Naples (demand 4)
# Flows are in millions of barrels; costs are $/barrel, so the objective is in $ millions.
# The canal (f23) and pipeline (f24) capacities are the 35% large-tanker rule and the
# pipeline limit, written as variable bounds.

using JuMP, HiGHS

m = Model(HiGHS.Optimizer)

@variable(m, f12>=0)          # Gulf -> Suez, 0.35
@variable(m, f15>=0)          # Gulf -> Rotterdam (Cape), 2.20
@variable(m, f16>=0)          # Gulf -> Marseilles (Cape), 2.40
@variable(m, f17>=0)          # Gulf -> Naples (Cape), 2.45
@variable(m, 0<=f23<=19.5)    # Suez Canal, 0.25, large tankers excluded: cap (1-0.35)*30
@variable(m, 0<=f24<=10)      # Suez pipeline, 0.17, capacity 10
@variable(m, f35>=0)          # Port Said -> Rotterdam, 0.30
@variable(m, f36>=0)          # Port Said -> Marseilles, 0.23
@variable(m, f37>=0)          # Port Said -> Naples, 0.20
@variable(m, f45>=0)          # Alexandria -> Rotterdam, 0.28
@variable(m, f46>=0)          # Alexandria -> Marseilles, 0.22
@variable(m, f47>=0)          # Alexandria -> Naples, 0.20

@objective(m, Min, 0.35f12+2.20f15+2.40f16+2.45f17+0.25f23+0.17f24
                   +0.30f35+0.23f36+0.20f37+0.28f45+0.22f46+0.20f47)

@constraint(m, f12+f15+f16+f17 == 30)   # Gulf supply
@constraint(m, f23+f24-f12 == 0)        # Suez balance
@constraint(m, f35+f36+f37-f23 == 0)    # Port Said balance
@constraint(m, f45+f46+f47-f24 == 0)    # Alexandria balance
@constraint(m, f15+f35+f45 == 8)        # Rotterdam demand
@constraint(m, f16+f36+f46 == 18)       # Marseilles demand
@constraint(m, f17+f37+f47 == 4)        # Naples demand

print(m)
println("")
optimize!(m)
println()
println("objective value: ", objective_value(m))
println("f12 = ", value(f12))
println("f15 = ", value(f15))
println("f16 = ", value(f16))
println("f17 = ", value(f17))
println("f23 = ", value(f23))
println("f24 = ", value(f24))
println("f35 = ", value(f35))
println("f36 = ", value(f36))
println("f37 = ", value(f37))
println("f45 = ", value(f45))
println("f46 = ", value(f46))
println("f47 = ", value(f47))
println()
println("canal shadow price (reduced cost f23)    = ", reduced_cost(f23))
println("pipeline shadow price (reduced cost f24)  = ", reduced_cost(f24))
