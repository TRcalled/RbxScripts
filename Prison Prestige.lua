local E = getgenv()
if type(E._PP_STOP) == "function" then
    pcall(E._PP_STOP)
end
local S = {
    mine = false,
    mineMode = "Auto",
    mineDelay = 0.05,
    autoPace = false,
    multiMine = 2,
    flyRoam = true,
    flySpeed = 95,
    flyHeight = 4,
    sell = false,
    sellDelay = 2,
    sellFull = true,
    sellFullSlots = 28,
    wildSellMode = "Step to Signs + Sell",
    reset = false,
    resetPct = 10,
    rankup = false,
    mineSelect = true,
    prestige = false,
    pickUp = false,
    pickPres = false,
    mineUp = false,
    mineSize = false,
    minions = false,
    rewards = false,
    keys = false,
    kits = false,
    useItems = false,
    shopSell = false,
    ahSell = false,
    ahPrice = "5000",
    autoArmor = false,
    autoSort = false,
    pvp = false,
    pvpRange = 10,
    pvpDelay = 0.5,
    pvpBlock = true,
    autoHeal = true,
    healHp = 60,
    autoLoot = false,
    lootStep = false,
    antiAfk = true,
    noVfx = false,
    no3d = false,
    alive = true,
    invBusy = false,
    invLockUntil = 0,
    dunAuto = false,
    dunFarm = false,
    dunHover = true,
    dunHoverY = 11.0,
    dunDelay = 0.05,
    dunHealHp = 75,
    dunPortal = true,
    dunSup = true,
    dunUp = false,
    dunGear = false,
    dunRew = false,
    dunRewKey = "None",
    dunRun = nil,
    dunShop = nil,
    dunMobs = {},
    dunHitAt = {},
    dunIFrame = {},
    dunHpCache = {},
    lastDunAct = 0,
    lastDunSup = 0,
    lastDunShop = 0,
    lastDunCreate = 0,
    lastDunStart = 0,
    dunBody = nil,
    dunMov = nil,
    eatUntil = 0,
    mineId = "",
    blocks = {},
    blockCount = 0,
    wildCount = 0,
    maxY = -9999,
    target = nil,
    nearBatch = {},
    lastBatch = 0,
    batchPos = Vector3.zero,
    lastMove = 0,
    manualMoveUntil = 0,
    lastSwing = 0,
    burstIdx = 0,
    deathDrops = {},
    groundDrops = {},
    pvpTarget = nil,
    conns = {},
    threads = {},
    lastMine = 0,
    lastSell = 0,
    lastReset = 0,
    lastMinion = 0,
    lastReward = 0,
    lastUp = 0,
    lastKit = 0,
    lastInv = 0,
    lastPvp = 0,
    lastHeal = 0,
    startCoins = 0,
    startTime = os.clock(),
}
local G = {
    Players = game:GetService("Players"),
    RS = game:GetService("ReplicatedStorage"),
    Run = game:GetService("RunService"),
    VU = game:GetService("VirtualUser"),
    Cam = workspace.CurrentCamera,
}
G.LP = G.Players.LocalPlayer
S.mineId = "plot_" .. tostring(G.LP.UserId)
local R = {
    Mine = G.RS:WaitForChild("MC"):WaitForChild("Remotes"):WaitForChild("Action"),
    Slot = G.RS.MC.Remotes:WaitForChild("SelectSlot"),
    Setting = G.RS.MC.Remotes:WaitForChild("Setting"),
    Kits = G.RS.MC.Remotes:WaitForChild("Kits"),
    Combat = G.RS.MC.Remotes:WaitForChild("Combat"),
    Drop = G.RS.MC.Remotes:WaitForChild("Drop"),
    Move = G.RS.MC.Remotes:WaitForChild("MoveItem"),
    Act = G.RS:WaitForChild("PPPrison"):WaitForChild("Action"),
    Minion = G.RS.PPPrison:WaitForChild("MinionRemote"),
    Dungeon = G.RS.PPPrison:WaitForChild("Dungeon"),
    CS = require(G.RS.MC:WaitForChild("ClientState")),
    IC = require(G.RS.MC:WaitForChild("ItemConfig")),
    Prestige = require(G.RS.PPPrison:WaitForChild("Prestige")),
    Perks = require(G.RS.PPPrison:WaitForChild("PickPerks")),
    MineOpt = require(G.RS.PPPrison:WaitForChild("MineOptions")),
    Rewards = require(G.RS.PPPrison:WaitForChild("Rewards")),
    Shop = require(G.RS.PPPrison:WaitForChild("ShopData")),
    DunShop = require(G.RS.PPPrison:WaitForChild("DungeonShop")),
}
local K = {
    pickOrder = {
        "Fortune",
        "Speed",
        "TokenDetector",
        "BlastMine",
        "TreasureFinder",
        "Jackhammer",
        "Laser",
        "Drill",
        "Shockwave",
        "CrossLaser",
        "Meteor",
        "GoldRush",
        "Tornado",
        "LightningStorm",
        "Earthquake",
        "OrbitalStrike",
        "Supernova",
        "ChainReaction",
        "GhostCrew",
        "Buzzsaw",
        "Tsunami",
    },
    mineOrder = { "Blocks", "PickExp", "Tokens", "Cooldown", "Reset" },
    crates = { "Voting", "Christmas", "Ancient", "Mythical", "Event", "Molten", "Soul" },
    usable = {
        "Money Pouch",
        "Pickaxe Experience",
        "Token Bag",
        "Hollow Fragment",
        "Mining Backpack",
        "Sethome Voucher",
        "Auction Limit Voucher",
    },
    armorTier = { netherite = 5, diamond = 4, iron = 3, chain = 2, golden = 1, leather = 0 },
    weaponTier = {
        reaper_scythe = 10,
        santa_sword = 9,
        diamond_sword = 8,
        diamond_axe = 7,
        iron_sword = 6,
        stone_sword = 5,
        golden_sword = 4,
        wooden_sword = 3,
    },
    foodTier = {
        enchanted_golden_apple = 4,
        dsup_eapple = 5,
        dsup_apple = 3.5,
        golden_apple = 3,
        golden_carrot = 2,
        cooked_beef = 1,
        apple = 0,
    },
    dunUpOrder = {
        "up_damage",
        "up_health",
        "up_defense",
        "up_regen",
        "up_credits",
        "up_apples",
        "up_critchance",
        "up_critdmg",
        "up_speed",
    },
    dunWepTier = {
        dw_void = 80,
        dw_warden = 70,
        dw_shadow = 60,
        dw_frostbite = 50,
        dw_lightning = 40,
        dw_vampire = 30,
        dw_venom = 20,
        dw_rusted = 15,
    },
    dunSupGoal = {
        { "dsup_apple", 8 },
        { "dsup_eapple", 2 },
        { "dsup_rtotem", 1 },
        { "dsup_freeze", 1 },
        { "dsup_lightning", 1 },
    },
    dunRewOpts = {
        "None",
        "tokens",
        "ancient",
        "backpack",
        "sell15",
        "token30",
        "pickexp1",
        "pickexp2",
        "pickexp3",
        "pickexp4",
    },
    wildPos = Vector3.new(0, 52, -187),
    wildSellPos = Vector3.new(0, 27.5, -288),
    shopSell = {},
    wildSigns = {},
    blocksFolder = workspace:WaitForChild("PrisonPrestigeMap"):WaitForChild("Mine"):WaitForChild("Blocks"),
    wildSignFolder = workspace:WaitForChild("PrisonPrestigeMap"):WaitForChild("Gameplay"):WaitForChild("SellSigns"),
    mobsFolder = workspace:WaitForChild("PPMobs"),
    deathFolder = workspace:WaitForChild("PPDeathDrops"),
    dropFolder = workspace:WaitForChild("PPDrops"),
}
for ci, cat in ipairs(R.Shop.categories) do
    for pi, page in ipairs(cat.pages) do
        for si, it in pairs(page.items) do
            if it.sell and it.name then
                K.shopSell[it.name:lower()] = { c = ci, p = pi, s = si, sell = it.sell }
            end
        end
    end
end
local F, U, T, W = {}, {}, {}, nil
function F.conn(sig, fn)
    local c = sig:Connect(fn)
    S.conns[#S.conns + 1] = c
    return c
end
function F.spawn(fn)
    local t = task.spawn(fn)
    S.threads[#S.threads + 1] = t
    return t
end
function F.hrp(ch)
    ch = ch or G.LP.Character
    return ch and ch:FindFirstChild("HumanoidRootPart")
end
function F.hum(ch)
    ch = ch or G.LP.Character
    return ch and ch:FindFirstChildOfClass("Humanoid")
end
function F.ls(name)
    local f = G.LP:FindFirstChild("leaderstats")
    local v = f and f:FindFirstChild(name)
    return v and v.Value or 0
end
function F.attr(name, def)
    local v = G.LP:GetAttribute(name)
    return v ~= nil and v or def
end
function F.move(fromSlot, toSlot, count)
    R.CS.moveSeq = (R.CS.moveSeq or 0) + 1
    R.Move:FireServer(fromSlot, toSlot, count, R.CS.moveSeq)
end
function F.sel(slot)
    if R.CS.selected ~= slot then
        R.CS.selected = slot
        R.Slot:FireServer(slot)
    end
end
function F.hotbarFree()
    return not S.invBusy and os.clock() >= S.invLockUntil
end
function F.withInvLock(fn)
    if S.invBusy then
        return
    end
    S.invBusy = true
    S.invLockUntil = os.clock() + 0.18
    local ok = pcall(fn)
    S.invBusy = false
    S.invLockUntil = os.clock() + 0.02
    return ok
end
function F.blockKind(b)
    local mid = b:GetAttribute("MineId")
    if mid == S.mineId then
        return 1
    end
    if mid == "wild" or (mid ~= nil and not tostring(mid):match("^plot_")) then
        return 2
    end
    return nil
end
function F.wantWild()
    if S.mineMode == "Wilderness" then
        return true
    end
    if S.mineMode == "Private" then
        return false
    end
    if F.attr("InPvP", false) == true or F.attr("NearWild", false) == true then
        return true
    end
    return S.wildCount > 0 and S.blockCount == 0
end
function F.addBlock(b)
    local k = F.blockKind(b)
    if not k and b:GetAttribute("MineId") == nil then
        task.delay(0.05, function()
            if S.alive and b.Parent and not S.blocks[b] then
                F.addBlock(b)
            end
        end)
        return
    end
    if k and not S.blocks[b] then
        S.blocks[b] = k
        if k == 1 then
            S.blockCount += 1
        else
            S.wildCount += 1
        end
        if k == (F.wantWild() and 2 or 1) and b.Position.Y > S.maxY then
            S.maxY = b.Position.Y
        end
    end
end
function F.remBlock(b)
    local k = S.blocks[b]
    if k then
        S.blocks[b] = nil
        if k == 1 then
            S.blockCount -= 1
        else
            S.wildCount -= 1
        end
        if S.target == b then
            S.target = nil
        end
    end
end
function F.recalcMaxY()
    local m, wantK = -9999, F.wantWild() and 2 or 1
    for b, bk in pairs(S.blocks) do
        if b.Parent and bk == wantK and b.Position.Y > m then
            m = b.Position.Y
        end
    end
    S.maxY = m
end
function F.initCaches()
    R.Dungeon:FireServer("Shop")
    table.clear(S.blocks)
    table.clear(S.nearBatch)
    S.blockCount = 0
    S.wildCount = 0
    S.maxY = -9999
    for _, b in ipairs(K.blocksFolder:GetChildren()) do
        F.addBlock(b)
    end
    F.conn(K.blocksFolder.ChildAdded, F.addBlock)
    F.conn(K.blocksFolder.ChildRemoved, F.remBlock)
    table.clear(K.wildSigns)
    for _, m in ipairs(K.wildSignFolder:GetChildren()) do
        local brd = m:IsA("Model") and m:FindFirstChild("Board")
        if brd then
            K.wildSigns[#K.wildSigns + 1] = brd
        end
    end
    table.clear(S.deathDrops)
    for _, d in ipairs(K.deathFolder:GetChildren()) do
        S.deathDrops[d] = true
    end
    F.conn(K.deathFolder.ChildAdded, function(d)
        S.deathDrops[d] = true
    end)
    F.conn(K.deathFolder.ChildRemoved, function(d)
        S.deathDrops[d] = nil
    end)
    table.clear(S.groundDrops)
    for _, d in ipairs(K.dropFolder:GetChildren()) do
        S.groundDrops[d] = true
    end
    F.conn(K.dropFolder.ChildAdded, function(d)
        S.groundDrops[d] = true
    end)
    F.conn(K.dropFolder.ChildRemoved, function(d)
        S.groundDrops[d] = nil
    end)
    table.clear(S.dunMobs)
    for _, m in ipairs(K.mobsFolder:GetChildren()) do
        if m:IsA("Model") and m:GetAttribute("Dungeon") then
            S.dunMobs[m] = true
        end
    end
    F.conn(K.mobsFolder.ChildAdded, function(m)
        if m:IsA("Model") then
            if m:GetAttribute("Dungeon") then
                S.dunMobs[m] = true
            else
                task.delay(0.05, function()
                    if S.alive and m.Parent and m:GetAttribute("Dungeon") then
                        S.dunMobs[m] = true
                    end
                end)
            end
        end
    end)
    F.conn(K.mobsFolder.ChildRemoved, function(m)
        S.dunMobs[m] = nil
        S.dunHitAt[m] = nil
        S.dunIFrame[m] = nil
        S.dunHpCache[m] = nil
    end)
    F.conn(R.Dungeon.OnClientEvent, function(key, a2)
        if key == "Run" then
            S.dunRun = a2
            if not a2 or a2.phase ~= "running" then
                table.clear(S.dunHitAt)
                table.clear(S.dunIFrame)
                table.clear(S.dunHpCache)
            end
            if S.dunAuto and a2 and a2.phase == "lobby" then
                S.lastDunStart = os.clock()
                task.defer(function()
                    if S.alive then
                        R.Dungeon:FireServer("Item", "Start")
                    end
                end)
            end
        elseif key == "Shop" and type(a2) == "table" then
            S.dunShop = a2
        end
    end)
end
function F.glideTo(hrp, goal)
    local now = os.clock()
    if now < S.manualMoveUntil or now - S.lastMove < 0.09 then
        return
    end
    local pos = hrp.Position
    local delta = goal - pos
    local dist = delta.Magnitude
    if dist < 5.5 then
        return
    end
    local step = math.min(dist, math.max(7.5, S.flySpeed * 0.11))
    local nextPos = pos + delta.Unit * step
    hrp.AssemblyLinearVelocity = Vector3.zero
    hrp.AssemblyAngularVelocity = Vector3.zero
    hrp.CFrame = CFrame.new(nextPos)
    S.lastMove = now
end
function F.findSlot(fn)
    local slots = R.CS.slots
    if not slots then
        return nil
    end
    local best, bestScore = nil, -1
    for i = 1, 36 do
        local s = slots[i]
        if s and type(s.id) == "string" then
            local sc = fn(s, i)
            if sc and sc > bestScore then
                bestScore = sc
                best = i
            end
        end
    end
    return best, bestScore
end
function F.freeHotbar()
    local slots = R.CS.slots
    if not slots then
        return 9
    end
    for i = 9, 6, -1 do
        if not slots[i] then
            return i
        end
    end
    for i = 9, 1, -1 do
        local s = slots[i]
        if
            s
            and type(s.id) == "string"
            and not s.id:find("pickaxe")
            and not K.weaponTier[s.id]
            and not K.foodTier[s.id]
            and s.id ~= "ender_pearl"
            and s.id ~= "fishing_rod"
        then
            return i
        end
    end
    return 9
end
function F.equipPick()
    local slots = R.CS.slots
    if not slots then
        return false
    end
    local cur = slots[R.CS.selected or 1]
    if cur and type(cur.id) == "string" and cur.id:find("pickaxe") then
        return true
    end
    if not F.hotbarFree() then
        return false
    end
    for i = 1, 9 do
        local s = slots[i]
        if s and type(s.id) == "string" and s.id:find("pickaxe") then
            F.sel(i)
            return true
        end
    end
    local bag = F.findSlot(function(s)
        return s.id:find("pickaxe") and 1 or nil
    end)
    if bag then
        F.withInvLock(function()
            F.move(bag, 1)
            task.wait(0.05)
            F.sel(1)
        end)
        return true
    end
    return false
end
function F.invCount()
    local slots = R.CS.slots
    if not slots then
        return 0
    end
    local n = 0
    for i = 1, 36 do
        if slots[i] then
            n += 1
        end
    end
    return n
end
function F.sellShopDrops()
    local slots, seen = R.CS.slots, {}
    if not slots then
        return
    end
    for i = 1, 36 do
        local s = slots[i]
        if s and type(s.id) == "string" then
            local clean = s.id:gsub("^loot:", ""):gsub("_", " "):lower()
            local e = K.shopSell[clean]
            if e and not seen[clean] then
                seen[clean] = true
                R.Act:FireServer("ShopSell", e.c, e.p, e.s)
            end
        end
    end
end
function F.hasSellableOres()
    local slots = R.CS.slots
    if not slots then
        return false
    end
    for i = 1, 36 do
        local s = slots[i]
        if s and type(s.id) == "string" then
            local id = s.id
            if
                id:sub(1, 6) == "block:"
                or id == "redstone"
                or (id:sub(1, 5) == "loot:" and not K.shopSell[id:sub(6):lower()])
            then
                if
                    not id:find("Money Pouch")
                    and not id:find("Pickaxe")
                    and not id:find("Voucher")
                    and not id:find("Backpack")
                    and not id:find("Token")
                    and not id:find("Fragment")
                then
                    return true
                end
            end
        end
    end
    return false
end
function F.sellWildSigns(allowMove)
    local hrp = F.hrp()
    if not hrp or #K.wildSigns == 0 then
        return
    end
    local prevCF, moved = hrp.CFrame, false
    if allowMove and not S.pvpTarget and (hrp.Position - K.wildSellPos).Magnitude > 14 then
        S.invLockUntil = os.clock() + 0.35
        hrp.AssemblyLinearVelocity = Vector3.zero
        hrp.CFrame = CFrame.new(K.wildSellPos)
        moved = true
        task.wait(0.1)
    end
    for _, brd in ipairs(K.wildSigns) do
        if brd.Parent then
            R.Act:FireServer("SellSign", brd)
        end
    end
    if moved and hrp.Parent then
        task.wait(0.08)
        hrp.AssemblyLinearVelocity = Vector3.zero
        hrp.CFrame = prevCF
    end
end
function F.sell(forceMove)
    R.Act:FireServer("SellAll")
    if F.attr("BackpackStored", 0) > 0 then
        R.Act:FireServer("BagSell", "*")
    end
    if F.wantWild() and F.hasSellableOres() then
        F.sellWildSigns(forceMove or S.wildSellMode == "Step to Signs + Sell")
    end
    if S.shopSell then
        F.sellShopDrops()
    end
    S.lastSell = os.clock()
end
function F.armorScore(s)
    if not s or type(s.id) ~= "string" then
        return -1
    end
    local mat, kind = s.id:match("^([^_]+)_([^_]+)$")
    local base = K.armorTier[mat]
    if not base or not kind then
        return -1
    end
    return base * 100 + ((s.meta and s.meta.ench and s.meta.ench.protection) or 0) * 10
end
function F.isJunkGear(s)
    if not s or type(s.id) ~= "string" then
        return false
    end
    local id = s.id
    if
        id:find("pickaxe")
        or id == "sell_wand"
        or id == "ender_pearl"
        or id == "fishing_rod"
        or id == "arrow"
        or K.foodTier[id]
        or id:sub(1, 5) == "loot:"
    then
        return false
    end
    local mat, kind = id:match("^([^_]+)_([^_]+)$")
    if
        kind
        and K.armorTier[mat]
        and (kind == "helmet" or kind == "chestplate" or kind == "leggings" or kind == "boots")
    then
        return true
    end
    return K.weaponTier[id] ~= nil or id == "bow" or id == "enchanted_book"
end
function F.equipBestArmor()
    local slots, worn = R.CS.slots, {}
    if not slots then
        return
    end
    for i, kind in ipairs(R.IC.ARMOR_SLOTS) do
        worn[kind] = slots[36 + i] and F.armorScore(slots[36 + i]) or -1
    end
    for i = 1, 36 do
        local s = slots[i]
        if s and type(s.id) == "string" then
            local _, kind = s.id:match("^([^_]+)_([^_]+)$")
            local sc = F.armorScore(s)
            if kind and worn[kind] and sc > worn[kind] then
                F.withInvLock(function()
                    local hs = i <= 9 and i or F.freeHotbar()
                    if i > 9 then
                        F.move(i, hs)
                        task.wait(0.05)
                    end
                    F.sel(hs)
                    F.move(hs, -1)
                    worn[kind] = sc
                    task.wait(0.05)
                end)
            end
        end
    end
end
function F.cleanOrSellGear(dropMode)
    local slots = R.CS.slots
    if not slots then
        return
    end
    local bestWep = F.findSlot(function(s)
        return K.weaponTier[s.id]
                and (K.weaponTier[s.id] * 100 + ((s.meta and s.meta.ench and s.meta.ench.sharpness) or 0) * 10)
            or nil
    end)
    local bestAxe = F.findSlot(function(s)
        return s.id == "diamond_axe" and (100 + ((s.meta and s.meta.ench and s.meta.ench.sharpness) or 0) * 10) or nil
    end)
    local bestBow = F.findSlot(function(s)
        return s.id == "bow" and (100 + ((s.meta and s.meta.ench and s.meta.ench.power) or 0) * 10) or nil
    end)
    local look, acted = (R.CS.eyeCFrame or G.Cam.CFrame).LookVector, 0
    for i = 1, 36 do
        local s = slots[i]
        if s and i ~= bestWep and i ~= bestAxe and i ~= bestBow and F.isJunkGear(s) then
            if dropMode then
                R.Drop:FireServer(i, true, look)
                acted += 1
                if acted >= 8 then
                    break
                end
            else
                F.withInvLock(function()
                    local hs = i <= 9 and i or F.freeHotbar()
                    if i > 9 then
                        F.move(i, hs)
                        task.wait(0.06)
                    end
                    local check = R.CS.slots[hs]
                    if check and F.isJunkGear(check) then
                        F.sel(hs)
                        task.wait(0.05)
                        R.Act:FireServer("AH", "sell", check.count or 1, S.ahPrice)
                        acted += 1
                    end
                end)
                if acted >= 2 then
                    break
                end
            end
        end
    end
end
function F.sortInventory()
    if not R.CS.slots then
        return
    end
    local pick = F.findSlot(function(s)
        return s.id:find("pickaxe") and (s.id == "diamond_pickaxe" and 10 or 5) or nil
    end)
    local wep = F.findSlot(function(s)
        return K.weaponTier[s.id]
                and (K.weaponTier[s.id] * 100 + ((s.meta and s.meta.ench and s.meta.ench.sharpness) or 0) * 10)
            or nil
    end)
    local axe = F.findSlot(function(s)
        return (s.id == "diamond_axe" or s.id == "bow") and 1 or nil
    end)
    local food = F.findSlot(function(s)
        return K.foodTier[s.id]
    end)
    local util = F.findSlot(function(s)
        return (s.id == "ender_pearl" or s.id == "fishing_rod") and 1 or nil
    end)
    if
        not (
            (pick and pick ~= 1)
            or (wep and wep ~= 2)
            or (axe and axe ~= 3)
            or (food and food ~= 4)
            or (util and util ~= 5)
        )
    then
        return
    end
    F.withInvLock(function()
        if pick and pick ~= 1 then
            F.move(pick, 1)
            task.wait(0.04)
        end
        if wep and wep ~= 2 then
            F.move(wep, 2)
            task.wait(0.04)
        end
        if axe and axe ~= 3 then
            F.move(axe, 3)
            task.wait(0.04)
        end
        if food and food ~= 4 then
            F.move(food, 4)
            task.wait(0.04)
        end
        if util and util ~= 5 then
            F.move(util, 5)
            task.wait(0.04)
        end
    end)
end
function F.refreshBatch(hrpPos, wantK)
    table.clear(S.nearBatch)
    local best, bestScore, beaconNear, beaconFar = nil, math.huge, nil, nil
    local maxReach2 = 220
    local bestNear, bestNearScore = nil, math.huge
    for b, bk in pairs(S.blocks) do
        if not b.Parent then
            F.remBlock(b)
        elseif bk == wantK then
            local pos = b.Position
            local d = pos - hrpPos
            local d2 = d.X * d.X + d.Y * d.Y + d.Z * d.Z
            local isBeacon = b.Name == "Beacon" or b:GetAttribute("BlockType") == "Beacon"
            if d2 <= maxReach2 then
                S.nearBatch[#S.nearBatch + 1] = b
                if isBeacon and not beaconNear then
                    beaconNear = b
                end
                local hl = b:GetAttribute("HitsLeft") or 1
                local nsc = hl * 1000 + d2 - pos.Y * 10
                if nsc < bestNearScore then
                    bestNearScore = nsc
                    bestNear = b
                end
            elseif isBeacon and not beaconFar then
                beaconFar = b
            end
            local sc = d2 - pos.Y * 8
            if sc < bestScore then
                bestScore = sc
                best = b
            end
        end
    end
    S.target = beaconNear or bestNear or beaconFar or best
    S.lastBatch = os.clock()
    S.batchPos = hrpPos
end
function F.mineStep()
    if not S.mine or S.dunRun or S.pvpTarget or F.attr("InSpawn", false) == true then
        return
    end
    local hrp = F.hrp()
    if not hrp then
        return
    end
    local hum = F.hum()
    if hum and hum.MoveDirection.Magnitude > 0.05 then
        S.manualMoveUntil = os.clock() + 0.5
    end
    local wild = F.wantWild()
    local wantK = wild and 2 or 1
    if
        not wild
        and S.mineMode == "Private"
        and F.attr("InMine", false) == false
        and S.blockCount == 0
        and not (F.attr("InPvP", false) or F.attr("NearWild", false))
    then
        R.Act:FireServer("MineHome")
        return
    end
    local hrpPos, now = hrp.Position, os.clock()
    local needScan = #S.nearBatch == 0 or (now - S.lastBatch >= 0.14) or (hrpPos - S.batchPos).Magnitude > 3
    if not needScan then
        for i = #S.nearBatch, 1, -1 do
            local nb = S.nearBatch[i]
            if not nb.Parent or S.blocks[nb] ~= wantK then
                table.remove(S.nearBatch, i)
            end
        end
        if #S.nearBatch == 0 then
            needScan = true
        end
    end
    if needScan then
        F.refreshBatch(hrpPos, wantK)
    end
    local b = S.target
    if not b or not b.Parent or S.blocks[b] ~= wantK then
        F.refreshBatch(hrpPos, wantK)
        b = S.target
        if not b then
            return
        end
    end
    if not F.equipPick() then
        return
    end
    if now < S.invLockUntil then
        return
    end
    local d = b.Position - hrpPos
    local dist2 = d.X * d.X + d.Y * d.Y + d.Z * d.Z
    if dist2 > 220 then
        local goal = b.Position + Vector3.new(0, S.flyHeight, 0)
        if S.flyRoam then
            F.glideTo(hrp, goal)
        elseif now >= S.manualMoveUntil then
            hrp.AssemblyLinearVelocity = Vector3.zero
            hrp.CFrame = CFrame.new(goal)
        end
        if #S.nearBatch == 0 then
            return
        end
        b = S.nearBatch[1]
        if not b or not b.Parent then
            return
        end
    end
    local pace = S.autoPace and (R.CS.mineIv and R.CS.mineIv() or 0.12) or S.mineDelay
    if now - S.lastMine < pace then
        return
    end
    if now - S.lastSwing >= 0.25 then
        R.Mine:FireServer("swing")
        S.lastSwing = now
    end
    if S.multiMine <= 1 or #S.nearBatch <= 1 then
        R.Mine:FireServer("mine", b)
    else
        local n = #S.nearBatch
        S.burstIdx = (S.burstIdx % n) + 1
        local nb = S.nearBatch[S.burstIdx]
        R.Mine:FireServer("mine", (nb and nb.Parent) and nb or b)
    end
    S.lastMine = now
end
function F.eatBestFood(now)
    if now - S.lastHeal < 2 or not F.hotbarFree() then
        return false
    end
    local godReady = (F.attr("GodAppleUntil", 0) or 0) <= workspace:GetServerTimeNow()
    local fSlot = F.findSlot(function(s)
        local t = K.foodTier[s.id]
        if not t or (s.id == "enchanted_golden_apple" and not godReady) then
            return nil
        end
        return t
    end)
    if not fSlot then
        return false
    end
    F.withInvLock(function()
        local hs = fSlot <= 9 and fSlot or F.freeHotbar()
        if fSlot > 9 then
            F.move(fSlot, hs)
            task.wait(0.04)
        end
        F.sel(hs)
        R.Combat:FireServer("eat", true)
        S.lastHeal = now
        S.eatUntil = now + 1.65
        S.invLockUntil = now + 1.7
        task.delay(1.62, function()
            if S.alive then
                R.Combat:FireServer("eatDone")
            end
        end)
    end)
    return true
end
function F.pvpStep()
    if S.dunRun then
        S.pvpTarget = nil
        return
    end
    local hrp, hum = F.hrp(), F.hum()
    if not hrp or not hum or hum.Health <= 0 then
        S.pvpTarget = nil
        return
    end
    local now = os.clock()
    if S.autoHeal and (hum.Health / math.max(1, hum.MaxHealth)) * 100 <= S.healHp and F.eatBestFood(now) then
        return
    end
    local bestChar, bestD2 = nil, S.pvpRange * S.pvpRange
    local myPos = hrp.Position
    for _, pl in ipairs(G.Players:GetPlayers()) do
        if pl ~= G.LP and pl.Character then
            local tHrp = F.hrp(pl.Character)
            local tHum = F.hum(pl.Character)
            if tHrp and tHum and tHum.Health > 0 then
                local d = tHrp.Position - myPos
                local d2 = d.X * d.X + d.Y * d.Y + d.Z * d.Z
                if d2 <= bestD2 then
                    bestD2 = d2
                    bestChar = pl.Character
                end
            end
        end
    end
    S.pvpTarget = bestChar
    if bestChar and now - S.lastPvp >= S.pvpDelay and now >= S.eatUntil and F.hotbarFree() then
        local wSlot = F.findSlot(function(s)
            return K.weaponTier[s.id]
                    and (K.weaponTier[s.id] * 100 + ((s.meta and s.meta.ench and s.meta.ench.sharpness) or 0) * 10)
                or nil
        end)
        if wSlot then
            if wSlot > 9 then
                F.withInvLock(function()
                    F.move(wSlot, 2)
                    task.wait(0.04)
                    F.sel(2)
                end)
            else
                F.sel(wSlot)
            end
        end
        if F.attr("Blocking", false) == true then
            R.Combat:FireServer("block", false)
        end
        if R.CS.sprintHit then
            pcall(R.CS.sprintHit)
        end
        R.Combat:FireServer("sprint", true)
        R.Mine:FireServer("attack", bestChar)
        if S.pvpBlock then
            R.Combat:FireServer("block", true)
        end
        S.lastPvp = now
    end
    if S.lootStep and not bestChar and now - S.lastPvp >= 0.4 then
        for drop in pairs(S.deathDrops) do
            if drop.Parent then
                local toPos = drop:GetAttribute("To")
                if typeof(toPos) == "Vector3" and (toPos - myPos).Magnitude <= 30 then
                    hrp.CFrame = CFrame.new(toPos + Vector3.new(0, 2, 0))
                    break
                end
            else
                S.deathDrops[drop] = nil
            end
        end
    end
end
function F.mobPos(m)
    local p = m.PrimaryPart or m:FindFirstChild("HumanoidRootPart") or m:FindFirstChildWhichIsA("BasePart")
    return p and p.Position or nil
end
function F.dunInitMC()
    if S.dunBody and S.dunMov then
        return true
    end
    if type(getconnections) ~= "function" or type(debug) ~= "table" or type(debug.getupvalues) ~= "function" then
        return false
    end
    for _, c in ipairs(getconnections(R.Combat.OnClientEvent)) do
        local ok, uvs = pcall(debug.getupvalues, c.Function)
        if ok and type(uvs) == "table" then
            for _, uv in pairs(uvs) do
                if type(uv) == "table" then
                    if rawget(uv, "shown") ~= nil and rawget(uv, "fall") ~= nil then
                        S.dunBody = uv
                    end
                    if rawget(uv, "vx") ~= nil and rawget(uv, "vy") ~= nil then
                        S.dunMov = uv
                    end
                end
            end
        end
        if S.dunBody and S.dunMov then
            return true
        end
    end
    return S.dunBody ~= nil and S.dunMov ~= nil
end
function F.dunHoldFloat(hrp, targetY)
    if F.dunInitMC() and S.dunBody.pos then
        local p, fy = S.dunBody.pos, targetY - 3.53
        local fp = Vector3.new(p.X, fy, p.Z)
        S.dunBody.pos, S.dunBody.prev, S.dunBody.shown, S.dunBody.fall = fp, fp, fp, 0
        S.dunMov.vy = 0
    else
        local v = hrp.AssemblyLinearVelocity
        if v.Y < 0 then
            hrp.AssemblyLinearVelocity = Vector3.new(v.X, 0.5, v.Z)
        end
    end
end
function F.dunEquipWeapon()
    local wSlot = F.findSlot(function(s)
        return K.dunWepTier[s.id] or (K.weaponTier[s.id] and K.weaponTier[s.id] * 2 or nil)
    end)
    if not wSlot then
        return
    end
    if wSlot > 9 then
        if F.hotbarFree() then
            F.withInvLock(function()
                F.move(wSlot, 2)
                task.wait(0.04)
                F.sel(2)
            end)
        end
    else
        F.sel(wSlot)
    end
end
function F.dunUseSup(id)
    local sSlot = F.findSlot(function(s)
        return s.id == id and 1 or nil
    end)
    if not sSlot then
        return false
    end
    if sSlot > 9 then
        if not F.hotbarFree() then
            return false
        end
        F.withInvLock(function()
            local hs = F.freeHotbar()
            F.move(sSlot, hs)
            task.wait(0.04)
            F.sel(hs)
            R.Dungeon:FireServer("Item", "Use:" .. id)
        end)
    else
        F.sel(sSlot)
        R.Dungeon:FireServer("Item", "Use:" .. id)
    end
    S.lastDunSup = os.clock()
    return true
end
function F.dunStep()
    local run = S.dunRun
    if not run or run.phase ~= "running" or F.attr("PPDungeonOut", false) == true then
        return
    end
    local hrp, hum = F.hrp(), F.hum()
    if not hrp or not hum or hum.Health <= 0 then
        return
    end
    local now, myPos = os.clock(), hrp.Position
    if myPos.Y < 296 then
        F.dunHoldFloat(hrp, 314)
        if S.dunBody and S.dunBody.pos then
            hrp.CFrame = CFrame.new(Vector3.new(myPos.X, 314, myPos.Z))
            myPos = hrp.Position
        end
    end
    if not S.dunFarm then
        return
    end
    if hum.MoveDirection.Magnitude > 0.05 then
        S.manualMoveUntil = now + 0.5
    end
    if (hum.Health / math.max(1, hum.MaxHealth)) * 100 <= S.dunHealHp and F.eatBestFood(now) then
        return
    end
    local moveMob, movePos, moveScore, atkMob, atkScore, nearCnt = nil, nil, math.huge, nil, math.huge, 0
    for m in pairs(S.dunMobs) do
        if m.Parent then
            if m:GetAttribute("Dead") ~= true then
                local mp = F.mobPos(m)
                if mp and mp.Y >= 276 then
                    local hp = tonumber(m:GetAttribute("Health")) or 40
                    local prevHp = S.dunHpCache[m]
                    if prevHp and hp < prevHp then
                        S.dunIFrame[m] = now + 0.51
                    end
                    S.dunHpCache[m] = hp
                    local d = mp - myPos
                    local d2 = d.X * d.X + d.Y * d.Y + d.Z * d.Z
                    if d2 <= 324 then
                        nearCnt += 1
                    end
                    local mSc = math.sqrt(d2) + math.ceil(hp / 35) * 18 + ((S.dunIFrame[m] or 0) > now and 10 or 0)
                    if mSc < moveScore then
                        moveScore = mSc
                        moveMob = m
                        movePos = mp
                    end
                    if d2 <= 212 and now >= (S.dunIFrame[m] or 0) and now - (S.dunHitAt[m] or 0) >= 0.07 then
                        local aSc = hp * 10 + d2 * 0.05
                        if aSc < atkScore then
                            atkScore = aSc
                            atkMob = m
                        end
                    end
                end
            end
        else
            S.dunMobs[m] = nil
            S.dunHitAt[m] = nil
            S.dunIFrame[m] = nil
            S.dunHpCache[m] = nil
        end
    end
    if now - S.lastDunSup >= 2.5 then
        if (run.alive or 1) < (run.total or 1) and F.dunUseSup("dsup_revive") then
            return
        end
        if nearCnt >= 3 then
            if F.dunUseSup("dsup_freeze") or F.dunUseSup("dsup_lightning") or F.dunUseSup("dsup_tnt") then
                return
            end
        end
        if moveMob and (hum.Health / math.max(1, hum.MaxHealth)) >= 0.8 and now - S.lastDunSup >= 8 then
            F.dunUseSup("dsup_bossscroll")
        end
    end
    local mobH = moveMob and (moveMob:GetAttribute("Height") or 5.7) or 5.7
    local floatY = math.clamp(
        (movePos and movePos.Y or math.max(303.4, myPos.Y))
            + (S.dunHover and (S.dunHoverY + math.max(0, mobH - 5.7) * 0.45) or 3.2),
        300,
        334
    )
    if S.dunHover then
        F.dunHoldFloat(hrp, floatY)
    end
    if movePos and now >= S.manualMoveUntil then
        local goal = Vector3.new(movePos.X + (S.dunHover and 3.5 or 0), floatY, movePos.Z)
        local delta = goal - myPos
        local dist = delta.Magnitude
        if dist >= 3.2 and now - S.lastMove >= 0.045 then
            local nxt = myPos + delta.Unit * math.min(dist, 20)
            if S.dunBody and S.dunBody.pos then
                local fp = nxt - Vector3.new(0, 3.53, 0)
                S.dunBody.pos, S.dunBody.prev, S.dunBody.shown, S.dunBody.fall = fp, fp, fp, 0
            end
            hrp.CFrame = CFrame.new(nxt)
            S.lastMove = now
        end
    end
    if atkMob and now >= S.eatUntil and now - S.lastDunAct >= S.dunDelay and F.hotbarFree() then
        if F.attr("Blocking", false) == true then
            R.Combat:FireServer("block", false)
        end
        F.dunEquipWeapon()
        R.Mine:FireServer("attack", atkMob)
        S.dunHitAt[atkMob] = now
        S.lastDunAct = now
    end
end
function F.dunShopStep()
    if S.dunRun or not (S.dunUp or S.dunGear or S.dunSup or (S.dunRew and S.dunRewKey ~= "None")) then
        return
    end
    local now = os.clock()
    if not S.dunShop then
        if now - S.lastDunShop >= 2 then
            R.Dungeon:FireServer("Shop")
            S.lastDunShop = now
        end
        return
    end
    if now - S.lastDunShop < 4 then
        return
    end
    S.lastDunShop = now
    local sh, bought = S.dunShop, false
    local cr, gearOwned = tonumber(sh.credits) or F.attr("DungeonCredits", 0), {}
    for _, k in ipairs(sh.gear or {}) do
        gearOwned[k] = true
    end
    if S.dunGear then
        for _, pair in ipairs({ { R.DunShop.WEAPONS, "weapons" }, { R.DunShop.ARMOR, "armor" } }) do
            local list, topOwned, bestBuy = pair[1], nil, nil
            for i = #list, 1, -1 do
                local it = list[i]
                if gearOwned[it.key] then
                    if not topOwned then
                        topOwned = it
                    end
                elseif not bestBuy and cr >= it.price then
                    bestBuy = it
                end
            end
            if bestBuy and (not topOwned or bestBuy.price > topOwned.price) then
                R.Dungeon:FireServer("ShopBuy", bestBuy.key)
                cr -= bestBuy.price
                R.Dungeon:FireServer("GearUse", bestBuy.key)
                bought = true
            elseif topOwned and (not sh.gearUse or sh.gearUse[pair[2]] ~= topOwned.key) then
                R.Dungeon:FireServer("GearUse", topOwned.key)
                bought = true
            end
        end
    end
    if S.dunUp then
        local upsByKey, ups = {}, sh.ups or {}
        for _, it in ipairs(R.DunShop.UPGRADES) do
            upsByKey[it.key] = it
        end
        for _, key in ipairs(K.dunUpOrder) do
            local it = upsByKey[key]
            if it then
                local cur = math.floor(tonumber(ups[key]) or 0)
                if cur < it.max then
                    local cost = R.DunShop.upgradeCost(it, cur)
                    if cr >= cost then
                        R.Dungeon:FireServer("ShopBuy", key)
                        cr -= cost
                        bought = true
                    end
                end
            end
        end
    end
    if S.dunSup then
        local supByKey, owned = {}, sh.supplies or {}
        for _, it in ipairs(R.DunShop.SUPPLIES) do
            supByKey[it.key] = it
        end
        for _, g in ipairs(K.dunSupGoal) do
            local it = supByKey[g[1]]
            if it and (tonumber(owned[g[1]]) or 0) < g[2] and cr >= it.price then
                R.Dungeon:FireServer("ShopBuy", g[1])
                cr -= it.price
                bought = true
            end
        end
    end
    if S.dunRew and S.dunRewKey ~= "None" then
        for _, it in ipairs(R.DunShop.REWARDS) do
            if it.key == S.dunRewKey then
                local dUsed = tonumber((sh.daily or {})[it.key]) or 0
                if (not it.daily or dUsed < it.daily) and cr >= it.price then
                    R.Dungeon:FireServer("ShopBuy", it.key)
                    bought = true
                end
                break
            end
        end
    end
    if bought then
        task.delay(0.35, function()
            if S.alive then
                R.Dungeon:FireServer("Shop")
            end
        end)
    end
end
function F.dunAutoLoop()
    local run, now = S.dunRun, os.clock()
    if run then
        local ph = run.phase
        if S.dunAuto and ph == "lobby" and now - S.lastDunStart >= 1.5 then
            S.lastDunStart = now
            R.Dungeon:FireServer("Item", "Start")
        elseif S.dunPortal and ph == "running" and (run.souls or 0) >= (run.portalCost or 50) then
            R.Dungeon:FireServer("Buy", "portal")
        elseif S.dunAuto and (ph == "over" or F.attr("PPDungeonOut", false) == true) and now - S.lastDunStart >= 2 then
            S.lastDunStart = now
            R.Dungeon:FireServer("Leave")
        end
    elseif S.dunAuto and now - S.lastDunCreate >= 4 and F.attr("InPvP", false) == false then
        S.lastDunCreate = now
        R.Dungeon:FireServer("Create", "starter")
    end
end
function F.tryRankup()
    if not S.rankup then
        return
    end
    local coins = F.ls("Coins")
    local cost = F.attr("RankCost", math.huge)
    local idx = F.attr("RankIndex", 1)
    if idx < 26 and cost > 0 and coins >= cost then
        R.Act:FireServer("Rankup")
        if S.mineSelect then
            task.delay(0.25, function()
                if S.alive and S.mineSelect then
                    R.Act:FireServer("MineSelect", F.attr("RankIndex", idx + 1))
                end
            end)
        end
    end
end
function F.tryPrestige()
    if not S.prestige then
        return
    end
    local p = F.attr("Prestige", 0)
    if F.attr("RankIndex", 1) < 26 or p >= R.Prestige.MAX then
        return
    end
    if F.ls("Blocks") >= R.Prestige.blocksFor(p + 1) and F.ls("Coins") >= R.Prestige.priceFor(p + 1) then
        R.Act:FireServer("Perk", "prestigego", "")
        if S.mineSelect then
            task.delay(0.4, function()
                if S.alive and S.mineSelect then
                    local np = F.attr("Prestige", p + 1)
                    if np >= 1 then
                        R.Act:FireServer("MineSelect", 100 + np)
                    end
                end
            end)
        end
    end
end
function F.tryUpgrades()
    local lvl = F.attr("PickLevel", 1)
    local pPres = F.attr("PickPrestige", 0)
    if S.pickUp and F.attr("Tokens", 0) > 0 then
        for _, k in ipairs(K.pickOrder) do
            if k == "Fortune" or k == "Speed" then
                local attr = k == "Fortune" and "PickFortune" or "PickSpeed"
                if lvl >= F.attr(attr, 1) + 1 then
                    R.Act:FireServer("PickUpgrade", k)
                end
            elseif k == "TokenDetector" then
                local cur = F.attr("PickTokenDetector", 0)
                if cur < 10 and lvl >= 20 + cur * 5 then
                    R.Act:FireServer("PickUpgrade", k)
                end
            else
                local info = R.Perks.LIST[k]
                if info and not info.robux then
                    local cur = F.attr(info.attr, 0)
                    local needPres = info.prestige or 0
                    local needLvl = info.need and info.need(cur + 1) or (info.unlock or 999)
                    if cur < (info.max or 5) and pPres >= needPres and lvl >= needLvl then
                        R.Act:FireServer("PickUpgrade", k)
                    end
                end
            end
        end
    end
    if S.pickPres and pPres < (R.Perks.PRESTIGE_MAX or 2000) and lvl >= (pPres + 1) * 100 then
        R.Act:FireServer("PickPrestige")
    end
    if S.mineUp then
        for _, k in ipairs(K.mineOrder) do
            local info = R.MineOpt.UPGRADES[k]
            if info then
                local cur = F.attr(info.attr, 0)
                if cur < info.max and lvl >= (cur + 1) * 5 then
                    R.Act:FireServer("MineUpgrade", k)
                end
            end
        end
    end
    if S.mineSize then
        local coins = F.ls("Coins")
        for _, k in ipairs({ "Wide", "Deep" }) do
            local info = R.MineOpt.SIZES[k]
            if info then
                local cur = R.MineOpt.sizeLevel(k, F.attr(info.attr, 0))
                local cost = info.cost[cur + 1]
                if cur < info.max and cost and coins >= cost then
                    R.Act:FireServer("MineSize", k)
                    coins -= cost
                end
            end
        end
    end
end
function F.openAllKeys()
    for _, k in ipairs(K.crates) do
        local n = F.attr(k .. "Keys", 0)
        if n > 0 then
            R.Act:FireServer("TreasureOpen", k, math.min(n, 100))
        end
    end
end
function F.spinAllWheel()
    local n = F.attr("WheelSpins", 0)
    if n > 0 then
        if not F.attr("WheelSkip", false) then
            R.Setting:FireServer("WheelSkip", true)
        end
        for _ = 1, math.min(n, 20) do
            R.Act:FireServer("WheelSpin")
        end
    end
end
function F.tryRewards()
    if S.rewards then
        F.spinAllWheel()
        local dailyAt = F.attr("DailyAt", 0)
        if dailyAt == 0 or workspace:GetServerTimeNow() - dailyAt >= R.Rewards.DAILY_WAIT then
            R.Act:FireServer("DailyClaim")
        end
        local claimed = F.attr("PlayClaimed", 0)
        local playSec = F.attr("PlaySec", 0)
            + math.max(0, workspace:GetServerTimeNow() - F.attr("PlayStart", workspace:GetServerTimeNow()))
        for i, rw in ipairs(R.Rewards.PLAYTIME) do
            if bit32.band(claimed, bit32.lshift(1, i - 1)) == 0 and playSec >= rw.sec then
                R.Act:FireServer("TimeClaim", i)
            end
        end
    end
    if S.keys then
        F.openAllKeys()
    end
end
function F.tryKits()
    if not S.kits then
        return
    end
    local ok, list = pcall(function()
        return R.Kits:InvokeServer("list")
    end)
    if ok and type(list) == "table" then
        for _, kit in ipairs(list) do
            if (kit.wait or 0) <= 0 and not kit.need then
                pcall(function()
                    R.Kits:InvokeServer("claim", kit.name)
                end)
            end
        end
    end
end
function F.tryUseItems()
    if not S.useItems or not R.CS.slots or S.pvpTarget then
        return
    end
    local prevSel = R.CS.selected or 1
    for i = 1, 36 do
        local s = R.CS.slots[i]
        if s and type(s.id) == "string" then
            for _, pat in ipairs(K.usable) do
                if s.id:find(pat, 1, true) then
                    F.withInvLock(function()
                        local hs = i <= 9 and i or F.freeHotbar()
                        if i > 9 then
                            F.move(i, hs)
                            task.wait(0.05)
                        end
                        F.sel(hs)
                        task.wait(0.05)
                        R.Act:FireServer("Perk", "useitem")
                        task.wait(0.05)
                        F.sel(prevSel)
                    end)
                    return
                end
            end
        end
    end
end
function F.fmt(n)
    if n >= 1e12 then
        return string.format("%.2fT", n / 1e12)
    elseif n >= 1e9 then
        return string.format("%.2fB", n / 1e9)
    elseif n >= 1e6 then
        return string.format("%.2fM", n / 1e6)
    elseif n >= 1e3 then
        return string.format("%.1fK", n / 1e3)
    end
    return tostring(math.floor(n))
end
local Rayfield = loadstring(game:HttpGet("https://sirius.menu/gen2"))()
W = Rayfield:CreateWindow({
    name = "Prison Prestige",
    subtitle = "Full Auto Play & PvP",
    sidebarLayout = true,
    theme = "cobalt",
    configuration = { autoSave = true, autoLoad = true, fileName = "PrisonPrestige" },
})
T = {
    Dash = W:CreateTab({ name = "Dashboard" }),
    Farm = W:CreateTab({ name = "Auto Farm" }),
    Prog = W:CreateTab({ name = "Progression" }),
    PvP = W:CreateTab({ name = "Wilderness PvP" }),
    Dun = W:CreateTab({ name = "Dungeons" }),
    Inv = W:CreateTab({ name = "Inventory" }),
    Rew = W:CreateTab({ name = "Keys & Rewards" }),
    Misc = W:CreateTab({ name = "Misc & Perf" }),
}
T.Dash:CreateSection({ name = "Master Control" })
U.FullAuto = T.Dash:CreateToggle({
    name = "Full Auto Play",
    flag = "FullAuto",
    value = false,
    callback = function(v)
        for _, el in ipairs(U.autoToggles) do
            el:Set(v)
        end
    end,
})
T.Dash:CreateSection({ name = "Live Stats" })
U.Coins = T.Dash:CreateStat({ name = "Coins", prefix = "$", value = F.ls("Coins") })
U.Blocks = T.Dash:CreateStat({ name = "Blocks Mined", value = F.ls("Blocks") })
U.Rate = T.Dash:CreateStat({ name = "Coins / Min", prefix = "$", value = 0 })
U.Info = T.Dash:CreateText({ name = "Status", text = "Initializing..." })
T.Dash:CreateSection({ name = "Quick Actions" })
U.G1 = T.Dash:CreateGroup()
U.G1:CreateButton({
    name = "Teleport Mine",
    callback = function()
        R.Act:FireServer("MineHome")
    end,
})
U.G1:CreateButton({
    name = "Teleport Spawn",
    callback = function()
        R.Act:FireServer("Spawn")
    end,
})
U.G1:CreateButton({ name = "Sell All", callback = F.sell })
U.G1:CreateButton({
    name = "Reset Mine",
    callback = function()
        R.Act:FireServer("MineReset")
    end,
})
U.G1:CreateButton({
    name = "Rankup",
    callback = function()
        R.Act:FireServer("Rankup")
    end,
})
T.Farm:CreateSection({ name = "Flight Glide & Mining" })
U.Mine = T.Farm:CreateToggle({
    name = "Auto Mine",
    flag = "AutoMine",
    value = false,
    callback = function(v)
        S.mine = v
        if not v then
            S.target = nil
            table.clear(S.nearBatch)
        end
    end,
})
T.Farm:CreateDropdown({
    name = "Mine Target Mode",
    flag = "MineTargetMode",
    options = { "Auto", "Private", "Wilderness" },
    value = "Auto",
    callback = function(v)
        S.mineMode = v
        S.target = nil
        table.clear(S.nearBatch)
        F.recalcMaxY()
    end,
})
T.Farm:CreateToggle({
    name = "Surface Glide Roam",
    flag = "FlyRoam",
    value = true,
    callback = function(v)
        S.flyRoam = v
    end,
})
T.Farm:CreateSlider({
    name = "Glide Speed",
    flag = "FlySpeed",
    range = { 40, 200 },
    increment = 5,
    value = 95,
    suffix = " s/s",
    callback = function(v)
        S.flySpeed = v
    end,
})
T.Farm:CreateSlider({
    name = "Glide Height",
    flag = "FlyHeight",
    range = { 2, 12 },
    increment = 0.5,
    value = 4,
    suffix = " st",
    callback = function(v)
        S.flyHeight = v
    end,
})
T.Farm:CreateToggle({
    name = "Auto Server Pace",
    flag = "AutoPaceV2",
    value = false,
    callback = function(v)
        S.autoPace = v
    end,
})
T.Farm:CreateSlider({
    name = "Mine Delay (0.05 = Max)",
    flag = "MineDelayV2",
    range = { 0.04, 0.30 },
    increment = 0.01,
    value = 0.05,
    suffix = "s",
    callback = function(v)
        S.mineDelay = v
    end,
})
T.Farm:CreateSlider({
    name = "Round-Robin Targets",
    flag = "MultiMineV2",
    range = { 1, 8 },
    increment = 1,
    value = 2,
    suffix = " blks",
    callback = function(v)
        S.multiMine = v
    end,
})
T.Farm:CreateSection({ name = "Selling & Reset" })
U.Sell = T.Farm:CreateToggle({
    name = "Auto Sell (Timer / Free)",
    flag = "AutoSell",
    value = false,
    callback = function(v)
        S.sell = v
    end,
})
T.Farm:CreateSlider({
    name = "Sell Interval",
    flag = "SellDelay",
    range = { 0.5, 15 },
    increment = 0.5,
    value = 2,
    suffix = "s",
    callback = function(v)
        S.sellDelay = v
    end,
})
U.SellFull = T.Farm:CreateToggle({
    name = "Auto Sell When Full (Mine & Wild)",
    flag = "AutoSellFull",
    value = true,
    callback = function(v)
        S.sellFull = v
    end,
})
T.Farm:CreateSlider({
    name = "Full Inventory Slots",
    flag = "SellFullSlots",
    range = { 10, 36 },
    increment = 1,
    value = 28,
    suffix = " slots",
    callback = function(v)
        S.sellFullSlots = v
    end,
})
T.Farm:CreateDropdown({
    name = "Wilderness Sell Method",
    flag = "WildSellMode",
    options = { "Step to Signs + Sell", "Remote Signs (No Move)" },
    value = "Step to Signs + Sell",
    callback = function(v)
        S.wildSellMode = v
    end,
})
T.Farm:CreateButton({
    name = "Sell Wilderness Signs Now",
    callback = function()
        F.sellWildSigns(true)
    end,
})
U.Reset = T.Farm:CreateToggle({
    name = "Auto Mine Reset",
    flag = "AutoReset",
    value = false,
    callback = function(v)
        S.reset = v
    end,
})
T.Farm:CreateSlider({
    name = "Reset Threshold",
    flag = "ResetPct",
    range = { 0, 50 },
    increment = 5,
    value = 10,
    suffix = "%",
    callback = function(v)
        S.resetPct = v
    end,
})
T.Prog:CreateSection({ name = "Ranks & Prestige" })
U.Rankup = T.Prog:CreateToggle({
    name = "Auto Rankup",
    flag = "AutoRankup",
    value = false,
    callback = function(v)
        S.rankup = v
        if v then
            F.tryRankup()
        end
    end,
})
T.Prog:CreateToggle({
    name = "Auto Select Highest Mine",
    flag = "AutoMineSelect",
    value = true,
    callback = function(v)
        S.mineSelect = v
    end,
})
U.Prestige = T.Prog:CreateToggle({
    name = "Auto Prestige",
    flag = "AutoPrestige",
    value = false,
    callback = function(v)
        S.prestige = v
        if v then
            F.tryPrestige()
        end
    end,
})
T.Prog:CreateSection({ name = "Upgrades & Minions" })
U.PickUp = T.Prog:CreateToggle({
    name = "Auto Pickaxe Upgrades",
    flag = "AutoPickUp",
    value = false,
    callback = function(v)
        S.pickUp = v
    end,
})
U.PickPres = T.Prog:CreateToggle({
    name = "Auto Pickaxe Prestige",
    flag = "AutoPickPres",
    value = false,
    callback = function(v)
        S.pickPres = v
    end,
})
U.MineUp = T.Prog:CreateToggle({
    name = "Auto Mine Upgrades",
    flag = "AutoMineUp",
    value = false,
    callback = function(v)
        S.mineUp = v
    end,
})
U.MineSize = T.Prog:CreateToggle({
    name = "Auto Mine Size (Wide/Deep)",
    flag = "AutoMineSize",
    value = false,
    callback = function(v)
        S.mineSize = v
    end,
})
U.Minions = T.Prog:CreateToggle({
    name = "Auto Sell Minion Chests",
    flag = "AutoMinions",
    value = false,
    callback = function(v)
        S.minions = v
    end,
})
T.PvP:CreateSection({ name = "Combat Assist (Manual Movement)" })
T.PvP:CreateToggle({
    name = "Auto Combat (Kill-Aura + Sprint Crit)",
    flag = "AutoPvP",
    value = false,
    callback = function(v)
        S.pvp = v
        if not v then
            S.pvpTarget = nil
        end
    end,
})
T.PvP:CreateSlider({
    name = "Attack Range",
    flag = "PvPRange",
    range = { 5, 10.2 },
    increment = 0.2,
    value = 10,
    suffix = " st",
    callback = function(v)
        S.pvpRange = v
    end,
})
T.PvP:CreateSlider({
    name = "Attack Cooldown",
    flag = "PvPDelay",
    range = { 0.2, 0.8 },
    increment = 0.05,
    value = 0.5,
    suffix = "s",
    callback = function(v)
        S.pvpDelay = v
    end,
})
T.PvP:CreateToggle({
    name = "Auto Sword Block",
    flag = "PvPBlock",
    value = true,
    callback = function(v)
        S.pvpBlock = v
    end,
})
T.PvP:CreateToggle({
    name = "Auto Eat Gapple / Food",
    flag = "AutoHeal",
    value = true,
    callback = function(v)
        S.autoHeal = v
    end,
})
T.PvP:CreateSlider({
    name = "Heal Below HP %",
    flag = "HealHp",
    range = { 20, 95 },
    increment = 5,
    value = 60,
    suffix = "%",
    callback = function(v)
        S.healHp = v
    end,
})
T.PvP:CreateSection({ name = "Wilderness & Loot" })
U.AutoLoot = T.PvP:CreateToggle({
    name = "Auto Sell Loot Drops on Kill",
    flag = "AutoLoot",
    value = false,
    callback = function(v)
        S.autoLoot = v
    end,
})
T.PvP:CreateToggle({
    name = "Step-Collect Nearby Death Drops",
    flag = "LootStep",
    value = false,
    callback = function(v)
        S.lootStep = v
    end,
})
U.GPvP = T.PvP:CreateGroup()
U.GPvP:CreateButton({
    name = "Go to Wilderness",
    callback = function()
        local hrp = F.hrp()
        if hrp then
            hrp.CFrame = CFrame.new(K.wildPos)
        end
    end,
})
U.GPvP:CreateButton({
    name = "Throw Ender Pearl",
    callback = function()
        local pSlot = F.findSlot(function(s)
            return s.id == "ender_pearl" and 1 or nil
        end)
        if pSlot then
            F.withInvLock(function()
                if pSlot > 9 then
                    F.move(pSlot, 5)
                    task.wait(0.04)
                    pSlot = 5
                end
                F.sel(pSlot)
                R.Combat:FireServer("pearl", (R.CS.eyeCFrame or G.Cam.CFrame).LookVector)
            end)
        end
    end,
})
T.Inv:CreateSection({ name = "Sell Everything & Equip" })
U.ShopSell = T.Inv:CreateToggle({
    name = "Auto ShopSell Mob & Boss Drops",
    flag = "AutoShopSell",
    value = false,
    callback = function(v)
        S.shopSell = v
        if v then
            F.sellShopDrops()
        end
    end,
})
T.Inv:CreateToggle({
    name = "Auto AH Sell Extra Gear & Books",
    flag = "AutoAHSell",
    value = false,
    callback = function(v)
        S.ahSell = v
    end,
})
T.Inv:CreateInput({
    name = "AH Sell Price",
    flag = "AHPrice",
    value = "5000",
    placeholder = "e.g. 5000 or 10k",
    callback = function(v)
        if tostring(v):match("^%S+$") then
            S.ahPrice = tostring(v)
        end
    end,
})
U.AutoArmor = T.Inv:CreateToggle({
    name = "Auto Equip Best Armor",
    flag = "AutoArmor",
    value = false,
    callback = function(v)
        S.autoArmor = v
    end,
})
U.AutoSort = T.Inv:CreateToggle({
    name = "Auto Sort Hotbar & Bag",
    flag = "AutoSort",
    value = false,
    callback = function(v)
        S.autoSort = v
    end,
})
T.Inv:CreateSection({ name = "Actions (Optional Fast Drop)" })
U.GInv = T.Inv:CreateGroup()
U.GInv:CreateButton({ name = "Sell Mob Drops Now", callback = F.sellShopDrops })
U.GInv:CreateButton({
    name = "Collect AH Money",
    callback = function()
        R.Act:FireServer("AH", "collect")
    end,
})
U.GInv:CreateButton({
    name = "Sort & Equip Now",
    callback = function()
        F.equipBestArmor()
        F.sortInventory()
    end,
})
U.GInv:CreateButton({
    name = "Drop Extra Armor/Junk Now",
    callback = function()
        F.cleanOrSellGear(true)
    end,
})
T.Rew:CreateSection({ name = "Keys, Wheel, Kits & Pouches" })
U.Keys = T.Rew:CreateToggle({
    name = "Auto Open All Keys (Voting/Xmas/Ancient/Mythical)",
    flag = "AutoKeys",
    value = false,
    callback = function(v)
        S.keys = v
        if v then
            F.openAllKeys()
        end
    end,
})
U.Rewards = T.Rew:CreateToggle({
    name = "Auto Wheel Spins, Daily & Playtime",
    flag = "AutoRewards",
    value = false,
    callback = function(v)
        S.rewards = v
        if v then
            F.tryRewards()
        end
    end,
})
U.Kits = T.Rew:CreateToggle({
    name = "Auto Claim Ready Kits",
    flag = "AutoKits",
    value = false,
    callback = function(v)
        S.kits = v
        if v then
            F.tryKits()
        end
    end,
})
U.UseItems = T.Rew:CreateToggle({
    name = "Auto Use Pouches, XP & Vouchers (1-36)",
    flag = "AutoUseItems",
    value = false,
    callback = function(v)
        S.useItems = v
    end,
})
U.G2 = T.Rew:CreateGroup()
U.G2:CreateButton({ name = "Open All Keys Now", callback = F.openAllKeys })
U.G2:CreateButton({ name = "Spin All Wheel Now", callback = F.spinAllWheel })
U.G2:CreateButton({
    name = "Claim Kits Now",
    callback = function()
        local prev = S.kits
        S.kits = true
        F.tryKits()
        S.kits = prev
    end,
})
T.Dun:CreateSection({ name = "Live Run & Controls" })
U.DunInfo = T.Dun:CreateText({ content = "Idle | Credits: 0 | Best Wave: -" })
T.Dun:CreateToggle({
    name = "Auto Queue, Start & Rejoin (Starter)",
    flag = "DunAuto",
    value = false,
    callback = function(v)
        S.dunAuto = v
    end,
})
T.Dun:CreateToggle({
    name = "Auto Wave Combat & Survival Farm",
    flag = "DunFarm",
    value = false,
    callback = function(v)
        S.dunFarm = v
    end,
})
T.Dun:CreateToggle({
    name = "Hover Above Mobs (Evade Melee)",
    flag = "DunHover",
    value = true,
    callback = function(v)
        S.dunHover = v
    end,
})
T.Dun:CreateSlider({
    name = "Hover Height",
    flag = "DunHoverY5",
    range = { 5, 13 },
    increment = 0.5,
    value = 11,
    suffix = " st",
    callback = function(v)
        S.dunHoverY = v
    end,
})
T.Dun:CreateSlider({
    name = "Attack Cooldown",
    flag = "DunDelay5",
    range = { 0.03, 0.35 },
    increment = 0.01,
    value = 0.05,
    suffix = "s",
    callback = function(v)
        S.dunDelay = v
    end,
})
T.Dun:CreateSlider({
    name = "Heal Below HP %",
    flag = "DunHealHp",
    range = { 30, 95 },
    increment = 5,
    value = 75,
    suffix = "%",
    callback = function(v)
        S.dunHealHp = v
    end,
})
T.Dun:CreateToggle({
    name = "Auto Activate Zone Portal",
    flag = "DunPortal",
    value = true,
    callback = function(v)
        S.dunPortal = v
    end,
})
T.Dun:CreateSection({ name = "Armory, Upgrades & Supplies" })
T.Dun:CreateToggle({
    name = "Auto Buy & Equip Best Weapon/Armor",
    flag = "DunGear",
    value = false,
    callback = function(v)
        S.dunGear = v
    end,
})
T.Dun:CreateToggle({
    name = "Auto Buy Dungeon Upgrades",
    flag = "DunUp",
    value = false,
    callback = function(v)
        S.dunUp = v
    end,
})
T.Dun:CreateToggle({
    name = "Auto Restock Survival Supplies",
    flag = "DunSup",
    value = true,
    callback = function(v)
        S.dunSup = v
    end,
})
T.Dun:CreateToggle({
    name = "Auto Exchange Credits for Reward",
    flag = "DunRew",
    value = false,
    callback = function(v)
        S.dunRew = v
    end,
})
T.Dun:CreateDropdown({
    name = "Credit Reward Target",
    flag = "DunRewKey",
    options = K.dunRewOpts,
    selected = "None",
    callback = function(v)
        S.dunRewKey = tostring(v)
    end,
})
U.GDun = T.Dun:CreateGroup()
U.GDun:CreateButton({
    name = "Create Starter Run",
    callback = function()
        R.Dungeon:FireServer("Create", "starter")
    end,
})
U.GDun:CreateButton({
    name = "Start Countdown Now",
    callback = function()
        R.Dungeon:FireServer("Item", "Start")
    end,
})
U.GDun:CreateButton({
    name = "Buy Zone Portal",
    callback = function()
        R.Dungeon:FireServer("Buy", "portal")
    end,
})
U.GDun:CreateButton({
    name = "Leave Dungeon",
    callback = function()
        R.Dungeon:FireServer("Leave")
    end,
})
U.GDun:CreateButton({
    name = "Refresh Shop & Buy Now",
    callback = function()
        S.lastDunShop = 0
        R.Dungeon:FireServer("Shop")
        task.delay(0.4, function()
            if S.alive then
                S.lastDunShop = 0
                F.dunShopStep()
            end
        end)
    end,
})
T.Misc:CreateSection({ name = "Optimization & AFK" })
T.Misc:CreateToggle({
    name = "Anti-AFK",
    flag = "AntiAFK",
    value = true,
    callback = function(v)
        S.antiAfk = v
    end,
})
U.NoVfx = T.Misc:CreateToggle({
    name = "Disable Ability VFX",
    flag = "NoVfx",
    value = false,
    callback = function(v)
        S.noVfx = v
        if (F.attr("PPNoVfx", false) == true) ~= v then
            R.Act:FireServer("Vfx")
        end
    end,
})
T.Misc:CreateToggle({
    name = "Disable 3D Rendering (AFK)",
    flag = "No3D",
    value = false,
    forgetState = true,
    callback = function(v)
        S.no3d = v
        G.Run:Set3dRenderingEnabled(not v)
    end,
})
T.Misc:CreateButton({
    name = "Unload Script",
    callback = function()
        if E._PP_STOP then
            E._PP_STOP()
        end
    end,
})
U.autoToggles = {
    U.Mine,
    U.Sell,
    U.SellFull,
    U.Reset,
    U.Rankup,
    U.Prestige,
    U.PickUp,
    U.PickPres,
    U.MineUp,
    U.MineSize,
    U.Minions,
    U.Keys,
    U.Rewards,
    U.UseItems,
    U.ShopSell,
    U.AutoArmor,
    U.AutoSort,
}
F.initCaches()
R.Dungeon:FireServer("Shop")
S.startCoins = F.ls("Coins")
F.conn(G.LP.Idled, function()
    if S.antiAfk then
        G.VU:CaptureController()
        G.VU:ClickButton2(Vector2.zero)
    end
end)
F.conn(G.LP:GetAttributeChangedSignal("RankCost"), F.tryRankup)
F.conn(G.LP:GetAttributeChangedSignal("RankIndex"), F.tryRankup)
F.conn(K.deathFolder.ChildRemoved, function(drop)
    if S.autoLoot then
        local hrp = F.hrp()
        local toPos = drop:GetAttribute("To")
        if hrp and typeof(toPos) == "Vector3" and (toPos - hrp.Position).Magnitude <= 25 then
            task.defer(F.sell)
        end
    end
end)
local lsCoins = G.LP:WaitForChild("leaderstats"):WaitForChild("Coins")
local lsBlocks = G.LP.leaderstats:WaitForChild("Blocks")
F.conn(lsCoins.Changed, function(v)
    U.Coins:Set(v)
    F.tryRankup()
    F.tryPrestige()
end)
F.conn(lsBlocks.Changed, function(v)
    U.Blocks:Set(v)
    F.tryPrestige()
end)
F.conn(G.Run.Heartbeat, function()
    if not S.alive then
        return
    end
    if S.dunRun then
        S.pvpTarget = nil
        F.dunStep()
        return
    end
    if S.pvp then
        F.pvpStep()
    else
        S.pvpTarget = nil
    end
    if S.mine then
        F.mineStep()
    end
end)
F.spawn(function()
    while S.alive do
        local now = os.clock()
        if not S.dunRun then
            local isFull = S.sellFull and F.invCount() >= S.sellFullSlots
            if (S.sell and now - S.lastSell >= S.sellDelay) or (isFull and now - S.lastSell >= 0.8) then
                F.sell(isFull)
            end
            if
                S.reset
                and not F.wantWild()
                and F.attr("InSpawn", false) == false
                and now - S.lastReset >= 3
                and S.blockCount <= math.max(5, S.resetPct * 14)
            then
                R.Act:FireServer("MineReset")
                S.lastReset = now
            end
        end
        task.wait(0.08)
    end
end)
F.spawn(function()
    while S.alive do
        local now = os.clock()
        if S.minions and now - S.lastMinion >= 10 and F.ls("Blocks") >= 100000 then
            R.Minion:FireServer("sellall", 1)
            S.lastMinion = now
        end
        if (S.rewards or S.keys) and now - S.lastReward >= 3 then
            F.tryRewards()
            S.lastReward = now
        end
        if (S.pickUp or S.pickPres or S.mineUp or S.mineSize) and now - S.lastUp >= 2 then
            F.tryUpgrades()
            S.lastUp = now
        end
        if S.kits and now - S.lastKit >= 30 then
            F.tryKits()
            S.lastKit = now
        end
        if not S.dunRun and not S.pvpTarget and now - S.lastInv >= 2 then
            if S.useItems then
                F.tryUseItems()
            end
            if S.autoArmor then
                F.equipBestArmor()
            end
            if S.shopSell then
                F.sellShopDrops()
            end
            if S.ahSell and F.attr("InPvP", false) == false then
                F.cleanOrSellGear(false)
                R.Act:FireServer("AH", "collect")
            end
            if S.autoSort then
                F.sortInventory()
            end
            S.lastInv = now
        end
        F.dunAutoLoop()
        F.dunShopStep()
        local run = S.dunRun
        if run then
            U.DunInfo:Set(
                string.format(
                    "Phase: %s | Wave %d (Zone %d) | Mobs:%d Souls:%d/%d | Alive:%d/%d",
                    tostring(run.phase),
                    run.wave or 0,
                    run.zone or 1,
                    run.mobs or 0,
                    run.souls or 0,
                    run.portalCost or 50,
                    run.alive or 1,
                    run.total or 1
                )
            )
        else
            local sh = S.dunShop
            U.DunInfo:Set(
                string.format(
                    "Idle | Credits: %s | Equipped: %s / %s",
                    F.fmt((sh and sh.credits) or F.attr("DungeonCredits", 0)),
                    tostring(sh and sh.gearUse and sh.gearUse.weapons or "iron_sword"),
                    tostring(sh and sh.gearUse and sh.gearUse.armor or "none")
                )
            )
        end
        local mins = math.max(0.05, (now - S.startTime) / 60)
        local gain = math.max(0, F.ls("Coins") - S.startCoins)
        U.Rate:Set(math.floor(gain / mins))
        U.Info:Set(
            string.format(
                "Rank %s (P%d) | Pick Lvl %d | Tokens %s | Bag %d/36 | Pvt:%d Wild:%d",
                tostring(F.attr("Rank", "A")),
                F.attr("Prestige", 0),
                F.attr("PickLevel", 1),
                F.fmt(F.attr("Tokens", 0)),
                F.invCount(),
                S.blockCount,
                S.wildCount
            )
        )
        task.wait(1)
    end
end)
E._PP = { S = S, F = F, W = W }
function E._PP_STOP()
    S.alive = false
    G.Run:Set3dRenderingEnabled(true)
    for _, c in ipairs(S.conns) do
        pcall(function()
            c:Disconnect()
        end)
    end
    for _, t in ipairs(S.threads) do
        pcall(task.cancel, t)
    end
    table.clear(S.conns)
    table.clear(S.threads)
    table.clear(S.blocks)
    table.clear(S.nearBatch)
    table.clear(S.deathDrops)
    table.clear(S.groundDrops)
    table.clear(S.dunMobs)
    table.clear(S.dunHitAt)
    table.clear(S.dunIFrame)
    table.clear(S.dunHpCache)
    S.dunRun = nil
    S.dunShop = nil
    S.dunBody = nil
    S.dunMov = nil
    pcall(function()
        W:Destroy()
    end)
    E._PP = nil
    E._PP_STOP = nil
end
