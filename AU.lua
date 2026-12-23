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

-- Openness ranking across all 17 maps from ReplicatedFirst.Framework (higher = easier farming)
local MAP_OPEN_SCORE: { [string]: number } = {
	["Nuketown XL"] = 100, ["Desert Stash"] = 96, ["Dead Suburbs"] = 92,
	["The Last Stand"] = 88, ["Zombie D-Day"] = 85, ["Site 51"] = 82,
	["Italia"] = 78, ["Brian's Burgers"] = 68, ["Redbrick Industrial"] = 62,
	["The Killhouse"] = 56, ["Last Lockup"] = 50, ["Nacht des Eises"] = 35,
	["Dead Mall"] = 28, ["Haunted Mansion"] = 24, ["Vertical"] = 20,
	["Penthouse"] = 15, ["Dead Metro"] = 10,
}

local PERK_PRIORITY = {
	{ name = "Bloxy Cola", price = 3000 }, { name = "Juggerblox", price = 3500 },
	{ name = "Quick Revive", price = 4000 }, { name = "Witches Brew", price = 2500 },
	{ name = "Bloxilicious Gum", price = 2500 }, { name = "Goala Cola", price = 2000 },
}
local ROCKET_WEAPONS: { [string]: boolean } = {
	["RPG-7"] = true, ["SMAW"] = true, ["PzF 3"] = true, ["Panzerschreck"] = true,
	["M1A1 Bazooka"] = true, ["PAW-20"] = true, ["MGL"] = true, ["M79 Thumper"] = true,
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
local SUPPORT_WEAPONS: { [string]: boolean } = { ["Medical Box"] = true, ["Ammo Box"] = true }
local TUBE_SHOTGUNS: { [string]: boolean } = {
	["870 MCS"] = true, ["SPAS-12"] = true, ["M1014"] = true, ["Shorty"] = true, ["Striker"] = true,
	["KS-23M"] = true, ["KS-23K"] = true, ["M500"] = true, ["M1897 Trench Gun"] = true,
	["Double Barrel Shotgun"] = true, ["TP-82"] = true,
}
local QUEST_TIERS: { [string]: { string } } = {
	["Shotgun"] = { "TS12", "GEN-12", "AA-12", "KS-23K", "USAS-12", "KS-23M", "TAC-14", "SAIGA-12K", "Striker", "M1014", "Shorty", "SPAS-12", "M500", "Double Barrel Shotgun", "870 MCS" },
	["LMG"] = { "XM250", "M249", "RPK", "M240", "M60", "MG4", "PKP", "LSAT", "M60E4", "RPD" },
	["Assault Rifle"] = { "AK-15", "HK 416", "CZ 805", "AK-12", "VHS-2", "MCX", "XM8", "AKM", "AK-74M", "AK-200", "AK-103", "G36", "AS VAL", "AR160", "FAMAS", "AEK-971", "AUG A3", "StG 44", "M16A1", "Galil", "F2000", "QBZ-95-1", "M16A3" },
	["Sniper Rifle"] = { "M95", "GM6 Lynx", "M82", "HECATE II", "AS50", "BOAR .50", "M98B", "M200", "Scout", "M40A5", "L96", "Kar98k", "Mosin Nagant", "R700", "SV98" },
	["PDW"] = { "Vector 9mm", "MPX", "PP-19 Bizon", "Vector .45", "MP5", "UMP-45", "P90", "PPSh-41", "SR-2", "MP7", "Thompson", "MP 40", "KP-31", "Sten", "PDW-R" },
	["Carbine"] = { "Pulse Rifle", "CZ Scorpion", "Honey Badger", "Groza-1", "QBZ-192", "M4A1", "SG-553", "ACW-R", "AKS-74U", "MDRX Micron", "G36C", "Mini-14", "AKU-205", "QBB-95B", "Commando", "M4" },
	["Pistol"] = { "M17", "CZ 75", "Five Seven", "G40", "USP", "G17", "G18", "M1911", "M9", "P30L", "P226", "1911 .38", "TEC-9", "P38", "Makarov" },
	["Hand Cannon"] = { "Rsh-12", "DEAGLE XIX", ".500 Magnum", "Plascannon", "Anaconda", "DEAGLE", "Model 1860" },
	["Explosive"] = { "PAW-20", "MGL", "M79 Thumper", "PzF 3", "SMAW", "RPG-7", "Panzerschreck", "M1A1 Bazooka" },
}
local ATT_PRIO = {
	Optic = { "COYOTE", "HD-33", "REFLEX", "HOLO", "COBRA" },
	SniperOptic = { "CL", "PKS-07", "RS", "BLS", "COYOTE" },
	Barrel = { "XL Muzzle Break", "Muzzle Brake", "Compensator", "Long Suppressor", "Suppressor" },
	Grip = { "Advanced", "Vertical", "Stubby", "Ergonomic", "Slanted", "Potato", "Angled" },
	Side = { "Laser Pointer Blue", "Laser Pointer Green", "Laser Pointer Red" },
	Ammunition = { "AP RIP", "Armor Piercing", "RIP", "FMJ", "Hollow Point" },
	Capacity = { "XXL Speed Loader", "XXL Magazine", "XL Speed Loader", "Extra Large", "Ext. Speed Loader", "Speed Loader", "Extended" },
	TubeCapacity = { "XXL Speed Loader", "Ext. Speed Loader", "XL Speed Loader", "Speed Loader", "Extended" },
}
local HAZARD_RADIUS: { [string]: number } = {
	["Boomer"] = 20, ["Fire Zombie"] = 14, ["Ice Zombie"] = 14, ["Tank"] = 18,
	["Winged Miniboss"] = 19, ["Juggernaut Miniboss"] = 19, ["Champion Miniboss"] = 19,
	["Parasite"] = 14, ["Demon"] = 15,
}
local SPECIAL_BONUS: { [string]: number } = {
	["Boomer"] = 30, ["Parasite"] = 20, ["Demon"] = 18, ["Fire Zombie"] = 15,
	["Ice Zombie"] = 15, ["Tank"] = 14, ["Winged Miniboss"] = 17,
	["Juggernaut Miniboss"] = 17, ["Champion Miniboss"] = 17,
}
local DIRS_24: { Vector3 } = {}
for i = 0, 23 do
	local r = math.rad(i * 15)
	DIRS_24[i + 1] = Vector3.new(math.cos(r), 0, math.sin(r))
end
local function makeWeak(): any
	return setmetatable({}, { __mode = "k" })
end

pcall(function() S.Run:UnbindFromRenderStep(RENDER_BIND) end)
local env: any = (getgenv and getgenv()) or _G
local prevState = rawget(env, "ZUState")
if type(prevState) == "table" then
	if type(rawget(prevState, "destroy")) == "function" then
		pcall(rawget(prevState, "destroy"))
	else
		rawset(prevState, "destroyed", true)
	end
end

local st: { [string]: any } = {
	autoFarm = true, visualAim = true, stickyTarget = true, autoRpg = true, autoSupport = true,
	autoGrenade = true, smartFocus = true, instantReload = true, autoWalk = true, proOrbit = true,
	stayInsideFences = true, maxSpeed = true, tpMode = false, tpHeight = 7.5, tpSpeed = 290,
	tpAutoCollect = true, tpStatus = "Off", rpmMult = 2.5, hideErrors = true, autoRepair = true,
	autoTurrets = true, autoSelfRevive = true, autoReviveTeam = true, walkToRevive = true,
	autoJoin = true, autoMapVote = true, autoPowerups = true, autoXmasGifts = true, xmasEsp = true,
	autoAmmo = true, autoPerks = true, autoUpgrade = true, autoBuyGuns = false, autoQuestMode = true,
	questPriority = "Daily First", autoEquipBestAtt = true, bulletLines = true, esp = false,
	teamEsp = true, antiAfk = true, webhookEnabled = false, webhookUrl = "", webhookInterval = 120,
	destroyed = false, gen = 0, walkGen = 0, tpGen = 0, puGen = 0, xmasGen = 0, rlGen = 0,
	revGen = 0, perkGen = 0, joinGen = 0, bpGen = 0, whGen = 0, extraDelay = 0.0, combatRange = 20,
	powerupsCollected = 0, xmasCollected = 0, ammoRefills = 0, perksBought = 0, revivesDone = 0,
	barriersRepaired = 0, turretsActivated = 0, gunsBought = 0, gunsUpgraded = 0,
	walkStatus = "Initializing", activeQuestLabel = "None", activeQuestPct = 0, activeQuestText = "Scanning...",
	lastVoteSig = "", lastVoteChoice = "", pendingLootPos = nil, downedTeammatePos = nil,
	aimPos = nil, aimUpdatedAt = 0, instaKillUntil = 0, doubleDmgUntil = 0, lastRpgAt = 0,
	lastSupportAt = 0, lastGrenadeAt = 0, swappingSlot = false, lastInstantReload = 0,
	lastArmoryAt = 0, lastUpgradeAt = 0, lastRepairAt = 0, lastTurretAt = 0, lastBuyAt = 0,
	preferredCombatSlot = 1, questMeleeMode = false, questExplosiveMode = false, questSoulSphereMode = false,
	dropdownsSynced = false,
	defaultLoadout = { Primary = "", Secondary = "", Tertiary = "", Melee = "", Grenade = "", Perk = "" },
	sessionStart = os.clock(), startKills = nil, startMoney = nil, startExp = nil, afkConn = nil, destroy = nil,
}
rawset(env, "ZUState", st)

do
	local hrp = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
	if hrp and hrp:IsA("BasePart") then
		for _, n in ipairs({ "ZU_TP_LV", "ZU_TP_Att" }) do
			local ex = hrp:FindFirstChild(n)
			if ex then ex:Destroy() end
		end
		hrp.AssemblyLinearVelocity = Vector3.zero
		hrp.Anchored = false
	end
end

local rfOk, rfLoader = pcall(function() return loadstring(game:HttpGet("https://sirius.menu/gen2")) end)
local Rayfield: any = if rfOk and rfLoader then rfLoader() else nil
if not Rayfield then return end

-- Shared Helpers & Map-Adaptive Boundary Engine
local H: { [string]: any } = {
	cachedU0 = nil, lastU0Scan = 0, lastCharSeen = nil, hookedU0 = nil, origFnt = nil, origNeck = nil,
	aimLookDir = nil, mapKey = "", mapName = "", lastMapScan = 0,
	arenaCenter = nil, arenaRadius = 65,
	minX = -1e9, maxX = 1e9, minZ = -1e9, maxZ = 1e9, minFloorY = -1e9,
	boundaryWalls = {}, floorPoints = {}, safeSpawns = {},
	lastExclAt = 0, cachedNavExcl = {}, cachedLosExcl = {},
	lastBuffScan = 0, cachedInsta = false, cachedDouble = false, stuckSince = 0,
	zombieTrack = makeWeak(), prevTracerPos = makeWeak(),
}
H.navParams = RaycastParams.new()
H.navParams.FilterType = Enum.RaycastFilterType.Exclude
H.losParams = RaycastParams.new()
H.losParams.FilterType = Enum.RaycastFilterType.Exclude

function H.safe(fn: () -> ...any): (boolean, any)
	local ok, res = pcall(fn)
	if not ok and not st.hideErrors then warn("[ZUHub]", res) end
	return ok, res
end

function H.restoreAimHook()
	if H.hookedU0 then
		pcall(function()
			if H.origFnt then H.hookedU0.f_nt = H.origFnt end
			if H.origNeck and H.hookedU0.Motor6Ds then H.hookedU0.Motor6Ds.Neck = H.origNeck end
		end)
	end
	H.hookedU0 = nil
	H.origFnt = nil
	H.origNeck = nil
	H.aimLookDir = nil
end

function H.ensureAimHook(u0: any)
	if not u0 or type(u0.f_nt) ~= "function" then return end
	if H.hookedU0 == u0 and H.origFnt then return end
	H.restoreAimHook()
	local orig = u0.f_nt
	H.hookedU0 = u0
	H.origFnt = orig
	H.origNeck = u0.Motor6Ds and u0.Motor6Ds.Neck or nil
	u0.f_nt = function(a1: any)
		local targetPos: Vector3? = st.aimPos
		local hrp = u0.hrp or (lp.Character and lp.Character:FindFirstChild("HumanoidRootPart"))
		local head = u0.head or (lp.Character and lp.Character:FindFirstChild("Head"))
		local active = st.visualAim and st.autoFarm and not st.destroyed and targetPos ~= nil
			and (os.clock() - st.aimUpdatedAt < 0.45) and u0.deployed == true and u0.downed ~= true
			and hrp and hrp:IsA("BasePart") and u0.humanoid and u0.humanoid.Sit == false
		if not active or not targetPos then
			H.aimLookDir = nil
			if H.origNeck and u0.Motor6Ds and u0.Motor6Ds.Neck == nil then u0.Motor6Ds.Neck = H.origNeck end
			pcall(orig, a1)
			return
		end
		local mode3 = u0._stats and u0._stats:FindFirstChild("Settings") and u0._stats.Settings:FindFirstChild("Mode3PS")
		local isFollowMouse = mode3 and mode3:IsA("StringValue") and mode3.Value == "Following"
		local srcPos = if head and head:IsA("BasePart") then head.Position else (hrp.Position + Vector3.new(0, 1.5, 0))
		local rawDelta = targetPos - srcPos
		if rawDelta.Magnitude < 0.05 then
			pcall(orig, a1)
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
			if not isFollowMouse and not st.tpMode then
				u0.humanoid.AutoRotate = false
				hrp.CFrame = CFrame.new(hrp.Position) * CFrame.Angles(0, math.atan2(dir.X, dir.Z) + math.pi, 0)
			end
			return
		end
		local v2 = 0
		if (u0.proned == true or u0.proning == true) and u0.torso and u0.f_angd then
			local okA, ang = pcall(u0.f_angd, hrp.CFrame.LookVector, u0.torso.CFrame.LookVector)
			v2 = (okA and ang == ang) and ang or 0
		end
		if u0.Motor6Ds then u0.Motor6Ds.Neck = nil end
		if u0.neck then
			local pitch = math.asin(math.clamp(dir.Y, -0.92, 0.92))
			u0.neck.Transform = CFrame.Angles((if u0.humanoid.RigType == Enum.HumanoidRigType.R15 then pitch else -pitch) + v2, 0, 0)
		end
	end
end

function H.getU0(forceScan: boolean?): any
	local now = os.clock()
	local char = lp.Character
	if char and H.lastCharSeen ~= char then
		H.lastCharSeen = char
		H.lastMapScan = 0
		forceScan = true
	end
	if not forceScan and H.cachedU0 and H.cachedU0.f ~= nil and (now - H.lastU0Scan < 2.0) then
		H.ensureAimHook(H.cachedU0)
		return H.cachedU0
	end
	if filtergc then
		H.lastU0Scan = now
		local ok, res = pcall(function() return filtergc("table", { Keys = { "f_vpc", "f_pw" } }, true) end)
		if ok and type(res) == "table" then
			H.cachedU0 = res
			H.ensureAimHook(res)
			return res
		end
	end
	return H.cachedU0
end

function H.clearStuckFlags(u0: any)
	if not u0 or st.swappingSlot then return end
	local now = os.clock()
	if u0.ce_in_action == true or u0.changinggun == true or u0.throwing == true or u0.free == false then
		if H.stuckSince == 0 then
			H.stuckSince = now
		elseif now - H.stuckSince >= 2.0 then
			u0.ce_in_action = false; u0.changinggun = false; u0.throwing = false
			u0.reloading = false; u0.bolting = false; u0.free = true
			H.stuckSince = 0
		end
	else
		H.stuckSince = 0
	end
end

function H.getStats(): Folder?
	local sf = S.RS:FindFirstChild("Stats")
	local res = sf and sf:FindFirstChild(lp.Name)
	return if res and res:IsA("Folder") then res else nil
end

function H.flatUnit(v: Vector3): Vector3
	local f = Vector3.new(v.X, 0, v.Z)
	local m = f.Magnitude
	return if m < 1e-4 then Vector3.zero else f / m
end

function H.flatDist(a: Vector3, b: Vector3): number
	local dx, dz = a.X - b.X, a.Z - b.Z
	return math.sqrt(dx * dx + dz * dz)
end

function H.rotateY(dir: Vector3, deg: number): Vector3
	local rad = math.rad(deg)
	local c, s = math.cos(rad), math.sin(rad)
	return Vector3.new(dir.X * c - dir.Z * s, 0, dir.X * s + dir.Z * c)
end

function H.getMapRoot(): Instance?
	local map = S.WS:FindFirstChild("Map")
	if map then return map end
	local ig = S.WS:FindFirstChild("Ignore")
	return ig and ig:FindFirstChild("Map")
end

function H.getMapKey(): (string, string)
	local map = S.WS:FindFirstChild("Map")
	local rn = map and map:FindFirstChild("RealName")
	local mName = (rn and rn:IsA("StringValue") and rn.Value) or "Unknown"
	local sub = map and map:FindFirstChild("Map")
	return mName .. "|" .. tostring(sub and #sub:GetChildren() or 0), mName
end

-- Exact map-adaptive boundary & floor scanner (handles Ignore.Map Boundary / Player Boundary / Blocker)
function H.scanMapGeometry(fallbackPos: Vector3): (Vector3, number)
	local key, mName = H.getMapKey()
	local now = os.clock()
	if key == H.mapKey and H.arenaCenter and (now - H.lastMapScan < 8.0) then
		return H.arenaCenter, H.arenaRadius
	end
	H.mapKey = key
	H.mapName = mName
	H.lastMapScan = now

	local walls: { BasePart } = {}
	local floorPoints: { Vector3 } = {}
	local safeSpawns: { Vector3 } = {}
	local minX, maxX, minZ, maxZ, minY = math.huge, -math.huge, math.huge, -math.huge, math.huge
	local sumPos, sumW = Vector3.zero, 0

	local function expandBounds(p: Vector3)
		if p.X < minX then minX = p.X end
		if p.X > maxX then maxX = p.X end
		if p.Z < minZ then minZ = p.Z end
		if p.Z > maxZ then maxZ = p.Z end
		if p.Y < minY then minY = p.Y end
	end

	local map = S.WS:FindFirstChild("Map")
	if map then
		local tpF = map:FindFirstChild("Teleport")
		if tpF then
			for _, sp in ipairs(tpF:GetChildren()) do
				if sp:IsA("BasePart") then
					local p = sp.Position + Vector3.new(0, 3, 0)
					table.insert(safeSpawns, p)
					expandBounds(p)
					sumPos += p * 400
					sumW += 400
				end
			end
		end
		for _, fn in ipairs({ "PerkMachines", "Upgrades" }) do
			local f = map:FindFirstChild(fn)
			if f then
				for _, m in ipairs(f:GetChildren()) do
					local bp = m:IsA("BasePart") and m or m:FindFirstChildWhichIsA("BasePart", true)
					if bp then
						expandBounds(bp.Position)
						table.insert(floorPoints, bp.Position + Vector3.new(0, 3, 0))
					end
				end
			end
		end
		local geo = map:FindFirstChild("Map")
		if geo then
			for _, inst in ipairs(geo:GetDescendants()) do
				if inst:IsA("BasePart") and inst.CanCollide and inst.Transparency < 0.95 then
					local sx, sy, sz = inst.Size.X, inst.Size.Y, inst.Size.Z
					if sx >= 8 and sz >= 8 and sy <= 10 and math.abs(inst.Position.Y - fallbackPos.Y) < 42 then
						local area = math.min(sx * sz, 2500)
						sumPos += inst.Position * area
						sumW += area
						expandBounds(inst.Position + Vector3.new(0, sy * 0.5, 0))
						local topY = inst.Position.Y + sy * 0.5 + 3
						table.insert(floorPoints, Vector3.new(inst.Position.X, topY, inst.Position.Z))
						if sx >= 28 or sz >= 28 then
							local ox, oz = sx * 0.28, sz * 0.28
							table.insert(floorPoints, Vector3.new(inst.Position.X + ox, topY, inst.Position.Z + oz))
							table.insert(floorPoints, Vector3.new(inst.Position.X - ox, topY, inst.Position.Z - oz))
						end
					end
				end
			end
		end
	end

	local ig = S.WS:FindFirstChild("Ignore")
	local igMap = ig and ig:FindFirstChild("Map")
	if igMap then
		for _, inst in ipairs(igMap:GetChildren()) do
			if inst:IsA("BasePart") then
				local n = inst.Name
				if n == "TeleportPart" then
					if inst.Position.Y > minY and minY == math.huge then minY = inst.Position.Y + 10 end
				elseif n == "Boundary" or n == "Player Boundary" or n == "Blocker" or n == "Boundary_Wedge" then
					-- Only treat vertical walls / blockers as blocking walls (ignore flat ceiling/floor slabs)
					if inst.Size.Y >= 3.5 or n == "Blocker" or n == "Boundary_Wedge" then
						table.insert(walls, inst)
					end
				end
			end
		end
	end

	H.boundaryWalls = walls
	H.floorPoints = floorPoints
	H.safeSpawns = safeSpawns

	if minX < maxX and minZ < maxZ then
		local pad = 12
		H.minX, H.maxX = minX - pad, maxX + pad
		H.minZ, H.maxZ = minZ - pad, maxZ + pad
		H.minFloorY = minY
	else
		H.minX, H.maxX = fallbackPos.X - 180, fallbackPos.X + 180
		H.minZ, H.maxZ = fallbackPos.Z - 180, fallbackPos.Z + 180
		H.minFloorY = fallbackPos.Y - 40
	end

	if sumW > 0 then
		local center = sumPos / sumW
		local maxR = 45
		for _, pt in ipairs(floorPoints) do
			local d = H.flatDist(pt, center)
			if d > maxR then maxR = d end
		end
		H.arenaCenter = Vector3.new(center.X, fallbackPos.Y, center.Z)
		H.arenaRadius = math.clamp(maxR, 45, 220)
	else
		H.arenaCenter = fallbackPos
		H.arenaRadius = 65
	end
	return H.arenaCenter, H.arenaRadius
end

function H.isInsidePlayable(pos: Vector3, margin: number?): boolean
	local m = margin or 0
	if pos.X < H.minX + m or pos.X > H.maxX - m or pos.Z < H.minZ + m or pos.Z > H.maxZ - m then
		return false
	end
	if H.minFloorY > -1e8 and pos.Y < H.minFloorY - 12 then
		return false
	end
	return true
end

function H.clampToPlayable(pos: Vector3): Vector3
	local pad = 6
	local cx = math.clamp(pos.X, H.minX + pad, H.maxX - pad)
	local cz = math.clamp(pos.Z, H.minZ + pad, H.maxZ - pad)
	local cy = (H.minFloorY > -1e8) and math.max(pos.Y, H.minFloorY + 2) or pos.Y
	return Vector3.new(cx, cy, cz)
end

function H.nearestSafeSpawn(pos: Vector3): Vector3
	local best, bd = H.arenaCenter or pos, math.huge
	for _, sp in ipairs(H.safeSpawns) do
		local d = (sp - pos).Magnitude
		if d < bd then bd = d; best = sp end
	end
	return best
end

function H.refreshExcludes(char: Model?)
	local now = os.clock()
	if now - H.lastExclAt < 0.25 and #H.cachedNavExcl > 0 then return end
	H.lastExclAt = now
	local navE: { Instance }, losE: { Instance } = {}, {}
	if char then table.insert(navE, char); table.insert(losE, char) end
	for _, plr in ipairs(S.Players:GetPlayers()) do
		if plr.Character and plr.Character ~= char then
			table.insert(navE, plr.Character); table.insert(losE, plr.Character)
		end
	end
	local zf = S.WS:FindFirstChild("Zombies")
	if zf then table.insert(navE, zf); table.insert(losE, zf) end
	local ig = S.WS:FindFirstChild("Ignore")
	if ig then
		table.insert(losE, ig)
		for _, n in ipairs({ "PowerUps", "Rewards", "Tracers", "Debris", "Local", "Characters", "Zombies" }) do
			local sub = ig:FindFirstChild(n)
			if sub then table.insert(navE, sub) end
		end
	end
	local mapRoot = H.getMapRoot()
	local bf = mapRoot and mapRoot:FindFirstChild("BossFolder")
	if bf then table.insert(navE, bf); table.insert(losE, bf) end
	H.cachedNavExcl = navE
	H.cachedLosExcl = losE
end

function H.getNavExclude(char: Model?): { Instance }
	H.refreshExcludes(char)
	return H.cachedNavExcl
end

function H.navRaycast(origin: Vector3, dir: Vector3, baseExclude: { Instance }, ignoreWalls: boolean?): RaycastResult?
	if dir.Magnitude < 0.01 then return nil end
	H.navParams.FilterDescendantsInstances = baseExclude
	local res = S.WS:Raycast(origin, dir, H.navParams)
	if not res then return nil end
	local inst = res.Instance
	if inst.Name == "TeleportPart" then return nil end
	local isWall = table.find(H.boundaryWalls, inst) ~= nil
	if isWall then return if ignoreWalls then nil else res end
	if inst.CanCollide and inst.Transparency < 0.95 then return res end
	-- Skip non-collidable/transparent decorative pass-throughs (rare extra ray)
	local exc = table.clone(baseExclude)
	for _ = 1, 4 do
		table.insert(exc, inst)
		H.navParams.FilterDescendantsInstances = exc
		res = S.WS:Raycast(origin, dir, H.navParams)
		if not res then return nil end
		inst = res.Instance
		if inst.Name == "TeleportPart" then return nil end
		isWall = table.find(H.boundaryWalls, inst) ~= nil
		if isWall then return if ignoreWalls then nil else res end
		if inst.CanCollide and inst.Transparency < 0.95 then return res end
	end
	return nil
end

function H.isShootThroughPart(inst: BasePart, bounds: Instance?, igMap: Instance?): boolean
	if not inst.CanCollide or inst.Transparency >= 0.35 or inst.Material == Enum.Material.Glass then return true end
	if (bounds and inst:IsDescendantOf(bounds)) or (igMap and inst:IsDescendantOf(igMap)) then return true end
	local curr: Instance? = inst
	for _ = 1, 3 do
		if not curr or curr == S.WS then break end
		local n = string.lower(curr.Name)
		if string.find(n, "fence") or string.find(n, "gate") or string.find(n, "grate") or string.find(n, "bars")
			or string.find(n, "window") or string.find(n, "boundar") or string.find(n, "rail") or string.find(n, "chain") then
			return true
		end
		curr = curr.Parent
	end
	return false
end

function H.hasClearLOS(fromPos: Vector3, toPos: Vector3, char: Model?): boolean
	local dir = toPos - fromPos
	if dir.Magnitude < 0.05 then return true end
	H.refreshExcludes(char)
	local map = S.WS:FindFirstChild("Map")
	local bounds = map and map:FindFirstChild("Boundaries")
	local ig = S.WS:FindFirstChild("Ignore")
	local igMap = ig and ig:FindFirstChild("Map")
	H.losParams.FilterDescendantsInstances = H.cachedLosExcl
	local res = S.WS:Raycast(fromPos, dir, H.losParams)
	if not res then return true end
	if H.isShootThroughPart(res.Instance, bounds, igMap) then
		local exc = table.clone(H.cachedLosExcl)
		for _ = 1, 6 do
			table.insert(exc, res.Instance)
			H.losParams.FilterDescendantsInstances = exc
			res = S.WS:Raycast(fromPos, dir, H.losParams)
			if not res then return true end
			if not H.isShootThroughPart(res.Instance, bounds, igMap) then return false end
		end
	end
	return false
end

function H.getActiveBuffs(u0: any): (boolean, boolean)
	local now = os.clock()
	local insta, dbl = now < st.instaKillUntil, now < st.doubleDmgUntil
	if now - H.lastBuffScan < 0.25 then return insta or H.cachedInsta, dbl or H.cachedDouble end
	H.lastBuffScan = now
	local foundInsta, foundDouble = false, false
	local mm = S.RS:FindFirstChild("Matchmaking")
	local pw = mm and mm:FindFirstChild("Powerups")
	if pw then
		local iv = pw:FindFirstChild("Insta Kill")
		if iv and iv:IsA("IntValue") and iv.Value > 0 then foundInsta = true end
	end
	if not foundInsta and u0 and u0.gui then
		local dep = u0.gui:FindFirstChild("Deployed")
		if dep then
			for _, d in ipairs(dep:GetDescendants()) do
				if d:IsA("TextLabel") and d.Visible then
					local s = string.lower(d.Name .. " " .. d.Text)
					if string.find(s, "insta") then foundInsta = true
					elseif string.find(s, "2x") or string.find(s, "double") then foundDouble = true end
				end
			end
		end
	end
	H.cachedInsta = foundInsta
	H.cachedDouble = foundDouble
	return insta or foundInsta, dbl or foundDouble
end

function H.getBossModel(): (Model?, boolean)
	local mm = S.RS:FindFirstChild("Matchmaking")
	local bossOn = mm and mm:FindFirstChild("Boss") and mm.Boss.Value == true
	local bossHp = (mm and mm:FindFirstChild("Health") and mm.Health.Value) or 0
	local bossName = (mm and mm:FindFirstChild("BossName") and mm.BossName.Value) or ""
	local mapRoot = H.getMapRoot()
	local bf = mapRoot and mapRoot:FindFirstChild("BossFolder")
	local boss = bf and bf:FindFirstChild("Boss")
	if boss and boss:IsA("Model") then
		local hum = boss:FindFirstChildOfClass("Humanoid")
		local hp = boss:FindFirstChild("Head") or boss:FindFirstChild("UpperTorso") or boss:FindFirstChild("HumanoidRootPart")
		if hp and hum and hum.Health > 0 and (bossOn or bossHp > 0) then return boss, true end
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

function H.getZombieDodgeRadius(z: Model, speed: number, aggroMode: boolean): (number, boolean)
	local zn = z:FindFirstChild("ZombieName")
	local zType = (zn and zn:IsA("StringValue") and zn.Value) or ""
	local speedBonus = math.clamp((speed - 14) * 0.2, 0, 4.0)
	if HAZARD_RADIUS[zType] then
		local base = HAZARD_RADIUS[zType]
		if aggroMode and zType ~= "Boomer" then base -= 3.0 end
		return base + speedBonus, true
	end
	local hum = z:FindFirstChildOfClass("Humanoid")
	if hum and hum.MaxHealth >= 400 then return (aggroMode and 15.0 or 18.0) + speedBonus, true end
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
		tr.vel = tr.vel:Lerp(if rawVel.Magnitude > 1.5 then rawVel else estVel, 0.5)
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
					if (item.Name == "Target" or maxSz >= 5) and math.abs(p.Position.Y - myPos.Y) < 22 then
						local r = math.clamp(maxSz * 0.5 + 5.0, 13, 26)
						if H.flatDist(p.Position, myPos) < r + 15 then table.insert(hazards, { pos = p.Position, rad = r }) end
					elseif p.AssemblyLinearVelocity.Magnitude > 8 and math.abs(p.Position.Y - myPos.Y) < 18 and H.flatDist(p.Position, myPos) < 26 then
						table.insert(hazards, { pos = p.Position, rad = 18 })
					end
				end
			end
		end
		local tr = ig:FindFirstChild("Tracers")
		if tr then
			for _, item in ipairs(tr:GetChildren()) do
				if item.Name ~= "ZU_Tracer" and (item.Name == "Tracer_Rocket" or string.find(item.Name, "Rocket") or string.find(item.Name, "Beam")) then
					local p = item:IsA("BasePart") and item or item:FindFirstChildWhichIsA("BasePart", true)
					if p and math.abs(p.Position.Y - myPos.Y) < 24 and H.flatDist(p.Position, myPos) < 36 then
						local prev = H.prevTracerPos[p]
						H.prevTracerPos[p] = p.Position
						local vel = (prev and dt > 0.001) and ((p.Position - prev) / dt) or p.AssemblyLinearVelocity
						table.insert(hazards, { pos = p.Position, rad = 19 })
						table.insert(hazards, { pos = p.Position + vel * 0.42, rad = 18 })
					end
				end
			end
		end
	end
	local mapRoot = H.getMapRoot()
	local bf = mapRoot and mapRoot:FindFirstChild("BossFolder")
	if bf then
		for _, fn in ipairs({ "Debris", "Ground", "Wall", "Aerial" }) do
			local f = bf:FindFirstChild(fn)
			if f then
				for _, d in ipairs(f:GetDescendants()) do
					if d:IsA("BasePart") and d.Transparency < 0.85 then
						local maxSz = math.max(d.Size.X, d.Size.Y, d.Size.Z)
						if maxSz >= 1.5 and math.abs(d.Position.Y - myPos.Y) < 20 then
							local r = math.clamp(maxSz * 0.5 + 6.0, 12, 26)
							if H.flatDist(d.Position, myPos) < r + 14 then table.insert(hazards, { pos = d.Position, rad = r }) end
						end
					end
				end
			end
		end
	end
	return hazards
end

function H.isPlayerDowned(plr: Player): (boolean, BasePart?, ProximityPrompt?)
	if plr == lp then return false, nil, nil end
	local pChar = plr.Character
	local pHum = pChar and pChar:FindFirstChildOfClass("Humanoid")
	local pHrp = pChar and pChar:FindFirstChild("HumanoidRootPart")
	if not pChar or not pHum or not pHrp or not pHrp:IsA("BasePart") or pHum.Health <= 0 then return false, nil, nil end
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
	if pHum.Health <= 15 or revPrompt ~= nil then return true, pHrp, revPrompt end
	if pChar:GetAttribute("Downed") == true or plr:GetAttribute("Downed") == true then return true, pHrp, revPrompt end
	local d1, d2 = pChar:FindFirstChild("Downed"), plr:FindFirstChild("Downed")
	if (d1 and d1:IsA("BoolValue") and d1.Value) or (d2 and d2:IsA("BoolValue") and d2.Value) then return true, pHrp, revPrompt end
	return false, nil, nil
end

function H.feelersMinDist(myPos: Vector3, dir: Vector3, maxDist: number, exc: { Instance }): (number, RaycastResult?)
	local right = Vector3.new(-dir.Z, 0, dir.X)
	local minD, closestHit = maxDist, nil :: RaycastResult?
	for _, side in ipairs({ 0, -0.85, 0.85 }) do
		local hit = H.navRaycast(myPos + right * side + Vector3.new(0, 1.1, 0), dir * maxDist, exc)
		if hit and hit.Distance < minD then minD = hit.Distance; closestHit = hit end
	end
	return minD, closestHit
end

function H.pickProKiteDir(
	myPos: Vector3, mySpeed: number, preferredDir: Vector3, threats: { any }, hazards: { any },
	arenaCenter: Vector3, arenaRadius: number, orbitSign: number, lastDir: Vector3,
	exc: { Instance }, aggroMode: boolean, meleeStyle: boolean
): Vector3
	local bestDir, bestScore = preferredDir, -1e9
	local toCenter = H.flatUnit(arenaCenter - myPos)
	local stepLook = if meleeStyle then math.max(mySpeed, 16) * 0.2 else math.max(mySpeed, 16) * 0.38
	local threatCentroid, threatW = Vector3.zero, 0
	for _, t in ipairs(threats) do
		if t.dist < 30 then
			local w = math.max(0.2, (30 - t.dist) / 30)
			threatCentroid += t.pos * w; threatW += w
		end
	end
	local packDir = if threatW > 0 then H.flatUnit((threatCentroid / threatW) - myPos) else Vector3.zero
	local orbitTangent = if packDir.Magnitude > 0.05 then Vector3.new(-packDir.Z * orbitSign, 0, packDir.X * orbitSign) else Vector3.zero
	local backCorner = packDir.Magnitude > 0.05 and H.feelersMinDist(myPos, -packDir, 9.0, exc) < 7.5

	for _, cand in ipairs(DIRS_24) do
		local probePos = myPos + cand * 4.5
		if st.stayInsideFences and not H.isInsidePlayable(probePos, 3) then continue end
		local clearD = H.feelersMinDist(myPos, cand, 14.0, exc)
		local floorHit = H.navRaycast(probePos + Vector3.new(0, 2.2, 0), Vector3.new(0, -18, 0), exc, true)
		local score = math.min(clearD, 14.0) * 1.9
		if clearD < 2.6 then score -= 220
		elseif clearD < 4.5 then score -= (4.5 - clearD) * 20
		elseif clearD < 8.5 then
			if H.navRaycast(myPos + Vector3.new(0, 1.1, 0), H.rotateY(cand, 40) * 9.0, exc)
				and H.navRaycast(myPos + Vector3.new(0, 1.1, 0), H.rotateY(cand, -40) * 9.0, exc) then
				score -= 52
			end
		elseif clearD >= 13.0 then score += 14 end
		if not floorHit then score -= 240 end
		if preferredDir.Magnitude > 0.05 then
			score += cand:Dot(preferredDir) * (if meleeStyle then 28 elseif backCorner then 14 else (aggroMode and 25 or 21))
		end
		if st.proOrbit and orbitTangent.Magnitude > 0.05 and #threats > 0 then
			score += cand:Dot(orbitTangent) * (if meleeStyle then 14.0 elseif backCorner then 19.0 else 9.5)
		end
		local futurePos = myPos + cand * stepLook
		for _, z in ipairs(threats) do
			local toZ = H.flatUnit(z.pos - myPos)
			local dotNow = if toZ.Magnitude > 0.05 then cand:Dot(toZ) else 0
			local predD = H.flatDist(futurePos, z.predPos)
			local dangerR = if backCorner then math.max(3.5, z.dodgeR - 2.5) else z.dodgeR
			local bossMult = if z.isBoss then 1.4 else 1.0
			if predD < dangerR then
				local pen = (dangerR - predD) / math.max(dangerR, 1)
				score -= (pen * pen * 145 + 32) * bossMult * (if meleeStyle and not z.isBoss then 0.8 else 1.0)
			elseif not meleeStyle and predD < dangerR + 5 then
				score -= ((dangerR + 5 - predD) / 5) * 20 * bossMult
			end
			if z.dist < dangerR + (meleeStyle and 0.6 or 2.5) and dotNow > 0.35 then
				score -= dotNow * ((dangerR + (meleeStyle and 0.6 or 2.5) - z.dist) * 6.0) * bossMult
			end
		end
		for _, h in ipairs(hazards) do
			local predH, curH = H.flatDist(futurePos, h.pos), H.flatDist(myPos, h.pos)
			if predH < h.rad then score -= ((h.rad - predH) / h.rad) * 240 + 70
			elseif curH < h.rad + 7 then score -= cand:Dot(H.flatUnit(h.pos - myPos)) * (h.rad + 7 - curH) * 5.0 end
		end
		if st.stayInsideFences and toCenter.Magnitude > 0.05 and H.flatDist(arenaCenter, myPos) > arenaRadius * 0.85 then
			score += cand:Dot(toCenter) * 20
		end
		if lastDir.Magnitude > 0.05 then score += cand:Dot(lastDir) * 5.5 end
		if score > bestScore then bestScore = score; bestDir = cand end
	end
	return bestDir
end

-- UI Handles
local UI: { [string]: any } = {
	window = nil, progBar = nil, roundText = nil, statsText = nil, questText = nil,
	dropdowns = {}, lastProgKey = "", lastRoundKey = "", lastStatsKey = "", lastQuestKey = "",
}
function UI.setProgressBar(nameTxt: string, pct: number, text: string)
	if st.destroyed or not UI.progBar then return end
	local c = math.clamp(math.floor(pct + 0.5), 0, 100)
	local k = nameTxt .. "|" .. tostring(c) .. "|" .. text
	if k ~= UI.lastProgKey then UI.lastProgKey = k; pcall(function() UI.progBar:Set(c); UI.progBar:SetText(text) end) end
end
function UI.updateRoundText(t: string, b: string)
	if st.destroyed or not UI.roundText then return end
	local k = t .. "|" .. b
	if k ~= UI.lastRoundKey then UI.lastRoundKey = k; pcall(function() UI.roundText:SetTitle(t); UI.roundText:Set(b) end) end
end
function UI.updateStats(t: string, b: string)
	if st.destroyed or not UI.statsText then return end
	local k = t .. "|" .. b
	if k ~= UI.lastStatsKey then UI.lastStatsKey = k; pcall(function() UI.statsText:SetTitle(t); UI.statsText:Set(b) end) end
end
function UI.updateQuestText(t: string, b: string)
	if st.destroyed or not UI.questText then return end
	local k = t .. "|" .. b
	if k ~= UI.lastQuestKey then UI.lastQuestKey = k; pcall(function() UI.questText:SetTitle(t); UI.questText:Set(b) end) end
end

local VIS = {}
function VIS.spawnBulletLine(startPos: Vector3, endPos: Vector3, col: Color3?)
	if not st.bulletLines or st.destroyed then return end
	local dist = (endPos - startPos).Magnitude
	if dist < 0.2 then return end
	local beam = Instance.new("Part")
	beam.Name = "ZU_Tracer"; beam.Anchored = true; beam.CanCollide = false; beam.CanQuery = false
	beam.CanTouch = false; beam.CastShadow = false; beam.Material = Enum.Material.Neon
	beam.Color = col or Color3.fromRGB(255, 215, 75); beam.Transparency = 0.2
	beam.Size = Vector3.new(0.1, 0.1, dist)
	beam.CFrame = CFrame.lookAt(startPos, endPos) * CFrame.new(0, 0, -dist * 0.5)
	local ig = S.WS:FindFirstChild("Ignore")
	beam.Parent = (ig and ig:FindFirstChild("Tracers")) or S.WS
	S.Tween:Create(beam, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 }):Play()
	S.Debris:AddItem(beam, 0.14)
end
function VIS.clearESP()
	local zf = S.WS:FindFirstChild("Zombies")
	if zf then for _, z in ipairs(zf:GetChildren()) do local hl = z:FindFirstChild("ZU_ESP"); if hl then hl:Destroy() end end end
	local boss = H.getBossModel()
	if boss then local hl = boss:FindFirstChild("ZU_ESP"); if hl then hl:Destroy() end end
	for _, plr in ipairs(S.Players:GetPlayers()) do
		if plr.Character then local hl = plr.Character:FindFirstChild("ZU_TeamESP"); if hl then hl:Destroy() end end
	end
end
function VIS.updateESP()
	local zf = S.WS:FindFirstChild("Zombies")
	if zf then
		for _, z in ipairs(zf:GetChildren()) do
			if z:IsA("Model") then
				local hum, hl = z:FindFirstChildOfClass("Humanoid"), z:FindFirstChild("ZU_ESP")
				if st.esp and hum and hum.Health > 0 then
					if not hl then
						local nh = Instance.new("Highlight"); nh.Name = "ZU_ESP"
						local _, isB = H.getZombieDodgeRadius(z, 16, false)
						nh.FillColor = isB and Color3.fromRGB(255, 165, 35) or Color3.fromRGB(255, 70, 70)
						nh.OutlineColor = Color3.fromRGB(255, 235, 125); nh.FillTransparency = 0.65; nh.Parent = z
					end
				elseif hl then hl:Destroy() end
			end
		end
	end
	local boss, bossAlive = H.getBossModel()
	if boss then
		local hl = boss:FindFirstChild("ZU_ESP")
		if st.esp and bossAlive and not hl then
			local nh = Instance.new("Highlight"); nh.Name = "ZU_ESP"
			nh.FillColor = Color3.fromRGB(230, 50, 255); nh.OutlineColor = Color3.fromRGB(255, 240, 130)
			nh.FillTransparency = 0.55; nh.Parent = boss
		elseif not (st.esp and bossAlive) and hl then hl:Destroy() end
	end
	for _, plr in ipairs(S.Players:GetPlayers()) do
		if plr ~= lp and plr.Character then
			local downed, hl = H.isPlayerDowned(plr), plr.Character:FindFirstChild("ZU_TeamESP")
			if st.teamEsp and downed and not hl then
				local nh = Instance.new("Highlight"); nh.Name = "ZU_TeamESP"
				nh.FillColor = Color3.fromRGB(60, 235, 195); nh.OutlineColor = Color3.fromRGB(255, 255, 255)
				nh.FillTransparency = 0.35; nh.Parent = plr.Character
			elseif not (st.teamEsp and downed) and hl then hl:Destroy() end
		end
	end
end

-- Shared Economy / Interact Helpers
local ECO = {}

function ECO.repairBarricade(u0: any, bar: Model): boolean
	local now = os.clock()
	if not bar or now - st.lastRepairAt < 0.45 then return false end
	st.lastRepairAt = now
	if u0 and u0.f_fe then pcall(u0.f_fe, "Repair", bar) else pcall(function() REM.Ev:FireServer("Repair", bar) end) end
	st.barriersRepaired += 1
	return true
end

function ECO.tryInstantReload(u0: any, force: boolean?): boolean
	if not u0 or not u0.deployed or not u0.ammo or not u0.ammo.Mag or not u0.ammo.Stored then return false end
	local ld = u0._stats and u0._stats:FindFirstChild("Loadout")
	local eqObj = ld and ld:FindFirstChild("Equipped")
	local eq = eqObj and eqObj:IsA("ObjectValue") and eqObj.Value
	local netObj = eq and eq:FindFirstChild("Net_Loaded")
	local netLoaded = if netObj and netObj:IsA("ValueBase") then tonumber((netObj :: any).Value) or 0 else 0
	local mag, stored = tonumber(u0.ammo.Mag.Value) or 0, tonumber(u0.ammo.Stored.Value) or 0
	if stored <= 0 then return false end
	local isSingle = u0.module and u0.module.reload1shell == true
	local threshold = isSingle and (netLoaded - 1) or ((netLoaded >= 6) and 2 or ((netLoaded > 1) and 1 or 0))
	if not (force or mag <= threshold or (u0.reloading == true and mag < netLoaded)) then return false end
	local now = os.clock()
	if now - st.lastInstantReload < 0.03 then return false end
	st.lastInstantReload = now
	if u0.reloading == true and u0.f_ran then task.spawn(function() pcall(u0.f_ran) end) end
	pcall(function() REM.Ev:FireServer("Reloaded", isSingle and "4" or "3") end)
	return true
end

function ECO.triggerArmoryRefill(u0: any): boolean
	if not u0 or not u0.deployed or u0.downed == true then return false end
	local now = os.clock()
	if now - st.lastArmoryAt < 2.2 then return false end
	st.lastArmoryAt = now
	local ok, entered = pcall(function() return REM.Fn:InvokeServer("Armory", "Enter") end)
	if ok and entered == true then
		local mala = u0.mala or {}
		if u0.f_fe then pcall(u0.f_fe, "Update Loadout", mala[1], mala[2], mala[3], mala[4], mala[5], u0.grenade, u0.perk, "Exit")
		else pcall(function() REM.Ev:FireServer("Update Loadout", mala[1], mala[2], mala[3], mala[4], mala[5], u0.grenade, u0.perk, "Exit") end) end
		pcall(function() REM.Fn:InvokeServer("Armory", "Exit") end)
		if u0.f_updld then pcall(u0.f_updld, mala[1], mala[2], mala[3], mala[4], mala[5], u0.perk) end
		if u0.f_updtb then pcall(u0.f_updtb) end
		if u0.f_fe then pcall(u0.f_fe, "updategunandarms") end
		st.ammoRefills += 1
		return true
	end
	return false
end

function ECO.buyNextPerk(u0: any, ignoreReserve: boolean?): string?
	if not u0 or not u0.deployed or not u0.perks_temporary or not u0._stats then return nil end
	local ptsObj = u0._stats:FindFirstChild("Points")
	local pts = if ptsObj and ptsObj:IsA("ValueBase") then tonumber((ptsObj :: any).Value) or 0 else 0
	local reserve = (not ignoreReserve and st.autoAmmo) and 2500 or 0
	for _, entry in ipairs(PERK_PRIORITY) do
		local pSt = u0.perks_temporary[entry.name]
		if pSt and pSt.Acquired ~= true and pts >= ((tonumber(pSt.Price) or entry.price) + reserve) then
			local ok, res = pcall(function() return REM.Fn:InvokeServer("Purchase P", entry.name, u0.perks_temporary) end)
			if ok and res == true then
				if u0.f_ppd then pcall(u0.f_ppd, entry.name) else pSt.Acquired = true end
				st.perksBought += 1
				return entry.name
			end
		end
	end
	return nil
end

function ECO.tryUpgradeLoadout(u0: any, ignoreReserve: boolean?): number?
	if not u0 or not u0.deployed or u0.downed == true or not u0._stats then return nil end
	local now = os.clock()
	if now - st.lastUpgradeAt < 1.8 then return nil end
	local ptsObj = u0._stats:FindFirstChild("Points")
	local pts = if ptsObj and ptsObj:IsA("ValueBase") then tonumber((ptsObj :: any).Value) or 0 else 0
	if pts < (4000 + ((not ignoreReserve and st.autoAmmo) and 1500 or 0)) then return nil end
	local order = if st.questMeleeMode then { 4, 1, 3, 2 } elseif st.questExplosiveMode then { 3, 1, 2, 4 } elseif st.preferredCombatSlot == 2 then { 2, 1, 3, 4 } else { 1, 3, 2, 4 }
	for _, slotIdx in ipairs(order) do
		local itemName = u0.mala and u0.mala[slotIdx]
		if itemName and itemName ~= "" and (not u0.upgradedguns or u0.upgradedguns[slotIdx] ~= true) then
			st.lastUpgradeAt = now
			local ok, res = pcall(function() return REM.Fn:InvokeServer("Upgrader", slotIdx) end)
			if ok and (res == true or res == "Already upgraded.") then
				if u0.upgradedguns then u0.upgradedguns[slotIdx] = true end
				if u0.f_updm then pcall(u0.f_updm) end
				if u0.f_updtb then pcall(u0.f_updtb) end
				if res == true then st.gunsUpgraded += 1; return slotIdx end
			elseif ok and type(res) == "string" and string.find(res, "Insufficient") then break end
		end
	end
	return nil
end

function ECO.tryActivateTurret(u0: any): boolean
	if not st.autoTurrets or not u0 or not u0.deployed or u0.downed == true or not u0._stats then return false end
	local now = os.clock()
	if now - st.lastTurretAt < 4.0 then return false end
	local ptsObj = u0._stats:FindFirstChild("Points")
	if ((ptsObj and ptsObj:IsA("ValueBase") and tonumber((ptsObj :: any).Value)) or 0) < (1000 + (st.autoAmmo and 1500 or 0)) then return false end
	local map = S.WS:FindFirstChild("Map")
	local turFolder = map and map:FindFirstChild("Turrets")
	if not turFolder then return false end
	for _, tr in ipairs(turFolder:GetChildren()) do
		local act = tr:FindFirstChild("Activated")
		if act and act:IsA("BoolValue") and act.Value == false then
			st.lastTurretAt = now
			if u0.f_fe then pcall(u0.f_fe, "Construct", "Turret", tr) else pcall(function() REM.Ev:FireServer("Construct", "Turret", tr) end) end
			st.turretsActivated += 1
			return true
		end
	end
	return false
end

-- Smart Open-Map Auto-Vote (fixes off-screen VoteGui.Visible=true bug & scores all 17 maps)
function ECO.trySmartMapVote(u0: any)
	if not st.autoMapVote or not REM.Ev4 then return end
	local mm = S.RS:FindFirstChild("Matchmaking")
	local mv = mm and mm:FindFirstChild("MapVote")
	local timerVal = mv and mv:FindFirstChild("Timer")
	local vg = u0 and u0.gui and u0.gui:FindFirstChild("Deployed") and u0.gui.Deployed:FindFirstChild("VoteGui")
	if not vg then return end
	local active = (timerVal and timerVal:IsA("IntValue") and timerVal.Value > 0) or (vg.Visible and vg.Position.X.Scale > -0.1)
	if not active then st.lastVoteSig = ""; return end
	local b1, b2 = vg:FindFirstChild("ImageButton1"), vg:FindFirstChild("ImageButton2")
	local n1 = b1 and b1:FindFirstChild("TextLabel1") and b1.TextLabel1.Text or ""
	local n2 = b2 and b2:FindFirstChild("TextLabel1") and b2.TextLabel1.Text or ""
	if n1 == "" and n2 == "" then return end
	local sig = n1 .. "|" .. n2
	if sig == st.lastVoteSig then return end
	local s1, s2 = MAP_OPEN_SCORE[n1] or 45, MAP_OPEN_SCORE[n2] or 45
	local pick = (s2 > s1) and 2 or 1
	st.lastVoteSig = sig
	st.lastVoteChoice = (pick == 2) and n2 or n1
	pcall(function() REM.Ev4:FireServer("Vote", pick) end)
end

function ECO.clickDeployButton(depBtn: GuiButton)
	local triggered = false
	if getconnections then
		local ok, conns = pcall(getconnections, depBtn.Activated)
		if ok and type(conns) == "table" then
			for _, conn in ipairs(conns) do
				if conn.Function then task.spawn(conn.Function); triggered = true end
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
			task.delay(0.05, function() S.VIM:SendMouseButtonEvent(cx, cy, 0, false, game, 1) end)
		end)
	end
end

function ECO.runAutoJoin()
	st.joinGen += 1
	local myGen, lastDep = st.joinGen, 0
	task.spawn(function()
		while st.autoJoin and not st.destroyed and st.joinGen == myGen do
			H.safe(function()
				local u0 = H.getU0(false)
				ECO.trySmartMapVote(u0)
				local mm = S.RS:FindFirstChild("Matchmaking")
				local ready = mm and mm:FindFirstChild("Ready") and mm.Ready.Value == true
				local now = os.clock()
				if u0 and u0.gui then
					local mainMenu = u0.gui:FindFirstChild("MainMenu")
					local depBtn = mainMenu and mainMenu:FindFirstChild("Bar1") and mainMenu.Bar1:FindFirstChild("Deploy")
					local spObj = u0._stats and u0._stats:FindFirstChild("Spawnable")
					local spawnable = spObj and spObj:IsA("BoolValue") and spObj.Value
					local needDep = not u0.deployed or (u0.mainmenuenabled == true and mainMenu and mainMenu.Visible == true) or (u0.matchmaking and u0.matchmaking.Spectating == true)
					if needDep and ready and spawnable and depBtn and depBtn:IsA("GuiButton") and rawget(_G, "armory") ~= true and (now - lastDep > 2.2) then
						lastDep = now
						ECO.clickDeployButton(depBtn)
					end
				end
			end)
			task.wait(0.6)
		end
	end)
end

function ECO.runInstantReload()
	st.rlGen += 1
	local myGen = st.rlGen
	task.spawn(function()
		while st.instantReload and not st.destroyed and st.rlGen == myGen do
			H.safe(function()
				local u0 = H.getU0(false)
				if u0 and u0.deployed then ECO.tryInstantReload(u0, false) end
			end)
			task.wait(0.04)
		end
	end)
end

function ECO.runAutoPerks()
	st.perkGen += 1
	local myGen = st.perkGen
	task.spawn(function()
		while (st.autoPerks or st.autoUpgrade or st.autoTurrets) and not st.destroyed and st.perkGen == myGen do
			H.safe(function()
				local u0 = H.getU0(false)
				if u0 and u0.deployed then
					if st.autoPerks then ECO.buyNextPerk(u0, false) end
					if st.autoUpgrade then ECO.tryUpgradeLoadout(u0, false) end
					if st.autoTurrets then ECO.tryActivateTurret(u0) end
				end
			end)
			task.wait(1.0)
		end
	end)
end

function ECO.runAutoRevive()
	st.revGen += 1
	local myGen, lastRev, wasDowned = st.revGen, {} :: { [Player]: number }, {} :: { [Player]: boolean }
	task.spawn(function()
		while (st.autoSelfRevive or st.autoReviveTeam) and not st.destroyed and st.revGen == myGen do
			local nearestTmPos: Vector3? = nil
			H.safe(function()
				local u0 = H.getU0(false)
				local hrp = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
				local nearestD = math.huge
				if u0 and u0.deployed then
					local now = os.clock()
					if u0.downed == true then
						if st.autoSelfRevive and now - (lastRev[lp] or 0) >= 0.4 then
							lastRev[lp] = now; pcall(function() REM.Ev:FireServer("Revive", lp) end)
						end
						wasDowned[lp] = true
					else
						if wasDowned[lp] then wasDowned[lp] = false; st.revivesDone += 1 end
						if st.autoReviveTeam then
							for _, plr in ipairs(S.Players:GetPlayers()) do
								local downed, tmHrp, revPrompt = H.isPlayerDowned(plr)
								if downed and tmHrp then
									wasDowned[plr] = true
									if now - (lastRev[plr] or 0) >= 0.45 then
										lastRev[plr] = now
										pcall(function() REM.Ev:FireServer("Revive", plr) end)
										if revPrompt then
											if fireproximityprompt then pcall(fireproximityprompt, revPrompt) end
											pcall(function() revPrompt:InputHoldBegin(); revPrompt:InputHoldEnd() end)
										end
									end
									if hrp and hrp:IsA("BasePart") then
										local d = H.flatDist(tmHrp.Position, hrp.Position)
										if d < nearestD then nearestD = d; nearestTmPos = tmHrp.Position end
									end
								elseif wasDowned[plr] then wasDowned[plr] = false; st.revivesDone += 1 end
							end
						end
					end
				end
			end)
			st.downedTeammatePos = nearestTmPos
			task.wait(0.18)
		end
		st.downedTeammatePos = nil
	end)
end

function ECO.remoteCollectItem(hrp: BasePart, item: Instance, isReward: boolean, dist: number): boolean
	if isReward and dist > 15 then return false end
	local triggered = false
	for _, d in ipairs(item:GetDescendants()) do
		if d:IsA("ProximityPrompt") then
			if fireproximityprompt then pcall(fireproximityprompt, d) end
			pcall(function() d:InputHoldBegin(); d:InputHoldEnd() end)
			triggered = true
		elseif d:IsA("ClickDetector") and fireclickdetector then
			pcall(fireclickdetector, d); triggered = true
		elseif d:IsA("BasePart") and firetouchinterest then
			pcall(function() firetouchinterest(hrp, d, 0); firetouchinterest(hrp, d, 1) end); triggered = true
		end
	end
	if item:IsA("BasePart") and firetouchinterest then
		pcall(function() firetouchinterest(hrp, item, 0); firetouchinterest(hrp, item, 1) end); triggered = true
	end
	return triggered
end

function ECO.noteLoot(item: Instance)
	local low = string.lower(item.Name)
	for _, d in ipairs(item:GetDescendants()) do if d:IsA("StringValue") then low ..= " " .. string.lower(d.Value) end end
	local now = os.clock()
	if string.find(low, "insta") then st.instaKillUntil = math.max(st.instaKillUntil, now + 30)
	elseif string.find(low, "double") or string.find(low, "2x") then st.doubleDmgUntil = math.max(st.doubleDmgUntil, now + 30) end
end

function ECO.runPowerupCollector()
	st.puGen += 1
	local myGen, seen = st.puGen, makeWeak()
	task.spawn(function()
		while st.autoPowerups and not st.destroyed and st.puGen == myGen do
			local bestRewardPos: Vector3? = nil
			H.safe(function()
				local hrp = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
				if not hrp or not hrp:IsA("BasePart") then return end
				local bestD, containers = math.huge, {} :: { { f: Instance, rew: boolean } }
				local ig = S.WS:FindFirstChild("Ignore")
				if ig then
					if ig:FindFirstChild("Rewards") then table.insert(containers, { f = ig.Rewards, rew = true }) end
					if ig:FindFirstChild("PowerUps") then table.insert(containers, { f = ig.PowerUps, rew = false }) end
				end
				if S.WS:FindFirstChild("Rewards") then table.insert(containers, { f = S.WS.Rewards, rew = true }) end
				if S.WS:FindFirstChild("PowerUps") then table.insert(containers, { f = S.WS.PowerUps, rew = false }) end
				for _, c in ipairs(containers) do
					for _, item in ipairs(c.f:GetChildren()) do
						if item.Name ~= "Spawns" then
							local part = item:IsA("BasePart") and item or item:FindFirstChildWhichIsA("BasePart", true)
							if part then
								local d = H.flatDist(part.Position, hrp.Position)
								if ECO.remoteCollectItem(hrp, item, c.rew, d) and not seen[item] then
									seen[item] = true; st.powerupsCollected += 1; ECO.noteLoot(item)
								end
								if c.rew and d < 220 and d < bestD then bestD = d; bestRewardPos = part.Position end
							end
						end
					end
				end
			end)
			st.pendingLootPos = bestRewardPos
			task.wait(0.18)
		end
		st.pendingLootPos = nil
	end)
end

-- Christmas Update (Dec 17): Gift Collector & ESP
local XMAS = { recentGifts = makeWeak() }
function XMAS.getGiftParts(): { BasePart }
	local out, map = {} :: { BasePart }, S.WS:FindFirstChild("Map")
	local dec = map and map:FindFirstChild("Decorations")
	if not dec then return out end
	for _, d in ipairs(dec:GetDescendants()) do
		if d:IsA("TouchTransmitter") and d.Parent and d.Parent:IsA("BasePart") then table.insert(out, d.Parent) end
	end
	return out
end
function XMAS.collectGift(hrp: BasePart, part: BasePart): boolean
	if not part or not part.Parent then return false end
	local now = os.clock()
	if XMAS.recentGifts[part] and now - XMAS.recentGifts[part] < 1.2 then return false end
	XMAS.recentGifts[part] = now
	if firetouchinterest then
		pcall(function() firetouchinterest(hrp, part, 0); task.wait(0.05); firetouchinterest(hrp, part, 1) end)
		task.wait(0.12)
		if not part.Parent or not part:FindFirstChildOfClass("TouchTransmitter") then st.xmasCollected += 1; return true end
	end
	return false
end
function XMAS.collectAll(): number
	local hrp = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
	if not hrp or not hrp:IsA("BasePart") then return 0 end
	local got = 0
	for _, p in ipairs(XMAS.getGiftParts()) do if st.destroyed then break end; if XMAS.collectGift(hrp, p) then got += 1 end end
	return got
end
function XMAS.clearESP()
	local map = S.WS:FindFirstChild("Map")
	local dec = map and map:FindFirstChild("Decorations")
	if dec then for _, d in ipairs(dec:GetDescendants()) do if d.Name == "ZU_XmasESP" then d:Destroy() end end end
end
function XMAS.updateESP()
	if not st.xmasEsp then XMAS.clearESP(); return end
	for _, part in ipairs(XMAS.getGiftParts()) do
		if not part:FindFirstChild("ZU_XmasESP") then
			local hl = Instance.new("Highlight"); hl.Name = "ZU_XmasESP"
			hl.FillColor = Color3.fromRGB(255, 215, 60); hl.OutlineColor = Color3.fromRGB(255, 65, 65)
			hl.FillTransparency = 0.4; hl.Parent = part
		end
	end
end
function XMAS.runAutoCollector()
	st.xmasGen += 1
	local myGen = st.xmasGen
	task.spawn(function()
		while (st.autoXmasGifts or st.xmasEsp) and not st.destroyed and st.xmasGen == myGen do
			H.safe(function()
				if st.autoXmasGifts then XMAS.collectAll() end
				if st.xmasEsp then XMAS.updateESP() end
			end)
			task.wait(2.0)
		end
	end)
end

-- Map-Adaptive Smooth AI Movement (with Ignore.Map boundary checks & waypoint shortcutting)
local NAV = {}
function NAV.findNearestBrokenBarricade(myPos: Vector3): (Model?, Vector3?)
	local map = S.WS:FindFirstChild("Map")
	local barFolder = map and map:FindFirstChild("Barricades")
	if not barFolder then return nil, nil end
	local bestBar: Model?, bestPos: Vector3?, bestD = nil, nil, math.huge
	for _, b in ipairs(barFolder:GetChildren()) do
		if b:IsA("Model") then
			local hp, pv = b:FindFirstChild("Health"), b:FindFirstChild("PositionValue")
			if hp and hp:IsA("IntValue") and hp.Value < 100 and pv and pv:IsA("Vector3Value") then
				local d = H.flatDist(pv.Value, myPos)
				if d < 140 and d < bestD then bestD = d; bestBar = b; bestPos = pv.Value end
			end
		end
	end
	return bestBar, bestPos
end

function NAV.stop()
	st.walkGen += 1
	pcall(function() S.Run:UnbindFromRenderStep(RENDER_BIND) end)
	local hum = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
	if hum then pcall(function() hum.AutoRotate = true; hum:Move(Vector3.zero, false) end) end
end

function NAV.start()
	NAV.stop()
	local myGen = st.walkGen
	local nav = {
		waypoints = {} :: { PathWaypoint }, wpIndex = 1, lastPathAt = 0, computing = false,
		lastGoal = nil :: Vector3?, unreachable = makeWeak(), patrolGoal = nil :: Vector3?,
		patrolIdx = 0, lastPatrolAt = 0, desiredDir = Vector3.zero, smoothedDir = Vector3.zero,
		wantJump = false, lastJumpAt = 0, orbitSign = 1, lastPos = nil :: Vector3?,
		lastCheckAt = os.clock(), lastHazardAt = os.clock(), escapeDir = Vector3.zero, escapeUntil = 0,
	}

	local function requestPathAsync(myPos: Vector3, rawTarget: Vector3, ownerInst: Instance?)
		if nav.computing then return end
		local targetPos = H.clampToPlayable(rawTarget)
		local now = os.clock()
		local moved = (nav.lastGoal == nil) or (H.flatDist(targetPos, nav.lastGoal) > 8)
		if #nav.waypoints > 0 and nav.wpIndex <= #nav.waypoints and not moved and (now - nav.lastPathAt < 0.5) then return end
		if now - nav.lastPathAt < 0.22 then return end
		nav.lastPathAt = now; nav.lastGoal = targetPos; nav.computing = true
		task.spawn(function()
			local path = S.Path:CreatePath({ AgentRadius = 2.0, AgentHeight = 5.0, AgentCanJump = true, WaypointSpacing = 4.0 })
			local ok = pcall(function() path:ComputeAsync(myPos, targetPos) end)
			if ok and path.Status == Enum.PathStatus.Success then
				local rawWps = path:GetWaypoints()
				local valid: { PathWaypoint } = {}
				for _, wp in ipairs(rawWps) do
					if H.isInsidePlayable(wp.Position, 1) then table.insert(valid, wp) end
				end
				if #valid >= 2 then nav.waypoints = valid; nav.wpIndex = 2
				elseif #valid == 1 then nav.waypoints = valid; nav.wpIndex = 1
				else nav.waypoints = {} end
			else
				-- Fallback: path to nearest barricade if zombie is outside barricades
				local _, bp = NAV.findNearestBrokenBarricade(targetPos)
				local fbOk = false
				if bp and H.isInsidePlayable(bp, 1) then
					local ok2 = pcall(function() path:ComputeAsync(myPos, bp) end)
					if ok2 and path.Status == Enum.PathStatus.Success then
						nav.waypoints = path:GetWaypoints(); nav.wpIndex = math.min(2, #nav.waypoints); fbOk = true
					end
				end
				if not fbOk then
					nav.waypoints = {}
					if ownerInst then nav.unreachable[ownerInst] = os.clock() + 1.8 end
				end
			end
			nav.computing = false
		end)
	end

	local function followPathDir(myPos: Vector3, targetPos: Vector3, exc: { Instance }, ownerInst: Instance?): Vector3
		requestPathAsync(myPos, targetPos, ownerInst)
		local wps = nav.waypoints
		if #wps > nav.wpIndex then
			for look = math.min(#wps, nav.wpIndex + 4), nav.wpIndex + 1, -1 do
				if wps[look].Action ~= Enum.PathWaypointAction.Jump and not H.navRaycast(myPos + Vector3.new(0, 1.2, 0), wps[look].Position - myPos, exc) then
					nav.wpIndex = look; break
				end
			end
		end
		local wp = wps[nav.wpIndex]
		while wp and H.flatDist(wp.Position, myPos) < 3.6 do
			if wp.Action == Enum.PathWaypointAction.Jump then nav.wantJump = true end
			nav.wpIndex += 1; wp = wps[nav.wpIndex]
		end
		if wp then
			if wp.Action == Enum.PathWaypointAction.Jump and H.flatDist(wp.Position, myPos) < 7.0 then nav.wantJump = true end
			return H.flatUnit(wp.Position - myPos)
		end
		return H.flatUnit(H.clampToPlayable(targetPos) - myPos)
	end

	task.spawn(function()
		while st.autoWalk and not st.tpMode and not st.destroyed and st.walkGen == myGen do
			H.safe(function()
				local u0 = H.getU0(false)
				local char = lp.Character
				local hrp, head, hum = char and char:FindFirstChild("HumanoidRootPart"), char and char:FindFirstChild("Head"), char and char:FindFirstChildOfClass("Humanoid")
				if not u0 or not u0.deployed or not hrp or not hrp:IsA("BasePart") or not head or not head:IsA("BasePart") or not hum or hum.Health <= 0 or u0.downed == true then
					nav.desiredDir = Vector3.zero; nav.waypoints = {}; st.walkStatus = "Paused"; return
				end
				if hrp.Anchored then hrp.Anchored = false end
				local exc = H.getNavExclude(char)
				local myPos, mySpeed, now = hrp.Position, hum.WalkSpeed, os.clock()
				local hDt = math.max(now - nav.lastHazardAt, 0.016); nav.lastHazardAt = now
				local arenaCenter, arenaRadius = H.scanMapGeometry(myPos)

				-- Out-of-bounds recovery
				if st.stayInsideFences and not H.isInsidePlayable(myPos, 0) then
					local safe = H.nearestSafeSpawn(myPos)
					nav.desiredDir = H.flatUnit(safe - myPos)
					nav.waypoints = {}
					st.walkStatus = "OOB Recovery"
					return
				end

				local instaOn, dblOn = H.getActiveBuffs(u0)
				local meleeStyle = (st.questMeleeMode == true or u0.gunnaseo == 4)
				local aggroMode = instaOn or dblOn or meleeStyle
				local boss, bossAlive = H.getBossModel()
				local bossHead = boss and (boss:FindFirstChild("Head") or boss:FindFirstChild("UpperTorso") or boss:FindFirstChild("HumanoidRootPart"))
				local bossHrp = boss and (boss:FindFirstChild("HumanoidRootPart") or bossHead)
				local bossGroundPos = if bossHrp and bossHrp:IsA("BasePart") then Vector3.new(bossHrp.Position.X, myPos.Y, bossHrp.Position.Z) else nil
				local bossDist = if bossGroundPos then H.flatDist(bossGroundPos, myPos) else math.huge
				local bossVis = bossAlive and bossHead and bossHead:IsA("BasePart") and H.hasClearLOS(head.Position, bossHead.Position, char)
				if bossAlive then meleeStyle = false end

				local dodgeVec, closeCount, criticalClose, bossClose, threats = Vector3.zero, 0, false, false, {}
				local nearestVis: { z: Model, head: BasePart, hrp: BasePart, dist: number }? = nil
				local nearestHunt: { z: Model, head: BasePart, hrp: BasePart, dist: number }? = nil
				local zFolder = S.WS:FindFirstChild("Zombies")
				if zFolder then
					for _, z in ipairs(zFolder:GetChildren()) do
						if z:IsA("Model") then
							local zHum = z:FindFirstChildOfClass("Humanoid")
							local zHead = z:FindFirstChild("Head") or z:FindFirstChild("UpperTorso")
							local zHrp = z:FindFirstChild("HumanoidRootPart") or zHead
							if zHum and zHum.Health > 0 and zHead and zHead:IsA("BasePart") and zHrp and zHrp:IsA("BasePart") then
								local d = H.flatDist(zHrp.Position, myPos)
								local zVel = H.getSmoothedZombieVel(z, zHrp, now)
								local dodgeR, isBoss = H.getZombieDodgeRadius(z, Vector3.new(zVel.X, 0, zVel.Z).Magnitude, aggroMode)
								if meleeStyle and not isBoss then
									local zn = z:FindFirstChild("ZombieName")
									if ((zn and zn:IsA("StringValue") and zn.Value) or "") ~= "Boomer" then dodgeR = 4.6 end
								end
								local predPos = zHrp.Position + Vector3.new(zVel.X, 0, zVel.Z) * (meleeStyle and 0.22 or 0.4)
								local predDist = H.flatDist(predPos, myPos)
								if d < 34 or predDist < 32 then table.insert(threats, { pos = zHrp.Position, predPos = predPos, dist = d, dodgeR = dodgeR, isBoss = isBoss }) end
								local effDist = math.min(d, predDist)
								if effDist < dodgeR then
									local away = H.flatUnit(myPos - predPos)
									if away.Magnitude < 0.1 then away = H.flatUnit(arenaCenter - myPos) end
									local w = ((dodgeR - effDist) / math.max(dodgeR, 1)) * (isBoss and 1.85 or 1.15)
									local tang = Vector3.new(-away.Z * nav.orbitSign, 0, away.X * nav.orbitSign)
									dodgeVec += (if meleeStyle and not isBoss then (away * 0.65 + tang * 1.35) else (away * 1.1 + tang * 0.7)) * w
									closeCount += 1
									if d < (meleeStyle and 4.0 or 7.5) then criticalClose = true end
									if isBoss then bossClose = true end
								end
								local blk = nav.unreachable[z]
								if (not blk or now >= blk) and (not nearestHunt or d < nearestHunt.dist) then nearestHunt = { z = z, head = zHead, hrp = zHrp, dist = d } end
								if H.hasClearLOS(head.Position, zHead.Position, char) and (not nearestVis or d < nearestVis.dist) then nearestVis = { z = z, head = zHead, hrp = zHrp, dist = d } end
							end
						end
					end
				end

				local hazards, hazardEscape, inHazard = H.collectHazards(myPos, hDt), Vector3.zero, false
				for _, hz in ipairs(hazards) do
					local d2 = H.flatDist(hz.pos, myPos)
					if d2 < hz.rad then
						inHazard = true
						local away = H.flatUnit(myPos - hz.pos)
						if away.Magnitude < 0.1 then away = H.flatUnit(arenaCenter - myPos) end
						hazardEscape += away * (((hz.rad - d2) / hz.rad) * 2.4 + 0.6)
					end
				end

				local brokenBar, barPos = nil, nil
				if st.autoRepair then
					brokenBar, barPos = NAV.findNearestBrokenBarricade(myPos)
					if brokenBar and barPos and H.flatDist(barPos, myPos) <= 7.5 then ECO.repairBarricade(u0, brokenBar) end
				end

				local meleeMaxRange = 8.0
				if meleeStyle and u0._stats and u0._stats:FindFirstChild("Loadout") then
					local rr = u0._stats.Loadout:FindFirstChild("Melee") and u0._stats.Loadout.Melee:FindFirstChild("RaycastRange")
					if rr and rr:IsA("ValueBase") then meleeMaxRange = tonumber((rr :: any).Value) or 8.0 end
				end
				local minRange = if meleeStyle then 4.6 else math.max(5, (if aggroMode then math.min(st.combatRange, 15) else st.combatRange) - 4)
				local maxRange = if meleeStyle then math.clamp(meleeMaxRange - 0.65, 5.4, 7.6) else ((if aggroMode then math.min(st.combatRange, 15) else st.combatRange) + 4)

				if now < nav.escapeUntil and nav.escapeDir.Magnitude > 0.1 then
					nav.desiredDir = nav.escapeDir; st.walkStatus = "Juking Out"
				elseif inHazard and hazardEscape.Magnitude > 0.05 then
					nav.desiredDir = H.pickProKiteDir(myPos, mySpeed, H.flatUnit(hazardEscape), threats, hazards, arenaCenter, arenaRadius, nav.orbitSign, nav.smoothedDir, exc, aggroMode, false)
					st.walkStatus = "Dodging AoE/Rocket"
				elseif dodgeVec.Magnitude > 0.05 or closeCount > 0 then
					local lD = H.feelersMinDist(myPos, H.rotateY(H.flatUnit(dodgeVec), 75), 11.0, exc)
					local rD = H.feelersMinDist(myPos, H.rotateY(H.flatUnit(dodgeVec), -75), 11.0, exc)
					if math.abs(lD - rD) > 2.5 then nav.orbitSign = (lD > rD) and 1 or -1 end
					nav.desiredDir = H.pickProKiteDir(myPos, mySpeed, H.flatUnit(dodgeVec), threats, hazards, arenaCenter, arenaRadius, nav.orbitSign, nav.smoothedDir, exc, aggroMode, meleeStyle)
					if criticalClose then nav.wantJump = true end
					st.walkStatus = bossClose and "Kiting Boss" or (meleeStyle and "Melee Weave" or string.format("Kiting (%d)", math.max(closeCount, 1)))
				elseif st.autoReviveTeam and st.walkToRevive and st.downedTeammatePos and H.flatDist(st.downedTeammatePos, myPos) < 240 then
					local fDist = H.flatDist(st.downedTeammatePos, myPos)
					if fDist <= 5.5 then nav.desiredDir = Vector3.zero; st.walkStatus = "Reviving Ally"
					else nav.desiredDir = H.pickProKiteDir(myPos, mySpeed, followPathDir(myPos, st.downedTeammatePos, exc, nil), threats, hazards, arenaCenter, arenaRadius, nav.orbitSign, nav.smoothedDir, exc, aggroMode, false); st.walkStatus = string.format("Revive (%d st)", math.floor(fDist)) end
				elseif st.pendingLootPos and H.flatDist(st.pendingLootPos, myPos) < 240 then
					local lPos: Vector3 = st.pendingLootPos
					if H.flatDist(lPos, myPos) < 2.2 then nav.desiredDir = Vector3.zero
					else
						local raw = if H.hasClearLOS(head.Position, lPos + Vector3.new(0, 2, 0), char) then H.flatUnit(lPos - myPos) else followPathDir(myPos, lPos, exc, nil)
						nav.desiredDir = H.pickProKiteDir(myPos, mySpeed, raw, threats, hazards, arenaCenter, arenaRadius, nav.orbitSign, nav.smoothedDir, exc, aggroMode, false)
					end
					st.walkStatus = "CarePkg Run"
				elseif bossAlive and bossGroundPos then
					local pref = if not bossVis or bossDist > 38 then followPathDir(myPos, bossGroundPos, exc, nil)
						elseif bossDist < 20 then H.flatUnit(myPos - bossGroundPos)
						else Vector3.new(-H.flatUnit(bossGroundPos - myPos).Z * nav.orbitSign, 0, H.flatUnit(bossGroundPos - myPos).X * nav.orbitSign)
					nav.desiredDir = H.pickProKiteDir(myPos, mySpeed, pref, threats, hazards, arenaCenter, arenaRadius, nav.orbitSign, nav.smoothedDir, exc, aggroMode, false)
					st.walkStatus = string.format("Boss Orbit (%d st)", math.floor(bossDist))
				elseif nearestVis then
					if meleeStyle then
						local toZ = H.flatUnit(nearestVis.hrp.Position - myPos)
						local strafe = Vector3.new(-toZ.Z * nav.orbitSign, 0, toZ.X * nav.orbitSign)
						if nearestVis.dist > maxRange then
							local p = if nearestVis.dist <= 16 then H.flatUnit(toZ * 0.9 + strafe * 0.35) else followPathDir(myPos, nearestVis.hrp.Position, exc, nearestVis.z)
							nav.desiredDir = H.pickProKiteDir(myPos, mySpeed, p, threats, hazards, arenaCenter, arenaRadius, nav.orbitSign, nav.smoothedDir, exc, true, true)
							st.walkStatus = string.format("Melee Rush (%.1f st)", nearestVis.dist)
						elseif nearestVis.dist < minRange then
							nav.desiredDir = H.pickProKiteDir(myPos, mySpeed, H.flatUnit(-toZ * 0.55 + strafe * 0.85), threats, hazards, arenaCenter, arenaRadius, nav.orbitSign, nav.smoothedDir, exc, true, true)
							st.walkStatus = string.format("Melee Slip (%.1f st)", nearestVis.dist)
						else
							local bias = math.clamp((nearestVis.dist - (minRange + maxRange) * 0.5) * 0.3, -0.35, 0.35)
							nav.desiredDir = H.pickProKiteDir(myPos, mySpeed, H.flatUnit(strafe * 0.92 + toZ * bias), threats, hazards, arenaCenter, arenaRadius, nav.orbitSign, nav.smoothedDir, exc, true, true)
							st.walkStatus = string.format("Melee Slice (%.1f st)", nearestVis.dist)
						end
					elseif nearestVis.dist > maxRange then
						nav.desiredDir = H.pickProKiteDir(myPos, mySpeed, followPathDir(myPos, nearestVis.hrp.Position, exc, nearestVis.z), threats, hazards, arenaCenter, arenaRadius, nav.orbitSign, nav.smoothedDir, exc, aggroMode, false)
						st.walkStatus = string.format("Engaging (%d st)", math.floor(nearestVis.dist))
					elseif nearestVis.dist < minRange then
						nav.desiredDir = H.pickProKiteDir(myPos, mySpeed, H.flatUnit(myPos - nearestVis.hrp.Position), threats, hazards, arenaCenter, arenaRadius, nav.orbitSign, nav.smoothedDir, exc, aggroMode, false)
						st.walkStatus = string.format("Back-Kite (%d st)", math.floor(nearestVis.dist))
					elseif st.proOrbit and #threats > 0 then
						local toZ = H.flatUnit(nearestVis.hrp.Position - myPos)
						nav.desiredDir = H.pickProKiteDir(myPos, mySpeed, Vector3.new(-toZ.Z * nav.orbitSign, 0, toZ.X * nav.orbitSign), threats, hazards, arenaCenter, arenaRadius, nav.orbitSign, nav.smoothedDir, exc, aggroMode, false)
						st.walkStatus = string.format("Orbit (%d st)", math.floor(nearestVis.dist))
					else
						nav.desiredDir = Vector3.zero; st.walkStatus = string.format("Holding (%d st)", math.floor(nearestVis.dist))
					end
				elseif nearestHunt then
					nav.desiredDir = H.pickProKiteDir(myPos, mySpeed, followPathDir(myPos, nearestHunt.hrp.Position, exc, nearestHunt.z), threats, hazards, arenaCenter, arenaRadius, nav.orbitSign, nav.smoothedDir, exc, aggroMode, meleeStyle)
					st.walkStatus = string.format("Hunting (%d st)", math.floor(nearestHunt.dist))
				elseif st.autoRepair and brokenBar and barPos then
					nav.desiredDir = followPathDir(myPos, barPos, exc, nil); st.walkStatus = "Repairing"
				else
					local pg = nav.patrolGoal
					if pg == nil or H.flatDist(pg, myPos) < 6.5 or now - nav.lastPatrolAt > 4.5 then
						nav.lastPatrolAt = now
						local picked: Vector3? = nil
						if #H.floorPoints > 0 then
							for _ = 1, 8 do
								nav.patrolIdx = (nav.patrolIdx % #H.floorPoints) + 1
								local cand = H.floorPoints[nav.patrolIdx]
								if H.flatDist(cand, myPos) > 16 and H.isInsidePlayable(cand, 2) then picked = cand; break end
							end
						end
						if not picked then picked = H.nearestSafeSpawn(myPos) end
						nav.patrolGoal = picked; pg = picked
					end
					if pg and H.flatDist(pg, myPos) > 6 then nav.desiredDir = followPathDir(myPos, pg, exc, nil); st.walkStatus = "Roaming (" .. H.mapName .. ")"
					else nav.desiredDir = Vector3.zero; st.walkStatus = "Waiting" end
				end

				if nav.desiredDir.Magnitude > 0.15 then
					if nav.lastPos and now - nav.lastCheckAt >= 0.35 then
						local moved = H.flatDist(myPos, nav.lastPos)
						nav.lastPos = myPos; nav.lastCheckAt = now
						if moved < 1.1 then
							nav.orbitSign = -nav.orbitSign; nav.waypoints = {}; nav.patrolGoal = nil; nav.wantJump = true
							nav.escapeDir = H.pickProKiteDir(myPos, mySpeed, H.rotateY(nav.desiredDir, 105 * nav.orbitSign), threats, hazards, arenaCenter, arenaRadius, nav.orbitSign, nav.smoothedDir, exc, aggroMode, meleeStyle)
							nav.escapeUntil = now + 0.42
						end
					elseif not nav.lastPos then nav.lastPos = myPos; nav.lastCheckAt = now end
				else nav.lastPos = nil end
			end)
			task.wait(0.05)
		end
	end)

	S.Run:BindToRenderStep(RENDER_BIND, Enum.RenderPriority.Character.Value + 5, function(dt)
		if not st.autoWalk or st.tpMode or st.destroyed or st.walkGen ~= myGen then return end
		local u0 = H.getU0(false)
		local char = lp.Character
		local hrp, head, hum = char and char:FindFirstChild("HumanoidRootPart"), char and char:FindFirstChild("Head"), char and char:FindFirstChildOfClass("Humanoid")
		if not u0 or not u0.deployed or not hrp or not hrp:IsA("BasePart") or not hum or hum.Health <= 5 or u0.downed == true or rawget(_G, "armory") == true then return end
		local mode3 = u0._stats and u0._stats:FindFirstChild("Settings") and u0._stats.Settings:FindFirstChild("Mode3PS")
		local isFollowMouse = mode3 and mode3:IsA("StringValue") and mode3.Value == "Following"
		if st.visualAim and st.aimPos and (os.clock() - st.aimUpdatedAt < 0.45) and head and head:IsA("BasePart") then
			if not isFollowMouse then
				local flatLook = H.flatUnit(st.aimPos - hrp.Position)
				if flatLook.Magnitude > 0.05 then
					hum.AutoRotate = false
					hrp.CFrame = hrp.CFrame:Lerp(CFrame.lookAt(hrp.Position, hrp.Position + flatLook), math.clamp(dt * 24, 0, 1))
				end
			end
			local dAim = st.aimPos - head.Position
			if dAim.Magnitude > 0.05 and u0.ftweld and typeof(u0.ftweld.C0) == "CFrame" then
				u0.ftweld.C0 = u0.ftweld.C0 * CFrame.Angles(math.asin(math.clamp(dAim.Unit.Y, -0.88, 0.88)) * 0.75, 0, 0)
			end
		elseif not isFollowMouse then hum.AutoRotate = true end
		if st.maxSpeed and not u0.proned and not u0.crouched and nav.desiredDir.Magnitude > 0.05 then hum.WalkSpeed = 24 end
		if nav.desiredDir.Magnitude < 0.05 then
			nav.smoothedDir = nav.smoothedDir:Lerp(Vector3.zero, math.clamp(dt * 14, 0, 1))
			hum:Move(if nav.smoothedDir.Magnitude > 0.05 then nav.smoothedDir else Vector3.zero, false)
			return
		end
		local exc, myPos, now = H.getNavExclude(char), hrp.Position, os.clock()
		local clearD, hitRes = H.feelersMinDist(myPos, nav.desiredDir, 4.5, exc)
		local floorAhead = H.navRaycast(myPos + nav.desiredDir * 4.0 + Vector3.new(0, 2.0, 0), Vector3.new(0, -18, 0), exc, true)
		local moveDir = nav.desiredDir
		if clearD >= 3.4 and floorAhead then
			if H.navRaycast(myPos + Vector3.new(0, -1.7, 0), nav.desiredDir * 3.4, exc) and not H.navRaycast(myPos + Vector3.new(0, 1.0, 0), nav.desiredDir * 5.2, exc) then
				nav.wantJump = true
			end
		else
			local picked = false
			if hitRes then
				local n = H.flatUnit(hitRes.Normal)
				if n.Magnitude > 0.1 then
					local slide = H.flatUnit(nav.desiredDir - n * nav.desiredDir:Dot(n))
					if slide.Magnitude > 0.25 and H.feelersMinDist(myPos, slide, 3.8, exc) >= 2.8 and H.navRaycast(myPos + slide * 3.8 + Vector3.new(0, 2.0, 0), Vector3.new(0, -18, 0), exc, true) then
						moveDir = slide; picked = true
					end
				end
			end
			if not picked then
				local bestCand, bestSc = nav.desiredDir, -1e6
				for _, deg in ipairs({ 35 * nav.orbitSign, -35 * nav.orbitSign, 65 * nav.orbitSign, -65 * nav.orbitSign, 95 * nav.orbitSign, -95 * nav.orbitSign, 130 * nav.orbitSign, -130 * nav.orbitSign }) do
					local cand = H.rotateY(nav.desiredDir, deg)
					local cD = H.feelersMinDist(myPos, cand, 6.0, exc)
					local fHit = H.navRaycast(myPos + cand * 3.8 + Vector3.new(0, 2.0, 0), Vector3.new(0, -18, 0), exc, true)
					local sc = math.min(cD, 6.0) * 6 + math.cos(math.rad(deg)) * 4 - (cD < 2.8 and 50 or 0) - (not fHit and 80 or 0)
					if sc > bestSc then bestSc = sc; bestCand = cand end
				end
				moveDir = bestCand
			end
		end
		nav.smoothedDir = H.flatUnit(nav.smoothedDir:Lerp(moveDir, math.clamp(dt * 14, 0, 1)))
		if nav.smoothedDir.Magnitude < 0.05 then nav.smoothedDir = moveDir end
		hum:Move(nav.smoothedDir, false)
		if nav.wantJump then
			nav.wantJump = false
			local hSt = hum:GetState()
			if now - nav.lastJumpAt >= 0.72 and hum.FloorMaterial ~= Enum.Material.Air and hSt ~= Enum.HumanoidStateType.Freefall and hSt ~= Enum.HumanoidStateType.Jumping then
				nav.lastJumpAt = now; hum.Jump = true
			end
		end
	end)
end

-- Smooth Anti-Rubberband Teleport Mode (LinearVelocity + Dual Cap + Pathfind Around Indoor Walls)
local TP = {
	lv = nil :: LinearVelocity?,
	att = nil :: Attachment?,
	wps = {} :: { PathWaypoint },
	wpIdx = 1,
	lastPathAt = 0,
	lastGoal = nil :: Vector3?,
	computing = false,
}

function TP.cleanupHover(hrp: BasePart?)
	pcall(function()
		if TP.lv then TP.lv:Destroy(); TP.lv = nil end
		if TP.att then TP.att:Destroy(); TP.att = nil end
	end)
	local h = hrp or (lp.Character and lp.Character:FindFirstChild("HumanoidRootPart"))
	if h and h:IsA("BasePart") then
		pcall(function()
			for _, n in ipairs({ "ZU_TP_LV", "ZU_TP_Att" }) do local ex = h:FindFirstChild(n); if ex then ex:Destroy() end end
			h.Anchored = false
			h.AssemblyLinearVelocity = Vector3.zero
		end)
	end
end

function TP.ensureHover(hrp: BasePart)
	hrp.Anchored = false
	hrp.AssemblyLinearVelocity = Vector3.zero
	if not TP.att or TP.att.Parent ~= hrp then
		TP.cleanupHover(hrp)
		local att = Instance.new("Attachment"); att.Name = "ZU_TP_Att"; att.Parent = hrp
		local lv = Instance.new("LinearVelocity"); lv.Name = "ZU_TP_LV"; lv.Attachment0 = att
		lv.MaxForce = math.huge; lv.VectorVelocity = Vector3.zero; lv.Parent = hrp
		TP.att = att; TP.lv = lv
	end
end

function TP.requestDetour(fromPos: Vector3, goalPos: Vector3)
	if TP.computing then return end
	local now = os.clock()
	if TP.lastGoal and (TP.lastGoal - goalPos).Magnitude < 10 and now - TP.lastPathAt < 0.45 then return end
	TP.lastPathAt = now; TP.lastGoal = goalPos; TP.computing = true
	task.spawn(function()
		local p = S.Path:CreatePath({ AgentRadius = 2.0, AgentHeight = 5.0, AgentCanJump = true, WaypointSpacing = 5.0 })
		local ok = pcall(function() p:ComputeAsync(fromPos, H.clampToPlayable(goalPos)) end)
		if ok and p.Status == Enum.PathStatus.Success then
			TP.wps = p:GetWaypoints(); TP.wpIdx = math.min(2, #TP.wps)
		else
			TP.wps = {}
		end
		TP.computing = false
	end)
end

function TP.stepMove(hrp: BasePart, rawGoal: Vector3, dt: number, exc: { Instance }): boolean
	TP.ensureHover(hrp)
	local cur = hrp.Position
	local goal = H.clampToPlayable(rawGoal)
	local delta = goal - cur
	local dist = delta.Magnitude
	local moveTarget = goal

	-- If blocked by a solid indoor wall across >22 studs, follow pathfinding waypoints instead of clipping
	if dist > 22 and H.navRaycast(cur, delta, exc) then
		TP.requestDetour(cur, goal)
		local wp = TP.wps[TP.wpIdx]
		while wp and (wp.Position - cur).Magnitude < 5.0 do TP.wpIdx += 1; wp = TP.wps[TP.wpIdx] end
		if wp then moveTarget = wp.Position + Vector3.new(0, 2.5, 0) end
	end

	local mDelta = moveTarget - cur
	local mDist = mDelta.Magnitude
	-- Dual cap (per-second + per-tick) completely prevents dt-spike rubber-banding
	local maxStep = math.min(10.5, math.clamp(st.tpSpeed, 140, 340) * math.clamp(dt, 1 / 240, 0.045))
	local nextPos = if mDist <= maxStep then moveTarget else (cur + mDelta.Unit * maxStep)
	hrp.CFrame = CFrame.new(nextPos)
	return (goal - nextPos).Magnitude <= 3.0
end

function TP.stop()
	st.tpGen += 1
	st.tpStatus = "Off"
	TP.wps = {}
	TP.cleanupHover(nil)
end

function TP.findBestZombie(): (Model?, BasePart?, BasePart?, boolean)
	local boss, bossAlive = H.getBossModel()
	if bossAlive and boss then
		local bHead = boss:FindFirstChild("Head") or boss:FindFirstChild("UpperTorso") or boss:FindFirstChild("HumanoidRootPart")
		local bHrp = boss:FindFirstChild("HumanoidRootPart") or bHead
		if bHead and bHead:IsA("BasePart") and bHrp and bHrp:IsA("BasePart") then return boss, bHead, bHrp, true end
	end
	local zf = S.WS:FindFirstChild("Zombies")
	local myHrp = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
	if not zf or not myHrp or not myHrp:IsA("BasePart") then return nil, nil, nil, false end
	local bestZ, bestHead, bestHrp, bestD = nil, nil, nil, math.huge
	for _, z in ipairs(zf:GetChildren()) do
		if z:IsA("Model") then
			local hum, zHead, zHrp = z:FindFirstChildOfClass("Humanoid"), z:FindFirstChild("Head") or z:FindFirstChild("UpperTorso"), z:FindFirstChild("HumanoidRootPart")
			zHrp = zHrp or zHead
			if hum and hum.Health > 0 and zHead and zHead:IsA("BasePart") and zHrp and zHrp:IsA("BasePart") then
				local d = (zHrp.Position - myHrp.Position).Magnitude
				if d < bestD then bestD = d; bestZ, bestHead, bestHrp = z, zHead, zHrp end
			end
		end
	end
	return bestZ, bestHead, bestHrp, false
end

function TP.start()
	NAV.stop()
	TP.stop()
	local myGen = st.tpGen
	task.spawn(function()
		local lastDt = 1 / 60
		while st.tpMode and not st.destroyed and st.tpGen == myGen do
			H.safe(function()
				local u0 = H.getU0(false)
				local char = lp.Character
				local hrp, hum = char and char:FindFirstChild("HumanoidRootPart"), char and char:FindFirstChildOfClass("Humanoid")
				if not u0 or not u0.deployed or not hrp or not hrp:IsA("BasePart") or not hum or hum.Health <= 0 or u0.downed == true then
					TP.cleanupHover(hrp and hrp:IsA("BasePart") and hrp or nil)
					st.tpStatus = "Paused"
					return
				end
				local exc = H.getNavExclude(char)
				H.scanMapGeometry(hrp.Position)

				if st.stayInsideFences and not H.isInsidePlayable(hrp.Position, 0) then
					st.tpStatus = "TP -> OOB Safe"
					TP.stepMove(hrp, H.nearestSafeSpawn(hrp.Position), lastDt, exc)
					return
				end
				if st.tpAutoCollect and st.pendingLootPos then
					st.tpStatus = "TP -> Loot"
					TP.stepMove(hrp, st.pendingLootPos + Vector3.new(0, 2.2, 0), lastDt, exc)
					return
				end
				if st.tpAutoCollect and st.autoReviveTeam and st.walkToRevive and st.downedTeammatePos then
					st.tpStatus = "TP -> Revive"
					TP.stepMove(hrp, st.downedTeammatePos + Vector3.new(0, 2.5, 0), lastDt, exc)
					return
				end
				local zModel, zHead, zHrp, isBoss = TP.findBestZombie()
				if zModel and zHead and zHrp then
					local gunName = (u0.mala and u0.gunnaseo and u0.mala[u0.gunnaseo]) or "Weapon"
					local isRocket = (u0.module and u0.module.Rocket == true) or (ROCKET_WEAPONS[gunName] == true)
					local isMelee = (u0.gunnaseo == 4 or (st.questMeleeMode == true and not isBoss))
					local hoverY = if isMelee then 4.2 elseif isRocket then math.max(st.tpHeight, 13.5) else st.tpHeight
					local targetPos = if isMelee then zHrp.Position else zHead.Position
					local ceilHit = H.navRaycast(targetPos, Vector3.new(0, hoverY + 2.0, 0), exc, true)
					if ceilHit then hoverY = math.max(1.8, ceilHit.Distance - 2.0) end
					local arrived = TP.stepMove(hrp, Vector3.new(targetPos.X, targetPos.Y + hoverY, targetPos.Z), lastDt, exc)
					st.aimPos = targetPos; st.aimUpdatedAt = os.clock()
					st.tpStatus = (isBoss and "TP Boss" or "TP Kill") .. (arrived and string.format(" (+%.1f)", hoverY) or " (Path)")
					return
				end
				if st.tpAutoCollect and st.autoXmasGifts and not firetouchinterest then
					local gifts = XMAS.getGiftParts()
					if #gifts > 0 then
						st.tpStatus = string.format("Xmas Gift (%d)", #gifts)
						if TP.stepMove(hrp, gifts[1].Position + Vector3.new(0, 1.5, 0), lastDt, exc) then XMAS.collectGift(hrp, gifts[1]) end
						return
					end
				end
				if st.tpAutoCollect and st.autoPerks and u0.perks_temporary and u0._stats then
					local ptsObj = u0._stats:FindFirstChild("Points")
					local pts = if ptsObj and ptsObj:IsA("ValueBase") then tonumber((ptsObj :: any).Value) or 0 else 0
					local reserve = st.autoAmmo and 2500 or 0
					local pmFolder = S.WS:FindFirstChild("Map") and S.WS.Map:FindFirstChild("PerkMachines")
					for _, entry in ipairs(PERK_PRIORITY) do
						local pSt = u0.perks_temporary[entry.name]
						if pSt and pSt.Acquired ~= true and pts >= ((tonumber(pSt.Price) or entry.price) + reserve) then
							local mach = pmFolder and pmFolder:FindFirstChild(entry.name)
							local mp = mach and (mach:IsA("BasePart") and mach or mach:FindFirstChildWhichIsA("BasePart", true))
							if mp then
								st.tpStatus = "TP -> Perk: " .. entry.name
								if TP.stepMove(hrp, mp.Position + Vector3.new(0, 3.0, 0), lastDt, exc) then ECO.buyNextPerk(u0, false) end
								return
							end
						end
					end
				end
				if st.autoRepair then
					local brokenBar, barPos = NAV.findNearestBrokenBarricade(hrp.Position)
					if brokenBar and barPos then
						st.tpStatus = "TP -> Repair"
						if TP.stepMove(hrp, barPos + Vector3.new(0, 3.0, 0), lastDt, exc) then ECO.repairBarricade(u0, brokenBar) end
						return
					end
				end
				TP.ensureHover(hrp)
				st.tpStatus = "TP Waiting"
			end)
			lastDt = S.Run.Heartbeat:Wait()
		end
		TP.cleanupHover(nil)
	end)
end

-- Battle Pass, Quests, Auto-Buy & Auto-Attachments
local BP: { [string]: any } = {
	catalogBuilt = false, weaponsModule = nil,
	unlockedBySlot = { Primary = {}, Secondary = {}, Tertiary = {}, Melee = {}, Grenade = {}, Perk = {} },
	slotOfItem = {}, classOfItem = {}, tierOfItem = {}, priceOfItem = {}, isGoldItem = {},
}
function BP.buildCatalog()
	if BP.catalogBuilt then return end
	local wzMod = S.RS:FindFirstChild("ModuleScripts") and S.RS.ModuleScripts:FindFirstChild("Weapons Zombies")
	if not wzMod then return end
	local ok, wz = pcall(require, wzMod)
	if not ok or type(wz) ~= "table" then return end
	BP.weaponsModule = wz
	local u0 = H.getU0(false)
	local wc = u0 and u0.weaponclasses or {}
	for tierIdx, tierTbl in ipairs(wz.Weapons or {}) do
		for _, w in ipairs(tierTbl.List or {}) do
			if w.Class ~= "Tool" then
				local slot = "Primary"
				if wc[w.Name] and wc[w.Name].Type then slot = wc[w.Name].Type
				elseif w.Class == "Pistol" or w.Class == "Automatic Pistol" or w.Class == "Hand Cannon" or w.Class == "Derringer" or w.Name == "Shorty" or w.Name == "TAC-14" or w.Name == "KS-23M" or w.Name == "Double Barrel Shotgun" or w.Name == "TP-82" then slot = "Secondary"
				elseif w.Class == "Rkt. Launcher" or w.Class == "Grenade Launcher" or w.Class == "Support" then slot = "Tertiary"
				elseif w.Class == "Perk" then slot = "Perk"
				elseif w.Class == "Grenade" then slot = "Grenade" end
				BP.slotOfItem[w.Name] = slot; BP.classOfItem[w.Name] = w.Class
				BP.tierOfItem[w.Name] = (wc[w.Name] and wc[w.Name].Tier) or tierIdx
				BP.priceOfItem[w.Name] = w.Price or 0
				BP.isGoldItem[w.Name] = (w.Gold ~= nil and w.Gold > 0) or (tierTbl.Name == "Event Tier")
			end
		end
	end
	for _, m in ipairs(wz.Melee or {}) do
		BP.slotOfItem[m.Name] = "Melee"; BP.classOfItem[m.Name] = m.Class
		BP.tierOfItem[m.Name] = 1; BP.priceOfItem[m.Name] = m.Price or 50000; BP.isGoldItem[m.Name] = false
	end
	BP.catalogBuilt = true
end
function BP.isOwned(statsFolder: Folder, itemName: string): boolean
	if not itemName or itemName == "" then return false end
	local owned = statsFolder:FindFirstChild("Owned")
	return owned ~= nil and owned:FindFirstChild(itemName) ~= nil
end
function BP.refreshUnlockedLists(): { [string]: { string } }
	BP.buildCatalog()
	local statsFolder = H.getStats()
	local out: { [string]: { string } } = { Primary = {}, Secondary = {}, Tertiary = {}, Melee = {}, Grenade = {}, Perk = {} }
	if not statsFolder then return out end
	local owned = statsFolder:FindFirstChild("Owned")
	if owned then
		for _, c in ipairs(owned:GetChildren()) do
			local slot = BP.slotOfItem[c.Name]
			if slot and out[slot] then table.insert(out[slot], c.Name) end
		end
	end
	for _, list in pairs(out) do
		table.sort(list, function(a, b)
			local ta, tb = BP.tierOfItem[a] or 0, BP.tierOfItem[b] or 0
			return if ta ~= tb then ta > tb else a < b
		end)
	end
	local ld = statsFolder:FindFirstChild("Loadout")
	if ld then
		for _, sn in ipairs({ "Primary", "Secondary", "Tertiary", "Melee", "Grenade", "Perk" }) do
			local sv = ld:FindFirstChild(sn)
			if sv and sv:IsA("StringValue") and sv.Value ~= "" then
				if st.defaultLoadout[sn] == "" then st.defaultLoadout[sn] = sv.Value end
				if not table.find(out[sn], sv.Value) then table.insert(out[sn], sv.Value) end
			end
		end
	end
	BP.unlockedBySlot = out
	st.dropdownsSynced = true
	return out
end
function BP.syncDropdowns()
	local fresh = BP.refreshUnlockedLists()
	for _, sn in ipairs({ "Primary", "Secondary", "Tertiary", "Melee", "Grenade", "Perk" }) do
		local dd = UI.dropdowns[sn]
		if dd and dd.Refresh then
			local opts = fresh[sn] or {}
			pcall(function() dd:Refresh(#opts > 0 and opts or { "None" }) end)
		end
	end
end
function BP.getPrestigeDiscount(p: number): number
	if p == 1 then return 0.15 elseif p == 2 then return 0.175 elseif p == 3 then return 0.2 elseif p == 4 then return 0.25 elseif p >= 5 then return 0.3 end
	return 0
end
function BP.tryAutoBuyGuns(u0: any): string?
	BP.buildCatalog()
	local sf = H.getStats()
	if not sf or not BP.weaponsModule or os.clock() - st.lastBuyAt < 1.5 then return nil end
	local tv, mv, pv = sf:FindFirstChild("TierUnlocked"), sf:FindFirstChild("Money"), sf:FindFirstChild("Prestige")
	local tierU, money = (tv and tv:IsA("IntValue") and tv.Value) or 1, (mv and mv:IsA("IntValue") and mv.Value) or 0
	local disc = BP.getPrestigeDiscount((pv and pv:IsA("IntValue") and pv.Value) or 0)
	local best: any = nil
	for ti, tt in ipairs(BP.weaponsModule.Weapons or {}) do
		if ti <= tierU and tt.Name ~= "Event Tier" then
			for _, w in ipairs(tt.List or {}) do
				if w.Class ~= "Tool" and not w.Gold and w.Price and w.Price > 0 and not BP.isOwned(sf, w.Name) then
					local cost = math.floor(w.Price * (1 - disc))
					if money >= cost and (not best or ti < best.tier or (ti == best.tier and cost < best.cost)) then
						best = { name = w.Name, cost = cost, tier = ti, slot = BP.slotOfItem[w.Name] }
					end
				end
			end
		end
	end
	if not best then return nil end
	st.lastBuyAt = os.clock()
	local cur: any = false
	if best.slot == "Primary" then local p = u0 and u0.mala and u0.mala[1]; cur = (p and p ~= "") and p or false
	elseif best.slot == "Secondary" then local s = u0 and u0.mala and u0.mala[2]; cur = (s and s ~= "") and s or false end
	local ok, res = pcall(function() return REM.Fn:InvokeServer("Purchase", best.name, best.name, cur) end)
	if ok and res == true then st.gunsBought += 1; BP.syncDropdowns(); return best.name end
	return nil
end
function BP.equipBestAttachmentsForGun(u0: any, sf: Folder, slotIdx: number, gunName: string)
	if not u0 or not gunName or gunName == "" then return end
	local gf = sf:FindFirstChild("Owned") and sf.Owned:FindFirstChild(gunName)
	local af, cf = gf and gf:FindFirstChild("Attachments"), gf and gf:FindFirstChild("CurrentAttachments")
	if not af or not cf then return end
	local function pick(list: { string }, cur: string): string
		for _, a in ipairs(list) do if af:FindFirstChild(a) then return a end end
		return cur
	end
	local function rd(n: string): string
		local ch = cf:FindFirstChild(n)
		return if ch and ch:IsA("StringValue") then ch.Value else ""
	end
	local cO, cG, cB, cS, cC, cA = rd("Optic"), rd("Grip"), rd("Barrel"), rd("Side"), rd("Capacity"), rd("Ammunition")
	local bO = if slotIdx == 1 then pick((BP.classOfItem[gunName] == "Sniper Rifle") and ATT_PRIO.SniperOptic or ATT_PRIO.Optic, cO) else cO
	local bG = if slotIdx == 1 then pick(ATT_PRIO.Grip, cG) else cG
	local bB, bS, bA, bC = pick(ATT_PRIO.Barrel, cB), pick(ATT_PRIO.Side, cS), pick(ATT_PRIO.Ammunition, cA), pick(TUBE_SHOTGUNS[gunName] and ATT_PRIO.TubeCapacity or ATT_PRIO.Capacity, cC)
	if bO == cO and bG == cG and bB == cB and bS == cS and bA == cA and bC == cC then return end
	local tbl = { Optic = bO, Grip = bG, Barrel = bB, Side = bS, Capacity = bC, Ammunition = bA }
	if type(u0.attachments) == "table" and u0.attachments[slotIdx] ~= nil then u0.attachments[slotIdx] = tbl end
	if u0.f_fe then pcall(u0.f_fe, "Update attachments", gunName, tbl) else pcall(function() REM.Ev:FireServer("Update attachments", gunName, tbl) end) end
end
function BP.applyLoadoutChange(u0: any, desired: { [string]: string }): boolean
	local sf = H.getStats()
	local ld = sf and sf:FindFirstChild("Loadout")
	if not u0 or not sf or not ld or not ld:IsA("Folder") then return false end
	local mala = u0.mala or {}
	local function gSlot(n: string, fb: string?): string
		local ch = ld:FindFirstChild(n)
		return if ch and ch:IsA("StringValue") and ch.Value ~= "" then ch.Value else (fb or "")
	end
	local function pOwn(d: string?, c: string): string
		return if d and d ~= "" and BP.isOwned(sf, d) then d else c
	end
	local cP, cS, cT, cM, cG, cK = gSlot("Primary", mala[1]), gSlot("Secondary", mala[2]), gSlot("Tertiary", mala[3]), gSlot("Melee", mala[4]), gSlot("Grenade", u0.grenade), gSlot("Perk", u0.perk)
	local nP, nS, nT, nM, nG, nK = pOwn(desired.Primary, cP), pOwn(desired.Secondary, cS), pOwn(desired.Tertiary, cT), pOwn(desired.Melee, cM), pOwn(desired.Grenade, cG), pOwn(desired.Perk, cK)
	if st.autoEquipBestAtt then BP.equipBestAttachmentsForGun(u0, sf, 1, nP); BP.equipBestAttachmentsForGun(u0, sf, 2, nS) end
	if nP == cP and nS == cS and nT == cT and nM == cM and nG == cG and nK == cK then return true end
	local s5 = mala[5] or ""
	if not u0.deployed then
		u0.mala = { nP, nS, nT, nM, s5 }; u0.grenade = nG; u0.perk = nK
		if u0.f_updld then pcall(u0.f_updld, nP, nS, nT, nM, s5, nK) end
		if u0.f_wg then pcall(u0.f_wg, nP, true) end
		return true
	end
	local po = sf:FindFirstChild("Points")
	if ((po and po:IsA("IntValue") and po.Value) or 0) < 1500 or u0.downed == true then return false end
	local ok, entered = pcall(function() return REM.Fn:InvokeServer("Armory", "Enter") end)
	if not ok or entered ~= true then return false end
	u0.mala = { nP, nS, nT, nM, s5 }; u0.grenade = nG; u0.perk = nK
	if u0.f_fe then pcall(u0.f_fe, "Update Loadout", nP, nS, nT, nM, s5, nG, nK, "Exit")
	else pcall(function() REM.Ev:FireServer("Update Loadout", nP, nS, nT, nM, s5, nG, nK, "Exit") end) end
	pcall(function() REM.Fn:InvokeServer("Armory", "Exit") end)
	if u0.f_updld then pcall(u0.f_updld, nP, nS, nT, nM, s5, nK) end
	if u0.f_updtb then pcall(u0.f_updtb) end
	if u0.f_cg then pcall(u0.f_cg, u0.gunnaseo, u0.gunnaseo) end
	if u0.f_fe then pcall(u0.f_fe, "updategunandarms") end
	return true
end
function BP.getIncompleteMissions(sf: Folder)
	local out, m = {}, sf:FindFirstChild("Missions")
	if not m then return out end
	for _, cn in ipairs(if st.questPriority == "Season First" then { "Season", "Daily" } else { "Daily", "Season" }) do
		local f = m:FindFirstChild(cn)
		if f then
			for _, q in ipairs(f:GetChildren()) do
				local p, t = q:FindFirstChild("Progress"), q:FindFirstChild("Target")
				if p and p:IsA("IntValue") and t and t:IsA("IntValue") and p.Value < t.Value then
					table.insert(out, { name = q.Name, prog = p.Value, target = t.Value, src = cn })
				end
			end
		end
	end
	return out
end
function BP.findBestUnlockedForQuest(sf: Folder, qName: string): (string?, number)
	local list = QUEST_TIERS[qName]
	if not list then return nil, 1 end
	for _, gn in ipairs(list) do
		if BP.isOwned(sf, gn) then
			local sl = BP.slotOfItem[gn]
			return gn, (if sl == "Secondary" then 2 elseif sl == "Tertiary" then 3 else 1)
		end
	end
	return nil, 1
end
function BP.stepBattlePass()
	BP.buildCatalog()
	local sf, u0 = H.getStats(), H.getU0(false)
	if not sf or not u0 then return end
	if not st.dropdownsSynced then BP.syncDropdowns() end
	if st.autoBuyGuns then BP.tryAutoBuyGuns(u0) end
	if st.autoEquipBestAtt and u0.mala then
		if u0.mala[1] then BP.equipBestAttachmentsForGun(u0, sf, 1, u0.mala[1]) end
		if u0.mala[2] then BP.equipBestAttachmentsForGun(u0, sf, 2, u0.mala[2]) end
	end
	if not st.autoQuestMode then
		st.preferredCombatSlot = 1; st.questMeleeMode = false; st.questExplosiveMode = false; st.questSoulSphereMode = false
		st.activeQuestLabel = "Manual / Default"; st.activeQuestPct = 0; st.activeQuestText = "Default Loadout"
		UI.updateQuestText("Quest Mode: OFF", "Using Default Loadout")
		return
	end
	local inc = BP.getIncompleteMissions(sf)
	local cQ: any, cG: string?, cS, mQ: any, sQ: any = nil, nil, 1, nil, nil
	for _, q in ipairs(inc) do
		if QUEST_TIERS[q.name] then
			local g, s = BP.findBestUnlockedForQuest(sf, q.name)
			if g then cQ = q; cG = g; cS = s; break end
		elseif q.name == "Melee" then
			if st.questPriority == "Guns First" then mQ = mQ or q else mQ = q; break end
		elseif q.name == "Soul Sphere" and not sQ then sQ = q end
	end
	if cQ and cG then
		st.questMeleeMode = false; st.questSoulSphereMode = false; st.questExplosiveMode = (cQ.name == "Explosive"); st.preferredCombatSlot = cS
		local desired = table.clone(st.defaultLoadout)
		if cS == 1 then desired.Primary = cG elseif cS == 2 then desired.Secondary = cG elseif cS == 3 then desired.Tertiary = cG end
		BP.applyLoadoutChange(u0, desired)
		st.activeQuestLabel = string.format("%s (%s %d/%d)", cQ.name, cG, cQ.prog, cQ.target)
		st.activeQuestPct = (cQ.prog / math.max(cQ.target, 1)) * 100
		st.activeQuestText = string.format("%s: %d/%d", cQ.name, cQ.prog, cQ.target)
		UI.updateQuestText("Active Quest: " .. cQ.name, string.format("%s · %d / %d (%s)", cG, cQ.prog, cQ.target, cQ.src))
	elseif mQ then
		st.questMeleeMode = true; st.questExplosiveMode = false; st.questSoulSphereMode = false; st.preferredCombatSlot = 4
		BP.applyLoadoutChange(u0, st.defaultLoadout)
		local mName = (u0.mala and u0.mala[4]) or "Melee"
		st.activeQuestLabel = string.format("Melee (%s %d/%d)", mName, mQ.prog, mQ.target)
		st.activeQuestPct = (mQ.prog / math.max(mQ.target, 1)) * 100
		st.activeQuestText = string.format("Melee: %d/%d", mQ.prog, mQ.target)
		UI.updateQuestText("Active Quest: Melee", string.format("%s · %d / %d (%s)", mName, mQ.prog, mQ.target, mQ.src))
	elseif sQ then
		st.questMeleeMode = false; st.questExplosiveMode = false; st.questSoulSphereMode = true; st.preferredCombatSlot = 1
		BP.applyLoadoutChange(u0, st.defaultLoadout)
		st.activeQuestLabel = string.format("Soul Sphere (%d/%d)", sQ.prog, sQ.target)
		st.activeQuestPct = (sQ.prog / math.max(sQ.target, 1)) * 100
		st.activeQuestText = string.format("Soul Sphere: %d/%d", sQ.prog, sQ.target)
		UI.updateQuestText("Active Quest: Soul Sphere", string.format("%d / %d (%s)", sQ.prog, sQ.target, sQ.src))
	else
		st.questMeleeMode = false; st.questExplosiveMode = false; st.questSoulSphereMode = false; st.preferredCombatSlot = 1
		BP.applyLoadoutChange(u0, st.defaultLoadout)
		st.activeQuestLabel = "All Complete · Default"; st.activeQuestPct = 100; st.activeQuestText = "All Quests Done"
		UI.updateQuestText("All Missions Complete", "Restored Default Loadout")
	end
end
function BP.startLoop()
	st.bpGen += 1
	local myGen = st.bpGen
	task.spawn(function()
		while not st.destroyed and st.bpGen == myGen do H.safe(BP.stepBattlePass); task.wait(2.5) end
	end)
end

-- Combat Module (RPM-fixed, boss-cover safe, guarded tracer/barrel calls)
local CMB = {}
function CMB.getSlotInt(slot: Instance?, childName: string): number
	local obj = slot and slot:FindFirstChild(childName)
	return if obj and obj:IsA("ValueBase") then tonumber((obj :: any).Value) or 0 else 0
end
function CMB.hasSlotAmmo(slot: Instance?): boolean
	return CMB.getSlotInt(slot, "Ammo_Loaded") > 0 or CMB.getSlotInt(slot, "Ammo_Stored") > 0
end
function CMB.getBarrelPos(u0: any, fallback: Vector3): Vector3
	local barrel = u0 and u0.t and u0.t:FindFirstChild("Barrel")
	return if barrel and barrel:IsA("BasePart") then barrel.Position else fallback
end
function CMB.pickHitPart(z: Model, fromPos: Vector3, char: Model): (BasePart?, boolean)
	local headPart = z:FindFirstChild("Head")
	if headPart and headPart:IsA("BasePart") then
		if H.hasClearLOS(fromPos, headPart.Position, char) or H.hasClearLOS(fromPos, headPart.Position + Vector3.new(0, 0.25, 0), char) then
			return headPart, true
		end
	end
	for _, pName in ipairs({ "UpperTorso", "LowerTorso", "HumanoidRootPart", "Torso" }) do
		local part = z:FindFirstChild(pName)
		if part and part:IsA("BasePart") and H.hasClearLOS(fromPos, part.Position, char) then return part, false end
	end
	return nil, false
end
function CMB.computeBallisticAim(headPos: Vector3, targetPos: Vector3, targetVel: Vector3, weaponName: string): Vector3
	local stats = LAUNCHER_STATS[weaponName] or { speed = 500, gravity = 196.2, radius = 16 }
	local t = math.clamp((targetPos - headPos).Magnitude / math.max(stats.speed, 100), 0.01, 1.0)
	return targetPos + Vector3.new(targetVel.X, 0, targetVel.Z) * t + Vector3.new(0, 0.5 * stats.gravity * (t * t), 0)
end
function CMB.findLauncherTarget(targets: { any }, myPos: Vector3, bossTarget: any): (Vector3?, Vector3?, number)
	if #targets == 0 then return nil, nil, 0 end
	local bestCenter: Vector3?, bestVel, bestScore = nil, Vector3.zero, 0
	for i, a in ipairs(targets) do
		if not a.isBoss and a.part and a.part.Parent and a.dist >= 13 and a.dist <= 105 then
			local zCnt, sum, velSum = 0, Vector3.zero, Vector3.zero
			for _, b in ipairs(targets) do
				if not b.isBoss and b.part and b.part.Parent and (b.part.Position - a.part.Position).Magnitude <= 20 then
					zCnt += 1
					local hrpB = b.model:FindFirstChild("HumanoidRootPart")
					sum += if hrpB and hrpB:IsA("BasePart") then hrpB.Position else b.part.Position
					velSum += b.part.AssemblyLinearVelocity
				end
			end
			local bossB = if bossTarget and bossTarget.part and bossTarget.part.Parent and (bossTarget.part.Position - a.part.Position).Magnitude <= 20 then 2 else 0
			local sc = zCnt + bossB + (if a.hum.MaxHealth >= 350 then 1 else 0)
			if sc > bestScore and zCnt > 0 then
				local ctr = sum / zCnt
				if H.flatDist(ctr, myPos) >= 13 then bestScore = sc; bestCenter = ctr; bestVel = velSum / zCnt end
			end
		end
		if i > 14 then break end
	end
	if bestCenter then return bestCenter, bestVel, bestScore end
	if bossTarget and bossTarget.part and bossTarget.part.Parent and bossTarget.dist >= 14 and bossTarget.dist <= 105 then
		local bHrp = bossTarget.model:FindFirstChild("HumanoidRootPart")
		return (if bHrp and bHrp:IsA("BasePart") then bHrp.Position else bossTarget.part.Position), bossTarget.part.AssemblyLinearVelocity, 2
	end
	for _, a in ipairs(targets) do
		if a.part and a.part.Parent and a.dist >= 14 and a.dist <= 95 then
			local aHrp = a.model:FindFirstChild("HumanoidRootPart")
			return (if aHrp and aHrp:IsA("BasePart") then aHrp.Position else a.part.Position), a.part.AssemblyLinearVelocity, 1
		end
	end
	return nil, nil, 0
end
function CMB.switchSlot(u0: any, slotIdx: number): boolean
	if not u0 or not u0.f_ce then return false end
	if u0.gunnaseo == slotIdx and u0.ce_in_action ~= true then return true end
	local waitCe = os.clock() + 0.85
	while (u0.ce_in_action == true or u0.changinggun == true) and os.clock() < waitCe do S.Run.Heartbeat:Wait() end
	if u0.ce_in_action == true then return false end
	u0.reloading = false; u0.bolting = false; u0.throwing = false; u0.free = true
	task.spawn(function() pcall(u0.f_ce, slotIdx) end)
	local dl = os.clock() + 1.15
	while (u0.gunnaseo ~= slotIdx or u0.ce_in_action == true) and os.clock() < dl do S.Run.Heartbeat:Wait() end
	if u0.gunnaseo == slotIdx and u0.f_fe then pcall(u0.f_fe, "updategunandarms") end
	return u0.gunnaseo == slotIdx and u0.ce_in_action ~= true
end
function CMB.tryAutoGrenade(u0: any, char: Model, headPos: Vector3, myPos: Vector3, targets: { any }, bossTarget: any)
	if not st.autoGrenade or not u0 or not u0.ammo or not u0.ammo.G or (tonumber(u0.ammo.G.Value) or 0) <= 0 then return end
	local now = os.clock()
	if now - st.lastGrenadeAt < 2.8 then return end
	local gName = u0.grenade
	if not gName or gName == "" or gName == "Flashbang" then return end
	local gStat = u0.gmodule and u0.gmodule.Stats and u0.gmodule.Stats[gName]
	if not gStat or (tonumber(gStat.Damage) or 0) <= 0 then return end
	local throwPos: Vector3?, throwVel, rad, bestCnt = nil, Vector3.zero, tonumber(gStat.Radius) or 20, 0
	for i, a in ipairs(targets) do
		if not a.isBoss and a.part and a.part.Parent and H.flatDist(a.part.Position, myPos) <= 44 then
			local cnt, sum, vSum = 0, Vector3.zero, Vector3.zero
			for _, b in ipairs(targets) do
				if not b.isBoss and b.part and b.part.Parent and (b.part.Position - a.part.Position).Magnitude <= rad then
					cnt += 1
					local hrpB = b.model:FindFirstChild("HumanoidRootPart")
					sum += (if hrpB and hrpB:IsA("BasePart") then hrpB.Position else b.part.Position)
					vSum += b.part.AssemblyLinearVelocity
				end
			end
			if cnt > bestCnt then
				local c = sum / cnt
				if H.flatDist(c, myPos) >= 10 then bestCnt = cnt; throwPos = c; throwVel = vSum / cnt end
			end
		end
		if i > 12 then break end
	end
	if not throwPos and bossTarget and bossTarget.part and bossTarget.part.Parent and H.flatDist(bossTarget.part.Position, myPos) <= 46 then
		throwPos = bossTarget.part.Position; throwVel = bossTarget.part.AssemblyLinearVelocity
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
	if not throwPos then return end
	st.lastGrenadeAt = now
	if gStat.Adhesive or gStat.Impact then
		pcall(function()
			REM.EvF:FireServer({ ModelType = "Character", PlayerName = lp.Name, WeaponName = gName, Model = char, SourcePart = u0.head, SourcePos = headPos, TargetPos = throwPos })
		end)
		VIS.spawnBulletLine(headPos, throwPos, Color3.fromRGB(255, 165, 45))
	else
		local lead = throwPos + Vector3.new(throwVel.X, 0, throwVel.Z) * 1.15
		local aimDelta = (lead + Vector3.new(0, (lead - headPos).Magnitude * 0.14, 0)) - headPos
		if aimDelta.Magnitude > 0.05 then
			local dir = aimDelta.Unit
			if u0.f_fe then pcall(u0.f_fe, "Grenade", dir) else pcall(function() REM.Ev:FireServer("Grenade", dir) end) end
			VIS.spawnBulletLine(headPos, lead, Color3.fromRGB(255, 165, 45))
		end
	end
end
function CMB.scanTargets(char: Model, headPos: Vector3, myPos: Vector3, refDir: Vector3)
	local zFolder, vis, blocked = S.WS:FindFirstChild("Zombies"), {}, 0
	local bossModel, bossAlive = H.getBossModel()
	local meleeFocus = st.questMeleeMode == true and not bossAlive
	if zFolder then
		for _, z in ipairs(zFolder:GetChildren()) do
			if z:IsA("Model") and z ~= bossModel then
				local zHum = z:FindFirstChildOfClass("Humanoid")
				if zHum and zHum.Health > 0 then
					local hitPart, hasHead = CMB.pickHitPart(z, headPos, char)
					if hitPart then
						local d = (hitPart.Position - myPos).Magnitude
						local flatTo = H.flatUnit(hitPart.Position - myPos)
						local dotVal = if refDir.Magnitude > 0.05 and flatTo.Magnitude > 0.05 then math.clamp(refDir:Dot(flatTo), -1, 1) else 1
						local toMe, vel = H.flatUnit(myPos - hitPart.Position), hitPart.AssemblyLinearVelocity
						local app = if toMe.Magnitude > 0.05 then math.max(0, H.flatUnit(vel):Dot(toMe) * vel.Magnitude) else 0
						local zn = z:FindFirstChild("ZombieName")
						local zType = (zn and zn:IsA("StringValue") and zn.Value) or ""
						local specB = (zType == "Boomer" and d > 32) and 8 or (SPECIAL_BONUS[zType] or 0)
						local lowB = (st.smartFocus and (zHum.Health <= 45 or (zHum.MaxHealth > 0 and zHum.Health / zHum.MaxHealth <= 0.35))) and 12 or 0
						local peel = (bossAlive and d > 24 and zType ~= "Boomer" and zType ~= "Parasite") and 500 or 0
						local sc = if meleeFocus then (d - lowB - (d < 16 and (16 - d) * 3.5 or 0))
							else (math.deg(math.acos(dotVal)) * 0.8 + d * 0.5 - (d < 32 and math.min(app * 0.7, 18) or 0) - (d < 16 and (16 - d) * 3.5 or 0) - specB - lowB - (hasHead and 12 or 0) + peel)
						table.insert(vis, { model = z, modelName = z.Name, part = hitPart, hum = zHum, dist = d, score = sc, isBoss = false, hasHeadLOS = hasHead })
					else blocked += 1 end
				end
			end
		end
	end
	local bossTarget: any = nil
	if bossAlive and bossModel then
		local bHum = bossModel:FindFirstChildOfClass("Humanoid")
		if bHum then
			local bPart, bHead = CMB.pickHitPart(bossModel, headPos, char)
			if bPart then
				local bd = (bPart.Position - myPos).Magnitude
				bossTarget = { model = bossModel, modelName = bossModel.Name, part = bPart, hum = bHum, dist = bd, score = 120 + bd * 0.4, isBoss = true, hasHeadLOS = bHead }
				table.insert(vis, bossTarget)
			else blocked += 1 end
		end
	end
	table.sort(vis, function(a, b) return a.score < b.score end)
	return vis, #vis + blocked, bossTarget
end
function CMB.start()
	st.gen += 1
	local myGen = st.gen
	task.spawn(function()
		local lastShotAt, lastSwapAt, lastScanAt, lastSlotSeen = 0, 0, 0, -1
		local cachedTargets, cachedTotalAlive, cachedBossTarget, lockedTarget = {}, 0, nil, nil
		while st.autoFarm and not st.destroyed and st.gen == myGen do
			H.safe(function()
				local u0 = H.getU0(false)
				H.clearStuckFlags(u0)
				local char = lp.Character
				local head, hrp, hum = char and char:FindFirstChild("Head"), char and char:FindFirstChild("HumanoidRootPart"), char and char:FindFirstChildOfClass("Humanoid")
				if not u0 or not u0.deployed or not head or not head:IsA("BasePart") or not hrp or not hrp:IsA("BasePart") or not hum or hum.Health <= 0 then
					st.aimPos = nil; lockedTarget = nil; lastShotAt = os.clock(); return
				end
				if not u0.f then u0 = H.getU0(true); if not u0 or not u0.f then return end end
				if u0.gunnaseo ~= lastSlotSeen then lastSlotSeen = u0.gunnaseo; lastShotAt = os.clock() end

				local mod = type(u0.module) == "table" and u0.module or {}
				local gunName = (u0.mala and u0.gunnaseo and u0.mala[u0.gunnaseo]) or "Weapon"
				local isRocket = (mod.Rocket == true) or (ROCKET_WEAPONS[gunName] == true)
				local isSupport = (SUPPORT_WEAPONS[gunName] == true) or (mod.DroppableBox == true)
				local isMelee = (u0.gunnaseo == 4)
				local baseRpm = if isRocket then math.max(tonumber(mod.rpm) or 120, 120) else (tonumber(mod.rpm) or (isMelee and 300 or 550))
				local boostedRpm = baseRpm * math.clamp(tonumber(st.rpmMult) or 1, 1, 6)
				local minFloor = if isRocket then 0.12 elseif isMelee then 0.05 else 0.008
				local minInterval = math.max((60 / math.max(boostedRpm, 1)) + math.max(tonumber(st.extraDelay) or 0, 0), minFloor)

				if st.instantReload and not isMelee and not isSupport then ECO.tryInstantReload(u0, false) end

				local ld = u0._stats and u0._stats:FindFirstChild("Loadout")
				local pSlot, sSlot, tSlot, mSlot = ld and ld:FindFirstChild("Primary"), ld and ld:FindFirstChild("Secondary"), ld and ld:FindFirstChild("Tertiary"), ld and ld:FindFirstChild("Melee")
				local magVal = (u0.ammo and u0.ammo.Mag and tonumber(u0.ammo.Mag.Value)) or 1
				local storedVal = (u0.ammo and u0.ammo.Stored and tonumber(u0.ammo.Stored.Value)) or 0
				local _, bossAlive = H.getBossModel()
				local desiredSlot = if st.questMeleeMode and not bossAlive then 4 elseif st.preferredCombatSlot == 3 and not bossAlive then 3 elseif st.preferredCombatSlot == 2 then 2 else 1

				if desiredSlot == 3 and tSlot and not CMB.hasSlotAmmo(tSlot) then
					if st.autoAmmo and ECO.triggerArmoryRefill(u0) then ECO.tryInstantReload(u0, true) else desiredSlot = 1 end
				elseif desiredSlot == 2 and sSlot and not CMB.hasSlotAmmo(sSlot) then
					if st.autoAmmo and ECO.triggerArmoryRefill(u0) then ECO.tryInstantReload(u0, true) else desiredSlot = 1 end
				end
				if isSupport and not st.swappingSlot and os.clock() - lastSwapAt > 0.35 then
					lastSwapAt = os.clock(); CMB.switchSlot(u0, if desiredSlot ~= 3 then desiredSlot else 1); lastShotAt = os.clock(); return
				end
				if not st.swappingSlot and u0.gunnaseo ~= desiredSlot and os.clock() - lastSwapAt > 0.6 then
					if desiredSlot ~= 1 or not pSlot or CMB.hasSlotAmmo(pSlot) then
						lastSwapAt = os.clock(); CMB.switchSlot(u0, desiredSlot); lastShotAt = os.clock(); return
					end
				end
				if not isMelee and not isSupport and magVal <= 0 then
					lastShotAt = os.clock()
					if storedVal > 0 then ECO.tryInstantReload(u0, true); return
					elseif st.autoAmmo and ECO.triggerArmoryRefill(u0) then ECO.tryInstantReload(u0, true); return
					elseif u0.gunnaseo ~= 2 and CMB.hasSlotAmmo(sSlot) and os.clock() - lastSwapAt > 0.75 then lastSwapAt = os.clock(); CMB.switchSlot(u0, 2); return
					elseif u0.gunnaseo ~= 4 then lastSwapAt = os.clock(); CMB.switchSlot(u0, 4); return
					else return end
				end

				local now, myPos, instaOn = os.clock(), hrp.Position, H.getActiveBuffs(u0)
				if (now - lastScanAt >= 0.03) or (lockedTarget ~= nil and (not lockedTarget.model or not lockedTarget.model.Parent or lockedTarget.hum.Health <= 0)) then
					lastScanAt = now
					cachedTargets, cachedTotalAlive, cachedBossTarget = CMB.scanTargets(char, head.Position, myPos, H.flatUnit(hrp.CFrame.LookVector))
				end
				if cachedTotalAlive == 0 then
					st.aimPos = nil; lockedTarget = nil; lastShotAt = now
					local pStored, pNet = CMB.getSlotInt(pSlot, "Ammo_Stored"), CMB.getSlotInt(pSlot, "Net_Loaded")
					local ptsObj = u0._stats and u0._stats:FindFirstChild("Points")
					if st.autoAmmo and pSlot and pNet > 0 and pStored <= math.max(150, pNet * 1.5) and ((ptsObj and ptsObj:IsA("ValueBase") and tonumber((ptsObj :: any).Value)) or 0) >= 2000 then
						ECO.triggerArmoryRefill(u0)
					end
					return
				end

				local tertName = (u0.mala and u0.mala[3]) or (if tSlot and tSlot:IsA("StringValue") then tSlot.Value else "")
				if st.autoSupport and SUPPORT_WEAPONS[tertName] == true and not st.swappingSlot and CMB.hasSlotAmmo(tSlot) and (now - st.lastSupportAt >= 12.0) then
					local needMed = (tertName == "Medical Box") and (hum.Health <= hum.MaxHealth * 0.65)
					local pStored, pNet = CMB.getSlotInt(pSlot, "Ammo_Stored"), CMB.getSlotInt(pSlot, "Net_Loaded")
					if needMed or ((tertName == "Ammo Box") and pSlot ~= nil and pNet > 0 and pStored <= pNet * 2) then
						local prevSlot = tonumber(u0.gunnaseo) or 1
						st.swappingSlot = true; st.lastSupportAt = now
						pcall(function()
							if CMB.switchSlot(u0, 3) then ECO.tryInstantReload(u0, true); task.wait(0.1); pcall(function() REM.Ev:FireServer("Drop Box") end); task.wait(0.1); CMB.switchSlot(u0, prevSlot) end
						end)
						st.swappingSlot = false; lastSwapAt = os.clock(); lastShotAt = os.clock(); return
					end
				end
				if st.autoRpg and ROCKET_WEAPONS[tertName] == true and not st.questExplosiveMode and not st.questMeleeMode and desiredSlot ~= 3 and not st.swappingSlot and not instaOn and CMB.hasSlotAmmo(tSlot) and (now - st.lastRpgAt >= 3.2) then
					local ctr, ctrVel = CMB.findLauncherTarget(cachedTargets, myPos, cachedBossTarget)
					if ctr then
						local prevSlot = tonumber(u0.gunnaseo) or 1
						st.swappingSlot = true
						pcall(function()
							if CMB.switchSlot(u0, 3) then
								if u0.ammo and u0.ammo.Mag and u0.ammo.Mag.Value <= 0 and u0.ammo.Stored and u0.ammo.Stored.Value > 0 then
									ECO.tryInstantReload(u0, true)
									local rWait = os.clock() + 0.35
									while u0.ammo.Mag.Value <= 0 and os.clock() < rWait do S.Run.Heartbeat:Wait() end
								end
								if (u0.ammo and u0.ammo.Mag and u0.ammo.Mag.Value > 0) or (CMB.getSlotInt(tSlot, "Ammo_Loaded") > 0) then
									local fireAim = CMB.computeBallisticAim(head.Position, ctr :: Vector3, ctrVel or Vector3.zero, tertName)
									st.lastRpgAt = os.clock(); st.aimPos = fireAim; st.aimUpdatedAt = os.clock()
									REM.EvF:FireServer({ ModelType = "Character", PlayerName = lp.Name, WeaponName = tertName, Model = char, SourcePart = head, SourcePos = head.Position, TargetPos = fireAim, SourceVelocity = Vector3.new(), TargetVelocity = Vector3.new() })
									VIS.spawnBulletLine(CMB.getBarrelPos(u0, head.Position), fireAim, Color3.fromRGB(255, 115, 45))
									task.wait(0.08)
								end
								CMB.switchSlot(u0, prevSlot)
							end
						end)
						st.swappingSlot = false; lastSwapAt = os.clock(); lastScanAt = 0; lastShotAt = os.clock(); return
					end
				end

				CMB.tryAutoGrenade(u0, char, head.Position, myPos, cachedTargets, cachedBossTarget)

				local meleeRange = 8.0
				if isMelee and mSlot then
					local rr = mSlot:FindFirstChild("RaycastRange")
					if rr and rr:IsA("ValueBase") then meleeRange = tonumber((rr :: any).Value) or 8.0 end
				end
				local primaryTgt: any = nil
				if isMelee then
					for _, c in ipairs(cachedTargets) do
						if not c.isBoss and c.part and c.part.Parent and c.hum.Health > 0 and c.dist <= (meleeRange - 0.25) then primaryTgt = c; break end
					end
				end
				if not primaryTgt and st.stickyTarget and lockedTarget and lockedTarget.model and lockedTarget.model.Parent and lockedTarget.hum and lockedTarget.hum.Health > 0 then
					local lPart, lHead = CMB.pickHitPart(lockedTarget.model, head.Position, char)
					if lPart then
						local urgentMob = nil
						if lockedTarget.isBoss then
							for _, c in ipairs(cachedTargets) do
								if not c.isBoss and c.dist <= 18 and c.part and c.part.Parent and c.hum.Health > 0 then urgentMob = c; break end
							end
						end
						if urgentMob then primaryTgt = urgentMob
						else lockedTarget.part = lPart; lockedTarget.hasHeadLOS = lHead; lockedTarget.dist = (lPart.Position - myPos).Magnitude; primaryTgt = lockedTarget end
					end
				end
				if not primaryTgt and #cachedTargets > 0 then
					for _, c in ipairs(cachedTargets) do
						if c.part and c.part.Parent and c.hum.Health > 0 then primaryTgt = c; break end
					end
				end
				lockedTarget = primaryTgt
				if primaryTgt and primaryTgt.part then st.aimPos = primaryTgt.part.Position; st.aimUpdatedAt = now else st.aimPos = nil end

				if primaryTgt and not isSupport and (now - lastShotAt >= minInterval) then
					if now - lastShotAt > minInterval * 1.5 then lastShotAt = now - minInterval end
					local shots = if isMelee or isRocket then 1 else math.clamp(math.floor((now - lastShotAt) / minInterval), 1, 5)
					local muzzlePos = CMB.getBarrelPos(u0, head.Position)
					for _ = 1, shots do
						if not primaryTgt.part or not primaryTgt.part.Parent or primaryTgt.hum.Health <= 0 then lockedTarget = nil; lastScanAt = 0; break end
						lastShotAt += minInterval
						local hitName = if primaryTgt.hasHeadLOS then "Head" else primaryTgt.part.Name
						if isMelee then
							if primaryTgt.dist <= (meleeRange - 0.2) then
								pcall(function() REM.Ev:FireServer(u0.f, head.Position, { { primaryTgt.modelName, hitName, CFrame.new() } }, tick()) end)
							end
							break
						elseif isRocket then
							if primaryTgt.dist <= 115 then
								local zHrp = primaryTgt.model:FindFirstChild("HumanoidRootPart")
								local aimBase = if zHrp and zHrp:IsA("BasePart") then zHrp.Position else primaryTgt.part.Position
								local fireAim = CMB.computeBallisticAim(head.Position, aimBase, primaryTgt.part.AssemblyLinearVelocity, gunName)
								st.aimPos = fireAim; st.aimUpdatedAt = now
								pcall(function() REM.EvF:FireServer({ ModelType = "Character", PlayerName = lp.Name, WeaponName = gunName, Model = char, SourcePart = head, SourcePos = head.Position, TargetPos = fireAim, SourceVelocity = Vector3.new(), TargetVelocity = Vector3.new() }) end)
								VIS.spawnBulletLine(muzzlePos, fireAim, Color3.fromRGB(255, 120, 45))
							end
							break
						else
							local pellets = math.max(1, tonumber(mod.pellets) or 1)
							local hits = {}
							for _ = 1, pellets do table.insert(hits, { primaryTgt.modelName, hitName, CFrame.new() }) end
							pcall(function() REM.Ev:FireServer(u0.f, head.Position, hits, tick()) end)
							if u0.f_fb and mod.tracer and u0.t and u0.t:FindFirstChild("Barrel") then
								pcall(u0.f_fb, primaryTgt.part.Position, BrickColor.new(mod.tracer), muzzlePos, primaryTgt.dist)
							end
							if u0.f_mf then pcall(u0.f_mf) end
							VIS.spawnBulletLine(muzzlePos, primaryTgt.part.Position, primaryTgt.isBoss and Color3.fromRGB(220, 90, 255) or (instaOn and Color3.fromRGB(255, 65, 65) or Color3.fromRGB(255, 225, 80)))
						end
					end
					if st.instantReload and not isMelee and u0.ammo and u0.ammo.Mag and u0.ammo.Mag.Value <= 1 then ECO.tryInstantReload(u0, true) end
				end
			end)
			S.Run.Heartbeat:Wait()
		end
		st.aimPos = nil
	end)
end

-- Discord Webhook
local WH = {}
function WH.getReqFn(): any
	local g: any = (getgenv and getgenv()) or _G
	local synTbl, httpTbl = rawget(g, "syn"), rawget(g, "http")
	return rawget(g, "request") or rawget(g, "http_request") or (type(synTbl) == "table" and synTbl.request) or (type(httpTbl) == "table" and httpTbl.request)
end
function WH.sendReport(manual: boolean?): boolean
	local url = tostring(st.webhookUrl or "")
	local reqFn = WH.getReqFn()
	if url == "" or not string.find(url, "https://", 1, true) or not reqFn then return false end
	local sf, ls = H.getStats(), lp:FindFirstChild("leaderstats")
	local kv = (ls and ls:FindFirstChild("Kills")) or (sf and sf:FindFirstChild("Kills"))
	local curK = if kv and kv:IsA("ValueBase") then tonumber((kv :: any).Value) or 0 else 0
	local mv, ev = sf and sf:FindFirstChild("Money"), sf and sf:FindFirstChild("Experience")
	local curM, curE = (mv and mv:IsA("IntValue") and mv.Value) or 0, (ev and ev:IsA("IntValue") and ev.Value) or 0
	if not st.startKills then st.startKills = curK end
	if not st.startMoney then st.startMoney = curM end
	if not st.startExp then st.startExp = curE end
	local sec = math.max(os.clock() - st.sessionStart, 1)
	local mins = sec / 60
	local mm = S.RS:FindFirstChild("Matchmaking")
	local rNum = (mm and mm:FindFirstChild("Round") and mm.Round.Value) or 0
	local bossOn = mm and mm:FindFirstChild("Boss") and mm.Boss.Value == true
	local dK, dM, dE = math.max(0, curK - st.startKills), math.max(0, curM - st.startMoney), math.max(0, curE - st.startExp)
	local payload = {
		username = "Zombie Uprising Hub",
		embeds = {{
			title = if manual then "ZU Hub · Manual Rate Snapshot" else "ZU Hub · Overnight Farm Report",
			color = if bossOn then 10181046 else 3066993,
			fields = {
				{ name = "Player", value = lp.Name, inline = true },
				{ name = "Map / Round", value = string.format("%s · R%d%s", H.mapName ~= "" and H.mapName or "?", rNum, bossOn and " (BOSS)" or ""), inline = true },
				{ name = "Uptime", value = string.format("%02d:%02d:%02d", math.floor(sec / 3600), math.floor((sec % 3600) / 60), math.floor(sec % 60)), inline = true },
				{ name = "Kills", value = string.format("%d (%.1f/m · %.0f/hr)", dK, dK / mins, (dK / mins) * 60), inline = true },
				{ name = "Cash", value = string.format("$%d ($%.0f/hr)", dM, (dM / mins) * 60), inline = true },
				{ name = "XP", value = string.format("%d (%.0f/hr)", dE, (dE / mins) * 60), inline = true },
				{ name = "Quest / Vote", value = string.format("%s | Last Vote: %s", tostring(st.activeQuestLabel), st.lastVoteChoice ~= "" and st.lastVoteChoice or "-"), inline = false },
				{ name = "Utilities", value = string.format("Drops: %d | Xmas: %d | Refills: %d | PaP: %d | Barriers: %d | Turrets: %d | Guns: %d", st.powerupsCollected, st.xmasCollected, st.ammoRefills, st.gunsUpgraded, st.barriersRepaired, st.turretsActivated, st.gunsBought), inline = false },
			},
		}},
	}
	return pcall(function() reqFn({ Url = url, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = S.Http:JSONEncode(payload) }) end)
end
function WH.startLoop()
	st.whGen += 1
	local myGen = st.whGen
	task.spawn(function()
		while st.webhookEnabled and not st.destroyed and st.whGen == myGen do
			H.safe(function() WH.sendReport(false) end)
			task.wait(math.max(30, tonumber(st.webhookInterval) or 120))
		end
	end)
end

local function setupAntiAfk()
	if st.afkConn then pcall(function() st.afkConn:Disconnect() end); st.afkConn = nil end
	st.afkConn = lp.Idled:Connect(function()
		if st.antiAfk and not st.destroyed then pcall(function() S.VU:CaptureController(); S.VU:ClickButton2(Vector2.new()) end) end
	end)
end

local function destroyHub()
	if st.destroyed then return end
	st.destroyed = true; st.autoFarm = false; st.autoWalk = false; st.tpMode = false; st.maxSpeed = false
	st.autoJoin = false; st.autoMapVote = false; st.autoPowerups = false; st.autoXmasGifts = false; st.xmasEsp = false
	st.instantReload = false; st.autoAmmo = false; st.autoPerks = false; st.autoUpgrade = false
	st.autoTurrets = false; st.autoRpg = false; st.autoSupport = false; st.autoGrenade = false
	st.autoSelfRevive = false; st.autoReviveTeam = false; st.autoBuyGuns = false; st.autoQuestMode = false
	st.webhookEnabled = false; st.antiAfk = false; st.bulletLines = false; st.esp = false; st.teamEsp = false
	st.gen += 1; st.puGen += 1; st.xmasGen += 1; st.rlGen += 1; st.revGen += 1; st.perkGen += 1; st.joinGen += 1; st.bpGen += 1; st.whGen += 1
	if st.afkConn then pcall(function() st.afkConn:Disconnect() end); st.afkConn = nil end
	H.restoreAimHook(); TP.stop(); NAV.stop(); VIS.clearESP(); XMAS.clearESP()
	if UI.window then pcall(function() UI.window:Unload() end) end
end
st.destroy = destroyHub

function UI.build()
	local unlocked = BP.refreshUnlockedLists()
	local win = Rayfield:CreateWindow({
		name = "Zombie Uprising Hub · Optimized",
		subtitle = "Open-Map Vote, Anti-RB Move & Safe Fast RPM",
		toggleKeybind = Enum.KeyCode.K,
		configuration = { autoSave = false, autoLoad = false },
	})
	UI.window = win

	local combatTab = win:CreateTab({ name = "Combat" })
	combatTab:CreateSection({ name = "Round & Live Telemetry" })
	UI.roundText = combatTab:CreateText({ name = "Round - · Waiting...", text = "Move: Initializing | Left: -" })
	UI.progBar = combatTab:CreateProgress({ name = "Quest / Boss Progress", range = { 0, 100 }, value = 0, text = "Scanning..." })
	UI.statsText = combatTab:CreateText({ name = "Kills: 0 | Gun: None", text = "WS: 0 | Pts: 0 | Drops: 0" })
	combatTab:CreateSection({ name = "Aim & Weapons" })
	combatTab:CreateToggle({ name = "Auto Kill (Boss + Sticky Angle Lock)", value = st.autoFarm, flag = "AutoFarm", callback = function(v) st.autoFarm = v; if v then CMB.start() else st.gen += 1 end end })
	combatTab:CreateSlider({ name = "RPM Boost Multiplier", range = { 1, 6 }, increment = 0.25, suffix = "x", value = st.rpmMult, flag = "RPMMult", callback = function(v) st.rpmMult = v end })
	combatTab:CreateSlider({ name = "RPM Safety Buffer", range = { 0, 0.25 }, increment = 0.01, suffix = "s", value = st.extraDelay, flag = "RPMSafetyBuffer", callback = function(v) st.extraDelay = v end })
	combatTab:CreateToggle({ name = "Visual Character Aim", value = st.visualAim, flag = "VisualAim", callback = function(v) st.visualAim = v end })
	combatTab:CreateToggle({ name = "Sticky Target Lock", value = st.stickyTarget, flag = "StickyTarget", callback = function(v) st.stickyTarget = v end })
	combatTab:CreateToggle({ name = "Auto Tertiary Launchers", value = st.autoRpg, flag = "AutoRPG", callback = function(v) st.autoRpg = v end })
	combatTab:CreateToggle({ name = "Auto Tertiary Support (Med/Ammo)", value = st.autoSupport, flag = "AutoSupport", callback = function(v) st.autoSupport = v end })
	combatTab:CreateToggle({ name = "Auto Grenade", value = st.autoGrenade, flag = "AutoGrenade", callback = function(v) st.autoGrenade = v end })
	combatTab:CreateToggle({ name = "Smart Focus (Low HP & Specials)", value = st.smartFocus, flag = "SmartFocus", callback = function(v) st.smartFocus = v end })
	combatTab:CreateToggle({ name = "Instant Reload", value = st.instantReload, flag = "InstantReload", callback = function(v) st.instantReload = v; if v then ECO.runInstantReload() else st.rlGen += 1 end end })

	local moveTab = win:CreateTab({ name = "Movement" })
	moveTab:CreateSection({ name = "Teleport Mode (Anti-RB + Path Detour)" })
	moveTab:CreateToggle({ name = "Teleport Mode (Above Zombies)", value = st.tpMode, flag = "TPMode", callback = function(v) st.tpMode = v; if v then TP.start() else TP.stop(); if st.autoWalk then NAV.start() end end end })
	moveTab:CreateSlider({ name = "TP Hover Height", range = { 4, 18 }, increment = 0.5, suffix = " st", value = st.tpHeight, flag = "TPHoverHeight", callback = function(v) st.tpHeight = v end })
	moveTab:CreateSlider({ name = "TP Step Speed (290 = Zero-RB)", range = { 140, 340 }, increment = 10, suffix = " st/s", value = st.tpSpeed, flag = "TPSpeed", callback = function(v) st.tpSpeed = v end })
	moveTab:CreateToggle({ name = "TP For Loot / Perks / Revive / Xmas", value = st.tpAutoCollect, flag = "TPAutoCollect", callback = function(v) st.tpAutoCollect = v end })
	moveTab:CreateSection({ name = "Map-Adaptive AI Movement" })
	moveTab:CreateToggle({ name = "Auto Roam, Hunt & AoE Dodge", value = st.autoWalk, flag = "AutoWalk", callback = function(v) st.autoWalk = v; if v and not st.tpMode then NAV.start() elseif not v then NAV.stop() end end })
	moveTab:CreateToggle({ name = "Pro Train, Orbit & Corner Juke", value = st.proOrbit, flag = "ProOrbit", callback = function(v) st.proOrbit = v end })
	moveTab:CreateToggle({ name = "Stay Inside Playable Bounds", value = st.stayInsideFences, flag = "StayInsideFences", callback = function(v) st.stayInsideFences = v end })
	moveTab:CreateToggle({ name = "Max Legit Speed (24 WS)", value = st.maxSpeed, flag = "MaxSpeed", callback = function(v) st.maxSpeed = v end })
	moveTab:CreateToggle({ name = "Auto Repair Barricades", value = st.autoRepair, flag = "AutoRepair", callback = function(v) st.autoRepair = v end })
	moveTab:CreateSlider({ name = "Preferred Gun Range", range = { 5, 36 }, increment = 1, suffix = " st", value = st.combatRange, flag = "CombatRange", callback = function(v) st.combatRange = v end })
	moveTab:CreateSection({ name = "Auto Revive" })
	moveTab:CreateToggle({ name = "Auto Self-Revive", value = st.autoSelfRevive, flag = "AutoSelfRevive", callback = function(v) st.autoSelfRevive = v; if st.autoSelfRevive or st.autoReviveTeam then ECO.runAutoRevive() else st.revGen += 1 end end })
	moveTab:CreateToggle({ name = "Auto Revive Teammates", value = st.autoReviveTeam, flag = "AutoReviveTeam", callback = function(v) st.autoReviveTeam = v; if st.autoSelfRevive or st.autoReviveTeam then ECO.runAutoRevive() else st.revGen += 1 end end })
	moveTab:CreateToggle({ name = "Walk / TP to Downed Teammates", value = st.walkToRevive, flag = "WalkToRevive", callback = function(v) st.walkToRevive = v end })

	local questTab = win:CreateTab({ name = "Quests & Loadout" })
	questTab:CreateSection({ name = "Battle Pass & Progression" })
	UI.questText = questTab:CreateText({ name = "Quest Mode: ON", text = "Scanning incomplete missions..." })
	questTab:CreateToggle({ name = "Auto Battle Pass & Daily Quest Mode", value = st.autoQuestMode, flag = "AutoQuestMode", callback = function(v) st.autoQuestMode = v; task.spawn(BP.stepBattlePass) end })
	questTab:CreateDropdown({ name = "Quest Priority Order", options = { "Daily First", "Season First", "Guns First" }, value = st.questPriority, flag = "QuestPriority", callback = function(sel) st.questPriority = (type(sel) == "table" and sel[1] or sel) or "Daily First"; task.spawn(BP.stepBattlePass) end })
	questTab:CreateToggle({ name = "Auto Buy Guns (Unlocked Tiers)", value = st.autoBuyGuns, flag = "AutoBuyGuns", callback = function(v) st.autoBuyGuns = v end })
	questTab:CreateToggle({ name = "Auto Equip Best Attachments", value = st.autoEquipBestAtt, flag = "AutoEquipBestAtt", callback = function(v) st.autoEquipBestAtt = v end })
	questTab:CreateSection({ name = "Default Loadout (Unlocked Only)" })
	for _, sn in ipairs({ "Primary", "Secondary", "Tertiary", "Melee", "Grenade", "Perk" }) do
		local opts = unlocked[sn] or {}
		local curVal = st.defaultLoadout[sn]
		if (not curVal or curVal == "") and #opts > 0 then curVal = opts[1]; st.defaultLoadout[sn] = curVal end
		local ddOpts = if #opts > 0 then opts else { "None" }
		UI.dropdowns[sn] = questTab:CreateDropdown({
			name = "Default " .. sn, options = ddOpts, value = (curVal and curVal ~= "") and curVal or ddOpts[1], flag = "Default_" .. sn,
			callback = function(sel)
				local val = type(sel) == "table" and sel[1] or sel
				if type(val) == "string" and val ~= "" and val ~= "None" then
					st.defaultLoadout[sn] = val
					if not st.autoQuestMode then task.spawn(function() BP.applyLoadoutChange(H.getU0(false), st.defaultLoadout) end) end
				end
			end,
		})
	end
	questTab:CreateButton({ name = "Refresh Unlocked Items & Apply Default", callback = function() task.spawn(function() BP.syncDropdowns(); BP.applyLoadoutChange(H.getU0(false), st.defaultLoadout) end) end })

	local econTab = win:CreateTab({ name = "Economy" })
	econTab:CreateSection({ name = "Christmas Update (Dec 17)" })
	econTab:CreateToggle({ name = "Auto Collect Christmas Gifts", value = st.autoXmasGifts, flag = "AutoXmasGifts", callback = function(v) st.autoXmasGifts = v; if v or st.xmasEsp then XMAS.runAutoCollector() else st.xmasGen += 1 end end })
	econTab:CreateToggle({ name = "Christmas Gifts ESP", value = st.xmasEsp, flag = "XmasESP", callback = function(v) st.xmasEsp = v; XMAS.updateESP() end })
	econTab:CreateButton({ name = "Collect All Xmas Gifts Now", callback = function() task.spawn(function() XMAS.collectAll() end) end })
	econTab:CreateSection({ name = "Wave, Map Vote & Shop" })
	econTab:CreateToggle({ name = "Auto Re-Deploy", value = st.autoJoin, flag = "AutoJoin", callback = function(v) st.autoJoin = v; if v then ECO.runAutoJoin() else st.joinGen += 1 end end })
	econTab:CreateToggle({ name = "Smart Auto-Vote (Open Maps First)", value = st.autoMapVote, flag = "AutoMapVote", callback = function(v) st.autoMapVote = v end })
	econTab:CreateToggle({ name = "Anti-AFK", value = st.antiAfk, flag = "AntiAFK", callback = function(v) st.antiAfk = v end })
	econTab:CreateToggle({ name = "Remote PowerUps + CarePkg", value = st.autoPowerups, flag = "AutoPowerups", callback = function(v) st.autoPowerups = v; if v then ECO.runPowerupCollector() else st.puGen += 1 end end })
	econTab:CreateToggle({ name = "Auto Replenish Ammo (Armory)", value = st.autoAmmo, flag = "AutoAmmo", callback = function(v) st.autoAmmo = v end })
	econTab:CreateToggle({ name = "Auto Buy Perks", value = st.autoPerks, flag = "AutoPerks", callback = function(v) st.autoPerks = v; if st.autoPerks or st.autoUpgrade or st.autoTurrets then ECO.runAutoPerks() else st.perkGen += 1 end end })
	econTab:CreateToggle({ name = "Auto Pack-a-Punch All Loadout", value = st.autoUpgrade, flag = "AutoUpgrade", callback = function(v) st.autoUpgrade = v; if st.autoPerks or st.autoUpgrade or st.autoTurrets then ECO.runAutoPerks() else st.perkGen += 1 end end })
	econTab:CreateToggle({ name = "Auto Activate Map Turrets", value = st.autoTurrets, flag = "AutoTurrets", callback = function(v) st.autoTurrets = v; if st.autoPerks or st.autoUpgrade or st.autoTurrets then ECO.runAutoPerks() else st.perkGen += 1 end end })
	econTab:CreateSection({ name = "Manual Actions" })
	econTab:CreateButton({ name = "Refill Ammo (Armory)", callback = function() task.spawn(function() local u0 = H.getU0(false); if ECO.triggerArmoryRefill(u0) then ECO.tryInstantReload(u0, true) end end) end })
	econTab:CreateButton({ name = "Buy Next Perk Now", callback = function() task.spawn(function() ECO.buyNextPerk(H.getU0(false), true) end) end })
	econTab:CreateButton({ name = "Upgrade Next Loadout Slot Now", callback = function() task.spawn(function() ECO.tryUpgradeLoadout(H.getU0(false), true) end) end })

	local visTab = win:CreateTab({ name = "Webhook & Visuals" })
	visTab:CreateSection({ name = "Discord Webhook Rates" })
	visTab:CreateInput({ name = "Webhook URL", value = st.webhookUrl, placeholder = "https://discord.com/api/webhooks/...", flag = "WebhookURL", callback = function(txt) st.webhookUrl = txt end })
	visTab:CreateToggle({ name = "Enable Auto Rate Webhook", value = st.webhookEnabled, flag = "WebhookEnabled", callback = function(v) st.webhookEnabled = v; if v then WH.startLoop() else st.whGen += 1 end end })
	visTab:CreateSlider({ name = "Webhook Interval", range = { 30, 600 }, increment = 30, suffix = "s", value = st.webhookInterval, flag = "WebhookInterval", callback = function(v) st.webhookInterval = v end })
	visTab:CreateButton({ name = "Send Webhook Snapshot Now", callback = function() task.spawn(function() WH.sendReport(true) end) end })
	visTab:CreateSection({ name = "Visuals & Errors" })
	visTab:CreateToggle({ name = "Hide Script Errors", value = st.hideErrors, flag = "HideErrors", callback = function(v) st.hideErrors = v end })
	visTab:CreateToggle({ name = "Visual Bullet Tracer Lines", value = st.bulletLines, flag = "BulletLines", callback = function(v) st.bulletLines = v end })
	visTab:CreateToggle({ name = "Zombie & Boss ESP", value = st.esp, flag = "ZombieESP", callback = function(v) st.esp = v; VIS.updateESP() end })
	visTab:CreateToggle({ name = "Downed Teammate ESP", value = st.teamEsp, flag = "TeamESP", callback = function(v) st.teamEsp = v; VIS.updateESP() end })
	visTab:CreateSection({ name = "Script Controls" })
	visTab:CreateButton({ name = "Unload Hub", callback = function() destroyHub() end })
end

UI.build()
setupAntiAfk()

-- Live Telemetry Loop
task.spawn(function()
	while not st.destroyed do
		H.safe(function()
			local ls, sf = lp:FindFirstChild("leaderstats"), H.getStats()
			local kv = ls and ls:FindFirstChild("Kills")
			local kills = if kv and kv:IsA("ValueBase") then tonumber((kv :: any).Value) or 0 else 0
			local mv, ev = sf and sf:FindFirstChild("Money"), sf and sf:FindFirstChild("Experience")
			local curM, curE = (mv and mv:IsA("IntValue") and mv.Value) or 0, (ev and ev:IsA("IntValue") and ev.Value) or 0
			if not st.startKills then st.startKills = kills end
			if not st.startMoney then st.startMoney = curM end
			if not st.startExp then st.startExp = curE end

			local u0 = H.getU0(false)
			local gunName = (u0 and u0.mala and u0.gunnaseo and u0.mala[u0.gunnaseo]) or "None"
			local magV = (u0 and u0.ammo and u0.ammo.Mag and tonumber(u0.ammo.Mag.Value)) or 0
			local stoV = (u0 and u0.ammo and u0.ammo.Stored and tonumber(u0.ammo.Stored.Value)) or 0
			local gV = (u0 and u0.ammo and u0.ammo.G and tonumber(u0.ammo.G.Value)) or 0
			local po = u0 and u0._stats and u0._stats:FindFirstChild("Points")
			local pts = if po and po:IsA("ValueBase") then tonumber((po :: any).Value) or 0 else 0
			local cHum = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
			local ws = cHum and math.floor(cHum.WalkSpeed + 0.5) or 0

			local mm = S.RS:FindFirstChild("Matchmaking")
			local rNum = (mm and mm:FindFirstChild("Round") and mm.Round.Value) or 0
			local zLeft = (mm and mm:FindFirstChild("Zombies") and mm.Zombies.Value) or 0
			local bossOn = mm and mm:FindFirstChild("Boss") and mm.Boss.Value == true
			local bossHp = (mm and mm:FindFirstChild("Health") and mm.Health.Value) or 0
			local bossBar = (mm and mm:FindFirstChild("Bar") and mm.Bar.Value) or 0
			local bossName = (mm and mm:FindFirstChild("BossName") and mm.BossName.Value) or "Boss"
			local pw = mm and mm:FindFirstChild("Powerups")
			local sbOn = pw and pw:FindFirstChild("Silver Bullet") and pw["Silver Bullet"].Value > 0
			local zf = S.WS:FindFirstChild("Zombies")
			local instaOn, dblOn = H.getActiveBuffs(u0)
			local bp = {}
			if instaOn then table.insert(bp, "INSTA") end
			if dblOn then table.insert(bp, "2X") end
			if sbOn then table.insert(bp, "SILVER") end
			local buffStr = if #bp > 0 then (" [" .. table.concat(bp, "+") .. "]") else ""

			UI.updateRoundText(
				string.format("R%d (%s) · %s%s", rNum, H.mapName ~= "" and H.mapName or "?", bossOn and (bossName .. " (" .. tostring(bossHp) .. " HP)") or (tostring(zLeft) .. " Left"), buffStr),
				string.format("Move: %s | Spawned: %d | Quest: %s", if st.tpMode then st.tpStatus else st.walkStatus, zf and #zf:GetChildren() or 0, st.activeQuestText)
			)
			if bossOn then
				local p = math.clamp(bossBar * 100, 0, 100)
				UI.setProgressBar("Boss HP", p, string.format("Boss: %d HP (%.0f%%)", bossHp, p))
			else
				UI.setProgressBar("Quest Progress", st.activeQuestPct, st.activeQuestText)
			end
			local mins = math.max((os.clock() - st.sessionStart) / 60, 0.05)
			UI.updateStats(
				string.format("Kills: %s (%.1f/m) | %s (%s/%s | G:%s)", tostring(kills), math.max(0, kills - st.startKills) / mins, tostring(gunName), tostring(magV), tostring(stoV), tostring(gV)),
				string.format("WS: %d | Pts: %s | $: %d | PaP: %d | Drops: %d | Xmas: %d | Tur: %d", ws, tostring(pts), curM, st.gunsUpgraded, st.powerupsCollected, st.xmasCollected, st.turretsActivated)
			)
			if st.esp or st.teamEsp then VIS.updateESP() end
			if st.xmasEsp then XMAS.updateESP() end
		end)
		task.wait(0.25)
	end
end)

ECO.runPowerupCollector()
XMAS.runAutoCollector()
ECO.runInstantReload()
ECO.runAutoRevive()
ECO.runAutoPerks()
ECO.runAutoJoin()
BP.startLoop()
if st.tpMode then TP.start() else NAV.start() end
CMB.start()

pcall(function()
	UI.window:Notify({ title = "Zombie Uprising Hub · Optimized", content = "Open-Map Vote, Anti-RB Move, Map Boundaries & Safe Fast RPM active.", duration = 4 })
end)
