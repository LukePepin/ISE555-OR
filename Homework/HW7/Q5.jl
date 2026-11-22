# ISE 555 HW7 Question 5: Persian Gulf oil as a minimum-cost network flow problem
# Run from the repo root:  julia Homework/HW7/Q5.jl
using JuMP, HiGHS

# ---- Network: nodes are places, arcs are shipping legs ----
# Units: millions of barrels; costs in $ per barrel, so the objective is in $ millions.
nodes  = ["Persian Gulf", "Suez", "Port Said", "Alexandria", "Rotterdam", "Marseilles", "Naples"]
# net supply (+) or demand (-) at each node
supply = [30, 0, 0, 0, -8, -18, -4]

#        name                    from  to  $/bbl  capacity
arcs = [("Cape -> Rotterdam",      1,   5,  2.20,  Inf),   # (i) around Africa
        ("Cape -> Marseilles",     1,   6,  2.40,  Inf),
        ("Cape -> Naples",         1,   7,  2.45,  Inf),
        ("Gulf -> Suez",           1,   2,  0.35,  Inf),   # (ii) and (iii) share this leg
        ("Suez Canal",             2,   3,  0.25,  Inf),   # (ii) canal, limit added below
        ("Port Said -> Rotterdam", 3,   5,  0.30,  Inf),
        ("Port Said -> Marseilles",3,   6,  0.23,  Inf),
        ("Port Said -> Naples",    3,   7,  0.20,  Inf),
        ("Suez pipeline",          2,   4,  0.17,  10 ),   # (iii) pipeline, 10 million cap
        ("Alexandria -> Rotterdam",4,   5,  0.28,  Inf),
        ("Alexandria -> Marseilles",4,  6,  0.22,  Inf),
        ("Alexandria -> Naples",   4,   7,  0.20,  Inf)]
canal = 5                       # index of the Suez Canal arc
large_tanker_share = 0.35       # 35% of the oil leaving the Gulf can't use the canal

m = Model(HiGHS.Optimizer)

# ---- Decision variables ----
# f[k] = millions of barrels shipped on arc k, between 0 and the arc's capacity
@variable(m, 0 <= f[k = eachindex(arcs)] <= arcs[k][5])

# ---- Objective ----
# minimize total shipping cost = sum of ($/bbl) * flow
@objective(m, Min, sum(arcs[k][4] * f[k] for k in eachindex(arcs)))

# ---- Constraints ----
# flow balance at every node: flow out - flow in = net supply
#   Gulf ships out 30; Suez, Port Said, Alexandria pass oil through (out = in);
#   each port takes in its demand
@constraint(m, balance[n in eachindex(nodes)],
    sum(f[k] for k in eachindex(arcs) if arcs[k][2] == n) -
    sum(f[k] for k in eachindex(arcs) if arcs[k][3] == n) == supply[n])

# large tankers: at most 65% of the oil leaving the Gulf can go through the canal
#   canal flow <= (1 - 0.35) * 30 = 19.5
@constraint(m, canal_limit, f[canal] <= (1 - large_tanker_share) * supply[1])

# ---- Solve and report ----
print(m)          # check the model reads the way you wrote it on paper
optimize!(m)
println(termination_status(m))
println("Total cost: \$", round(objective_value(m), digits = 3), " million")

println()
println(rpad("Arc", 26), rpad("Flow (M bbl)", 14), "Cost (\$M)")
for k in eachindex(arcs)
    v = value(f[k])
    v > 1e-6 && println(rpad(arcs[k][1], 26), rpad(round(v, digits = 2), 14), round(arcs[k][4] * v, digits = 3))
end

# Delivered cost per barrel along each full route, to see why the solver chose what it did
println()
println("Full-route cost per barrel (\$)")
ports = ["Rotterdam", "Marseilles", "Naples"]
for (j, port) in enumerate(ports)
    cape     = arcs[j][4]
    via_can  = 0.35 + 0.25 + arcs[5 + j][4]
    via_pipe = 0.35 + 0.17 + arcs[9 + j][4]
    println("  ", rpad(port, 12), "Cape ", cape, "   canal ", round(via_can, digits = 2),
            "   pipeline ", round(via_pipe, digits = 2))
end

println()
println("Canal limit shadow price:    ", round(dual(canal_limit), digits = 3), " \$/bbl")
println("Pipeline capacity shadow price: ", round(reduced_cost(f[9]), digits = 3), " \$/bbl")
