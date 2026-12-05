-- Gear.lua: conselho de gear pelo nível (spec 048). Núcleo puro: recebe os candidatos prontos
-- (o adaptador é GearGuide.lua) e não chama a API do jogo.
local _, ns = ...
local Gear = {}
ns.Gear = Gear

-- R3: custo em segundos por fonte (estimativa). Masmorra = DUNGEON_STEP_SECONDS da spec 039.
Gear.COST = { quest = 600, cadeia = 600, masmorra = 900, vendedor = 300, ah = 300 }
Gear.AHEAD = 3
Gear.BELOW = 15 -- R1a: item desde L − 15 (o gabarito mantém o melhor do slot por até 15 níveis)
Gear.CHAIN_DEPTH = 12 -- R1a: passos de cadeia (Zephras Isle tem 10)

-- R1a: área da masmorra do chefe. A área do spawn ou a pai dela (interior da masmorra) e, sem spawn,
-- a zona do NPC. isDungeon(área) e parentOf(área) vêm do adaptador.
function Gear.BossArea(spawnAreas, zoneID, isDungeon, parentOf)
    local function check(a)
        if not a then return nil end
        if isDungeon(a) then return a end
        local p = parentOf(a)
        if p and isDungeon(p) then return p end
    end
    for _, a in ipairs(spawnAreas or {}) do
        local hit = check(a)
        if hit then return hit end
    end
    if #(spawnAreas or {}) == 0 and zoneID and zoneID ~= 0 then return check(zoneID) end
    return nil
end

function Gear.Cost(source, steps)
    local base = Gear.COST[source] or Gear.COST.quest
    if source == "cadeia" then return base * math.max(steps or 1, 1) end
    return base
end

local function score(c) return c.delta / math.max(c.cost or 1, 1) end

-- R3: por slot, o maior delta/custo entre os que dão upgrade e cabem até L + ahead.
-- Devolve { slot, item, delta, ..., alts = {até 2}, later = reqLevel se > L }, na ordem do score.
function Gear.Advice(cands, L, opts)
    local ahead = (opts and opts.ahead) or Gear.AHEAD
    local bySlot = {}
    for _, c in ipairs(cands or {}) do
        if (c.delta or 0) > 0 and (c.reqLevel or 0) <= L + ahead and c.slot then
            bySlot[c.slot] = bySlot[c.slot] or {}
            table.insert(bySlot[c.slot], c)
        end
    end
    local out = {}
    for slot, list in pairs(bySlot) do
        table.sort(list, function(a, b)
            local sa, sb = score(a), score(b)
            if sa ~= sb then return sa > sb end
            return (a.item or 0) < (b.item or 0)
        end)
        local best = {}
        for k, v in pairs(list[1]) do best[k] = v end
        best.slot = slot
        best.alts = {}
        for i = 2, #list do -- o mesmo item por outra fonte (quest e AH) não é alternativa dele mesmo
            if list[i].item ~= best.item and #best.alts < 2 then best.alts[#best.alts + 1] = list[i] end
        end
        best.later = (best.reqLevel or 0) > L and best.reqLevel or nil
        out[#out + 1] = best
    end
    table.sort(out, function(a, b)
        local sa, sb = score(a), score(b)
        if sa ~= sb then return sa > sb end
        return tostring(a.slot) < tostring(b.slot)
    end)
    return out
end

return Gear
