-- Content/Measured.lua: tempos medidos no jogo (spec 036, R16). Gerado por `tools/journal.py calibrar`
-- em 02/12/2026, a partir do diário do jogador (visto no jogo; mediana com pelo menos 3 amostras).
-- Não edite à mão: rode a ferramenta de novo.
local _, ns = ...
ns.Measured = {
    date = "02/12/2026",
    travel = { fly = 17.1, flyFactor = 1, flyOverhead = 0, run = 6.2 },
    flights = {
        ["Camp Taurajo, The Barrens > Ratchet, The Barrens"] = 131,
        ["Crossroads, The Barrens > Ratchet, The Barrens"] = 51,
        ["Orgrimmar, Durotar > Crossroads, The Barrens"] = 110,
        ["The Sepulcher, Silverpine Forest > Undercity, Tirisfal"] = 112,
        ["Undercity, Tirisfal > The Sepulcher, Silverpine Forest"] = 106,
    },
    samples = { ["fly"] = 41, ["run"] = 6485, ["voo Camp Taurajo, The Barrens > Ratchet, The Barrens"] = 3, ["voo Crossroads, The Barrens > Ratchet, The Barrens"] = 4, ["voo Orgrimmar, Durotar > Crossroads, The Barrens"] = 4, ["voo The Sepulcher, Silverpine Forest > Undercity, Tirisfal"] = 3, ["voo Undercity, Tirisfal > The Sepulcher, Silverpine Forest"] = 6 },
}
