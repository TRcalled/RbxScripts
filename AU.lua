local S = {
    Path = game:GetService("PathfindingService"),
    Players = game:GetService("Players"),
    RS = game:GetService("ReplicatedStorage"),
    Run = game:GetService("RunService"),
    Tween = game:GetService("TweenService"),
    WS = game:GetService("Workspace"),
    Debris = game:GetService("Debris"),
    VIM = game:GetService("VirtualInputManager"),
    VU = game:GetService("VirtualUser"),
    Gui = game:GetService("GuiService"),
    Http = game:GetService("HttpService"),
}

local lp = S.Players.LocalPlayer
local REM = {
    Ev = S.RS:WaitForChild("RemoteEvent") :: RemoteEvent,
    Ev4 = S.RS:FindFirstChild("RemoteEvent4") :: RemoteEvent?,
    EvF = S.RS:WaitForChild("RemoteEventF") :: RemoteEvent,
    Fn = S.RS:WaitForChild("RemoteFunction") :: RemoteFunction,
}

local RENDER_BIND = "ZU_AutoWalkSteer"

local PERK_PRIORITY = {
    { name = "Bloxy Cola", price = 3000 },
    { name = "Juggerblox", price = 3500 },
    { name = "Quick Revive", price = 4000 },
    { name = "Witches Brew", price = 2500 },
    { name = "Bloxilicious Gum", price = 2500 },
    { name = "Goala Cola", price = 2000 },
}

local ROCKET_WEAPONS: { [string]: boolean } = {
    ["RPG-7"] = true,
    ["SMAW"] = true,
    ["PzF 3"] = true,
    ["Panzerschreck"] = true,
    ["M1A1 Bazooka"] = true,
    ["PAW-20"] = true,
    ["MGL"] = true,
    ["M79 Thumper"] = true,
}

local LAUNCHER_STATS: { [string]: { speed: number, gravity: number, radius: number } } = {
    ["PAW-20"] = { speed = 500, gravity = 196.2, radius = 15 },
    ["MGL"] = { speed = 460, gravity = 196.2, radius = 16 },
    ["M79 Thumper"] = { speed = 460, gravity = 196.2, radius = 16 },
    ["RPG-7"] = { speed = 520, gravity = 196.2, radius = 20 },
    ["SMAW"] = { speed = 540, gravity = 196.2, radius = 20 },
    ["PzF 3"] = { speed = 540, gravity = 196.2, radius = 20 },
    ["Panzerschreck"] = { speed = 500, gravity = 196.2, radius = 20 },
    ["M1A1 Bazooka"] = { speed = 500, gravity = 196.2, radius = 20 },
}

local SUPPORT_WEAPONS: { [string]: boolean } = {
    ["Medical Box"] = true,
    ["Ammo Box"] = true,
}

local TUBE_SHOTGUNS: { [string]: boolean } = {
    ["870 MCS"] = true,
    ["SPAS-12"] = true,
    ["M1014"] = true,
    ["Shorty"] = true,
    ["Striker"] = true,
    ["KS-23M"] = true,
    ["KS-23K"] = true,
    ["M500"] = true,
    ["M1897 Trench Gun"] = true,
    ["Double Barrel Shotgun"] = true,
    ["TP-82"] = true,
}

local QUEST_TIERS: { [string]: { string } } = {
    ["Shotgun"] = {
        "TS12",
        "GEN-12",
        "AA-12",
        "KS-23K",
        "USAS-12",
        "KS-23M",
        "TAC-14",
        "SAIGA-12K",
        "Striker",
        "M1014",
        "Shorty",
        "SPAS-12",
        "M500",
        "Double Barrel Shotgun",
        "870 MCS",
    },
    ["LMG"] = {
        "XM250",
        "M249",
        "RPK",
        "M240",
        "M60",
        "MG4",
        "PKP",
        "LSAT",
        "M60E4",
        "RPD",
    },
    ["Assault Rifle"] = {
        "AK-15",
        "HK 416",
        "CZ 805",
        "AK-12",
        "VHS-2",
        "MCX",
        "XM8",
        "AKM",
        "AK-74M",
        "AK-200",
        "AK-103",
        "G36",
        "AS VAL",
        "AR160",
        "FAMAS",
        "AEK-971",
        "AUG A3",
        "StG 44",
        "M16A1",
        "Galil",
        "F2000",
        "QBZ-95-1",
        "M16A3",
    },
    ["Sniper Rifle"] = {
        "M95",
        "GM6 Lynx",
        "M82",
        "HECATE II",
        "AS50",
        "BOAR .50",
        "M98B",
        "M200",
        "Scout",
        "M40A5",
        "L96",
        "Kar98k",
        "Mosin Nagant",
        "R700",
        "SV98",
    },
    ["PDW"] = {
        "Vector 9mm",
        "MPX",
        "PP-19 Bizon",
        "Vector .45",
        "MP5",
        "UMP-45",
        "P90",
        "PPSh-41",
        "SR-2",
        "MP7",
        "Thompson",
        "MP 40",
        "KP-31",
        "Sten",
        "PDW-R",
    },
    ["Carbine"] = {
        "Pulse Rifle",
        "CZ Scorpion",
        "Honey Badger",
        "Groza-1",
        "QBZ-192",
        "M4A1",
        "SG-553",
        "ACW-R",
        "AKS-74U",
        "MDRX Micron",
        "G36C",
        "Mini-14",
        "AKU-205",
        "QBB-95B",
        "Commando",
        "M4",
    },
    ["Pistol"] = {
        "Uzi",
        "M17",
        "MAC-10",
        "CZ 75",
        "Five Seven",
        "93R",
        "G40",
        "USP",
        "G17",
        "G18",
        "M1911",
        "TEC-9",
        "APS",
        "Micro Uzi",
        "MP5K",
        "P30L",
        "M9",
    },
    ["Hand Cannon"] = {
        "Rsh-12",
        "DEAGLE XIX",
        ".500 Magnum",
        "Plascannon",
        "Anaconda",
        "DEAGLE",
        "Model 1860",
    },
    ["Explosive"] = {
        "PAW-20",
        "MGL",
        "M79 Thumper",
        "PzF 3",
        "SMAW",
        "RPG-7",
        "Panzerschreck",
        "M1A1 Bazooka",
    },
}

local ATT_PRIO = {
    Optic = { "COYOTE", "HD-33", "REFLEX", "HOLO", "COBRA" },
    SniperOptic = { "CL", "PKS-07", "RS", "BLS", "COYOTE" },
    Barrel = { "XL Muzzle Break", "Muzzle Brake", "Compensator", "Long Suppressor", "Suppressor" },
    Grip = { "Advanced", "Vertical", "Stubby", "Ergonomic", "Slanted", "Potato", "Angled" },
    Side = { "Laser Pointer Blue", "Laser Pointer Green", "Laser Pointer Red" },
    Ammunition = { "AP RIP", "Armor Piercing", "RIP", "FMJ", "Hollow Point" },
    Capacity = {
        "XXL Speed Loader",
        "XXL Magazine",
        "XL Speed Loader",
        "Extra Large",
        "Ext. Speed Loader",
        "Speed Loader",
        "Extended",
    },
    TubeCapacity = { "XXL Speed Loader", "Ext. Speed Loader", "XL Speed Loader", "Speed Loader", "Extended" },
}

local HAZARD_RADIUS: { [string]: number } = {
    ["Boomer"] = 20,
    ["Fire Zombie"] = 14,
    ["Ice Zombie"] = 14,
    ["Tank"] = 18,
    ["Winged Miniboss"] = 19,
    ["Juggernaut Miniboss"] = 19,
    ["Champion Miniboss"] = 19,
    ["Parasite"] = 14,
    ["Demon"] = 15,
}

local SPECIAL_BONUS: { [string]: number } = {
    ["Boomer"] = 30,
    ["Parasite"] = 20,
    ["Demon"] = 18,
    ["Fire Zombie"] = 15,
    ["Ice Zombie"] = 15,
    ["Tank"] = 14,
    ["Winged Miniboss"] = 17,
    ["Juggernaut Miniboss"] = 17,
    ["Champion Miniboss"] = 17,
}

local DIRS_24: { Vector3 } = {}
for i = 0, 23 do
    local rad = math.rad(i * 15)
    DIRS_24[i + 1] = Vector3.new(math.cos(rad), 0, math.sin(rad))
end

local function makeWeak(): any
    return setmetatable({}, { __mode = "k" })
end

pcall(function()
    S.Run:UnbindFromRenderStep(RENDER_BIND)
end)

local env: any = (getgenv and getgenv()) or _G
local prevState = rawget(env, "ZUState")
if type(prevState) == "table" then
    local prevDestroy = rawget(prevState, "destroy")
    if type(prevDestroy) == "function" then
        pcall(prevDestroy)
    else
        rawset(prevState, "destroyed", true)
    end
end

local st: { [string]: any } = {
    autoFarm = true,
    visualAim = true,
    stickyTarget = true,
    autoRpg = true,
    autoSupport = true,
    autoGrenade = true,
    smartFocus = true,
    instantReload = true,
    autoWalk = true,
    proOrbit = true,
    stayInsideFences = true,
    maxSpeed = true,
    autoRepair = true,
    autoTurrets = true,
    autoSelfRevive = true,
    autoReviveTeam = true,
    walkToRevive = true,
    autoJoin = true,
    autoPowerups = true,
    autoAmmo = true,
    autoPerks = true,
    autoUpgrade = true,
    autoBuyGuns = false,
    autoQuestMode = true,
    questPriority = "Daily First",
    autoEquipBestAtt = true,
    bulletLines = true,
    esp = false,
    teamEsp = true,
    antiAfk = true,
    webhookEnabled = false,
    webhookUrl = "",
    webhookInterval = 120,
    destroyed = false,
    gen = 0,
    walkGen = 0,
    puGen = 0,
    rlGen = 0,
    revGen = 0,
    perkGen = 0,
    joinGen = 0,
    bpGen = 0,
    whGen = 0,
    extraDelay = 0.0,
    combatRange = 20,
    powerupsCollected = 0,
    ammoRefills = 0,
    perksBought = 0,
    revivesDone = 0,
    barriersRepaired = 0,
    turretsActivated = 0,
    gunsBought = 0,
    gunsUpgraded = 0,
    walkStatus = "Initializing",
    activeQuestLabel = "None",
    activeQuestPct = 0,
    activeQuestText = "Scanning...",
    pendingLootPos = nil,
    downedTeammatePos = nil,
    aimPos = nil,
    aimUpdatedAt = 0,
    instaKillUntil = 0,
    doubleDmgUntil = 0,
    lastRpgAt = 0,
    lastSupportAt = 0,
    lastGrenadeAt = 0,
    swappingSlot = false,
    lastInstantReload = 0,
    lastArmoryAt = 0,
    lastUpgradeAt = 0,
    lastRepairAt = 0,
    lastTurretAt = 0,
    lastBuyAt = 0,
    preferredCombatSlot = 1,
    questMeleeMode = false,
    questExplosiveMode = false,
    questSoulSphereMode = false,
    defaultLoadout = {
        Primary = "",
        Secondary = "",
        Tertiary = "",
        Melee = "",
        Grenade = "",
        Perk = "",
    },
    sessionStart = os.clock(),
    startKills = nil,
    startMoney = nil,
    startExp = nil,
    afkConn = nil,
    destroy = nil,
}
rawset(env, "ZUState", st)

do
    local hrp = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
    if hrp and hrp:IsA("BasePart") and hrp.Anchored then
        hrp.AssemblyLinearVelocity = Vector3.zero
        hrp.Anchored = false
    end
end

local rfLoader = loadstring(game:HttpGet("https://sirius.menu/gen2"))
local Rayfield: any = if rfLoader then rfLoader() else nil
if not Rayfield then
    return
end

local H: { [string]: any } = {}
H.cachedU0 = nil
H.lastU0Scan = 0
H.lastCharSeen = nil
H.hookedU0 = nil
H.origFnt = nil
H.aimLookDir = nil
H.cachedArenaCenter = nil
H.cachedArenaRadius = 65
H.cachedBoundaryParts = {}
H.cachedFloorPoints = {}
H.lastArenaScan = 0
H.lastBuffScan = 0
H.cachedInsta = false
H.cachedDouble = false
H.stuckSince = 0
H.zombieTrack = makeWeak()
H.prevTracerPos = makeWeak()
H.navParams = RaycastParams.new()
H.navParams.FilterType = Enum.RaycastFilterType.Exclude
H.losParams = RaycastParams.new()
H.losParams.FilterType = Enum.RaycastFilterType.Exclude

function H.restoreAimHook()
    if H.hookedU0 and H.origFnt then
        pcall(function()
            H.hookedU0.f_nt = H.origFnt
        end)
    end
    H.hookedU0 = nil
    H.origFnt = nil
    H.aimLookDir = nil
end

function H.ensureAimHook(u0: any)
    if not u0 or type(u0.f_nt) ~= "function" then
        return
    end
    if H.hookedU0 == u0 and H.origFnt then
        return
    end
    H.restoreAimHook()
    local orig = u0.f_nt
    H.hookedU0 = u0
    H.origFnt = orig
    u0.f_nt = function(a1: any)
        local targetPos: Vector3? = st.aimPos
        local hrp = u0.hrp or (lp.Character and lp.Character:FindFirstChild("HumanoidRootPart"))
        local head = u0.head or (lp.Character and lp.Character:FindFirstChild("Head"))
        local active = st.visualAim
            and st.autoFarm
            and not st.destroyed
            and targetPos ~= nil
            and (os.clock() - st.aimUpdatedAt < 0.45)
            and u0.deployed == true
            and u0.downed ~= true
            and hrp
            and hrp:IsA("BasePart")
            and u0.humanoid
            and u0.humanoid.Sit == false
        if not active or not targetPos then
            H.aimLookDir = nil
            orig(a1)
            return
        end

        local srcPos = if head and head:IsA("BasePart") then head.Position else (hrp.Position + Vector3.new(0, 1.5, 0))
        local rawDelta = targetPos - srcPos
        if rawDelta.Magnitude < 0.05 then
            orig(a1)
            return
        end
        local wantDir = rawDelta.Unit
        local curDir: Vector3? = H.aimLookDir
        if not curDir or curDir.Magnitude < 0.1 then
            curDir = wantDir
        else
            local lerped = curDir:Lerp(wantDir, 0.38)
            curDir = if lerped.Magnitude > 0.05 then lerped.Unit else wantDir
        end
        H.aimLookDir = curDir
        local dir = curDir :: Vector3

        if a1 == true then
            u0.humanoid.AutoRotate = false
            hrp.CFrame = CFrame.new(hrp.Position) * CFrame.Angles(0, math.atan2(dir.X, dir.Z) + math.pi, 0)
            return
        end

        local v2 = 0
        if (u0.proned == true or u0.proning == true) and u0.torso and u0.f_angd then
            v2 = u0.f_angd(hrp.CFrame.lookVector, u0.torso.CFrame.lookVector)
            if v2 ~= v2 then
                v2 = 0
            end
        end
        if u0.Motor6Ds then
            u0.Motor6Ds.Neck = nil
        end
        if u0.neck then
            local pitch = math.asin(math.clamp(dir.Y, -0.92, 0.92))
            if u0.humanoid.RigType == Enum.HumanoidRigType.R15 then
                u0.neck.Transform = CFrame.Angles(pitch + v2, 0, 0)
            else
                u0.neck.Transform = CFrame.Angles(-pitch + v2, 0, 0)
            end
        end
        return
    end
end

function H.getU0(forceScan: boolean?): any
    local now = os.clock()
    local char = lp.Character
    if char and H.lastCharSeen ~= char then
        H.lastCharSeen = char
        H.cachedArenaCenter = nil
        H.lastArenaScan = 0
        forceScan = true
    end
    if not forceScan and H.cachedU0 and H.cachedU0.f ~= nil and (now - H.lastU0Scan < 2.0) then
        H.ensureAimHook(H.cachedU0)
        return H.cachedU0
    end
    if filtergc then
        H.lastU0Scan = now
        local ok, res = pcall(function()
            return filtergc("table", { Keys = { "f_vpc", "f_pw" } }, true)
        end)
        if ok and type(res) == "table" then
            H.cachedU0 = res
            H.ensureAimHook(res)
            return res
        end
    end
    return H.cachedU0
end

function H.clearStuckFlags(u0: any)
    if not u0 or st.swappingSlot then
        return
    end
    local now = os.clock()
    if u0.ce_in_action == true or u0.changinggun == true or u0.throwing == true or u0.free == false then
        if H.stuckSince == 0 then
            H.stuckSince = now
        elseif now - H.stuckSince >= 2.2 then
            u0.ce_in_action = false
            u0.changinggun = false
            u0.throwing = false
            u0.reloading = false
            u0.bolting = false
            u0.free = true
            H.stuckSince = 0
        end
    else
        H.stuckSince = 0
    end
end

function H.getStats(): Folder?
    local statsFolder = S.RS:FindFirstChild("Stats")
    if not statsFolder then
        return nil
    end
    local res = statsFolder:FindFirstChild(lp.Name)
    return if res and res:IsA("Folder") then res else nil
end

function H.flatUnit(v: Vector3): Vector3
    local f = Vector3.new(v.X, 0, v.Z)
    local m = f.Magnitude
    if m < 1e-4 then
        return Vector3.zero
    end
    return f / m
end

function H.flatDist(a: Vector3, b: Vector3): number
    local dx = a.X - b.X
    local dz = a.Z - b.Z
    return math.sqrt(dx * dx + dz * dz)
end

function H.rotateY(dir: Vector3, deg: number): Vector3
    local rad = math.rad(deg)
    local c, s = math.cos(rad), math.sin(rad)
    return Vector3.new(dir.X * c - dir.Z * s, 0, dir.X * s + dir.Z * c)
end

function H.getMapRoot(): Instance?
    local map = S.WS:FindFirstChild("Map")
    if map then
        return map
    end
    local ig = S.WS:FindFirstChild("Ignore")
    return ig and ig:FindFirstChild("Map")
end

function H.scanArenaGeometry(fallbackPos: Vector3): (Vector3, number)
    local now = os.clock()
    if H.cachedArenaCenter and (now - H.lastArenaScan < 6.0) then
        return H.cachedArenaCenter, H.cachedArenaRadius
    end
    H.lastArenaScan = now

    local bounds: { BasePart } = {}
    local floorWeighted = Vector3.zero
    local totalArea = 0
    local floorPoints: { Vector3 } = {}
    local roots: { Instance } = {}

    local wMap = S.WS:FindFirstChild("Map")
    if wMap then
        table.insert(roots, wMap)
    end
    local ig = S.WS:FindFirstChild("Ignore")
    local igMap = ig and ig:FindFirstChild("Map")
    if igMap then
        table.insert(roots, igMap)
    end

    for _, root in ipairs(roots) do
        for _, inst in ipairs(root:GetDescendants()) do
            if inst:IsA("BasePart") then
                local lowName = string.lower(inst.Name)
                local parentName = inst.Parent and string.lower(inst.Parent.Name) or ""
                if
                    string.find(lowName, "boundar")
                    or string.find(lowName, "fenc")
                    or string.find(parentName, "boundar")
                    or string.find(parentName, "fenc")
                then
                    table.insert(bounds, inst)
                elseif
                    inst.CanCollide
                    and inst.Transparency < 0.95
                    and inst.Size.X >= 10
                    and inst.Size.Z >= 10
                    and inst.Size.Y <= 16
                    and math.abs(inst.Position.Y - fallbackPos.Y) < 34
                then
                    local area = inst.Size.X * inst.Size.Z
                    floorWeighted += inst.Position * area
                    totalArea += area
                    local topY = inst.Position.Y + inst.Size.Y * 0.5 + 3
                    table.insert(floorPoints, Vector3.new(inst.Position.X, topY, inst.Position.Z))
                    if inst.Size.X >= 28 or inst.Size.Z >= 28 then
                        local ox = inst.Size.X * 0.28
                        local oz = inst.Size.Z * 0.28
                        table.insert(floorPoints, Vector3.new(inst.Position.X + ox, topY, inst.Position.Z + oz))
                        table.insert(floorPoints, Vector3.new(inst.Position.X - ox, topY, inst.Position.Z - oz))
                    end
                end
            end
        end
    end

    H.cachedBoundaryParts = bounds
    H.cachedFloorPoints = floorPoints

    if totalArea > 0 then
        local center = floorWeighted / totalArea
        local maxR = 45
        for _, pt in ipairs(floorPoints) do
            local d = H.flatDist(pt, center)
            if d > maxR then
                maxR = d
            end
        end
        local resCenter = Vector3.new(center.X, fallbackPos.Y, center.Z)
        H.cachedArenaCenter = resCenter
        H.cachedArenaRadius = math.clamp(maxR, 45, 160)
        return resCenter, H.cachedArenaRadius
    end

    H.cachedArenaCenter = fallbackPos
    H.cachedArenaRadius = 65
    return fallbackPos, 65
end

function H.getActiveBuffs(u0: any): (boolean, boolean)
    local now = os.clock()
    local insta = now < st.instaKillUntil
    local dbl = now < st.doubleDmgUntil
    if now - H.lastBuffScan < 0.25 then
        return insta or H.cachedInsta, dbl or H.cachedDouble
    end
    H.lastBuffScan = now
    local foundInsta = false
    local foundDouble = false

    if u0 and u0.gui then
        local dep = u0.gui:FindFirstChild("Deployed")
        if dep then
            for _, d in ipairs(dep:GetDescendants()) do
                if d:IsA("TextLabel") and d.Visible then
                    local n = string.lower(d.Name)
                    local txt = string.lower(d.Text)
                    if string.find(n, "insta") or string.find(txt, "insta") then
                        foundInsta = true
                    elseif
                        string.find(n, "2x")
                        or string.find(n, "double")
                        or string.find(txt, "2x")
                        or string.find(txt, "double damage")
                    then
                        foundDouble = true
                    end
                end
            end
        end
    end

    for _, container in ipairs({ S.RS, S.WS }) do
        for k, v in pairs(container:GetAttributes()) do
            local lk = string.lower(k)
            if string.find(lk, "insta") and (v == true or (type(v) == "number" and v > 0)) then
                foundInsta = true
            elseif
                (string.find(lk, "2x") or string.find(lk, "double"))
                and (v == true or (type(v) == "number" and v > 0))
            then
                foundDouble = true
            end
        end
    end

    H.cachedInsta = foundInsta
    H.cachedDouble = foundDouble
    return insta or foundInsta, dbl or foundDouble
end

function H.getBossModel(): (Model?, boolean)
    local mm = S.RS:FindFirstChild("Matchmaking")
    local bossVal = mm and mm:FindFirstChild("Boss")
    local healthVal = mm and mm:FindFirstChild("Health")
    local bossNameVal = mm and mm:FindFirstChild("BossName")
    local bossOn = bossVal and bossVal:IsA("BoolValue") and bossVal.Value
    local bossHp = (healthVal and healthVal:IsA("NumberValue") and healthVal.Value) or 0
    local bossName = (bossNameVal and bossNameVal:IsA("StringValue") and bossNameVal.Value) or ""

    local mapRoot = H.getMapRoot()
    local bf = mapRoot and mapRoot:FindFirstChild("BossFolder")
    local boss = bf and bf:FindFirstChild("Boss")
    if boss and boss:IsA("Model") then
        local hum = boss:FindFirstChildOfClass("Humanoid")
        local hitPart = boss:FindFirstChild("Head")
            or boss:FindFirstChild("UpperTorso")
            or boss:FindFirstChild("HumanoidRootPart")
        if hitPart and hum and hum.Health > 0 and (bossOn == true or bossHp > 0) then
            return boss, true
        end
    end

    local zf = S.WS:FindFirstChild("Zombies")
    if zf then
        for _, z in ipairs(zf:GetChildren()) do
            if z:IsA("Model") then
                local hum = z:FindFirstChildOfClass("Humanoid")
                if hum and hum.Health > 0 then
                    local zn = z:FindFirstChild("ZombieName")
                    local zType = (zn and zn:IsA("StringValue") and zn.Value) or ""
                    if (bossName ~= "" and (z.Name == bossName or zType == bossName)) or hum.MaxHealth >= 1500 then
                        return z, true
                    end
                end
            end
        end
    end

    return nil, false
end

function H.getNavExclude(char: Model?): { Instance }
    local exc: { Instance } = {}
    if char then
        table.insert(exc, char)
    end
    for _, plr in ipairs(S.Players:GetPlayers()) do
        if plr.Character and plr.Character ~= char then
            table.insert(exc, plr.Character)
        end
    end
    local zf = S.WS:FindFirstChild("Zombies")
    if zf then
        table.insert(exc, zf)
    end
    local ig = S.WS:FindFirstChild("Ignore")
    if ig then
        for _, n in ipairs({ "PowerUps", "Rewards", "Tracers", "Debris", "Local", "Characters", "Zombies" }) do
            local sub = ig:FindFirstChild(n)
            if sub then
                table.insert(exc, sub)
            end
        end
    end
    local mapRoot = H.getMapRoot()
    local bf = mapRoot and mapRoot:FindFirstChild("BossFolder")
    if bf then
        table.insert(exc, bf)
    end
    return exc
end

function H.navRaycast(origin: Vector3, dir: Vector3, baseExclude: { Instance }): RaycastResult?
    if dir.Magnitude < 0.01 then
        return nil
    end
    local exc = table.clone(baseExclude)
    local ig = S.WS:FindFirstChild("Ignore")
    local igMap = ig and ig:FindFirstChild("Map")
    for _ = 1, 5 do
        H.navParams.FilterDescendantsInstances = exc
        local res = S.WS:Raycast(origin, dir, H.navParams)
        if not res then
            return nil
        end
        local inst = res.Instance
        local isBound = (igMap and inst:IsDescendantOf(igMap)) or table.find(H.cachedBoundaryParts, inst) ~= nil
        if inst.CanCollide and (inst.Transparency < 0.95 or isBound) then
            return res
        end
        table.insert(exc, inst)
    end
    return nil
end

function H.isShootThroughPart(inst: BasePart, bounds: Instance?, igMap: Instance?): boolean
    if not inst.CanCollide or inst.Transparency >= 0.35 or inst.Material == Enum.Material.Glass then
        return true
    end
    if (bounds and inst:IsDescendantOf(bounds)) or (igMap and inst:IsDescendantOf(igMap)) then
        return true
    end
    local curr: Instance? = inst
    for _ = 1, 3 do
        if not curr or curr == S.WS then
            break
        end
        local n = string.lower(curr.Name)
        if
            string.find(n, "fence")
            or string.find(n, "gate")
            or string.find(n, "grate")
            or string.find(n, "bars")
            or string.find(n, "window")
            or string.find(n, "boundar")
            or string.find(n, "rail")
            or string.find(n, "chain")
        then
            return true
        end
        curr = curr.Parent
    end
    return false
end

function H.hasClearLOS(fromPos: Vector3, toPos: Vector3, char: Model?): boolean
    local dir = toPos - fromPos
    if dir.Magnitude < 0.05 then
        return true
    end
    local exc: { Instance } = {}
    if char then
        table.insert(exc, char)
    end
    for _, plr in ipairs(S.Players:GetPlayers()) do
        if plr.Character and plr.Character ~= char then
            table.insert(exc, plr.Character)
        end
    end
    local zf = S.WS:FindFirstChild("Zombies")
    if zf then
        table.insert(exc, zf)
    end
    local ig = S.WS:FindFirstChild("Ignore")
    if ig then
        table.insert(exc, ig)
    end
    local map = S.WS:FindFirstChild("Map")
    local bounds = map and map:FindFirstChild("Boundaries")
    local igMap = ig and ig:FindFirstChild("Map")
    local bf = map and map:FindFirstChild("BossFolder")
    if bf then
        table.insert(exc, bf)
    end
    for _ = 1, 8 do
        H.losParams.FilterDescendantsInstances = exc
        local res = S.WS:Raycast(fromPos, dir, H.losParams)
        if not res then
            return true
        end
        local inst = res.Instance
        if not H.isShootThroughPart(inst, bounds, igMap) then
            return false
        end
        table.insert(exc, inst)
    end
    return false
end

function H.getZombieDodgeRadius(z: Model, speed: number, aggroMode: boolean): (number, boolean)
    local zn = z:FindFirstChild("ZombieName")
    local zType = (zn and zn:IsA("StringValue") and zn.Value) or ""
    local speedBonus = math.clamp((speed - 14) * 0.2, 0, 4.0)
    if HAZARD_RADIUS[zType] then
        local base = HAZARD_RADIUS[zType]
        if aggroMode and zType ~= "Boomer" then
            base -= 3.0
        end
        return base + speedBonus, true
    end
    local hum = z:FindFirstChildOfClass("Humanoid")
    if hum and hum.MaxHealth >= 400 then
        return (aggroMode and 15.0 or 18.0) + speedBonus, true
    end
    return (aggroMode and 8.5 or 11.0) + speedBonus, false
end

function H.getSmoothedZombieVel(z: Model, part: BasePart, now: number): Vector3
    local rawVel = part.AssemblyLinearVelocity
    local tr = H.zombieTrack[z]
    if not tr then
        H.zombieTrack[z] = { pos = part.Position, vel = rawVel, at = now }
        return rawVel
    end
    local dt = now - tr.at
    if dt >= 0.02 then
        local estVel = (part.Position - tr.pos) / dt
        local chosen = if rawVel.Magnitude > 1.5 then rawVel else estVel
        tr.vel = tr.vel:Lerp(chosen, 0.5)
        tr.pos = part.Position
        tr.at = now
    end
    return tr.vel
end

function H.collectHazards(myPos: Vector3, dt: number): { { pos: Vector3, rad: number } }
    local hazards: { { pos: Vector3, rad: number } } = {}
    local ig = S.WS:FindFirstChild("Ignore")
    if ig then
        local deb = ig:FindFirstChild("Debris")
        if deb then
            for _, item in ipairs(deb:GetChildren()) do
                local p = item:IsA("BasePart") and item or item:FindFirstChildWhichIsA("BasePart", true)
                if p then
                    local maxSz = math.max(p.Size.X, p.Size.Y, p.Size.Z)
                    local isTarget = (item.Name == "Target" or maxSz >= 5)
                    if isTarget and math.abs(p.Position.Y - myPos.Y) < 22 then
                        local r = math.clamp(maxSz * 0.5 + 5.0, 13, 26)
                        if H.flatDist(p.Position, myPos) < r + 15 then
                            table.insert(hazards, { pos = p.Position, rad = r })
                        end
                    elseif p.AssemblyLinearVelocity.Magnitude > 8 and math.abs(p.Position.Y - myPos.Y) < 18 then
                        if H.flatDist(p.Position, myPos) < 26 then
                            table.insert(hazards, { pos = p.Position, rad = 18 })
                        end
                    end
                end
            end
        end
        local tr = ig:FindFirstChild("Tracers")
        if tr then
            for _, item in ipairs(tr:GetChildren()) do
                local p = item:IsA("BasePart") and item or item:FindFirstChildWhichIsA("BasePart", true)
                if
                    p
                    and item.Name ~= "ZU_Tracer"
                    and (
                        item.Name == "Tracer_Rocket"
                        or string.find(item.Name, "Rocket")
                        or string.find(item.Name, "Beam")
                    )
                then
                    local prev = H.prevTracerPos[p]
                    H.prevTracerPos[p] = p.Position
                    local vel = (prev and dt > 0.001) and ((p.Position - prev) / dt) or p.AssemblyLinearVelocity
                    local pred = p.Position + vel * 0.42
                    if math.abs(p.Position.Y - myPos.Y) < 24 and H.flatDist(p.Position, myPos) < 36 then
                        table.insert(hazards, { pos = p.Position, rad = 19 })
                        table.insert(hazards, { pos = pred, rad = 18 })
                    end
                end
            end
        end
    end
    local mapRoot = H.getMapRoot()
    local bf = mapRoot and mapRoot:FindFirstChild("BossFolder")
    if bf then
        for _, folderName in ipairs({ "Debris", "Ground", "Wall", "Aerial" }) do
            local f = bf:FindFirstChild(folderName)
            if f then
                for _, d in ipairs(f:GetDescendants()) do
                    if d:IsA("BasePart") and d.Transparency < 0.85 then
                        local maxSz = math.max(d.Size.X, d.Size.Y, d.Size.Z)
                        if maxSz >= 1.5 and math.abs(d.Position.Y - myPos.Y) < 20 then
                            local r = math.clamp(maxSz * 0.5 + 6.0, 12, 26)
                            if H.flatDist(d.Position, myPos) < r + 14 then
                                table.insert(hazards, { pos = d.Position, rad = r })
                            end
                        end
                    end
                end
            end
        end
    end
    return hazards
end

function H.isPlayerDowned(plr: Player): (boolean, BasePart?, ProximityPrompt?)
    if plr == lp then
        return false, nil, nil
    end
    local pChar = plr.Character
    if not pChar then
        return false, nil, nil
    end
    local pHum = pChar:FindFirstChildOfClass("Humanoid")
    local pHrp = pChar:FindFirstChild("HumanoidRootPart")
    if not pHum or not pHrp or not pHrp:IsA("BasePart") or pHum.Health <= 0 then
        return false, nil, nil
    end
    local revPrompt: ProximityPrompt? = nil
    for _, d in ipairs(pChar:GetDescendants()) do
        if d:IsA("ProximityPrompt") and d.Enabled then
            local txt = string.lower(d.ActionText .. " " .. d.ObjectText .. " " .. d.Name)
            if string.find(txt, "revive") or string.find(txt, "heal") or string.find(txt, "help") then
                revPrompt = d
                break
            end
        end
    end
    if pHum.Health <= 15 or revPrompt ~= nil then
        return true, pHrp, revPrompt
    end
    if pChar:GetAttribute("Downed") == true or plr:GetAttribute("Downed") == true then
        return true, pHrp, revPrompt
    end
    local d1 = pChar:FindFirstChild("Downed")
    if d1 and d1:IsA("BoolValue") and d1.Value == true then
        return true, pHrp, revPrompt
    end
    local d2 = plr:FindFirstChild("Downed")
    if d2 and d2:IsA("BoolValue") and d2.Value == true then
        return true, pHrp, revPrompt
    end
    return false, nil, nil
end

function H.feelersMinDist(myPos: Vector3, dir: Vector3, maxDist: number, exc: { Instance }): (number, RaycastResult?)
    local right = Vector3.new(-dir.Z, 0, dir.X)
    local minD = maxDist
    local closestHit: RaycastResult? = nil
    for _, side in ipairs({ 0, -0.85, 0.85 }) do
        local org = myPos + right * side + Vector3.new(0, 1.1, 0)
        local hit = H.navRaycast(org, dir * maxDist, exc)
        if hit and hit.Distance < minD then
            minD = hit.Distance
            closestHit = hit
        end
    end
    return minD, closestHit
end

function H.pickProKiteDir(
    myPos: Vector3,
    mySpeed: number,
    preferredDir: Vector3,
    threats: { any },
    hazards: { any },
    arenaCenter: Vector3,
    arenaRadius: number,
    orbitSign: number,
    lastDir: Vector3,
    exc: { Instance },
    aggroMode: boolean,
    meleeStyle: boolean
): Vector3
    local bestDir = preferredDir
    local bestScore = -1e9
    local distFromCenter = H.flatDist(arenaCenter, myPos)
    local toCenter = H.flatUnit(arenaCenter - myPos)
    local edgeRatio = math.clamp(distFromCenter / math.max(arenaRadius, 30), 0, 1.5)
    local stepLook = if meleeStyle then math.max(mySpeed, 16) * 0.2 else math.max(mySpeed, 16) * 0.38

    local threatCentroid = Vector3.zero
    local threatWeightSum = 0
    for _, t in ipairs(threats) do
        if t.dist < 30 then
            local w = math.max(0.2, (30 - t.dist) / 30)
            threatCentroid += t.pos * w
            threatWeightSum += w
        end
    end
    local packDir = if threatWeightSum > 0 then H.flatUnit((threatCentroid / threatWeightSum) - myPos) else Vector3.zero
    local orbitTangent = if packDir.Magnitude > 0.05
        then Vector3.new(-packDir.Z * orbitSign, 0, packDir.X * orbitSign)
        else Vector3.zero

    local backCorner = false
    if packDir.Magnitude > 0.05 then
        local backD = H.feelersMinDist(myPos, -packDir, 9.0, exc)
        if backD < 7.5 then
            backCorner = true
        end
    end

    for _, cand in ipairs(DIRS_24) do
        local clearD = H.feelersMinDist(myPos, cand, 15.0, exc)
        local nearFloor = H.navRaycast(myPos + cand * 4.0 + Vector3.new(0, 2.2, 0), Vector3.new(0, -18, 0), exc)

        local score = math.min(clearD, 15.0) * 1.9
        if clearD < 2.5 then
            score -= 190
        elseif clearD < 4.5 then
            score -= (4.5 - clearD) * 18
        elseif clearD < 8.5 then
            local leftProbe = H.navRaycast(myPos + Vector3.new(0, 1.1, 0), H.rotateY(cand, 40) * 9.5, exc)
            local rightProbe = H.navRaycast(myPos + Vector3.new(0, 1.1, 0), H.rotateY(cand, -40) * 9.5, exc)
            if leftProbe and rightProbe then
                score -= 48
            end
        elseif clearD >= 13.5 then
            score += 14
        end

        if not nearFloor then
            score -= 190
        end

        if preferredDir.Magnitude > 0.05 then
            local pWeight = if meleeStyle then 28 elseif backCorner then 14 else (aggroMode and 25 or 21)
            score += cand:Dot(preferredDir) * pWeight
        end

        if st.proOrbit and orbitTangent.Magnitude > 0.05 and #threats > 0 then
            local oWeight = if meleeStyle then 14.0 elseif backCorner then 19.0 else 9.5
            score += cand:Dot(orbitTangent) * oWeight
        end

        local futurePos = myPos + cand * stepLook
        for _, z in ipairs(threats) do
            local toZ = H.flatUnit(z.pos - myPos)
            local dotNow = if toZ.Magnitude > 0.05 then cand:Dot(toZ) else 0
            local predD = H.flatDist(futurePos, z.predPos)
            local curD = z.dist
            local dangerR = if backCorner then math.max(3.5, z.dodgeR - 2.5) else z.dodgeR
            local bossMult = if z.isBoss then 1.4 else 1.0

            if predD < dangerR then
                local pen = (dangerR - predD) / math.max(dangerR, 1)
                local mult = if meleeStyle and not z.isBoss then 0.8 else 1.0
                score -= (pen * pen * 145 + 32) * bossMult * mult
            elseif not meleeStyle and predD < dangerR + 5 then
                score -= ((dangerR + 5 - predD) / 5) * 20 * bossMult
            end

            if curD < dangerR + (meleeStyle and 0.6 or 2.5) and dotNow > 0.35 then
                score -= dotNow * ((dangerR + (meleeStyle and 0.6 or 2.5) - curD) * 6.0) * bossMult
            end
        end

        for _, h in ipairs(hazards) do
            local predH = H.flatDist(futurePos, h.pos)
            local curH = H.flatDist(myPos, h.pos)
            if predH < h.rad then
                score -= ((h.rad - predH) / h.rad) * 240 + 70
            elseif curH < h.rad + 7 then
                local toH = H.flatUnit(h.pos - myPos)
                score -= cand:Dot(toH) * (h.rad + 7 - curH) * 5.0
            end
        end

        if st.stayInsideFences and toCenter.Magnitude > 0.05 and edgeRatio > 0.85 then
            score += cand:Dot(toCenter) * ((edgeRatio - 0.85) * 24)
        end

        if lastDir.Magnitude > 0.05 then
            score += cand:Dot(lastDir) * 5.0
        end

        if score > bestScore then
            bestScore = score
            bestDir = cand
        end
    end

    return bestDir
end

local UI: { [string]: any } = {
    window = nil,
    progBar = nil,
    roundText = nil,
    statsText = nil,
    questText = nil,
    dropdowns = {},
    lastProgKey = "",
    lastRoundKey = "",
    lastStatsKey = "",
    lastQuestKey = "",
}

function UI.setProgressBar(nameTxt: string, pct: number, text: string)
    if st.destroyed or not UI.progBar then
        return
    end
    local c = math.clamp(math.floor(pct + 0.5), 0, 100)
    local key = nameTxt .. "|" .. tostring(c) .. "|" .. text
    if key == UI.lastProgKey then
        return
    end
    UI.lastProgKey = key
    pcall(function()
        UI.progBar:Set(c)
        UI.progBar:SetText(text)
    end)
end

function UI.updateRoundText(titleTxt: string, bodyTxt: string)
    if st.destroyed or not UI.roundText then
        return
    end
    local key = titleTxt .. "|" .. bodyTxt
    if key == UI.lastRoundKey then
        return
    end
    UI.lastRoundKey = key
    pcall(function()
        UI.roundText:SetTitle(titleTxt)
        UI.roundText:Set(bodyTxt)
    end)
end

function UI.updateStats(titleTxt: string, bodyTxt: string)
    if st.destroyed or not UI.statsText then
        return
    end
    local key = titleTxt .. "|" .. bodyTxt
    if key == UI.lastStatsKey then
        return
    end
    UI.lastStatsKey = key
    pcall(function()
        UI.statsText:SetTitle(titleTxt)
        UI.statsText:Set(bodyTxt)
    end)
end

function UI.updateQuestText(titleTxt: string, bodyTxt: string)
    if st.destroyed or not UI.questText then
        return
    end
    local key = titleTxt .. "|" .. bodyTxt
    if key == UI.lastQuestKey then
        return
    end
    UI.lastQuestKey = key
    pcall(function()
        UI.questText:SetTitle(titleTxt)
        UI.questText:Set(bodyTxt)
    end)
end

local VIS = {}

function VIS.spawnBulletLine(startPos: Vector3, endPos: Vector3, col: Color3?)
    if not st.bulletLines or st.destroyed then
        return
    end
    local delta = endPos - startPos
    local dist = delta.Magnitude
    if dist < 0.2 then
        return
    end
    local beam = Instance.new("Part")
    beam.Name = "ZU_Tracer"
    beam.Anchored = true
    beam.CanCollide = false
    beam.CanQuery = false
    beam.CanTouch = false
    beam.CastShadow = false
    beam.Material = Enum.Material.Neon
    beam.Color = col or Color3.fromRGB(255, 215, 75)
    beam.Transparency = 0.2
    beam.Size = Vector3.new(0.1, 0.1, dist)
    beam.CFrame = CFrame.lookAt(startPos, endPos) * CFrame.new(0, 0, -dist * 0.5)
    local ig = S.WS:FindFirstChild("Ignore")
    local tr = ig and ig:FindFirstChild("Tracers")
    beam.Parent = tr or S.WS
    S.Tween
        :Create(beam, TweenInfo.new(0.13, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
        :Play()
    S.Debris:AddItem(beam, 0.15)
end

function VIS.clearESP()
    local zf = S.WS:FindFirstChild("Zombies")
    if zf then
        for _, z in ipairs(zf:GetChildren()) do
            local hl = z:FindFirstChild("ZU_ESP")
            if hl then
                hl:Destroy()
            end
        end
    end
    local boss = H.getBossModel()
    if boss then
        local hl = boss:FindFirstChild("ZU_ESP")
        if hl then
            hl:Destroy()
        end
    end
    for _, plr in ipairs(S.Players:GetPlayers()) do
        if plr.Character then
            local hl = plr.Character:FindFirstChild("ZU_TeamESP")
            if hl then
                hl:Destroy()
            end
        end
    end
end

function VIS.updateESP()
    local zf = S.WS:FindFirstChild("Zombies")
    if zf then
        for _, z in ipairs(zf:GetChildren()) do
            if z:IsA("Model") then
                local hum = z:FindFirstChildOfClass("Humanoid")
                local alive = hum and hum.Health > 0
                local hl = z:FindFirstChild("ZU_ESP")
                if st.esp and alive then
                    if not hl then
                        local newHl = Instance.new("Highlight")
                        newHl.Name = "ZU_ESP"
                        local _, isBoss = H.getZombieDodgeRadius(z, 16, false)
                        newHl.FillColor = isBoss and Color3.fromRGB(255, 165, 35) or Color3.fromRGB(255, 70, 70)
                        newHl.OutlineColor = Color3.fromRGB(255, 235, 125)
                        newHl.FillTransparency = 0.65
                        newHl.Parent = z
                    end
                elseif hl then
                    hl:Destroy()
                end
            end
        end
    end
    local boss, bossAlive = H.getBossModel()
    if boss then
        local hl = boss:FindFirstChild("ZU_ESP")
        if st.esp and bossAlive then
            if not hl then
                local newHl = Instance.new("Highlight")
                newHl.Name = "ZU_ESP"
                newHl.FillColor = Color3.fromRGB(230, 50, 255)
                newHl.OutlineColor = Color3.fromRGB(255, 240, 130)
                newHl.FillTransparency = 0.55
                newHl.Parent = boss
            end
        elseif hl then
            hl:Destroy()
        end
    end
    for _, plr in ipairs(S.Players:GetPlayers()) do
        if plr ~= lp and plr.Character then
            local downed = H.isPlayerDowned(plr)
            local hl = plr.Character:FindFirstChild("ZU_TeamESP")
            if st.teamEsp and downed then
                if not hl then
                    local newHl = Instance.new("Highlight")
                    newHl.Name = "ZU_TeamESP"
                    newHl.FillColor = Color3.fromRGB(60, 235, 195)
                    newHl.OutlineColor = Color3.fromRGB(255, 255, 255)
                    newHl.FillTransparency = 0.35
                    newHl.Parent = plr.Character
                end
            elseif hl then
                hl:Destroy()
            end
        end
    end
end

local NAV = {}

function NAV.findNearestBrokenBarricade(myPos: Vector3): (Model?, Vector3?)
    local map = S.WS:FindFirstChild("Map")
    local barFolder = map and map:FindFirstChild("Barricades")
    if not barFolder then
        return nil, nil
    end
    local bestBar: Model? = nil
    local bestPos: Vector3? = nil
    local bestDist = math.huge
    for _, b in ipairs(barFolder:GetChildren()) do
        if b:IsA("Model") then
            local hp = b:FindFirstChild("Health")
            local pv = b:FindFirstChild("PositionValue")
            if hp and hp:IsA("IntValue") and hp.Value < 100 and pv and pv:IsA("Vector3Value") then
                local d = H.flatDist(pv.Value, myPos)
                if d < 120 and d < bestDist then
                    bestDist = d
                    bestBar = b
                    bestPos = pv.Value
                end
            end
        end
    end
    return bestBar, bestPos
end

function NAV.stop()
    st.walkGen += 1
    pcall(function()
        S.Run:UnbindFromRenderStep(RENDER_BIND)
    end)
    local hum = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
    if hum then
        pcall(function()
            hum.AutoRotate = true
            hum:Move(Vector3.zero, false)
        end)
    end
end

function NAV.start()
    NAV.stop()
    local myGen = st.walkGen
    local nav = {
        waypoints = {} :: { PathWaypoint },
        wpIndex = 1,
        lastPathAt = 0,
        computingPath = false,
        lastPathGoal = nil :: Vector3?,
        unreachable = makeWeak(),
        patrolGoal = nil :: Vector3?,
        patrolIdx = 0,
        lastPatrolAt = 0,
        desiredDir = Vector3.zero,
        smoothedDir = Vector3.zero,
        wantJump = false,
        lastJumpAt = 0,
        orbitSign = 1,
        lastPosCheck = nil :: Vector3?,
        lastCheckAt = os.clock(),
        lastHazardAt = os.clock(),
        escapeDir = Vector3.zero,
        escapeUntil = 0,
    }

    local function requestPathAsync(myPos: Vector3, targetPos: Vector3, ownerInst: Instance?)
        if nav.computingPath then
            return
        end
        local now = os.clock()
        local prevGoal = nav.lastPathGoal
        local moved = (prevGoal == nil) or (H.flatDist(targetPos, prevGoal) > 9)
        if #nav.waypoints > 0 and nav.wpIndex <= #nav.waypoints and not moved and (now - nav.lastPathAt < 0.55) then
            return
        end
        if now - nav.lastPathAt < 0.25 then
            return
        end
        nav.lastPathAt = now
        nav.lastPathGoal = targetPos
        nav.computingPath = true
        task.spawn(function()
            local path = S.Path:CreatePath({
                AgentRadius = 2.0,
                AgentHeight = 5.0,
                AgentCanJump = true,
                WaypointSpacing = 6,
            })
            local ok = pcall(function()
                path:ComputeAsync(myPos, targetPos)
            end)
            if ok and path.Status == Enum.PathStatus.Success then
                local wps = path:GetWaypoints()
                if #wps >= 2 then
                    nav.waypoints = wps
                    nav.wpIndex = 2
                elseif #wps == 1 then
                    nav.waypoints = wps
                    nav.wpIndex = 1
                else
                    nav.waypoints = {}
                end
            else
                nav.waypoints = {}
                if ownerInst then
                    nav.unreachable[ownerInst] = os.clock() + 2.2
                end
            end
            nav.computingPath = false
        end)
    end

    local function followPathDir(myPos: Vector3, targetPos: Vector3, exc: { Instance }, ownerInst: Instance?): Vector3
        requestPathAsync(myPos, targetPos, ownerInst)
        local wps = nav.waypoints
        if #wps > nav.wpIndex then
            for look = math.min(#wps, nav.wpIndex + 3), nav.wpIndex + 1, -1 do
                local wPos = wps[look].Position
                if
                    wps[look].Action ~= Enum.PathWaypointAction.Jump
                    and not H.navRaycast(myPos + Vector3.new(0, 1.2, 0), wPos - myPos, exc)
                then
                    nav.wpIndex = look
                    break
                end
            end
        end
        local wp = wps[nav.wpIndex]
        while wp and H.flatDist(wp.Position, myPos) < 4.0 do
            if wp.Action == Enum.PathWaypointAction.Jump then
                nav.wantJump = true
            end
            nav.wpIndex += 1
            wp = wps[nav.wpIndex]
        end
        if wp then
            if wp.Action == Enum.PathWaypointAction.Jump and H.flatDist(wp.Position, myPos) < 7.5 then
                nav.wantJump = true
            end
            return H.flatUnit(wp.Position - myPos)
        end
        return H.flatUnit(targetPos - myPos)
    end

    task.spawn(function()
        while st.autoWalk and not st.destroyed and st.walkGen == myGen do
            local u0 = H.getU0(false)
            local char = lp.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            local head = char and char:FindFirstChild("Head")
            local hum = char and char:FindFirstChildOfClass("Humanoid")

            if
                not u0
                or not u0.deployed
                or not hrp
                or not hrp:IsA("BasePart")
                or not head
                or not head:IsA("BasePart")
                or not hum
                or hum.Health <= 0
                or u0.downed == true
            then
                nav.desiredDir = Vector3.zero
                nav.waypoints = {}
                st.walkStatus = "Paused"
                task.wait(0.12)
                continue
            end

            if hrp.Anchored then
                hrp.Anchored = false
            end

            local exc = H.getNavExclude(char)
            local zFolder = S.WS:FindFirstChild("Zombies")
            local myPos = hrp.Position
            local mySpeed = hum.WalkSpeed
            local now = os.clock()
            local hDt = math.max(now - nav.lastHazardAt, 0.016)
            nav.lastHazardAt = now
            local arenaCenter, arenaRadius = H.scanArenaGeometry(myPos)
            local instaOn, dblOn = H.getActiveBuffs(u0)
            local meleeStyle = (st.questMeleeMode == true or u0.gunnaseo == 4)
            local aggroMode = instaOn or dblOn or meleeStyle

            local boss, bossAlive = H.getBossModel()
            local bossHead = boss
                and (
                    boss:FindFirstChild("Head")
                    or boss:FindFirstChild("UpperTorso")
                    or boss:FindFirstChild("HumanoidRootPart")
                )
            local bossHrp = boss and (boss:FindFirstChild("HumanoidRootPart") or bossHead)
            local bossGroundPos = if bossHrp and bossHrp:IsA("BasePart")
                then Vector3.new(bossHrp.Position.X, myPos.Y, bossHrp.Position.Z)
                else nil
            local bossDist = if bossGroundPos then H.flatDist(bossGroundPos, myPos) else math.huge
            local bossVis = bossAlive
                and bossHead
                and bossHead:IsA("BasePart")
                and H.hasClearLOS(head.Position, bossHead.Position, char)

            if bossAlive then
                meleeStyle = false
            end

            local dodgeVec = Vector3.zero
            local closeCount = 0
            local criticalClose = false
            local bossClose = false
            local threats = {}
            local nearestVis: { z: Model, head: BasePart, hrp: BasePart, dist: number }? = nil
            local nearestHunt: { z: Model, head: BasePart, hrp: BasePart, dist: number }? = nil

            if zFolder then
                for _, z in ipairs(zFolder:GetChildren()) do
                    if z:IsA("Model") then
                        local zHum = z:FindFirstChildOfClass("Humanoid")
                        local zHead = z:FindFirstChild("Head") or z:FindFirstChild("UpperTorso")
                        local zHrp = z:FindFirstChild("HumanoidRootPart") or zHead
                        if
                            zHum
                            and zHum.Health > 0
                            and zHead
                            and zHead:IsA("BasePart")
                            and zHrp
                            and zHrp:IsA("BasePart")
                        then
                            local d = H.flatDist(zHrp.Position, myPos)
                            local zVel = H.getSmoothedZombieVel(z, zHrp, now)
                            local zSpd = Vector3.new(zVel.X, 0, zVel.Z).Magnitude
                            local dodgeR, isBoss = H.getZombieDodgeRadius(z, zSpd, aggroMode)
                            if meleeStyle and not isBoss then
                                local zn = z:FindFirstChild("ZombieName")
                                local zType = (zn and zn:IsA("StringValue") and zn.Value) or ""
                                if zType ~= "Boomer" then
                                    dodgeR = 4.6
                                end
                            end
                            local predPos = zHrp.Position
                                + Vector3.new(zVel.X, 0, zVel.Z) * (meleeStyle and 0.22 or 0.4)
                            local predDist = H.flatDist(predPos, myPos)

                            if d < 34 or predDist < 32 then
                                table.insert(threats, {
                                    pos = zHrp.Position,
                                    predPos = predPos,
                                    dist = d,
                                    dodgeR = dodgeR,
                                    isBoss = isBoss,
                                })
                            end

                            local effDist = math.min(d, predDist)
                            if effDist < dodgeR then
                                local away = H.flatUnit(myPos - predPos)
                                if away.Magnitude < 0.1 then
                                    away = H.flatUnit(arenaCenter - myPos)
                                end
                                local weight = ((dodgeR - effDist) / math.max(dodgeR, 1)) * (isBoss and 1.85 or 1.15)
                                local tangent = Vector3.new(-away.Z * nav.orbitSign, 0, away.X * nav.orbitSign)
                                if meleeStyle and not isBoss then
                                    dodgeVec += (away * 0.65 + tangent * 1.35) * weight
                                else
                                    dodgeVec += (away * 1.1 + tangent * 0.7) * weight
                                end
                                closeCount += 1
                                if d < (meleeStyle and 4.0 or 7.5) then
                                    criticalClose = true
                                end
                                if isBoss then
                                    bossClose = true
                                end
                            end

                            local blockedUntil = nav.unreachable[z]
                            if
                                (not blockedUntil or now >= blockedUntil) and (not nearestHunt or d < nearestHunt.dist)
                            then
                                nearestHunt = { z = z, head = zHead, hrp = zHrp, dist = d }
                            end
                            if
                                H.hasClearLOS(head.Position, zHead.Position, char)
                                and (not nearestVis or d < nearestVis.dist)
                            then
                                nearestVis = { z = z, head = zHead, hrp = zHrp, dist = d }
                            end
                        end
                    end
                end
            end

            local hazards = H.collectHazards(myPos, hDt)
            local hazardEscape = Vector3.zero
            local inHazard = false
            for _, hz in ipairs(hazards) do
                local d2 = H.flatDist(hz.pos, myPos)
                if d2 < hz.rad then
                    inHazard = true
                    local away = H.flatUnit(myPos - hz.pos)
                    if away.Magnitude < 0.1 then
                        away = H.flatUnit(arenaCenter - myPos)
                    end
                    hazardEscape += away * (((hz.rad - d2) / hz.rad) * 2.4 + 0.6)
                end
            end

            local brokenBar, barPos = nil, nil
            if st.autoRepair then
                brokenBar, barPos = NAV.findNearestBrokenBarricade(myPos)
                if brokenBar and barPos and H.flatDist(barPos, myPos) <= 7.5 and (now - st.lastRepairAt >= 0.45) then
                    st.lastRepairAt = now
                    if u0.f_fe then
                        pcall(u0.f_fe, "Repair", brokenBar)
                    else
                        pcall(function()
                            REM.Ev:FireServer("Repair", brokenBar)
                        end)
                    end
                    st.barriersRepaired += 1
                end
            end

            local meleeMaxRange = 8.0
            if meleeStyle and u0._stats and u0._stats:FindFirstChild("Loadout") then
                local mSlot = u0._stats.Loadout:FindFirstChild("Melee")
                local rr = mSlot and mSlot:FindFirstChild("RaycastRange")
                if rr and rr:IsA("ValueBase") then
                    meleeMaxRange = tonumber((rr :: any).Value) or 8.0
                end
            end

            local meleeMin = 4.6
            local meleeSweetMax = math.clamp(meleeMaxRange - 0.65, 5.4, 7.6)
            local effRange = if aggroMode then math.min(st.combatRange, 15) else st.combatRange
            local minRange = if meleeStyle then meleeMin else math.max(5, effRange - 4)
            local maxRange = if meleeStyle then meleeSweetMax else (effRange + 4)

            if now < nav.escapeUntil and nav.escapeDir.Magnitude > 0.1 then
                nav.desiredDir = nav.escapeDir
                st.walkStatus = "Juking Out"
            elseif inHazard and hazardEscape.Magnitude > 0.05 then
                nav.desiredDir = H.pickProKiteDir(
                    myPos,
                    mySpeed,
                    H.flatUnit(hazardEscape),
                    threats,
                    hazards,
                    arenaCenter,
                    arenaRadius,
                    nav.orbitSign,
                    nav.smoothedDir,
                    exc,
                    aggroMode,
                    false
                )
                st.walkStatus = "Dodging AoE/Rocket"
            elseif dodgeVec.Magnitude > 0.05 or closeCount > 0 then
                local leftD = H.feelersMinDist(myPos, H.rotateY(H.flatUnit(dodgeVec), 75), 11.0, exc)
                local rightD = H.feelersMinDist(myPos, H.rotateY(H.flatUnit(dodgeVec), -75), 11.0, exc)
                if math.abs(leftD - rightD) > 2.5 then
                    nav.orbitSign = if leftD > rightD then 1 else -1
                end
                nav.desiredDir = H.pickProKiteDir(
                    myPos,
                    mySpeed,
                    H.flatUnit(dodgeVec),
                    threats,
                    hazards,
                    arenaCenter,
                    arenaRadius,
                    nav.orbitSign,
                    nav.smoothedDir,
                    exc,
                    aggroMode,
                    meleeStyle
                )
                if criticalClose then
                    nav.wantJump = true
                end
                st.walkStatus = bossClose and "Kiting Boss"
                    or (meleeStyle and "Melee Weave" or string.format("Kiting (%d)", math.max(closeCount, 1)))
            elseif
                st.autoReviveTeam
                and st.walkToRevive
                and st.downedTeammatePos
                and H.flatDist(st.downedTeammatePos, myPos) < 240
            then
                local tmPos: Vector3 = st.downedTeammatePos
                local fDist = H.flatDist(tmPos, myPos)
                if fDist <= 5.5 then
                    nav.desiredDir = Vector3.zero
                    st.walkStatus = "Reviving Ally"
                else
                    local raw = followPathDir(myPos, tmPos, exc, nil)
                    nav.desiredDir = H.pickProKiteDir(
                        myPos,
                        mySpeed,
                        raw,
                        threats,
                        hazards,
                        arenaCenter,
                        arenaRadius,
                        nav.orbitSign,
                        nav.smoothedDir,
                        exc,
                        aggroMode,
                        false
                    )
                    st.walkStatus = string.format("Revive Run (%d st)", math.floor(fDist))
                end
            elseif st.pendingLootPos and H.flatDist(st.pendingLootPos, myPos) < 240 then
                local lPos: Vector3 = st.pendingLootPos
                local fDist = H.flatDist(lPos, myPos)
                if fDist < 2.2 then
                    nav.desiredDir = Vector3.zero
                else
                    local raw = if H.hasClearLOS(head.Position, lPos + Vector3.new(0, 2, 0), char)
                        then H.flatUnit(lPos - myPos)
                        else followPathDir(myPos, lPos, exc, nil)
                    nav.desiredDir = H.pickProKiteDir(
                        myPos,
                        mySpeed,
                        raw,
                        threats,
                        hazards,
                        arenaCenter,
                        arenaRadius,
                        nav.orbitSign,
                        nav.smoothedDir,
                        exc,
                        aggroMode,
                        false
                    )
                end
                st.walkStatus = "Walking to CarePkg"
            elseif bossAlive and bossGroundPos then
                local pref: Vector3
                if not bossVis or bossDist > 38 then
                    pref = followPathDir(myPos, bossGroundPos, exc, nil)
                elseif bossDist < 20 then
                    pref = H.flatUnit(myPos - bossGroundPos)
                else
                    local toB = H.flatUnit(bossGroundPos - myPos)
                    pref = Vector3.new(-toB.Z * nav.orbitSign, 0, toB.X * nav.orbitSign)
                end
                nav.desiredDir = H.pickProKiteDir(
                    myPos,
                    mySpeed,
                    pref,
                    threats,
                    hazards,
                    arenaCenter,
                    arenaRadius,
                    nav.orbitSign,
                    nav.smoothedDir,
                    exc,
                    aggroMode,
                    false
                )
                st.walkStatus = string.format("Boss Orbit (%d st)", math.floor(bossDist))
            elseif nearestVis then
                if meleeStyle then
                    local toZ = H.flatUnit(nearestVis.hrp.Position - myPos)
                    local strafe = Vector3.new(-toZ.Z * nav.orbitSign, 0, toZ.X * nav.orbitSign)
                    if nearestVis.dist > maxRange then
                        local rushPref = if nearestVis.dist <= 16
                            then H.flatUnit(toZ * 0.9 + strafe * 0.35)
                            else followPathDir(myPos, nearestVis.hrp.Position, exc, nearestVis.z)
                        nav.desiredDir = H.pickProKiteDir(
                            myPos,
                            mySpeed,
                            rushPref,
                            threats,
                            hazards,
                            arenaCenter,
                            arenaRadius,
                            nav.orbitSign,
                            nav.smoothedDir,
                            exc,
                            true,
                            true
                        )
                        st.walkStatus = string.format("Melee Rush (%.1f st)", nearestVis.dist)
                    elseif nearestVis.dist < minRange then
                        local weaveAway = H.flatUnit(-toZ * 0.55 + strafe * 0.85)
                        nav.desiredDir = H.pickProKiteDir(
                            myPos,
                            mySpeed,
                            weaveAway,
                            threats,
                            hazards,
                            arenaCenter,
                            arenaRadius,
                            nav.orbitSign,
                            nav.smoothedDir,
                            exc,
                            true,
                            true
                        )
                        st.walkStatus = string.format("Melee Slip (%.1f st)", nearestVis.dist)
                    else
                        local sweetCenter = (minRange + maxRange) * 0.5
                        local radialBias = math.clamp((nearestVis.dist - sweetCenter) * 0.3, -0.35, 0.35)
                        local lethalStrafe = H.flatUnit(strafe * 0.92 + toZ * radialBias)
                        nav.desiredDir = H.pickProKiteDir(
                            myPos,
                            mySpeed,
                            lethalStrafe,
                            threats,
                            hazards,
                            arenaCenter,
                            arenaRadius,
                            nav.orbitSign,
                            nav.smoothedDir,
                            exc,
                            true,
                            true
                        )
                        st.walkStatus = string.format("Melee Slice (%.1f st)", nearestVis.dist)
                    end
                elseif nearestVis.dist > maxRange then
                    local raw = followPathDir(myPos, nearestVis.hrp.Position, exc, nearestVis.z)
                    nav.desiredDir = H.pickProKiteDir(
                        myPos,
                        mySpeed,
                        raw,
                        threats,
                        hazards,
                        arenaCenter,
                        arenaRadius,
                        nav.orbitSign,
                        nav.smoothedDir,
                        exc,
                        aggroMode,
                        false
                    )
                    st.walkStatus = string.format("Engaging (%d st)", math.floor(nearestVis.dist))
                elseif nearestVis.dist < minRange then
                    nav.desiredDir = H.pickProKiteDir(
                        myPos,
                        mySpeed,
                        H.flatUnit(myPos - nearestVis.hrp.Position),
                        threats,
                        hazards,
                        arenaCenter,
                        arenaRadius,
                        nav.orbitSign,
                        nav.smoothedDir,
                        exc,
                        aggroMode,
                        false
                    )
                    st.walkStatus = string.format("Back-Kite (%d st)", math.floor(nearestVis.dist))
                elseif st.proOrbit and #threats > 0 then
                    local toZ = H.flatUnit(nearestVis.hrp.Position - myPos)
                    local strafe = Vector3.new(-toZ.Z * nav.orbitSign, 0, toZ.X * nav.orbitSign)
                    nav.desiredDir = H.pickProKiteDir(
                        myPos,
                        mySpeed,
                        strafe,
                        threats,
                        hazards,
                        arenaCenter,
                        arenaRadius,
                        nav.orbitSign,
                        nav.smoothedDir,
                        exc,
                        aggroMode,
                        false
                    )
                    st.walkStatus = string.format("Orbit Train (%d st)", math.floor(nearestVis.dist))
                else
                    nav.desiredDir = Vector3.zero
                    st.walkStatus = string.format("Holding (%d st)", math.floor(nearestVis.dist))
                end
            elseif nearestHunt then
                local raw = followPathDir(myPos, nearestHunt.hrp.Position, exc, nearestHunt.z)
                nav.desiredDir = H.pickProKiteDir(
                    myPos,
                    mySpeed,
                    raw,
                    threats,
                    hazards,
                    arenaCenter,
                    arenaRadius,
                    nav.orbitSign,
                    nav.smoothedDir,
                    exc,
                    aggroMode,
                    meleeStyle
                )
                st.walkStatus = string.format("Hunting (%d st)", math.floor(nearestHunt.dist))
            elseif st.autoRepair and brokenBar and barPos then
                nav.desiredDir = followPathDir(myPos, barPos, exc, nil)
                st.walkStatus = "Repairing Barrier"
            else
                local pg = nav.patrolGoal
                local needPatrol = (pg == nil) or (H.flatDist(pg, myPos) < 6.5) or (now - nav.lastPatrolAt > 4.5)
                if needPatrol then
                    nav.lastPatrolAt = now
                    local picked: Vector3? = nil
                    local pts = H.cachedFloorPoints
                    if #pts > 0 then
                        for _ = 1, 6 do
                            nav.patrolIdx = (nav.patrolIdx % #pts) + 1
                            local pt = pts[nav.patrolIdx]
                            if H.flatDist(pt, myPos) > 18 then
                                picked = pt
                                break
                            end
                        end
                    end
                    if not picked and H.flatDist(arenaCenter, myPos) > 12 then
                        picked = arenaCenter
                    end
                    nav.patrolGoal = picked
                    pg = picked
                end
                if pg then
                    nav.desiredDir = followPathDir(myPos, pg, exc, nil)
                    st.walkStatus = "Roaming Map"
                else
                    nav.desiredDir = Vector3.zero
                    st.walkStatus = "Waiting for Wave"
                end
            end

            if nav.desiredDir.Magnitude > 0.15 then
                local prevPos = nav.lastPosCheck
                if prevPos and (now - nav.lastCheckAt) >= 0.35 then
                    local moved = H.flatDist(myPos, prevPos)
                    nav.lastPosCheck = myPos
                    nav.lastCheckAt = now
                    if moved < 1.1 then
                        nav.orbitSign = -nav.orbitSign
                        nav.waypoints = {}
                        nav.patrolGoal = nil
                        nav.wantJump = true
                        nav.escapeDir = H.pickProKiteDir(
                            myPos,
                            mySpeed,
                            H.rotateY(nav.desiredDir, 105 * nav.orbitSign),
                            threats,
                            hazards,
                            arenaCenter,
                            arenaRadius,
                            nav.orbitSign,
                            nav.smoothedDir,
                            exc,
                            aggroMode,
                            meleeStyle
                        )
                        nav.escapeUntil = now + 0.42
                    end
                elseif not prevPos then
                    nav.lastPosCheck = myPos
                    nav.lastCheckAt = now
                end
            else
                nav.lastPosCheck = nil
            end

            task.wait(0.05)
        end
    end)

    S.Run:BindToRenderStep(RENDER_BIND, Enum.RenderPriority.Character.Value + 5, function(dt)
        if not st.autoWalk or st.destroyed or st.walkGen ~= myGen then
            return
        end
        local u0 = H.getU0(false)
        local char = lp.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        local head = char and char:FindFirstChild("Head")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if
            not u0
            or not u0.deployed
            or not hrp
            or not hrp:IsA("BasePart")
            or not hum
            or hum.Health <= 5
            or u0.downed == true
            or rawget(_G, "armory") == true
        then
            return
        end

        local mode3 = u0._stats
            and u0._stats:FindFirstChild("Settings")
            and u0._stats.Settings:FindFirstChild("Mode3PS")
        local isFollowMouse = mode3 and mode3:IsA("StringValue") and mode3.Value == "Following"

        if st.visualAim and st.aimPos and (os.clock() - st.aimUpdatedAt < 0.45) and head and head:IsA("BasePart") then
            local ap: Vector3 = st.aimPos
            if not isFollowMouse then
                local flatLook = H.flatUnit(ap - hrp.Position)
                if flatLook.Magnitude > 0.05 then
                    hum.AutoRotate = false
                    local targetYaw = CFrame.lookAt(hrp.Position, hrp.Position + flatLook)
                    hrp.CFrame = hrp.CFrame:Lerp(targetYaw, math.clamp(dt * 26, 0, 1))
                end
            end
            local aimDelta = ap - head.Position
            if aimDelta.Magnitude > 0.05 then
                local dirUnit = aimDelta.Unit
                local pitch = math.asin(math.clamp(dirUnit.Y, -0.88, 0.88))
                if u0.ftweld and typeof(u0.ftweld.C0) == "CFrame" then
                    u0.ftweld.C0 = u0.ftweld.C0 * CFrame.Angles(pitch * 0.75, 0, 0)
                end
            end
        elseif not isFollowMouse then
            hum.AutoRotate = true
        end

        if st.maxSpeed and not u0.proned and not u0.crouched and nav.desiredDir.Magnitude > 0.05 then
            hum.WalkSpeed = 24
        end

        if nav.desiredDir.Magnitude < 0.05 then
            nav.smoothedDir = nav.smoothedDir:Lerp(Vector3.zero, math.clamp(dt * 14, 0, 1))
            if nav.smoothedDir.Magnitude > 0.05 then
                hum:Move(nav.smoothedDir, false)
            else
                hum:Move(Vector3.zero, false)
            end
            return
        end

        local exc = H.getNavExclude(char)
        local myPos = hrp.Position
        local now = os.clock()
        local clearD, hitRes = H.feelersMinDist(myPos, nav.desiredDir, 4.5, exc)
        local floorAhead =
            H.navRaycast(myPos + nav.desiredDir * 4.0 + Vector3.new(0, 2.0, 0), Vector3.new(0, -18, 0), exc)
        local moveDir = nav.desiredDir

        if clearD >= 3.4 and floorAhead then
            local shinHit = H.navRaycast(myPos + Vector3.new(0, -1.7, 0), nav.desiredDir * 3.4, exc)
            local torsoClear = not H.navRaycast(myPos + Vector3.new(0, 1.0, 0), nav.desiredDir * 5.2, exc)
            if shinHit and torsoClear then
                nav.wantJump = true
            end
        else
            local picked = false
            if hitRes then
                local n = H.flatUnit(hitRes.Normal)
                if n.Magnitude > 0.1 then
                    local slide = H.flatUnit(nav.desiredDir - n * nav.desiredDir:Dot(n))
                    if slide.Magnitude > 0.25 then
                        local sClear = H.feelersMinDist(myPos, slide, 3.8, exc)
                        local sFloor =
                            H.navRaycast(myPos + slide * 3.8 + Vector3.new(0, 2.0, 0), Vector3.new(0, -18, 0), exc)
                        if sClear >= 2.8 and sFloor then
                            moveDir = slide
                            picked = true
                        end
                    end
                end
            end
            if not picked then
                local bestCand = nav.desiredDir
                local bestScore = -1e6
                for _, deg in ipairs({
                    35 * nav.orbitSign,
                    -35 * nav.orbitSign,
                    65 * nav.orbitSign,
                    -65 * nav.orbitSign,
                    95 * nav.orbitSign,
                    -95 * nav.orbitSign,
                    130 * nav.orbitSign,
                    -130 * nav.orbitSign,
                }) do
                    local cand = H.rotateY(nav.desiredDir, deg)
                    local cD = H.feelersMinDist(myPos, cand, 6.0, exc)
                    local fHit = H.navRaycast(myPos + cand * 3.8 + Vector3.new(0, 2.0, 0), Vector3.new(0, -18, 0), exc)
                    local sc = math.min(cD, 6.0) * 6 + math.cos(math.rad(deg)) * 4
                    if cD < 2.8 then
                        sc -= 50
                    end
                    if not fHit then
                        sc -= 75
                    end
                    if sc > bestScore then
                        bestScore = sc
                        bestCand = cand
                    end
                end
                moveDir = bestCand
            end
        end

        local alpha = math.clamp(dt * 14, 0, 1)
        nav.smoothedDir = H.flatUnit(nav.smoothedDir:Lerp(moveDir, alpha))
        if nav.smoothedDir.Magnitude < 0.05 then
            nav.smoothedDir = moveDir
        end
        hum:Move(nav.smoothedDir, false)

        if nav.wantJump then
            nav.wantJump = false
            local hSt = hum:GetState()
            if
                now - nav.lastJumpAt >= 0.72
                and hum.FloorMaterial ~= Enum.Material.Air
                and hSt ~= Enum.HumanoidStateType.Freefall
                and hSt ~= Enum.HumanoidStateType.Jumping
            then
                nav.lastJumpAt = now
                hum.Jump = true
            end
        end
    end)
end

local ECO = {}

function ECO.tryInstantReload(u0: any, force: boolean?): boolean
    if not u0 or not u0.deployed or not u0.ammo or not u0.ammo.Mag or not u0.ammo.Stored then
        return false
    end
    local ld = u0._stats and u0._stats:FindFirstChild("Loadout")
    local eqObj = ld and ld:FindFirstChild("Equipped")
    local eq = eqObj and eqObj:IsA("ObjectValue") and eqObj.Value
    local netObj = eq and eq:FindFirstChild("Net_Loaded")
    local netLoaded = if netObj and netObj:IsA("ValueBase") then tonumber((netObj :: any).Value) or 0 else 0
    local mag = tonumber(u0.ammo.Mag.Value) or 0
    local stored = tonumber(u0.ammo.Stored.Value) or 0
    if stored <= 0 then
        return false
    end
    local mod = u0.module or {}
    local isSingle = (mod.reload1shell == true)
    local proactiveMin = (netLoaded >= 6) and 2 or ((netLoaded > 1) and 1 or 0)
    local threshold = isSingle and (netLoaded - 1) or proactiveMin
    if not (force or mag <= threshold or (u0.reloading == true and mag < netLoaded)) then
        return false
    end
    local now = os.clock()
    if now - st.lastInstantReload < 0.05 then
        return false
    end
    st.lastInstantReload = now
    if u0.reloading == true and u0.f_ran then
        task.spawn(function()
            pcall(function()
                u0.f_ran()
            end)
        end)
    end
    pcall(function()
        REM.Ev:FireServer("Reloaded", isSingle and "4" or "3")
    end)
    return true
end

function ECO.triggerArmoryRefill(u0: any): boolean
    if not u0 or not u0.deployed or u0.downed == true then
        return false
    end
    local now = os.clock()
    if now - st.lastArmoryAt < 2.2 then
        return false
    end
    st.lastArmoryAt = now
    local ok, entered = pcall(function()
        return REM.Fn:InvokeServer("Armory", "Enter")
    end)
    if ok and entered == true then
        local mala = u0.mala or {}
        if u0.f_fe then
            pcall(u0.f_fe, "Update Loadout", mala[1], mala[2], mala[3], mala[4], mala[5], u0.grenade, u0.perk, "Exit")
        else
            pcall(function()
                REM.Ev:FireServer(
                    "Update Loadout",
                    mala[1],
                    mala[2],
                    mala[3],
                    mala[4],
                    mala[5],
                    u0.grenade,
                    u0.perk,
                    "Exit"
                )
            end)
        end
        pcall(function()
            REM.Fn:InvokeServer("Armory", "Exit")
        end)
        if u0.f_updld then
            pcall(u0.f_updld, mala[1], mala[2], mala[3], mala[4], mala[5], u0.perk)
        end
        if u0.f_updtb then
            pcall(u0.f_updtb)
        end
        if u0.f_fe then
            pcall(u0.f_fe, "updategunandarms")
        end
        st.ammoRefills += 1
        return true
    end
    return false
end

function ECO.buyNextPerk(u0: any, ignoreReserve: boolean?): string?
    if not u0 or not u0.deployed or not u0.perks_temporary or not u0._stats then
        return nil
    end
    local ptsObj = u0._stats:FindFirstChild("Points")
    local pts = if ptsObj and ptsObj:IsA("ValueBase") then tonumber((ptsObj :: any).Value) or 0 else 0
    local reserve = (not ignoreReserve and st.autoAmmo) and 2500 or 0
    for _, entry in ipairs(PERK_PRIORITY) do
        local pSt = u0.perks_temporary[entry.name]
        if pSt and pSt.Acquired ~= true then
            local price = tonumber(pSt.Price) or entry.price
            if pts >= (price + reserve) then
                local ok, res = pcall(function()
                    return REM.Fn:InvokeServer("Purchase P", entry.name, u0.perks_temporary)
                end)
                if ok and res == true then
                    if u0.f_ppd then
                        pcall(function()
                            u0.f_ppd(entry.name)
                        end)
                    else
                        pSt.Acquired = true
                    end
                    st.perksBought += 1
                    return entry.name
                end
            end
        end
    end
    return nil
end

function ECO.tryUpgradeLoadout(u0: any, ignoreReserve: boolean?): number?
    if not u0 or not u0.deployed or u0.downed == true or not u0._stats then
        return nil
    end
    local now = os.clock()
    if now - st.lastUpgradeAt < 1.8 then
        return nil
    end
    local ptsObj = u0._stats:FindFirstChild("Points")
    local pts = if ptsObj and ptsObj:IsA("ValueBase") then tonumber((ptsObj :: any).Value) or 0 else 0
    local reserve = (not ignoreReserve and st.autoAmmo) and 1500 or 0
    if pts < (4000 + reserve) then
        return nil
    end
    local order = if st.questMeleeMode
        then { 4, 1, 3, 2 }
        elseif st.questExplosiveMode then { 3, 1, 2, 4 }
        elseif st.preferredCombatSlot == 2 then { 2, 1, 3, 4 }
        else { 1, 3, 2, 4 }
    for _, slotIdx in ipairs(order) do
        local itemName = u0.mala and u0.mala[slotIdx]
        if itemName and itemName ~= "" and (not u0.upgradedguns or u0.upgradedguns[slotIdx] ~= true) then
            st.lastUpgradeAt = now
            local ok, res = pcall(function()
                return REM.Fn:InvokeServer("Upgrader", slotIdx)
            end)
            if ok and (res == true or res == "Already upgraded.") then
                if u0.upgradedguns then
                    u0.upgradedguns[slotIdx] = true
                end
                if u0.f_updm then
                    pcall(u0.f_updm)
                end
                if u0.f_updtb then
                    pcall(u0.f_updtb)
                end
                if res == true then
                    st.gunsUpgraded += 1
                    return slotIdx
                end
            elseif ok and type(res) == "string" and string.find(res, "Insufficient") then
                break
            end
        end
    end
    return nil
end

function ECO.tryActivateTurret(u0: any): boolean
    if not st.autoTurrets or not u0 or not u0.deployed or u0.downed == true or not u0._stats then
        return false
    end
    local now = os.clock()
    if now - st.lastTurretAt < 4.0 then
        return false
    end
    local ptsObj = u0._stats:FindFirstChild("Points")
    local pts = if ptsObj and ptsObj:IsA("ValueBase") then tonumber((ptsObj :: any).Value) or 0 else 0
    local reserve = st.autoAmmo and 1500 or 0
    if pts < (1000 + reserve) then
        return false
    end
    local map = S.WS:FindFirstChild("Map")
    local turFolder = map and map:FindFirstChild("Turrets")
    if not turFolder then
        return false
    end
    for _, tr in ipairs(turFolder:GetChildren()) do
        local act = tr:FindFirstChild("Activated")
        if act and act:IsA("BoolValue") and act.Value == false then
            st.lastTurretAt = now
            if u0.f_fe then
                pcall(u0.f_fe, "Construct", "Turret", tr)
            else
                pcall(function()
                    REM.Ev:FireServer("Construct", "Turret", tr)
                end)
            end
            st.turretsActivated += 1
            return true
        end
    end
    return false
end

function ECO.clickDeployButton(depBtn: GuiButton)
    local triggered = false
    if getconnections then
        local ok, conns = pcall(getconnections, depBtn.Activated)
        if ok and type(conns) == "table" then
            for _, conn in ipairs(conns) do
                if conn.Function then
                    task.spawn(conn.Function)
                    triggered = true
                end
            end
        end
    end
    if not triggered then
        local rootGui = depBtn:FindFirstAncestorOfClass("ScreenGui")
        local insetY = if rootGui and rootGui.IgnoreGuiInset then 0 else S.Gui:GetGuiInset().Y
        local cx = math.floor(depBtn.AbsolutePosition.X + depBtn.AbsoluteSize.X * 0.5)
        local cy = math.floor(depBtn.AbsolutePosition.Y + depBtn.AbsoluteSize.Y * 0.5 + insetY)
        pcall(function()
            S.VIM:SendMouseButtonEvent(cx, cy, 0, true, game, 1)
            task.delay(0.05, function()
                S.VIM:SendMouseButtonEvent(cx, cy, 0, false, game, 1)
            end)
        end)
    end
end

function ECO.runAutoJoin()
    st.joinGen += 1
    local myGen = st.joinGen
    local lastDep, lastVote = 0, 0
    task.spawn(function()
        while st.autoJoin and not st.destroyed and st.joinGen == myGen do
            local u0 = H.getU0(false)
            local mm = S.RS:FindFirstChild("Matchmaking")
            local readyVal = mm and mm:FindFirstChild("Ready")
            local ready = readyVal and readyVal:IsA("BoolValue") and readyVal.Value
            local now = os.clock()
            if u0 and u0.gui then
                local dep = u0.gui:FindFirstChild("Deployed")
                local voteGui = dep and dep:FindFirstChild("VoteGui")
                if voteGui and voteGui.Visible == true and REM.Ev4 and (now - lastVote > 10) then
                    lastVote = now
                    pcall(function()
                        REM.Ev4:FireServer("Vote", 1)
                    end)
                end
                local mainMenu = u0.gui:FindFirstChild("MainMenu")
                local bar1 = mainMenu and mainMenu:FindFirstChild("Bar1")
                local depBtn = bar1 and bar1:FindFirstChild("Deploy")
                local spObj = u0._stats and u0._stats:FindFirstChild("Spawnable")
                local spawnable = spObj and spObj:IsA("BoolValue") and spObj.Value
                local needDep = not u0.deployed
                    or (u0.mainmenuenabled == true and mainMenu and mainMenu.Visible == true)
                    or (u0.matchmaking and u0.matchmaking.Spectating == true)
                if
                    needDep
                    and ready == true
                    and spawnable == true
                    and depBtn
                    and depBtn:IsA("GuiButton")
                    and rawget(_G, "armory") ~= true
                    and (now - lastDep > 2.2)
                then
                    lastDep = now
                    ECO.clickDeployButton(depBtn)
                end
            end
            task.wait(0.7)
        end
    end)
end

function ECO.runInstantReload()
    st.rlGen += 1
    local myGen = st.rlGen
    task.spawn(function()
        while st.instantReload and not st.destroyed and st.rlGen == myGen do
            local u0 = H.getU0(false)
            if u0 and u0.deployed then
                ECO.tryInstantReload(u0, false)
            end
            task.wait(0.05)
        end
    end)
end

function ECO.runAutoPerks()
    st.perkGen += 1
    local myGen = st.perkGen
    task.spawn(function()
        while (st.autoPerks or st.autoUpgrade or st.autoTurrets) and not st.destroyed and st.perkGen == myGen do
            local u0 = H.getU0(false)
            if u0 and u0.deployed then
                if st.autoPerks then
                    ECO.buyNextPerk(u0, false)
                end
                if st.autoUpgrade then
                    ECO.tryUpgradeLoadout(u0, false)
                end
                if st.autoTurrets then
                    ECO.tryActivateTurret(u0)
                end
            end
            task.wait(1.0)
        end
    end)
end

function ECO.runAutoRevive()
    st.revGen += 1
    local myGen = st.revGen
    local lastRev: { [Player]: number } = {}
    local wasDowned: { [Player]: boolean } = {}
    task.spawn(function()
        while (st.autoSelfRevive or st.autoReviveTeam) and not st.destroyed and st.revGen == myGen do
            local u0 = H.getU0(false)
            local char = lp.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            local nearestTmPos: Vector3? = nil
            local nearestTmDist = math.huge
            if u0 and u0.deployed then
                local now = os.clock()
                if u0.downed == true then
                    if st.autoSelfRevive and now - (lastRev[lp] or 0) >= 0.4 then
                        lastRev[lp] = now
                        pcall(function()
                            REM.Ev:FireServer("Revive", lp)
                        end)
                    end
                    wasDowned[lp] = true
                else
                    if wasDowned[lp] then
                        wasDowned[lp] = false
                        st.revivesDone += 1
                    end
                    if st.autoReviveTeam then
                        for _, plr in ipairs(S.Players:GetPlayers()) do
                            local downed, tmHrp, revPrompt = H.isPlayerDowned(plr)
                            if downed and tmHrp then
                                wasDowned[plr] = true
                                if now - (lastRev[plr] or 0) >= 0.45 then
                                    lastRev[plr] = now
                                    pcall(function()
                                        REM.Ev:FireServer("Revive", plr)
                                    end)
                                    if revPrompt then
                                        if fireproximityprompt then
                                            pcall(function()
                                                fireproximityprompt(revPrompt)
                                            end)
                                        end
                                        pcall(function()
                                            revPrompt:InputHoldBegin()
                                            revPrompt:InputHoldEnd()
                                        end)
                                    end
                                end
                                if hrp and hrp:IsA("BasePart") then
                                    local d = H.flatDist(tmHrp.Position, hrp.Position)
                                    if d < nearestTmDist then
                                        nearestTmDist = d
                                        nearestTmPos = tmHrp.Position
                                    end
                                end
                            elseif wasDowned[plr] then
                                wasDowned[plr] = false
                                st.revivesDone += 1
                            end
                        end
                    end
                end
            end
            st.downedTeammatePos = nearestTmPos
            task.wait(0.18)
        end
        st.downedTeammatePos = nil
    end)
end

function ECO.remoteCollectItem(hrp: BasePart, item: Instance, isReward: boolean, dist: number): boolean
    if isReward and dist > 15 then
        return false
    end
    local triggered = false
    for _, d in ipairs(item:GetDescendants()) do
        if d:IsA("ProximityPrompt") then
            if fireproximityprompt then
                pcall(function()
                    fireproximityprompt(d)
                end)
            end
            pcall(function()
                d:InputHoldBegin()
                d:InputHoldEnd()
            end)
            triggered = true
        elseif d:IsA("ClickDetector") and fireclickdetector then
            pcall(function()
                fireclickdetector(d)
            end)
            triggered = true
        elseif d:IsA("BasePart") and firetouchinterest then
            pcall(function()
                firetouchinterest(hrp, d, 0)
                firetouchinterest(hrp, d, 1)
            end)
            triggered = true
        end
    end
    if item:IsA("BasePart") and firetouchinterest then
        pcall(function()
            firetouchinterest(hrp, item, 0)
            firetouchinterest(hrp, item, 1)
        end)
        triggered = true
    end
    return triggered
end

function ECO.noteLoot(item: Instance)
    local low = string.lower(item.Name)
    for _, d in ipairs(item:GetDescendants()) do
        if d:IsA("StringValue") then
            low ..= " " .. string.lower(d.Value)
        end
    end
    local now = os.clock()
    if string.find(low, "insta") then
        st.instaKillUntil = math.max(st.instaKillUntil, now + 30)
    elseif string.find(low, "double") or string.find(low, "2x") then
        st.doubleDmgUntil = math.max(st.doubleDmgUntil, now + 30)
    end
end

function ECO.runPowerupCollector()
    st.puGen += 1
    local myGen = st.puGen
    local seenItems = makeWeak()
    task.spawn(function()
        while st.autoPowerups and not st.destroyed and st.puGen == myGen do
            local char = lp.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if hrp and hrp:IsA("BasePart") then
                local bestRewardPos: Vector3? = nil
                local bestRewardDist = math.huge
                local containers: { { f: Instance, rew: boolean } } = {}
                local ig = S.WS:FindFirstChild("Ignore")
                if ig then
                    local rewF = ig:FindFirstChild("Rewards")
                    local puF = ig:FindFirstChild("PowerUps")
                    if rewF then
                        table.insert(containers, { f = rewF, rew = true })
                    end
                    if puF then
                        table.insert(containers, { f = puF, rew = false })
                    end
                end
                local wRew = S.WS:FindFirstChild("Rewards")
                local wPu = S.WS:FindFirstChild("PowerUps")
                if wRew then
                    table.insert(containers, { f = wRew, rew = true })
                end
                if wPu then
                    table.insert(containers, { f = wPu, rew = false })
                end

                for _, c in ipairs(containers) do
                    for _, item in ipairs(c.f:GetChildren()) do
                        if item.Name ~= "Spawns" then
                            local part = item:IsA("BasePart") and item or item:FindFirstChildWhichIsA("BasePart", true)
                            if part then
                                local fDist = H.flatDist(part.Position, hrp.Position)
                                if ECO.remoteCollectItem(hrp, item, c.rew, fDist) and not seenItems[item] then
                                    seenItems[item] = true
                                    st.powerupsCollected += 1
                                    ECO.noteLoot(item)
                                end
                                if c.rew and fDist < 220 and fDist < bestRewardDist then
                                    bestRewardDist = fDist
                                    bestRewardPos = part.Position
                                end
                            end
                        end
                    end
                end
                st.pendingLootPos = bestRewardPos
            else
                st.pendingLootPos = nil
            end
            task.wait(0.18)
        end
        st.pendingLootPos = nil
    end)
end

local BP: { [string]: any } = {
    catalogBuilt = false,
    weaponsModule = nil,
    unlockedBySlot = {
        Primary = {},
        Secondary = {},
        Tertiary = {},
        Melee = {},
        Grenade = {},
        Perk = {},
    },
    slotOfItem = {},
    classOfItem = {},
    tierOfItem = {},
    priceOfItem = {},
    isGoldItem = {},
}

function BP.buildCatalog()
    if BP.catalogBuilt then
        return
    end
    local ms = S.RS:FindFirstChild("ModuleScripts")
    local wzMod = ms and ms:FindFirstChild("Weapons Zombies")
    if not wzMod then
        return
    end
    local ok, wz = pcall(require, wzMod)
    if not ok or type(wz) ~= "table" then
        return
    end
    BP.weaponsModule = wz
    local u0 = H.getU0(false)
    local wc = u0 and u0.weaponclasses or {}

    for tierIdx, tierTbl in ipairs(wz.Weapons or {}) do
        local tNum = tierIdx
        for _, w in ipairs(tierTbl.List or {}) do
            if w.Class ~= "Tool" then
                local slot = "Primary"
                if wc[w.Name] and wc[w.Name].Type then
                    slot = wc[w.Name].Type
                elseif
                    w.Class == "Pistol"
                    or w.Class == "Automatic Pistol"
                    or w.Class == "Hand Cannon"
                    or w.Class == "Derringer"
                    or w.Name == "Shorty"
                    or w.Name == "TAC-14"
                    or w.Name == "KS-23M"
                    or w.Name == "Double Barrel Shotgun"
                    or w.Name == "TP-82"
                then
                    slot = "Secondary"
                elseif w.Class == "Rkt. Launcher" or w.Class == "Grenade Launcher" or w.Class == "Support" then
                    slot = "Tertiary"
                elseif w.Class == "Perk" then
                    slot = "Perk"
                elseif w.Class == "Grenade" then
                    slot = "Grenade"
                end
                BP.slotOfItem[w.Name] = slot
                BP.classOfItem[w.Name] = w.Class
                BP.tierOfItem[w.Name] = (wc[w.Name] and wc[w.Name].Tier) or tNum
                BP.priceOfItem[w.Name] = w.Price or 0
                BP.isGoldItem[w.Name] = (w.Gold ~= nil and w.Gold > 0) or (tierTbl.Name == "Event Tier")
            end
        end
    end

    for _, m in ipairs(wz.Melee or {}) do
        BP.slotOfItem[m.Name] = "Melee"
        BP.classOfItem[m.Name] = m.Class
        BP.tierOfItem[m.Name] = 1
        BP.priceOfItem[m.Name] = m.Price or 50000
        BP.isGoldItem[m.Name] = false
    end

    BP.catalogBuilt = true
end

function BP.isOwned(statsFolder: Folder, itemName: string): boolean
    if not itemName or itemName == "" then
        return false
    end
    local owned = statsFolder:FindFirstChild("Owned")
    return owned ~= nil and owned:FindFirstChild(itemName) ~= nil
end

function BP.refreshUnlockedLists(): { [string]: { string } }
    BP.buildCatalog()
    local statsFolder = H.getStats()
    local out: { [string]: { string } } = {
        Primary = {},
        Secondary = {},
        Tertiary = {},
        Melee = {},
        Grenade = {},
        Perk = {},
    }
    if not statsFolder then
        return out
    end
    local owned = statsFolder:FindFirstChild("Owned")
    if owned then
        for _, c in ipairs(owned:GetChildren()) do
            local slot = BP.slotOfItem[c.Name]
            if slot and out[slot] then
                table.insert(out[slot], c.Name)
            end
        end
    end
    for _, list in pairs(out) do
        table.sort(list, function(a, b)
            local ta = BP.tierOfItem[a] or 0
            local tb = BP.tierOfItem[b] or 0
            if ta ~= tb then
                return ta > tb
            end
            return a < b
        end)
    end
    local ld = statsFolder:FindFirstChild("Loadout")
    if ld then
        for _, slotName in ipairs({ "Primary", "Secondary", "Tertiary", "Melee", "Grenade", "Perk" }) do
            local sv = ld:FindFirstChild(slotName)
            if sv and sv:IsA("StringValue") and sv.Value ~= "" then
                if st.defaultLoadout[slotName] == "" then
                    st.defaultLoadout[slotName] = sv.Value
                end
                if not table.find(out[slotName], sv.Value) then
                    table.insert(out[slotName], sv.Value)
                end
            end
        end
    end
    BP.unlockedBySlot = out
    return out
end

function BP.getPrestigeDiscount(prestige: number): number
    if prestige == 1 then
        return 0.15
    elseif prestige == 2 then
        return 0.175
    elseif prestige == 3 then
        return 0.2
    elseif prestige == 4 then
        return 0.25
    elseif prestige >= 5 then
        return 0.3
    end
    return 0
end

function BP.tryAutoBuyGuns(u0: any): string?
    BP.buildCatalog()
    local statsFolder = H.getStats()
    if not statsFolder or not BP.weaponsModule then
        return nil
    end
    local now = os.clock()
    if now - st.lastBuyAt < 1.5 then
        return nil
    end
    local tierVal = statsFolder:FindFirstChild("TierUnlocked")
    local moneyVal = statsFolder:FindFirstChild("Money")
    local presVal = statsFolder:FindFirstChild("Prestige")
    local tierUnlocked = (tierVal and tierVal:IsA("IntValue") and tierVal.Value) or 1
    local money = (moneyVal and moneyVal:IsA("IntValue") and moneyVal.Value) or 0
    local prestige = (presVal and presVal:IsA("IntValue") and presVal.Value) or 0
    local disc = BP.getPrestigeDiscount(prestige)

    local bestItem: any = nil
    for tierIdx, tierTbl in ipairs(BP.weaponsModule.Weapons or {}) do
        if tierIdx <= tierUnlocked and tierTbl.Name ~= "Event Tier" then
            for _, w in ipairs(tierTbl.List or {}) do
                if
                    w.Class ~= "Tool"
                    and not w.Gold
                    and w.Price
                    and w.Price > 0
                    and not BP.isOwned(statsFolder, w.Name)
                then
                    local cost = math.floor(w.Price * (1 - disc))
                    if money >= cost then
                        if
                            not bestItem
                            or tierIdx < bestItem.tier
                            or (tierIdx == bestItem.tier and cost < bestItem.cost)
                        then
                            bestItem = { name = w.Name, cost = cost, tier = tierIdx, slot = BP.slotOfItem[w.Name] }
                        end
                    end
                end
            end
        end
    end

    if not bestItem then
        return nil
    end
    st.lastBuyAt = now
    local curSlotGun: any = false
    if bestItem.slot == "Primary" then
        local p = u0 and u0.mala and u0.mala[1]
        curSlotGun = (p and p ~= "") and p or false
    elseif bestItem.slot == "Secondary" then
        local s = u0 and u0.mala and u0.mala[2]
        curSlotGun = (s and s ~= "") and s or false
    end
    local ok, res = pcall(function()
        return REM.Fn:InvokeServer("Purchase", bestItem.name, bestItem.name, curSlotGun)
    end)
    if ok and res == true then
        st.gunsBought += 1
        BP.refreshUnlockedLists()
        return bestItem.name
    end
    return nil
end

function BP.equipBestAttachmentsForGun(u0: any, statsFolder: Folder, slotIdx: number, gunName: string)
    if not u0 or not gunName or gunName == "" then
        return
    end
    local owned = statsFolder:FindFirstChild("Owned")
    local gunFolder = owned and owned:FindFirstChild(gunName)
    if not gunFolder then
        return
    end
    local attFolder = gunFolder:FindFirstChild("Attachments")
    local curFolder = gunFolder:FindFirstChild("CurrentAttachments")
    if not attFolder or not curFolder then
        return
    end

    local gClass = BP.classOfItem[gunName] or ""
    local isSniper = (gClass == "Sniper Rifle")
    local isTube = (TUBE_SHOTGUNS[gunName] == true)

    local function pickBest(catList: { string }, curVal: string): string
        for _, attName in ipairs(catList) do
            if attFolder:FindFirstChild(attName) then
                return attName
            end
        end
        return curVal
    end

    local function readAtt(name: string): string
        local ch = curFolder:FindFirstChild(name)
        if ch and ch:IsA("StringValue") then
            return ch.Value
        end
        return ""
    end

    local curOptic = readAtt("Optic")
    local curGrip = readAtt("Grip")
    local curBarrel = readAtt("Barrel")
    local curSide = readAtt("Side")
    local curCap = readAtt("Capacity")
    local curAmmo = readAtt("Ammunition")

    local bestOptic = if slotIdx == 1
        then pickBest(isSniper and ATT_PRIO.SniperOptic or ATT_PRIO.Optic, curOptic)
        else curOptic
    local bestGrip = if slotIdx == 1 then pickBest(ATT_PRIO.Grip, curGrip) else curGrip
    local bestBarrel = pickBest(ATT_PRIO.Barrel, curBarrel)
    local bestSide = pickBest(ATT_PRIO.Side, curSide)
    local bestAmmo = pickBest(ATT_PRIO.Ammunition, curAmmo)
    local bestCap = pickBest(isTube and ATT_PRIO.TubeCapacity or ATT_PRIO.Capacity, curCap)

    if
        bestOptic == curOptic
        and bestGrip == curGrip
        and bestBarrel == curBarrel
        and bestSide == curSide
        and bestAmmo == curAmmo
        and bestCap == curCap
    then
        return
    end

    local newTbl = {
        Optic = bestOptic,
        Grip = bestGrip,
        Barrel = bestBarrel,
        Side = bestSide,
        Capacity = bestCap,
        Ammunition = bestAmmo,
    }
    if type(u0.attachments) == "table" and u0.attachments[slotIdx] ~= nil then
        u0.attachments[slotIdx] = newTbl
    end
    if u0.f_fe then
        pcall(u0.f_fe, "Update attachments", gunName, newTbl)
    else
        pcall(function()
            REM.Ev:FireServer("Update attachments", gunName, newTbl)
        end)
    end
end

function BP.getSlotStr(ld: Folder, slotName: string, fallback: string?): string
    local ch = ld:FindFirstChild(slotName)
    if ch and ch:IsA("StringValue") and ch.Value ~= "" then
        return ch.Value
    end
    return fallback or ""
end

function BP.applyLoadoutChange(u0: any, desired: { [string]: string }): boolean
    local statsFolder = H.getStats()
    if not u0 or not statsFolder then
        return false
    end
    local ld = statsFolder:FindFirstChild("Loadout")
    if not ld or not ld:IsA("Folder") then
        return false
    end

    local mala = u0.mala or {}
    local curP = BP.getSlotStr(ld, "Primary", mala[1])
    local curS = BP.getSlotStr(ld, "Secondary", mala[2])
    local curT = BP.getSlotStr(ld, "Tertiary", mala[3])
    local curM = BP.getSlotStr(ld, "Melee", mala[4])
    local curG = BP.getSlotStr(ld, "Grenade", u0.grenade)
    local curK = BP.getSlotStr(ld, "Perk", u0.perk)

    local newP = if desired.Primary
            and desired.Primary ~= ""
            and BP.isOwned(statsFolder, desired.Primary)
        then desired.Primary
        else curP
    local newS = if desired.Secondary
            and desired.Secondary ~= ""
            and BP.isOwned(statsFolder, desired.Secondary)
        then desired.Secondary
        else curS
    local newT = if desired.Tertiary
            and desired.Tertiary ~= ""
            and BP.isOwned(statsFolder, desired.Tertiary)
        then desired.Tertiary
        else curT
    local newM = if desired.Melee
            and desired.Melee ~= ""
            and BP.isOwned(statsFolder, desired.Melee)
        then desired.Melee
        else curM
    local newG = if desired.Grenade
            and desired.Grenade ~= ""
            and BP.isOwned(statsFolder, desired.Grenade)
        then desired.Grenade
        else curG
    local newK = if desired.Perk
            and desired.Perk ~= ""
            and BP.isOwned(statsFolder, desired.Perk)
        then desired.Perk
        else curK

    if newP == curP and newS == curS and newT == curT and newM == curM and newG == curG and newK == curK then
        if st.autoEquipBestAtt then
            BP.equipBestAttachmentsForGun(u0, statsFolder, 1, newP)
            BP.equipBestAttachmentsForGun(u0, statsFolder, 2, newS)
        end
        return true
    end

    if st.autoEquipBestAtt then
        BP.equipBestAttachmentsForGun(u0, statsFolder, 1, newP)
        BP.equipBestAttachmentsForGun(u0, statsFolder, 2, newS)
    end

    local slot5 = mala[5] or ""
    if not u0.deployed then
        u0.mala = { newP, newS, newT, newM, slot5 }
        u0.grenade = newG
        u0.perk = newK
        if u0.f_updld then
            pcall(u0.f_updld, newP, newS, newT, newM, slot5, newK)
        end
        if u0.f_wg then
            pcall(u0.f_wg, newP, true)
        end
        return true
    end

    local ptsObj = statsFolder:FindFirstChild("Points")
    local pts = (ptsObj and ptsObj:IsA("IntValue") and ptsObj.Value) or 0
    if pts < 1500 or u0.downed == true then
        return false
    end

    local ok, entered = pcall(function()
        return REM.Fn:InvokeServer("Armory", "Enter")
    end)
    if not ok or entered ~= true then
        return false
    end

    u0.mala = { newP, newS, newT, newM, slot5 }
    u0.grenade = newG
    u0.perk = newK
    if u0.f_fe then
        pcall(u0.f_fe, "Update Loadout", newP, newS, newT, newM, slot5, newG, newK, "Exit")
    else
        pcall(function()
            REM.Ev:FireServer("Update Loadout", newP, newS, newT, newM, slot5, newG, newK, "Exit")
        end)
    end
    pcall(function()
        REM.Fn:InvokeServer("Armory", "Exit")
    end)
    if u0.f_updld then
        pcall(u0.f_updld, newP, newS, newT, newM, slot5, newK)
    end
    if u0.f_updtb then
        pcall(u0.f_updtb)
    end
    if u0.f_cg then
        pcall(u0.f_cg, u0.gunnaseo, u0.gunnaseo)
    end
    if u0.f_fe then
        pcall(u0.f_fe, "updategunandarms")
    end
    return true
end

function BP.getIncompleteMissions(statsFolder: Folder): { { name: string, prog: number, target: number, src: string } }
    local out = {}
    local missions = statsFolder:FindFirstChild("Missions")
    if not missions then
        return out
    end
    local order = if st.questPriority == "Season First" then { "Season", "Daily" } else { "Daily", "Season" }
    for _, catName in ipairs(order) do
        local f = missions:FindFirstChild(catName)
        if f then
            for _, m in ipairs(f:GetChildren()) do
                local p = m:FindFirstChild("Progress")
                local t = m:FindFirstChild("Target")
                if p and p:IsA("IntValue") and t and t:IsA("IntValue") and p.Value < t.Value then
                    table.insert(out, { name = m.Name, prog = p.Value, target = t.Value, src = catName })
                end
            end
        end
    end
    return out
end

function BP.findBestUnlockedForQuest(statsFolder: Folder, questName: string): (string?, number)
    local list = QUEST_TIERS[questName]
    if not list then
        return nil, 1
    end
    for _, gunName in ipairs(list) do
        if BP.isOwned(statsFolder, gunName) then
            local sl = BP.slotOfItem[gunName]
            local slotIdx = if sl == "Secondary" then 2 elseif sl == "Tertiary" then 3 else 1
            return gunName, slotIdx
        end
    end
    return nil, 1
end

function BP.stepBattlePass()
    BP.buildCatalog()
    local statsFolder = H.getStats()
    local u0 = H.getU0(false)
    if not statsFolder or not u0 then
        return
    end

    if st.autoBuyGuns then
        local bought = BP.tryAutoBuyGuns(u0)
        if bought and UI.window then
            pcall(function()
                UI.window:Notify({ title = "Progression", content = "Bought " .. bought, duration = 2.5 })
            end)
        end
    end

    if st.autoEquipBestAtt and u0.mala then
        if u0.mala[1] then
            BP.equipBestAttachmentsForGun(u0, statsFolder, 1, u0.mala[1])
        end
        if u0.mala[2] then
            BP.equipBestAttachmentsForGun(u0, statsFolder, 2, u0.mala[2])
        end
    end

    if not st.autoQuestMode then
        st.preferredCombatSlot = 1
        st.questMeleeMode = false
        st.questExplosiveMode = false
        st.questSoulSphereMode = false
        st.activeQuestLabel = "Manual / Default"
        st.activeQuestPct = 0
        st.activeQuestText = "Default Loadout"
        UI.updateQuestText("Quest Mode: OFF", "Using Default Loadout")
        return
    end

    local inc = BP.getIncompleteMissions(statsFolder)
    local chosenQuest: any = nil
    local chosenGun: string? = nil
    local chosenSlot = 1
    local meleeQuest: any = nil
    local soulQuest: any = nil

    if st.questPriority == "Guns First" then
        for _, q in ipairs(inc) do
            if QUEST_TIERS[q.name] then
                local g, s = BP.findBestUnlockedForQuest(statsFolder, q.name)
                if g then
                    chosenQuest = q
                    chosenGun = g
                    chosenSlot = s
                    break
                end
            elseif q.name == "Melee" and not meleeQuest then
                meleeQuest = q
            elseif q.name == "Soul Sphere" and not soulQuest then
                soulQuest = q
            end
        end
    else
        for _, q in ipairs(inc) do
            if QUEST_TIERS[q.name] then
                local g, s = BP.findBestUnlockedForQuest(statsFolder, q.name)
                if g then
                    chosenQuest = q
                    chosenGun = g
                    chosenSlot = s
                    break
                end
            elseif q.name == "Melee" then
                meleeQuest = q
                break
            elseif q.name == "Soul Sphere" and not soulQuest then
                soulQuest = q
            end
        end
    end

    if chosenQuest and chosenGun then
        st.questMeleeMode = false
        st.questSoulSphereMode = false
        st.questExplosiveMode = (chosenQuest.name == "Explosive")
        st.preferredCombatSlot = chosenSlot

        local desired = table.clone(st.defaultLoadout)
        if chosenSlot == 1 then
            desired.Primary = chosenGun
        elseif chosenSlot == 2 then
            desired.Secondary = chosenGun
        elseif chosenSlot == 3 then
            desired.Tertiary = chosenGun
        end
        BP.applyLoadoutChange(u0, desired)

        local lbl = string.format("%s (%s %d/%d)", chosenQuest.name, chosenGun, chosenQuest.prog, chosenQuest.target)
        st.activeQuestLabel = lbl
        st.activeQuestPct = (chosenQuest.prog / math.max(chosenQuest.target, 1)) * 100
        st.activeQuestText = string.format("%s: %d/%d", chosenQuest.name, chosenQuest.prog, chosenQuest.target)
        UI.updateQuestText(
            "Active Quest: " .. chosenQuest.name,
            string.format("%s · %d / %d (%s)", chosenGun, chosenQuest.prog, chosenQuest.target, chosenQuest.src)
        )
    elseif meleeQuest then
        st.questMeleeMode = true
        st.questExplosiveMode = false
        st.questSoulSphereMode = false
        st.preferredCombatSlot = 4
        BP.applyLoadoutChange(u0, st.defaultLoadout)
        local mName = (u0.mala and u0.mala[4]) or "Melee"
        local lbl = string.format("Melee (%s %d/%d)", mName, meleeQuest.prog, meleeQuest.target)
        st.activeQuestLabel = lbl
        st.activeQuestPct = (meleeQuest.prog / math.max(meleeQuest.target, 1)) * 100
        st.activeQuestText = string.format("Melee: %d/%d", meleeQuest.prog, meleeQuest.target)
        UI.updateQuestText(
            "Active Quest: Melee",
            string.format("%s · %d / %d (%s)", mName, meleeQuest.prog, meleeQuest.target, meleeQuest.src)
        )
    elseif soulQuest then
        st.questMeleeMode = false
        st.questExplosiveMode = false
        st.questSoulSphereMode = true
        st.preferredCombatSlot = 1
        BP.applyLoadoutChange(u0, st.defaultLoadout)
        local lbl = string.format("Soul Sphere (%d/%d)", soulQuest.prog, soulQuest.target)
        st.activeQuestLabel = lbl
        st.activeQuestPct = (soulQuest.prog / math.max(soulQuest.target, 1)) * 100
        st.activeQuestText = string.format("Soul Sphere: %d/%d", soulQuest.prog, soulQuest.target)
        UI.updateQuestText(
            "Active Quest: Soul Sphere",
            string.format("%d / %d (%s)", soulQuest.prog, soulQuest.target, soulQuest.src)
        )
    else
        st.questMeleeMode = false
        st.questExplosiveMode = false
        st.questSoulSphereMode = false
        st.preferredCombatSlot = 1
        BP.applyLoadoutChange(u0, st.defaultLoadout)
        st.activeQuestLabel = "All Complete · Default"
        st.activeQuestPct = 100
        st.activeQuestText = "All Quests Done"
        UI.updateQuestText("All Missions Complete", "Restored Default Loadout")
    end
end

function BP.startLoop()
    st.bpGen += 1
    local myGen = st.bpGen
    task.spawn(function()
        while not st.destroyed and st.bpGen == myGen do
            pcall(BP.stepBattlePass)
            task.wait(2.5)
        end
    end)
end

local CMB = {}

function CMB.getSlotInt(slot: Instance?, childName: string): number
    if not slot then
        return 0
    end
    local obj = slot:FindFirstChild(childName)
    if obj and obj:IsA("ValueBase") then
        return tonumber((obj :: any).Value) or 0
    end
    return 0
end

function CMB.hasSlotAmmo(slot: Instance?): boolean
    return CMB.getSlotInt(slot, "Ammo_Loaded") > 0 or CMB.getSlotInt(slot, "Ammo_Stored") > 0
end

function CMB.getBarrelPos(u0: any, fallback: Vector3): Vector3
    if u0 and u0.t then
        local barrel = u0.t:FindFirstChild("Barrel")
        if barrel and barrel:IsA("BasePart") then
            return barrel.Position
        end
    end
    return fallback
end

function CMB.pickHitPart(z: Model, fromPos: Vector3, char: Model): (BasePart?, boolean)
    local headPart = z:FindFirstChild("Head")
    if headPart and headPart:IsA("BasePart") then
        if
            H.hasClearLOS(fromPos, headPart.Position, char)
            or H.hasClearLOS(fromPos, headPart.Position + Vector3.new(0, 0.25, 0), char)
        then
            return headPart, true
        end
    end
    for _, pName in ipairs({ "UpperTorso", "LowerTorso", "HumanoidRootPart", "Torso" }) do
        local part = z:FindFirstChild(pName)
        if part and part:IsA("BasePart") and H.hasClearLOS(fromPos, part.Position, char) then
            return part, false
        end
    end
    return nil, false
end

function CMB.computeBallisticAim(headPos: Vector3, targetPos: Vector3, targetVel: Vector3, weaponName: string): Vector3
    local stats = LAUNCHER_STATS[weaponName] or { speed = 500, gravity = 196.2, radius = 16 }
    local dist = (targetPos - headPos).Magnitude
    local t = math.clamp(dist / math.max(stats.speed, 100), 0.01, 1.0)
    local leadPos = targetPos + Vector3.new(targetVel.X, 0, targetVel.Z) * t
    local dropComp = 0.5 * stats.gravity * (t * t)
    return leadPos + Vector3.new(0, dropComp, 0)
end

function CMB.findLauncherTarget(targets: { any }, myPos: Vector3, bossTarget: any): (Vector3?, Vector3?, number)
    if #targets == 0 then
        return nil, nil, 0
    end
    local bestCenter: Vector3? = nil
    local bestVel = Vector3.zero
    local bestScore = 0
    for i, a in ipairs(targets) do
        if not a.isBoss and a.part and a.part.Parent and a.dist >= 13 and a.dist <= 105 then
            local zCnt = 0
            local sum = Vector3.zero
            local velSum = Vector3.zero
            for _, b in ipairs(targets) do
                if
                    not b.isBoss
                    and b.part
                    and b.part.Parent
                    and (b.part.Position - a.part.Position).Magnitude <= 20
                then
                    zCnt += 1
                    local hrpB = b.model:FindFirstChild("HumanoidRootPart")
                    local posB = if hrpB and hrpB:IsA("BasePart") then hrpB.Position else b.part.Position
                    sum += posB
                    velSum += b.part.AssemblyLinearVelocity
                end
            end
            local bossBonus = if bossTarget
                    and bossTarget.part
                    and bossTarget.part.Parent
                    and (bossTarget.part.Position - a.part.Position).Magnitude <= 20
                then 2
                else 0
            local hpBonus = if a.hum.MaxHealth >= 350 then 1 else 0
            local totalScore = zCnt + bossBonus + hpBonus
            if totalScore > bestScore and zCnt > 0 then
                local ctr = sum / zCnt
                if H.flatDist(ctr, myPos) >= 13 then
                    bestScore = totalScore
                    bestCenter = ctr
                    bestVel = velSum / zCnt
                end
            end
        end
        if i > 14 then
            break
        end
    end
    if bestCenter then
        return bestCenter, bestVel, bestScore
    end
    if
        bossTarget
        and bossTarget.part
        and bossTarget.part.Parent
        and bossTarget.dist >= 14
        and bossTarget.dist <= 105
    then
        local bHrp = bossTarget.model:FindFirstChild("HumanoidRootPart")
        local bPos = if bHrp and bHrp:IsA("BasePart") then bHrp.Position else bossTarget.part.Position
        return bPos, bossTarget.part.AssemblyLinearVelocity, 2
    end
    for _, a in ipairs(targets) do
        if a.part and a.part.Parent and a.dist >= 14 and a.dist <= 95 then
            local aHrp = a.model:FindFirstChild("HumanoidRootPart")
            local aPos = if aHrp and aHrp:IsA("BasePart") then aHrp.Position else a.part.Position
            return aPos, a.part.AssemblyLinearVelocity, 1
        end
    end
    return nil, nil, 0
end

function CMB.switchSlot(u0: any, slotIdx: number): boolean
    if not u0 or not u0.f_ce then
        return false
    end
    if u0.gunnaseo == slotIdx and u0.ce_in_action ~= true then
        return true
    end
    local waitCe = os.clock() + 0.85
    while (u0.ce_in_action == true or u0.changinggun == true) and os.clock() < waitCe do
        S.Run.Heartbeat:Wait()
    end
    if u0.ce_in_action == true then
        return false
    end
    u0.reloading = false
    u0.bolting = false
    u0.throwing = false
    u0.free = true
    task.spawn(function()
        pcall(u0.f_ce, slotIdx)
    end)
    local deadline = os.clock() + 1.15
    while (u0.gunnaseo ~= slotIdx or u0.ce_in_action == true) and os.clock() < deadline do
        S.Run.Heartbeat:Wait()
    end
    if u0.gunnaseo == slotIdx and u0.f_fe then
        pcall(u0.f_fe, "updategunandarms")
    end
    return u0.gunnaseo == slotIdx and u0.ce_in_action ~= true
end

function CMB.tryAutoGrenade(u0: any, char: Model, headPos: Vector3, myPos: Vector3, targets: { any }, bossTarget: any)
    if not st.autoGrenade or not u0 or not u0.ammo or not u0.ammo.G then
        return
    end
    if (tonumber(u0.ammo.G.Value) or 0) <= 0 then
        return
    end
    local now = os.clock()
    if now - st.lastGrenadeAt < 2.8 then
        return
    end
    local gName = u0.grenade
    if not gName or gName == "" or gName == "Flashbang" then
        return
    end
    local gStat = u0.gmodule and u0.gmodule.Stats and u0.gmodule.Stats[gName]
    if not gStat or (tonumber(gStat.Damage) or 0) <= 0 then
        return
    end

    local throwPos: Vector3? = nil
    local throwVel = Vector3.zero
    local rad = tonumber(gStat.Radius) or 20
    local bestCnt = 0
    for i, a in ipairs(targets) do
        if not a.isBoss and a.part and a.part.Parent and H.flatDist(a.part.Position, myPos) <= 44 then
            local cnt = 0
            local sum = Vector3.zero
            local vSum = Vector3.zero
            for _, b in ipairs(targets) do
                if
                    not b.isBoss
                    and b.part
                    and b.part.Parent
                    and (b.part.Position - a.part.Position).Magnitude <= rad
                then
                    cnt += 1
                    local hrpB = b.model:FindFirstChild("HumanoidRootPart")
                    sum += (if hrpB and hrpB:IsA("BasePart") then hrpB.Position else b.part.Position)
                    vSum += b.part.AssemblyLinearVelocity
                end
            end
            if cnt > bestCnt then
                local c = sum / cnt
                if H.flatDist(c, myPos) >= 10 then
                    bestCnt = cnt
                    throwPos = c
                    throwVel = vSum / cnt
                end
            end
        end
        if i > 12 then
            break
        end
    end

    if
        not throwPos
        and bossTarget
        and bossTarget.part
        and bossTarget.part.Parent
        and H.flatDist(bossTarget.part.Position, myPos) <= 46
    then
        throwPos = bossTarget.part.Position
        throwVel = bossTarget.part.AssemblyLinearVelocity
    end

    if not throwPos then
        for _, a in ipairs(targets) do
            if a.part and a.part.Parent then
                local d = H.flatDist(a.part.Position, myPos)
                if d >= 10 and d <= 38 then
                    local hrpA = a.model:FindFirstChild("HumanoidRootPart")
                    throwPos = if hrpA and hrpA:IsA("BasePart") then hrpA.Position else a.part.Position
                    throwVel = a.part.AssemblyLinearVelocity
                    break
                end
            end
        end
    end

    if not throwPos then
        return
    end

    st.lastGrenadeAt = now
    if gStat.Adhesive or gStat.Impact then
        pcall(function()
            REM.EvF:FireServer({
                ModelType = "Character",
                PlayerName = lp.Name,
                WeaponName = gName,
                Model = char,
                SourcePart = u0.head,
                SourcePos = headPos,
                TargetPos = throwPos,
            })
        end)
        VIS.spawnBulletLine(headPos, throwPos, Color3.fromRGB(255, 165, 45))
    else
        local lead = throwPos + Vector3.new(throwVel.X, 0, throwVel.Z) * 1.15
        local delta = lead - headPos
        local dist = delta.Magnitude
        local aimUp = lead + Vector3.new(0, dist * 0.14, 0)
        local aimDelta = aimUp - headPos
        if aimDelta.Magnitude > 0.05 then
            local dir = aimDelta.Unit
            if u0.f_fe then
                pcall(u0.f_fe, "Grenade", dir)
            else
                pcall(function()
                    REM.Ev:FireServer("Grenade", dir)
                end)
            end
            VIS.spawnBulletLine(headPos, lead, Color3.fromRGB(255, 165, 45))
        end
    end
end

function CMB.scanTargets(char: Model, headPos: Vector3, myPos: Vector3, refDir: Vector3)
    local zFolder = S.WS:FindFirstChild("Zombies")
    local visibleTargets: { any } = {}
    local blockedCount = 0
    local bossModel, bossAlive = H.getBossModel()
    local meleeFocus = st.questMeleeMode == true and not bossAlive

    if zFolder then
        for _, z in ipairs(zFolder:GetChildren()) do
            if z:IsA("Model") and z ~= bossModel then
                local zHum = z:FindFirstChildOfClass("Humanoid")
                if zHum and zHum.Health > 0 then
                    local hitPart, hasHeadLOS = CMB.pickHitPart(z, headPos, char)
                    if hitPart then
                        local d = (hitPart.Position - myPos).Magnitude
                        local flatTo = H.flatUnit(hitPart.Position - myPos)
                        local dotVal = if refDir.Magnitude > 0.05 and flatTo.Magnitude > 0.05
                            then math.clamp(refDir:Dot(flatTo), -1, 1)
                            else 1
                        local angleDeg = math.deg(math.acos(dotVal))
                        local toMe = H.flatUnit(myPos - hitPart.Position)
                        local vel = hitPart.AssemblyLinearVelocity
                        local approach = if toMe.Magnitude > 0.05
                            then math.max(0, H.flatUnit(vel):Dot(toMe) * vel.Magnitude)
                            else 0
                        local chasingBonus = if d < 32 then math.min(approach * 0.7, 18) else 0
                        local urgentClose = if d < 16 then (16 - d) * 3.5 else 0
                        local zn = z:FindFirstChild("ZombieName")
                        local zType = (zn and zn:IsA("StringValue") and zn.Value) or ""
                        local specBonus = SPECIAL_BONUS[zType] or 0
                        if zType == "Boomer" and d > 32 then
                            specBonus = 8
                        end
                        local lowHpBonus = 0
                        if st.smartFocus then
                            local hpRatio = if zHum.MaxHealth > 0 then (zHum.Health / zHum.MaxHealth) else 1
                            if zHum.Health <= 45 or hpRatio <= 0.35 then
                                lowHpBonus = 12
                            end
                        end
                        local headBonus = if hasHeadLOS then 12 else 0
                        local bossPeel = if bossAlive
                                and d > 24
                                and zType ~= "Boomer"
                                and zType ~= "Parasite"
                            then 500
                            else 0
                        local score = if meleeFocus
                            then (d - lowHpBonus - urgentClose)
                            else (
                                (angleDeg * 0.8)
                                + (d * 0.5)
                                - chasingBonus
                                - urgentClose
                                - specBonus
                                - lowHpBonus
                                - headBonus
                                + bossPeel
                            )
                        table.insert(visibleTargets, {
                            model = z,
                            modelName = z.Name,
                            part = hitPart,
                            hum = zHum,
                            dist = d,
                            score = score,
                            isBoss = false,
                            hasHeadLOS = hasHeadLOS,
                        })
                    else
                        blockedCount += 1
                    end
                end
            end
        end
    end

    local bossTarget: any = nil
    if bossAlive and bossModel then
        local bHum = bossModel:FindFirstChildOfClass("Humanoid")
        if bHum then
            local bPart, bHeadLOS = CMB.pickHitPart(bossModel, headPos, char)
            if bPart then
                local bd = (bPart.Position - myPos).Magnitude
                bossTarget = {
                    model = bossModel,
                    modelName = bossModel.Name,
                    part = bPart,
                    hum = bHum,
                    dist = bd,
                    score = 120 + bd * 0.4,
                    isBoss = true,
                    hasHeadLOS = bHeadLOS,
                }
                table.insert(visibleTargets, bossTarget)
            else
                blockedCount += 1
            end
        end
    end

    table.sort(visibleTargets, function(a, b)
        return a.score < b.score
    end)

    return visibleTargets, #visibleTargets + blockedCount, bossTarget
end

function CMB.start()
    st.gen += 1
    local myGen = st.gen
    task.spawn(function()
        local lastShotAt = 0
        local lastSwapAt = 0
        local lastScanAt = 0
        local cachedTargets: { any } = {}
        local cachedTotalAlive = 0
        local cachedBossTarget: any = nil
        local lockedTarget: any = nil

        while st.autoFarm and not st.destroyed and st.gen == myGen do
            local u0 = H.getU0(false)
            H.clearStuckFlags(u0)
            local char = lp.Character
            local head = char and char:FindFirstChild("Head")
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            local hum = char and char:FindFirstChildOfClass("Humanoid")

            if
                not u0
                or not u0.deployed
                or not head
                or not head:IsA("BasePart")
                or not hrp
                or not hrp:IsA("BasePart")
                or not hum
                or hum.Health <= 0
            then
                st.aimPos = nil
                lockedTarget = nil
                task.wait(0.2)
                continue
            end

            if not u0.f then
                u0 = H.getU0(true)
                if not u0 then
                    task.wait(0.15)
                    continue
                end
            end

            local mod = u0.module or {}
            local gunName = (u0.mala and u0.gunnaseo and u0.mala[u0.gunnaseo]) or "Weapon"
            local isRocket = (mod.Rocket == true) or (ROCKET_WEAPONS[gunName] == true)
            local isSupportSlot = (SUPPORT_WEAPONS[gunName] == true) or (mod.DroppableBox == true)
            local isMeleeSlot = (u0.gunnaseo == 4)
            local rpm = if isRocket
                then math.max(tonumber(mod.rpm) or 120, 120)
                else (tonumber(mod.rpm) or (isMeleeSlot and 240 or 450))
            local minInterval = math.max((60 / math.max(rpm, 1)) + st.extraDelay, isRocket and 0.22 or 0.008)

            if st.instantReload and not isMeleeSlot and not isSupportSlot then
                ECO.tryInstantReload(u0, false)
            end

            local ld = u0._stats and u0._stats:FindFirstChild("Loadout")
            local pSlot = ld and ld:FindFirstChild("Primary")
            local sSlot = ld and ld:FindFirstChild("Secondary")
            local tSlot = ld and ld:FindFirstChild("Tertiary")
            local mSlot = ld and ld:FindFirstChild("Melee")
            local magVal = (u0.ammo and u0.ammo.Mag and tonumber(u0.ammo.Mag.Value)) or 1
            local storedVal = (u0.ammo and u0.ammo.Stored and tonumber(u0.ammo.Stored.Value)) or 0
            local desiredBaseSlot = if st.questMeleeMode and not cachedBossTarget
                then 4
                elseif st.preferredCombatSlot == 3 and not cachedBossTarget then 3
                elseif st.preferredCombatSlot == 2 then 2
                else 1

            if desiredBaseSlot == 3 and tSlot then
                if not CMB.hasSlotAmmo(tSlot) then
                    if st.autoAmmo and ECO.triggerArmoryRefill(u0) then
                        ECO.tryInstantReload(u0, true)
                        task.wait(0.05)
                    else
                        desiredBaseSlot = 1
                    end
                end
            elseif desiredBaseSlot == 2 and sSlot then
                if not CMB.hasSlotAmmo(sSlot) then
                    if st.autoAmmo and ECO.triggerArmoryRefill(u0) then
                        ECO.tryInstantReload(u0, true)
                        task.wait(0.05)
                    else
                        desiredBaseSlot = 1
                    end
                end
            end

            if isSupportSlot and not st.swappingSlot then
                local fallbackSlot = if desiredBaseSlot ~= 3 then desiredBaseSlot else 1
                if os.clock() - lastSwapAt > 0.35 then
                    lastSwapAt = os.clock()
                    CMB.switchSlot(u0, fallbackSlot)
                    continue
                end
            end

            if not st.swappingSlot and u0.gunnaseo ~= desiredBaseSlot and os.clock() - lastSwapAt > 0.6 then
                local canDesired = true
                if desiredBaseSlot == 1 and pSlot then
                    canDesired = CMB.hasSlotAmmo(pSlot)
                end
                if canDesired then
                    lastSwapAt = os.clock()
                    CMB.switchSlot(u0, desiredBaseSlot)
                    continue
                end
            end

            if not isMeleeSlot and not isSupportSlot and magVal <= 0 then
                if storedVal > 0 then
                    ECO.tryInstantReload(u0, true)
                    S.Run.Heartbeat:Wait()
                    continue
                elseif st.autoAmmo and ECO.triggerArmoryRefill(u0) then
                    ECO.tryInstantReload(u0, true)
                    task.wait(0.05)
                    continue
                elseif u0.gunnaseo ~= 2 and CMB.hasSlotAmmo(sSlot) and os.clock() - lastSwapAt > 0.75 then
                    lastSwapAt = os.clock()
                    CMB.switchSlot(u0, 2)
                    continue
                elseif u0.gunnaseo ~= 4 then
                    lastSwapAt = os.clock()
                    CMB.switchSlot(u0, 4)
                    continue
                else
                    task.wait(0.15)
                    continue
                end
            end

            local now = os.clock()
            local myPos = hrp.Position
            local instaOn = H.getActiveBuffs(u0)
            local refDir = H.flatUnit(hrp.CFrame.LookVector)
            local needRescan = (now - lastScanAt >= 0.04)
                or (
                    lockedTarget ~= nil
                    and (not lockedTarget.model or not lockedTarget.model.Parent or lockedTarget.hum.Health <= 0)
                )

            if needRescan then
                lastScanAt = now
                cachedTargets, cachedTotalAlive, cachedBossTarget = CMB.scanTargets(char, head.Position, myPos, refDir)
            end

            if cachedTotalAlive == 0 then
                st.aimPos = nil
                lockedTarget = nil
                local pStored = CMB.getSlotInt(pSlot, "Ammo_Stored")
                local pNet = CMB.getSlotInt(pSlot, "Net_Loaded")
                local ptsObj = u0._stats and u0._stats:FindFirstChild("Points")
                local ptsVal = if ptsObj and ptsObj:IsA("ValueBase") then tonumber((ptsObj :: any).Value) or 0 else 0
                if st.autoAmmo and pSlot and pNet > 0 and pStored <= math.max(150, pNet * 1.5) and ptsVal >= 2000 then
                    ECO.triggerArmoryRefill(u0)
                end
                task.wait(0.12)
                continue
            end

            local tSlotStr = if tSlot and tSlot:IsA("StringValue") then tSlot.Value else ""
            local tertName = (u0.mala and u0.mala[3]) or tSlotStr
            local isTertSupport = SUPPORT_WEAPONS[tertName] == true
            local isTertRocket = ROCKET_WEAPONS[tertName] == true

            if
                st.autoSupport
                and isTertSupport
                and not st.swappingSlot
                and CMB.hasSlotAmmo(tSlot)
                and (now - st.lastSupportAt >= 12.0)
            then
                local needMed = (tertName == "Medical Box") and (hum.Health <= hum.MaxHealth * 0.65)
                local pStored = CMB.getSlotInt(pSlot, "Ammo_Stored")
                local pNet = CMB.getSlotInt(pSlot, "Net_Loaded")
                local needAmmoBox = (tertName == "Ammo Box") and pSlot ~= nil and pNet > 0 and (pStored <= pNet * 2)
                if needMed or needAmmoBox then
                    local prevSlot = tonumber(u0.gunnaseo) or 1
                    st.swappingSlot = true
                    st.lastSupportAt = now
                    pcall(function()
                        if CMB.switchSlot(u0, 3) then
                            ECO.tryInstantReload(u0, true)
                            task.wait(0.12)
                            pcall(function()
                                REM.Ev:FireServer("Drop Box")
                            end)
                            task.wait(0.12)
                            CMB.switchSlot(u0, prevSlot)
                        end
                    end)
                    st.swappingSlot = false
                    lastSwapAt = os.clock()
                    continue
                end
            end

            if
                st.autoRpg
                and isTertRocket
                and not st.questExplosiveMode
                and not st.questMeleeMode
                and desiredBaseSlot ~= 3
                and not st.swappingSlot
                and not instaOn
                and CMB.hasSlotAmmo(tSlot)
                and (now - st.lastRpgAt >= 3.2)
            then
                local ctr, ctrVel = CMB.findLauncherTarget(cachedTargets, myPos, cachedBossTarget)
                if ctr then
                    local prevSlot = tonumber(u0.gunnaseo) or 1
                    st.swappingSlot = true
                    pcall(function()
                        if CMB.switchSlot(u0, 3) then
                            if
                                u0.ammo
                                and u0.ammo.Mag
                                and u0.ammo.Mag.Value <= 0
                                and u0.ammo.Stored
                                and u0.ammo.Stored.Value > 0
                            then
                                ECO.tryInstantReload(u0, true)
                                local rWait = os.clock() + 0.35
                                while u0.ammo.Mag.Value <= 0 and os.clock() < rWait do
                                    S.Run.Heartbeat:Wait()
                                end
                            end
                            local canFire = (u0.ammo and u0.ammo.Mag and u0.ammo.Mag.Value > 0)
                                or (CMB.getSlotInt(tSlot, "Ammo_Loaded") > 0)
                            if canFire then
                                local fireAim = CMB.computeBallisticAim(
                                    head.Position,
                                    ctr :: Vector3,
                                    ctrVel or Vector3.zero,
                                    tertName
                                )
                                st.lastRpgAt = os.clock()
                                st.aimPos = fireAim
                                st.aimUpdatedAt = os.clock()
                                local muzzle = CMB.getBarrelPos(u0, head.Position)
                                REM.EvF:FireServer({
                                    ModelType = "Character",
                                    PlayerName = lp.Name,
                                    WeaponName = tertName,
                                    Model = char,
                                    SourcePart = head,
                                    SourcePos = head.Position,
                                    TargetPos = fireAim,
                                    SourceVelocity = Vector3.new(),
                                    TargetVelocity = Vector3.new(),
                                })
                                VIS.spawnBulletLine(muzzle, fireAim, Color3.fromRGB(255, 115, 45))
                                task.wait(0.08)
                            end
                            CMB.switchSlot(u0, prevSlot)
                        end
                    end)
                    st.swappingSlot = false
                    lastSwapAt = os.clock()
                    lastScanAt = 0
                    continue
                end
            end

            CMB.tryAutoGrenade(u0, char, head.Position, myPos, cachedTargets, cachedBossTarget)

            local meleeRange = 8.0
            if isMeleeSlot and mSlot then
                local rr = mSlot:FindFirstChild("RaycastRange")
                if rr and rr:IsA("ValueBase") then
                    meleeRange = tonumber((rr :: any).Value) or 8.0
                end
            end

            local primaryTgt: any = nil
            if isMeleeSlot then
                for _, cand in ipairs(cachedTargets) do
                    if
                        not cand.isBoss
                        and cand.part
                        and cand.part.Parent
                        and cand.hum.Health > 0
                        and cand.dist <= (meleeRange - 0.25)
                    then
                        primaryTgt = cand
                        break
                    end
                end
            end

            if
                not primaryTgt
                and st.stickyTarget
                and lockedTarget
                and lockedTarget.model
                and lockedTarget.model.Parent
                and lockedTarget.hum
                and lockedTarget.hum.Health > 0
            then
                local lPart, lHead = CMB.pickHitPart(lockedTarget.model, head.Position, char)
                if lPart then
                    local lDist = (lPart.Position - myPos).Magnitude
                    local urgentMob = nil
                    if lockedTarget.isBoss then
                        for _, cand in ipairs(cachedTargets) do
                            if
                                not cand.isBoss
                                and cand.dist <= 18
                                and cand.part
                                and cand.part.Parent
                                and cand.hum.Health > 0
                            then
                                urgentMob = cand
                                break
                            end
                        end
                    end
                    if urgentMob then
                        primaryTgt = urgentMob
                    else
                        lockedTarget.part = lPart
                        lockedTarget.hasHeadLOS = lHead
                        lockedTarget.dist = lDist
                        primaryTgt = lockedTarget
                    end
                end
            end

            if not primaryTgt and #cachedTargets > 0 then
                for _, cand in ipairs(cachedTargets) do
                    if cand.part and cand.part.Parent and cand.hum.Health > 0 then
                        primaryTgt = cand
                        break
                    end
                end
            end

            lockedTarget = primaryTgt
            if primaryTgt and primaryTgt.part then
                st.aimPos = primaryTgt.part.Position
                st.aimUpdatedAt = now
            else
                st.aimPos = nil
            end

            if primaryTgt and not isSupportSlot and (now - lastShotAt >= minInterval) then
                if now - lastShotAt > minInterval * 1.5 then
                    lastShotAt = now - minInterval
                end
                local shotsThisFrame = if isMeleeSlot or isRocket
                    then 1
                    else math.min(3, math.floor((now - lastShotAt) / minInterval))
                local muzzlePos = CMB.getBarrelPos(u0, head.Position)

                for _ = 1, shotsThisFrame do
                    if not primaryTgt.part or not primaryTgt.part.Parent or primaryTgt.hum.Health <= 0 then
                        lockedTarget = nil
                        lastScanAt = 0
                        break
                    end
                    lastShotAt += minInterval
                    local hitPartName = if primaryTgt.hasHeadLOS then "Head" else primaryTgt.part.Name

                    if isMeleeSlot then
                        if primaryTgt.dist <= (meleeRange - 0.2) then
                            pcall(function()
                                REM.Ev:FireServer(
                                    u0.f,
                                    head.Position,
                                    { { primaryTgt.modelName, hitPartName, CFrame.new() } },
                                    tick()
                                )
                            end)
                        end
                        break
                    elseif isRocket then
                        if primaryTgt.dist <= 115 then
                            local zHrp = primaryTgt.model:FindFirstChild("HumanoidRootPart")
                            local aimBase = if zHrp and zHrp:IsA("BasePart")
                                then zHrp.Position
                                else primaryTgt.part.Position
                            local fireAim = CMB.computeBallisticAim(
                                head.Position,
                                aimBase,
                                primaryTgt.part.AssemblyLinearVelocity,
                                gunName
                            )
                            st.aimPos = fireAim
                            st.aimUpdatedAt = now
                            pcall(function()
                                REM.EvF:FireServer({
                                    ModelType = "Character",
                                    PlayerName = lp.Name,
                                    WeaponName = gunName,
                                    Model = char,
                                    SourcePart = head,
                                    SourcePos = head.Position,
                                    TargetPos = fireAim,
                                    SourceVelocity = Vector3.new(),
                                    TargetVelocity = Vector3.new(),
                                })
                            end)
                            VIS.spawnBulletLine(muzzlePos, fireAim, Color3.fromRGB(255, 120, 45))
                        end
                        break
                    else
                        local shootKey = u0.f
                        if shootKey then
                            local pellets = math.max(1, tonumber(mod.pellets) or 1)
                            local hits = {}
                            for _ = 1, pellets do
                                table.insert(hits, { primaryTgt.modelName, hitPartName, CFrame.new() })
                            end
                            pcall(function()
                                REM.Ev:FireServer(shootKey, head.Position, hits, tick())
                            end)
                            if u0.f_fb and mod.tracer then
                                pcall(
                                    u0.f_fb,
                                    primaryTgt.part.Position,
                                    BrickColor.new(mod.tracer),
                                    muzzlePos,
                                    primaryTgt.dist
                                )
                            end
                            if u0.f_mf then
                                pcall(u0.f_mf)
                            end
                            VIS.spawnBulletLine(
                                muzzlePos,
                                primaryTgt.part.Position,
                                primaryTgt.isBoss and Color3.fromRGB(220, 90, 255)
                                    or (instaOn and Color3.fromRGB(255, 65, 65) or Color3.fromRGB(255, 225, 80))
                            )
                        end
                    end
                end

                if st.instantReload and not isMeleeSlot and u0.ammo and u0.ammo.Mag and u0.ammo.Mag.Value <= 1 then
                    ECO.tryInstantReload(u0, true)
                end
            end

            S.Run.Heartbeat:Wait()
        end
        st.aimPos = nil
    end)
end

local WH = {}

function WH.getReqFn(): any
    local g: any = (getgenv and getgenv()) or _G
    local synTbl = rawget(g, "syn")
    local httpTbl = rawget(g, "http")
    return rawget(g, "request")
        or rawget(g, "http_request")
        or (type(synTbl) == "table" and synTbl.request)
        or (type(httpTbl) == "table" and httpTbl.request)
end

function WH.sendReport(manual: boolean?): boolean
    local url = tostring(st.webhookUrl or "")
    if url == "" or not string.find(url, "https://", 1, true) then
        return false
    end
    local reqFn = WH.getReqFn()
    if not reqFn then
        return false
    end

    local statsFolder = H.getStats()
    local ls = lp:FindFirstChild("leaderstats")
    local killsVal = (ls and ls:FindFirstChild("Kills")) or (statsFolder and statsFolder:FindFirstChild("Kills"))
    local curKills = if killsVal and killsVal:IsA("ValueBase") then tonumber((killsVal :: any).Value) or 0 else 0
    local moneyVal = statsFolder and statsFolder:FindFirstChild("Money")
    local curMoney = if moneyVal and moneyVal:IsA("IntValue") then moneyVal.Value else 0
    local expVal = statsFolder and statsFolder:FindFirstChild("Experience")
    local curExp = if expVal and expVal:IsA("IntValue") then expVal.Value else 0

    if not st.startKills then
        st.startKills = curKills
    end
    if not st.startMoney then
        st.startMoney = curMoney
    end
    if not st.startExp then
        st.startExp = curExp
    end

    local elapsedSec = math.max(os.clock() - st.sessionStart, 1)
    local elapsedMin = elapsedSec / 60
    local hrs = math.floor(elapsedSec / 3600)
    local mins = math.floor((elapsedSec % 3600) / 60)
    local secs = math.floor(elapsedSec % 60)
    local uptimeStr = string.format("%02d:%02d:%02d", hrs, mins, secs)

    local dKills = math.max(0, curKills - st.startKills)
    local dMoney = math.max(0, curMoney - st.startMoney)
    local dExp = math.max(0, curExp - st.startExp)
    local kpm = dKills / elapsedMin
    local kph = kpm * 60
    local mph = (dMoney / elapsedMin) * 60
    local xph = (dExp / elapsedMin) * 60

    local mm = S.RS:FindFirstChild("Matchmaking")
    local roundVal = mm and mm:FindFirstChild("Round")
    local roundNum = if roundVal and roundVal:IsA("IntValue") then roundVal.Value else 0
    local bossVal = mm and mm:FindFirstChild("Boss")
    local bossOn = bossVal and bossVal:IsA("BoolValue") and bossVal.Value

    local payload = {
        username = "Zombie Uprising Hub",
        embeds = {
            {
                title = if manual then "ZU Hub · Manual Rate Snapshot" else "ZU Hub · Overnight Farm Report",
                color = if bossOn then 10181046 else 3066993,
                fields = {
                    { name = "Player", value = lp.Name, inline = true },
                    {
                        name = "Wave / Round",
                        value = tostring(roundNum) .. (bossOn and " (BOSS)" or ""),
                        inline = true,
                    },
                    { name = "Uptime", value = uptimeStr, inline = true },
                    {
                        name = "Kills Gained",
                        value = string.format("%d (%.1f/m · %.0f/hr)", dKills, kpm, kph),
                        inline = true,
                    },
                    { name = "Cash Gained", value = string.format("$%d ($%.0f/hr)", dMoney, mph), inline = true },
                    { name = "XP Gained", value = string.format("%d (%.0f/hr)", dExp, xph), inline = true },
                    { name = "Active Quest", value = tostring(st.activeQuestLabel), inline = false },
                    {
                        name = "Utilities",
                        value = string.format(
                            "Drops: %d | Refills: %d | PaP: %d | Barriers: %d | Turrets: %d | Guns: %d",
                            st.powerupsCollected,
                            st.ammoRefills,
                            st.gunsUpgraded,
                            st.barriersRepaired,
                            st.turretsActivated,
                            st.gunsBought
                        ),
                        inline = false,
                    },
                },
            },
        },
    }

    local ok = pcall(function()
        reqFn({
            Url = url,
            Method = "POST",
            Headers = { ["Content-Type"] = "application/json" },
            Body = S.Http:JSONEncode(payload),
        })
    end)
    return ok
end

function WH.startLoop()
    st.whGen += 1
    local myGen = st.whGen
    task.spawn(function()
        while st.webhookEnabled and not st.destroyed and st.whGen == myGen do
            WH.sendReport(false)
            task.wait(math.max(30, tonumber(st.webhookInterval) or 120))
        end
    end)
end

local function setupAntiAfk()
    if st.afkConn then
        pcall(function()
            st.afkConn:Disconnect()
        end)
        st.afkConn = nil
    end
    st.afkConn = lp.Idled:Connect(function()
        if not st.antiAfk or st.destroyed then
            return
        end
        pcall(function()
            S.VU:CaptureController()
            S.VU:ClickButton2(Vector2.new())
        end)
    end)
end

local function destroyHub()
    if st.destroyed then
        return
    end
    st.destroyed = true
    st.autoFarm = false
    st.autoWalk = false
    st.maxSpeed = false
    st.autoJoin = false
    st.autoPowerups = false
    st.instantReload = false
    st.autoAmmo = false
    st.autoPerks = false
    st.autoUpgrade = false
    st.autoTurrets = false
    st.autoRpg = false
    st.autoSupport = false
    st.autoGrenade = false
    st.autoSelfRevive = false
    st.autoReviveTeam = false
    st.autoBuyGuns = false
    st.autoQuestMode = false
    st.webhookEnabled = false
    st.antiAfk = false
    st.bulletLines = false
    st.esp = false
    st.teamEsp = false
    st.gen += 1
    st.puGen += 1
    st.rlGen += 1
    st.revGen += 1
    st.perkGen += 1
    st.joinGen += 1
    st.bpGen += 1
    st.whGen += 1
    if st.afkConn then
        pcall(function()
            st.afkConn:Disconnect()
        end)
        st.afkConn = nil
    end
    H.restoreAimHook()
    NAV.stop()
    VIS.clearESP()
    if UI.window then
        pcall(function()
            UI.window:Unload()
        end)
    end
end
st.destroy = destroyHub

function UI.build()
    local unlocked = BP.refreshUnlockedLists()
    local win = Rayfield:CreateWindow({
        name = "Zombie Uprising Hub · Pro AI",
        subtitle = "Lethal Melee, Ballistic Launchers & Auto-Farm",
        toggleKeybind = Enum.KeyCode.K,
        configuration = {
            autoSave = false,
            autoLoad = false,
        },
    })
    UI.window = win

    local combatTab = win:CreateTab({ name = "Combat" })
    combatTab:CreateSection({ name = "Round & Live Telemetry" })
    UI.roundText = combatTab:CreateText({
        name = "Round - · Waiting...",
        text = "AI: Initializing | Left: -",
    })
    UI.progBar = combatTab:CreateProgress({
        name = "Quest / Boss Progress",
        range = { 0, 100 },
        value = 0,
        text = "Scanning...",
    })
    UI.statsText = combatTab:CreateText({
        name = "Kills: 0 | Gun: None",
        text = "WS: 0 | Pts: 0 | Drops: 0",
    })

    combatTab:CreateSection({ name = "Aim & Weapons" })
    combatTab:CreateToggle({
        name = "Auto Kill (Boss + Sticky Angle Lock)",
        value = st.autoFarm,
        flag = "AutoFarm",
        callback = function(v)
            st.autoFarm = v
            if v then
                CMB.start()
            else
                st.gen += 1
            end
        end,
    })
    combatTab:CreateToggle({
        name = "Visual Character Aim (Classic & Follow Mouse)",
        value = st.visualAim,
        flag = "VisualAim",
        callback = function(v)
            st.visualAim = v
        end,
    })
    combatTab:CreateToggle({
        name = "Sticky Target Lock (Finish Each Zombie)",
        value = st.stickyTarget,
        flag = "StickyTarget",
        callback = function(v)
            st.stickyTarget = v
        end,
    })
    combatTab:CreateToggle({
        name = "Auto Tertiary Launchers (Clusters + Smart Fire)",
        value = st.autoRpg,
        flag = "AutoRPG",
        callback = function(v)
            st.autoRpg = v
        end,
    })
    combatTab:CreateToggle({
        name = "Auto Tertiary Support (Med/Ammo Box)",
        value = st.autoSupport,
        flag = "AutoSupport",
        callback = function(v)
            st.autoSupport = v
        end,
    })
    combatTab:CreateToggle({
        name = "Auto Grenade (Always Smart Throw)",
        value = st.autoGrenade,
        flag = "AutoGrenade",
        callback = function(v)
            st.autoGrenade = v
        end,
    })
    combatTab:CreateToggle({
        name = "Smart Focus (Low HP & Specials)",
        value = st.smartFocus,
        flag = "SmartFocus",
        callback = function(v)
            st.smartFocus = v
        end,
    })
    combatTab:CreateToggle({
        name = "Instant Reload",
        value = st.instantReload,
        flag = "InstantReload",
        callback = function(v)
            st.instantReload = v
            if v then
                ECO.runInstantReload()
            else
                st.rlGen += 1
            end
        end,
    })
    combatTab:CreateSlider({
        name = "RPM Safety Buffer",
        range = { 0, 0.25 },
        increment = 0.01,
        suffix = "s",
        value = st.extraDelay,
        flag = "RPMSafetyBuffer",
        callback = function(v)
            st.extraDelay = v
        end,
    })

    local moveTab = win:CreateTab({ name = "Movement" })
    moveTab:CreateSection({ name = "Smart Roaming & Juke" })
    moveTab:CreateToggle({
        name = "Auto Roam, Hunt & AoE Dodge",
        value = st.autoWalk,
        flag = "AutoWalk",
        callback = function(v)
            st.autoWalk = v
            if v then
                NAV.start()
            else
                NAV.stop()
            end
        end,
    })
    moveTab:CreateToggle({
        name = "Pro Train, Orbit & Corner Juke",
        value = st.proOrbit,
        flag = "ProOrbit",
        callback = function(v)
            st.proOrbit = v
        end,
    })
    moveTab:CreateToggle({
        name = "Stay Inside Playable Map",
        value = st.stayInsideFences,
        flag = "StayInsideFences",
        callback = function(v)
            st.stayInsideFences = v
        end,
    })
    moveTab:CreateToggle({
        name = "Max Legit Speed (24 WS)",
        value = st.maxSpeed,
        flag = "MaxSpeed",
        callback = function(v)
            st.maxSpeed = v
        end,
    })
    moveTab:CreateToggle({
        name = "Auto Repair Barricades",
        value = st.autoRepair,
        flag = "AutoRepair",
        callback = function(v)
            st.autoRepair = v
        end,
    })
    moveTab:CreateSlider({
        name = "Preferred Gun Range",
        range = { 5, 36 },
        increment = 1,
        suffix = " st",
        value = st.combatRange,
        flag = "CombatRange",
        callback = function(v)
            st.combatRange = v
        end,
    })

    moveTab:CreateSection({ name = "Auto Revive" })
    moveTab:CreateToggle({
        name = "Auto Self-Revive",
        value = st.autoSelfRevive,
        flag = "AutoSelfRevive",
        callback = function(v)
            st.autoSelfRevive = v
            if st.autoSelfRevive or st.autoReviveTeam then
                ECO.runAutoRevive()
            else
                st.revGen += 1
            end
        end,
    })
    moveTab:CreateToggle({
        name = "Auto Revive Teammates",
        value = st.autoReviveTeam,
        flag = "AutoReviveTeam",
        callback = function(v)
            st.autoReviveTeam = v
            if st.autoSelfRevive or st.autoReviveTeam then
                ECO.runAutoRevive()
            else
                st.revGen += 1
            end
        end,
    })
    moveTab:CreateToggle({
        name = "Walk to Downed Teammates",
        value = st.walkToRevive,
        flag = "WalkToRevive",
        callback = function(v)
            st.walkToRevive = v
        end,
    })

    local questTab = win:CreateTab({ name = "Quests & Loadout" })
    questTab:CreateSection({ name = "Battle Pass & Progression" })
    UI.questText = questTab:CreateText({
        name = "Quest Mode: ON",
        text = "Scanning incomplete missions...",
    })
    questTab:CreateToggle({
        name = "Auto Battle Pass & Daily Quest Mode",
        value = st.autoQuestMode,
        flag = "AutoQuestMode",
        callback = function(v)
            st.autoQuestMode = v
            task.spawn(BP.stepBattlePass)
        end,
    })
    questTab:CreateDropdown({
        name = "Quest Priority Order",
        options = { "Daily First", "Season First", "Guns First" },
        value = st.questPriority,
        flag = "QuestPriority",
        callback = function(selected)
            local val = if type(selected) == "table" then selected[1] else selected
            st.questPriority = val or "Daily First"
            task.spawn(BP.stepBattlePass)
        end,
    })
    questTab:CreateToggle({
        name = "Auto Buy Guns (Unlocked Tiers)",
        value = st.autoBuyGuns,
        flag = "AutoBuyGuns",
        callback = function(v)
            st.autoBuyGuns = v
        end,
    })
    questTab:CreateToggle({
        name = "Auto Equip Best Unlocked Attachments",
        value = st.autoEquipBestAtt,
        flag = "AutoEquipBestAtt",
        callback = function(v)
            st.autoEquipBestAtt = v
        end,
    })

    questTab:CreateSection({ name = "Default Loadout (Unlocked Only)" })
    for _, slotName in ipairs({ "Primary", "Secondary", "Tertiary", "Melee", "Grenade", "Perk" }) do
        local opts = unlocked[slotName] or {}
        local curVal = st.defaultLoadout[slotName]
        if (not curVal or curVal == "") and #opts > 0 then
            curVal = opts[1]
            st.defaultLoadout[slotName] = curVal
        end
        local ddOpts = if #opts > 0 then opts else { "None" }
        local ddVal = if curVal and curVal ~= "" then curVal else ddOpts[1]
        UI.dropdowns[slotName] = questTab:CreateDropdown({
            name = "Default " .. slotName,
            options = ddOpts,
            value = ddVal,
            flag = "Default_" .. slotName,
            callback = function(selected)
                local val = if type(selected) == "table" then selected[1] else selected
                if type(val) == "string" and val ~= "" and val ~= "None" then
                    st.defaultLoadout[slotName] = val
                    if not st.autoQuestMode then
                        task.spawn(function()
                            BP.applyLoadoutChange(H.getU0(false), st.defaultLoadout)
                        end)
                    end
                end
            end,
        })
    end
    questTab:CreateButton({
        name = "Refresh Unlocked Items & Apply Default",
        callback = function()
            task.spawn(function()
                local fresh = BP.refreshUnlockedLists()
                for _, slotName in ipairs({ "Primary", "Secondary", "Tertiary", "Melee", "Grenade", "Perk" }) do
                    local fOpts = fresh[slotName] or {}
                    if UI.dropdowns[slotName] and UI.dropdowns[slotName].Refresh then
                        pcall(function()
                            UI.dropdowns[slotName]:Refresh(#fOpts > 0 and fOpts or { "None" })
                        end)
                    end
                end
                local applied = BP.applyLoadoutChange(H.getU0(false), st.defaultLoadout)
                pcall(function()
                    win:Notify({
                        title = "Loadout",
                        content = applied and "Unlocked lists refreshed & loadout applied."
                            or "Refreshed list (need 1500 pts or menu to swap).",
                        duration = 2.5,
                    })
                end)
            end)
        end,
    })

    local econTab = win:CreateTab({ name = "Economy" })
    econTab:CreateSection({ name = "Wave & Shop Automation" })
    econTab:CreateToggle({
        name = "Auto Re-Deploy & Vote",
        value = st.autoJoin,
        flag = "AutoJoin",
        callback = function(v)
            st.autoJoin = v
            if v then
                ECO.runAutoJoin()
            else
                st.joinGen += 1
            end
        end,
    })
    econTab:CreateToggle({
        name = "Anti-AFK (20-Min Overnight Protection)",
        value = st.antiAfk,
        flag = "AntiAFK",
        callback = function(v)
            st.antiAfk = v
        end,
    })
    econTab:CreateToggle({
        name = "Remote PowerUps + Walk CarePkg",
        value = st.autoPowerups,
        flag = "AutoPowerups",
        callback = function(v)
            st.autoPowerups = v
            if v then
                ECO.runPowerupCollector()
            else
                st.puGen += 1
            end
        end,
    })
    econTab:CreateToggle({
        name = "Auto Replenish Ammo (Armory)",
        value = st.autoAmmo,
        flag = "AutoAmmo",
        callback = function(v)
            st.autoAmmo = v
        end,
    })
    econTab:CreateToggle({
        name = "Auto Buy Perks",
        value = st.autoPerks,
        flag = "AutoPerks",
        callback = function(v)
            st.autoPerks = v
            if st.autoPerks or st.autoUpgrade or st.autoTurrets then
                ECO.runAutoPerks()
            else
                st.perkGen += 1
            end
        end,
    })
    econTab:CreateToggle({
        name = "Auto Pack-a-Punch All Loadout",
        value = st.autoUpgrade,
        flag = "AutoUpgrade",
        callback = function(v)
            st.autoUpgrade = v
            if st.autoPerks or st.autoUpgrade or st.autoTurrets then
                ECO.runAutoPerks()
            else
                st.perkGen += 1
            end
        end,
    })
    econTab:CreateToggle({
        name = "Auto Activate Map Turrets",
        value = st.autoTurrets,
        flag = "AutoTurrets",
        callback = function(v)
            st.autoTurrets = v
            if st.autoPerks or st.autoUpgrade or st.autoTurrets then
                ECO.runAutoPerks()
            else
                st.perkGen += 1
            end
        end,
    })

    econTab:CreateSection({ name = "Manual Actions" })
    econTab:CreateButton({
        name = "Refill Ammo (Armory)",
        callback = function()
            task.spawn(function()
                local u0 = H.getU0(false)
                local ok = ECO.triggerArmoryRefill(u0)
                if ok then
                    ECO.tryInstantReload(u0, true)
                end
                pcall(function()
                    win:Notify({
                        title = "Armory",
                        content = ok and "Ammo refilled successfully." or "Need 1500 points or wait cooldown.",
                        duration = 2.5,
                    })
                end)
            end)
        end,
    })
    econTab:CreateButton({
        name = "Buy Next Perk Now",
        callback = function()
            task.spawn(function()
                local u0 = H.getU0(false)
                local bought = ECO.buyNextPerk(u0, true)
                pcall(function()
                    win:Notify({
                        title = "Perks",
                        content = bought and ("Bought " .. bought) or "No affordable perk available.",
                        duration = 2.5,
                    })
                end)
            end)
        end,
    })
    econTab:CreateButton({
        name = "Upgrade Next Loadout Slot Now",
        callback = function()
            task.spawn(function()
                local u0 = H.getU0(false)
                local slotUp = ECO.tryUpgradeLoadout(u0, true)
                pcall(function()
                    win:Notify({
                        title = "Upgrader",
                        content = slotUp and ("Upgraded slot " .. tostring(slotUp) .. "!")
                            or "All upgraded or need 4000 pts.",
                        duration = 2.5,
                    })
                end)
            end)
        end,
    })

    local visTab = win:CreateTab({ name = "Webhook & Visuals" })
    visTab:CreateSection({ name = "Discord Webhook Rates" })
    visTab:CreateInput({
        name = "Webhook URL",
        value = st.webhookUrl,
        placeholder = "https://discord.com/api/webhooks/...",
        flag = "WebhookURL",
        callback = function(txt)
            st.webhookUrl = txt
        end,
    })
    visTab:CreateToggle({
        name = "Enable Auto Rate Webhook",
        value = st.webhookEnabled,
        flag = "WebhookEnabled",
        callback = function(v)
            st.webhookEnabled = v
            if v then
                WH.startLoop()
            else
                st.whGen += 1
            end
        end,
    })
    visTab:CreateSlider({
        name = "Webhook Interval",
        range = { 30, 600 },
        increment = 30,
        suffix = "s",
        value = st.webhookInterval,
        flag = "WebhookInterval",
        callback = function(v)
            st.webhookInterval = v
        end,
    })
    visTab:CreateButton({
        name = "Send Webhook Snapshot Now",
        callback = function()
            task.spawn(function()
                local ok = WH.sendReport(true)
                pcall(function()
                    win:Notify({
                        title = "Webhook",
                        content = ok and "Rate report sent to Discord." or "Invalid URL or request blocked.",
                        duration = 2.5,
                    })
                end)
            end)
        end,
    })

    visTab:CreateSection({ name = "Visual Indicators" })
    visTab:CreateToggle({
        name = "Visual Bullet Tracer Lines",
        value = st.bulletLines,
        flag = "BulletLines",
        callback = function(v)
            st.bulletLines = v
        end,
    })
    visTab:CreateToggle({
        name = "Zombie & Boss ESP",
        value = st.esp,
        flag = "ZombieESP",
        callback = function(v)
            st.esp = v
            VIS.updateESP()
        end,
    })
    visTab:CreateToggle({
        name = "Downed Teammate ESP",
        value = st.teamEsp,
        flag = "TeamESP",
        callback = function(v)
            st.teamEsp = v
            VIS.updateESP()
        end,
    })
    visTab:CreateSection({ name = "Script Controls" })
    visTab:CreateButton({
        name = "Unload Hub",
        callback = function()
            destroyHub()
        end,
    })
end

UI.build()
setupAntiAfk()

task.spawn(function()
    while not st.destroyed do
        local ls = lp:FindFirstChild("leaderstats")
        local killsVal = ls and ls:FindFirstChild("Kills")
        local kills = if killsVal and killsVal:IsA("ValueBase") then tonumber((killsVal :: any).Value) or 0 else 0
        local statsFolder = H.getStats()
        local moneyVal = statsFolder and statsFolder:FindFirstChild("Money")
        local curMoney = if moneyVal and moneyVal:IsA("IntValue") then moneyVal.Value else 0
        local expVal = statsFolder and statsFolder:FindFirstChild("Experience")
        local curExp = if expVal and expVal:IsA("IntValue") then expVal.Value else 0
        if not st.startKills then
            st.startKills = kills
        end
        if not st.startMoney then
            st.startMoney = curMoney
        end
        if not st.startExp then
            st.startExp = curExp
        end

        local u0 = H.getU0(false)
        local gunName = (u0 and u0.mala and u0.gunnaseo and u0.mala[u0.gunnaseo]) or "None"
        local magVal = (u0 and u0.ammo and u0.ammo.Mag and tonumber(u0.ammo.Mag.Value)) or 0
        local storedVal = (u0 and u0.ammo and u0.ammo.Stored and tonumber(u0.ammo.Stored.Value)) or 0
        local gVal = (u0 and u0.ammo and u0.ammo.G and tonumber(u0.ammo.G.Value)) or 0
        local ptsObj = u0 and u0._stats and u0._stats:FindFirstChild("Points")
        local pts = if ptsObj and ptsObj:IsA("ValueBase") then tonumber((ptsObj :: any).Value) or 0 else 0
        local charHum = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
        local ws = charHum and math.floor(charHum.WalkSpeed + 0.5) or 0

        local mm = S.RS:FindFirstChild("Matchmaking")
        local roundVal = mm and mm:FindFirstChild("Round")
        local roundNum = if roundVal and roundVal:IsA("IntValue") then roundVal.Value else 0
        local zLeftVal = mm and mm:FindFirstChild("Zombies")
        local zLeft = if zLeftVal and zLeftVal:IsA("IntValue") then zLeftVal.Value else 0
        local bossBool = mm and mm:FindFirstChild("Boss")
        local bossOn = bossBool and bossBool:IsA("BoolValue") and bossBool.Value
        local bossHpVal = mm and mm:FindFirstChild("Health")
        local bossHp = if bossHpVal and bossHpVal:IsA("IntValue") then bossHpVal.Value else 0
        local bossBarVal = mm and mm:FindFirstChild("Bar")
        local bossBar = if bossBarVal and bossBarVal:IsA("NumberValue") then bossBarVal.Value else 0
        local bossNameVal = mm and mm:FindFirstChild("BossName")
        local bossName = if bossNameVal and bossNameVal:IsA("StringValue") then bossNameVal.Value else "Boss"

        local zf = S.WS:FindFirstChild("Zombies")
        local zSpawned = zf and #zf:GetChildren() or 0
        local instaOn, dblOn = H.getActiveBuffs(u0)
        local buffStr = if instaOn and dblOn
            then " [INSTA+2X]"
            elseif instaOn then " [INSTA]"
            elseif dblOn then " [2X]"
            else ""

        UI.updateRoundText(
            string.format(
                "Round %d · %s%s",
                roundNum,
                bossOn and (bossName .. " (" .. tostring(bossHp) .. " HP)") or (tostring(zLeft) .. " Left"),
                buffStr
            ),
            string.format("AI: %s | Spawned: %d | Quest: %s", st.walkStatus, zSpawned, st.activeQuestText)
        )

        if bossOn then
            local bPct = math.clamp(bossBar * 100, 0, 100)
            UI.setProgressBar("Boss HP", bPct, string.format("Boss: %d HP (%.0f%%)", bossHp, bPct))
        else
            UI.setProgressBar("Quest Progress", st.activeQuestPct, st.activeQuestText)
        end

        local elapsedMin = math.max((os.clock() - st.sessionStart) / 60, 0.05)
        local kpm = math.max(0, kills - st.startKills) / elapsedMin
        UI.updateStats(
            string.format(
                "Kills: %s (%.1f/m) | %s (%s/%s | G:%s)",
                tostring(kills),
                kpm,
                tostring(gunName),
                tostring(magVal),
                tostring(storedVal),
                tostring(gVal)
            ),
            string.format(
                "WS: %d | Pts: %s | $: %d | PaP: %d | Drops: %d | Tur: %d",
                ws,
                tostring(pts),
                curMoney,
                st.gunsUpgraded,
                st.powerupsCollected,
                st.turretsActivated
            )
        )

        if st.esp or st.teamEsp then
            VIS.updateESP()
        end
        task.wait(0.25)
    end
end)

ECO.runPowerupCollector()
ECO.runInstantReload()
ECO.runAutoRevive()
ECO.runAutoPerks()
ECO.runAutoJoin()
BP.startLoop()
NAV.start()
CMB.start()

if UI.window then
    pcall(function()
        UI.window:Notify({
            title = "Zombie Uprising Hub · Pro AI",
            content = "Lethal Melee, Ballistic Launchers, Full PaP, Remote PowerUps & Dual-Mode Aim active.",
            duration = 4,
        })
    end)
end
