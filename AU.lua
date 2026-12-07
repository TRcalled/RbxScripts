local S = {
	Path = game:GetService("PathfindingService"),
	Players = game:GetService("Players"),
	RS = game:GetService("ReplicatedStorage"),
	Run = game:GetService("RunService"),
	Tween = game:GetService("TweenService"),
	WS = game:GetService("Workspace"),
	Debris = game:GetService("Debris"),
	VIM = game:GetService("VirtualInputManager"),
	Gui = game:GetService("GuiService"),
	Sound = game:GetService("SoundService"),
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
	["M1A1 Bazooka"] = true,
	["Panzerschreck"] = true,
	["PzF 3"] = true,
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
	autoRpg = true,
	smartFocus = true,
	stickyAim = true,
	visualAim = true,
	repSound = true,
	instantReload = true,
	autoWalk = true,
	proOrbit = true,
	stayInsideFences = true,
	maxSpeed = true,
	autoSelfRevive = true,
	autoReviveTeam = true,
	walkToRevive = true,
	autoJoin = true,
	autoPowerups = true,
	autoAmmo = true,
	autoPerks = true,
	autoUpgrade = true,
	bulletLines = true,
	esp = false,
	teamEsp = true,
	destroyed = false,
	gen = 0,
	walkGen = 0,
	puGen = 0,
	rlGen = 0,
	revGen = 0,
	perkGen = 0,
	joinGen = 0,
	extraDelay = 0.0,
	combatRange = 20,
	waveMax = 0,
	powerupsCollected = 0,
	ammoRefills = 0,
	perksBought = 0,
	revivesDone = 0,
	walkStatus = "Initializing",
	pendingLootPos = nil,
	downedTeammatePos = nil,
	currentAimPos = nil,
	aimUpdatedAt = 0,
	instaKillUntil = 0,
	doubleDmgUntil = 0,
	lastRpgAt = 0,
	swappingRpg = false,
	lastInstantReload = 0,
	lastArmoryAt = 0,
	lastUpgradeAt = 0,
	lastSoundEmitAt = 0,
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
		local targetPos: Vector3? = st.currentAimPos
		local active = st.visualAim
			and st.autoFarm
			and not st.destroyed
			and targetPos ~= nil
			and (os.clock() - st.aimUpdatedAt < 0.45)
			and u0.deployed == true
			and u0.downed ~= true
			and u0.hrp
			and u0.humanoid
			and u0.humanoid.Sit == false
		if not active or not targetPos then
			H.aimLookDir = nil
			orig(a1)
			return
		end

		local srcPos = if u0.head then u0.head.Position else (u0.hrp.Position + Vector3.new(0, 1.5, 0))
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
			curDir = curDir:Lerp(wantDir, 0.35).Unit
		end
		H.aimLookDir = curDir
		local dir = curDir :: Vector3

		if a1 == true then
			u0.humanoid.AutoRotate = false
			u0.hrp.CFrame = CFrame.new(u0.hrp.Position) * CFrame.Angles(0, math.atan2(dir.X, dir.Z) + math.pi, 0)
			return
		end

		local v2 = 0
		if u0.proned == true or u0.proning == true then
			v2 = u0.f_angd(u0.hrp.CFrame.lookVector, u0.torso.CFrame.lookVector)
			if v2 ~= v2 then
				v2 = 0
			end
		end
		u0.Motor6Ds.Neck = nil
		local pitch = math.asin(math.clamp(dir.Y, -0.94, 0.94))
		if u0.humanoid.RigType == Enum.HumanoidRigType.R15 then
			u0.neck.Transform = CFrame.Angles(pitch + v2, 0, 0)
		else
			u0.neck.Transform = CFrame.Angles(-pitch + v2, 0, 0)
		end
		return
	end
end

function H.getU0(forceScan: boolean?): any
	local now = os.clock()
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
	aggroMode: boolean
): Vector3
	local bestDir = preferredDir
	local bestScore = -1e9
	local distFromCenter = H.flatDist(arenaCenter, myPos)
	local toCenter = H.flatUnit(arenaCenter - myPos)
	local edgeRatio = math.clamp(distFromCenter / math.max(arenaRadius, 30), 0, 1.5)
	local stepLook = math.max(mySpeed, 16) * 0.38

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

	for _, cand in ipairs(DIRS_24) do
		local clearD = H.feelersMinDist(myPos, cand, 8.5, exc)
		local nearFloor = H.navRaycast(myPos + cand * 4.0 + Vector3.new(0, 2.2, 0), Vector3.new(0, -18, 0), exc)

		local score = math.min(clearD, 8.5) * 2.2
		if clearD < 2.5 then
			score -= 180
		elseif clearD < 4.5 then
			score -= (4.5 - clearD) * 16
		end

		if not nearFloor then
			score -= 190
		end

		if preferredDir.Magnitude > 0.05 then
			score += cand:Dot(preferredDir) * (aggroMode and 26 or 22)
		end

		if st.proOrbit and orbitTangent.Magnitude > 0.05 and #threats > 0 then
			score += cand:Dot(orbitTangent) * 9.5
		end

		local futurePos = myPos + cand * stepLook
		for _, z in ipairs(threats) do
			local toZ = H.flatUnit(z.pos - myPos)
			local dotNow = if toZ.Magnitude > 0.05 then cand:Dot(toZ) else 0
			local predD = H.flatDist(futurePos, z.predPos)
			local curD = z.dist
			local dangerR = z.dodgeR
			local bossMult = if z.isBoss then 1.4 else 1.0

			if predD < dangerR then
				local pen = (dangerR - predD) / dangerR
				score -= (pen * pen * 155 + 35) * bossMult
			elseif predD < dangerR + 5 then
				score -= ((dangerR + 5 - predD) / 5) * 22 * bossMult
			end

			if curD < dangerR + 2.5 and dotNow > 0.3 then
				score -= dotNow * ((dangerR + 2.5 - curD) * 6.5) * bossMult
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
	statsText = nil,
	lastStatusKey = "",
	lastStatsKey = "",
}

function UI.setStatus(pct: number, text: string)
	if st.destroyed or not UI.progBar then
		return
	end
	local c = math.clamp(math.floor(pct + 0.5), 0, 100)
	local readout = string.format("%d%% · %s", c, text)
	if readout == UI.lastStatusKey then
		return
	end
	UI.lastStatusKey = readout
	pcall(function()
		UI.progBar:Set(c)
		UI.progBar:SetText(readout)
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

function NAV.stop()
	st.walkGen += 1
	pcall(function()
		S.Run:UnbindFromRenderStep(RENDER_BIND)
	end)
	local hum = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
	if hum then
		pcall(function()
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
			local aggroMode = instaOn or dblOn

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
							local predPos = zHrp.Position + Vector3.new(zVel.X, 0, zVel.Z) * 0.4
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
								local weight = ((dodgeR - effDist) / dodgeR) * (isBoss and 1.85 or 1.15)
								local tangent = Vector3.new(-away.Z * nav.orbitSign, 0, away.X * nav.orbitSign)
								dodgeVec += (away * 1.1 + tangent * 0.7) * weight
								closeCount += 1
								if d < 8.0 then
									criticalClose = true
								end
								if isBoss then
									bossClose = true
								end
							end

							local blockedUntil = nav.unreachable[z]
							if (not blockedUntil or now >= blockedUntil) and (not nearestHunt or d < nearestHunt.dist) then
								nearestHunt = { z = z, head = zHead, hrp = zHrp, dist = d }
							end
							if H.hasClearLOS(head.Position, zHead.Position, char) and (not nearestVis or d < nearestVis.dist) then
								nearestVis = { z = z, head = zHead, hrp = zHrp, dist = d }
							end
						end
					end
				end
			end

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

			local effRange = if aggroMode then math.min(st.combatRange, 15) else st.combatRange
			local minRange = math.max(10, effRange - 4)
			local maxRange = effRange + 4

			if now < nav.escapeUntil and nav.escapeDir.Magnitude > 0.1 then
				nav.desiredDir = nav.escapeDir
				st.walkStatus = "Corner Escape"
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
					aggroMode
				)
				st.walkStatus = "Dodging AoE/Rocket"
			elseif dodgeVec.Magnitude > 0.05 or closeCount > 0 then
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
					aggroMode
				)
				if criticalClose then
					nav.wantJump = true
				end
				st.walkStatus = bossClose and "Kiting Boss" or string.format("Kiting (%d)", math.max(closeCount, 1))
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
						aggroMode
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
						aggroMode
					)
				end
				st.walkStatus = "Walking to Drop"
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
					aggroMode
				)
				st.walkStatus = string.format("Boss Orbit (%d st)", math.floor(bossDist))
			elseif nearestVis then
				if nearestVis.dist > maxRange then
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
						aggroMode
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
						aggroMode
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
						aggroMode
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
					aggroMode
				)
				st.walkStatus = string.format("Hunting (%d st)", math.floor(nearestHunt.dist))
			else
				local pg = nav.patrolGoal
				local needPatrol = (pg == nil)
					or (H.flatDist(pg, myPos) < 6.5)
					or (now - nav.lastPatrolAt > 4.5)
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
				if prevPos and (now - nav.lastCheckAt) >= 0.4 then
					local moved = H.flatDist(myPos, prevPos)
					nav.lastPosCheck = myPos
					nav.lastCheckAt = now
					if moved < 1.2 then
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
							aggroMode
						)
						nav.escapeUntil = now + 0.4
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
		local floorAhead = H.navRaycast(myPos + nav.desiredDir * 4.0 + Vector3.new(0, 2.0, 0), Vector3.new(0, -18, 0), exc)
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
						local sFloor = H.navRaycast(myPos + slide * 3.8 + Vector3.new(0, 2.0, 0), Vector3.new(0, -18, 0), exc)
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
	local eq = u0._stats and u0._stats.Loadout and u0._stats.Loadout.Equipped and u0._stats.Loadout.Equipped.Value
	local netLoaded = (eq and eq:FindFirstChild("Net_Loaded") and eq.Net_Loaded.Value) or 0
	local mag = u0.ammo.Mag.Value
	local stored = u0.ammo.Stored.Value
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
				REM.Ev:FireServer("Update Loadout", mala[1], mala[2], mala[3], mala[4], mala[5], u0.grenade, u0.perk, "Exit")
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
	local pts = (ptsObj and ptsObj.Value) or 0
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

function ECO.tryUpgradePrimary(u0: any, ignoreReserve: boolean?): boolean
	if not u0 or not u0.deployed or u0.downed == true or not u0._stats then
		return false
	end
	if u0.upgradedguns and u0.upgradedguns[1] == true then
		return false
	end
	local now = os.clock()
	if now - st.lastUpgradeAt < 2.5 then
		return false
	end
	local ptsObj = u0._stats:FindFirstChild("Points")
	local pts = (ptsObj and ptsObj.Value) or 0
	local reserve = (not ignoreReserve and st.autoAmmo) and 1000 or 0
	if pts < (4000 + reserve) then
		return false
	end
	st.lastUpgradeAt = now
	local ok, res = pcall(function()
		return REM.Fn:InvokeServer("Upgrader", 1)
	end)
	if ok and res == true then
		if u0.upgradedguns then
			u0.upgradedguns[1] = true
		end
		if u0.f_updm then
			pcall(u0.f_updm)
		end
		if u0.f_updtb then
			pcall(u0.f_updtb)
		end
		return true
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
				local depBtn = mainMenu and mainMenu:FindFirstChild("Bar1") and mainMenu.Bar1:FindFirstChild("Deploy")
				local spawnable = u0._stats and u0._stats:FindFirstChild("Spawnable") and u0._stats.Spawnable.Value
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
		while (st.autoPerks or st.autoUpgrade) and not st.destroyed and st.perkGen == myGen do
			local u0 = H.getU0(false)
			if u0 and u0.deployed then
				if st.autoPerks then
					ECO.buyNextPerk(u0, false)
				end
				if st.autoUpgrade then
					ECO.tryUpgradePrimary(u0, false)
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

function ECO.collectNearItem(hrp: BasePart, item: Instance, dist: number): boolean
	if dist > 14 then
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
				local bestPos: Vector3? = nil
				local bestDist = math.huge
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
								if ECO.collectNearItem(hrp, item, fDist) and not seenItems[item] then
									seenItems[item] = true
									st.powerupsCollected += 1
									ECO.noteLoot(item)
								end
								local prioDist = if c.rew then fDist else (fDist + 18)
								if fDist < 220 and prioDist < bestDist then
									bestDist = prioDist
									bestPos = part.Position
								end
							end
						end
					end
				end
				st.pendingLootPos = bestPos
			else
				st.pendingLootPos = nil
			end
			task.wait(0.18)
		end
		st.pendingLootPos = nil
	end)
end

local CMB = {}

function CMB.replicateFire(u0: any, mod: any, now: number)
	if u0.f_mf then
		pcall(u0.f_mf)
	end
	if st.repSound and mod and mod.sound then
		if u0.f_fe then
			local vol = tonumber(mod.volume) or 0.5
			local pitch = tonumber(mod.pitch) or 1
			local weaponsGroup = S.Sound:FindFirstChild("Weapons")
			pcall(u0.f_fe, "Create Sound", mod.sound, vol, pitch, true, weaponsGroup, 1000)
		end
		if now - st.lastSoundEmitAt >= 2.0 then
			st.lastSoundEmitAt = now
			pcall(function()
				REM.Ev:FireServer("Sound Emitted", "Character", "Weapon")
			end)
		end
	end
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

function CMB.findRpgTarget(char: Model, headPos: Vector3, myPos: Vector3, bossPos: Vector3?): (Vector3?, Vector3?, number)
	local zFolder = S.WS:FindFirstChild("Zombies")
	if not zFolder then
		return nil, nil, 0
	end
	local aliveParts: { { pos: Vector3, vel: Vector3 } } = {}
	for _, z in ipairs(zFolder:GetChildren()) do
		if z:IsA("Model") then
			local hum = z:FindFirstChildOfClass("Humanoid")
			local body = z:FindFirstChild("HumanoidRootPart") or z:FindFirstChild("UpperTorso") or z:FindFirstChild("Head")
			if hum and hum.Health > 0 and body and body:IsA("BasePart") then
				table.insert(aliveParts, { pos = body.Position, vel = body.AssemblyLinearVelocity })
			end
		end
	end
	if #aliveParts < 2 then
		return nil, nil, 0
	end
	local bestPos: Vector3? = nil
	local bestVel = Vector3.zero
	local bestScore = 0
	for i, anchor in ipairs(aliveParts) do
		local distToMe = (anchor.pos - headPos).Magnitude
		if distToMe >= 14 and distToMe <= 220 and H.hasClearLOS(headPos, anchor.pos, char) then
			local cnt = 0
			for _, other in ipairs(aliveParts) do
				if (other.pos - anchor.pos).Magnitude <= 21 then
					cnt += 1
				end
			end
			local bossBonus = if bossPos and (bossPos - anchor.pos).Magnitude <= 22 then 2 else 0
			local total = cnt + bossBonus
			if total > bestScore then
				bestScore = total
				bestPos = anchor.pos
				bestVel = anchor.vel
			end
		end
		if i >= 24 then
			break
		end
	end
	if bestScore >= 3 and bestPos then
		return bestPos, bestVel, bestScore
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
	local waitCe = os.clock() + 0.9
	while (u0.ce_in_action == true or u0.changinggun == true or u0.free == false) and os.clock() < waitCe do
		S.Run.Heartbeat:Wait()
	end
	if u0.ce_in_action == true then
		return false
	end
	task.spawn(function()
		pcall(u0.f_ce, slotIdx)
	end)
	local deadline = os.clock() + 1.1
	while (u0.gunnaseo ~= slotIdx or u0.ce_in_action == true) and os.clock() < deadline do
		S.Run.Heartbeat:Wait()
	end
	return u0.gunnaseo == slotIdx and u0.ce_in_action ~= true
end

function CMB.scanTargets(char: Model, headPos: Vector3, myPos: Vector3, aimLook: Vector3)
	local zFolder = S.WS:FindFirstChild("Zombies")
	local visibleTargets: { any } = {}
	local blockedCount = 0
	local bossModel, bossAlive = H.getBossModel()
	local byModel: { [Model]: any } = {}

	if zFolder then
		for _, z in ipairs(zFolder:GetChildren()) do
			if z:IsA("Model") and z ~= bossModel then
				local zHum = z:FindFirstChildOfClass("Humanoid")
				if zHum and zHum.Health > 0 then
					local hitPart, hasHeadLOS = CMB.pickHitPart(z, headPos, char)
					if hitPart then
						local delta = hitPart.Position - headPos
						local d = delta.Magnitude
						local unitDir = if d > 0.05 then (delta / d) else aimLook
						local angleDeg = math.deg(math.acos(math.clamp(aimLook:Dot(unitDir), -1, 1)))
						local toMe = H.flatUnit(myPos - hitPart.Position)
						local vel = hitPart.AssemblyLinearVelocity
						local approach = if toMe.Magnitude > 0.05
							then math.max(0, H.flatUnit(vel):Dot(toMe) * vel.Magnitude)
							else 0
						local chasingBonus = if d < 32 then math.min(approach * 0.7, 18) else 0
						local nearBonus = if d < 14 then 42 elseif d < 24 then 18 else 0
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
						local bossPeel = if bossAlive and d > 22 and zType ~= "Boomer" and zType ~= "Parasite" then 500 else 0
						local score = (angleDeg * 1.15)
							+ (d * 0.45)
							- chasingBonus
							- nearBonus
							- specBonus
							- lowHpBonus
							- headBonus
							+ bossPeel
						local entry = {
							model = z,
							modelName = z.Name,
							part = hitPart,
							hum = zHum,
							dist = d,
							score = score,
							isBoss = false,
							hasHeadLOS = hasHeadLOS,
						}
						table.insert(visibleTargets, entry)
						byModel[z] = entry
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
					score = 100 + bd * 0.3,
					isBoss = true,
					hasHeadLOS = bHeadLOS,
				}
				table.insert(visibleTargets, bossTarget)
				byModel[bossModel] = bossTarget
			else
				blockedCount += 1
			end
		end
	end

	table.sort(visibleTargets, function(a, b)
		return a.score < b.score
	end)

	return visibleTargets, #visibleTargets + blockedCount, bossTarget, byModel
end

function CMB.start()
	st.gen += 1
	local myGen = st.gen
	task.spawn(function()
		local lastShotAt = 0
		local lastSwapAt = 0
		local lastScanAt = 0
		local cachedTargets: { any } = {}
		local cachedByModel: { [Model]: any } = {}
		local cachedTotalAlive = 0
		local cachedBossTarget: any = nil
		local lockedModel: Model? = nil
		local lockLostAt = 0

		while st.autoFarm and not st.destroyed and st.gen == myGen do
			local u0 = H.getU0(false)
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
				st.currentAimPos = nil
				lockedModel = nil
				UI.setStatus(0, "Menu / Dead · Auto-Join Ready")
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
			local isRocket = (mod.Rocket == true)
			local gunName = (u0.mala and u0.gunnaseo and u0.mala[u0.gunnaseo]) or "Weapon"
			local rpm = tonumber(mod.rpm) or (isRocket and 10 or 450)
			local minInterval = math.max((60 / math.max(rpm, 1)) + st.extraDelay, 0.008)

			if st.instantReload then
				ECO.tryInstantReload(u0, false)
			end

			local ld = u0._stats and u0._stats:FindFirstChild("Loadout")
			local pSlot = ld and ld:FindFirstChild("Primary")
			local sSlot = ld and ld:FindFirstChild("Secondary")
			local tSlot = ld and ld:FindFirstChild("Tertiary")
			local magVal = (u0.ammo and u0.ammo.Mag and u0.ammo.Mag.Value) or 1
			local storedVal = (u0.ammo and u0.ammo.Stored and u0.ammo.Stored.Value) or 0

			if
				not st.swappingRpg
				and u0.gunnaseo ~= 1
				and pSlot
				and ((pSlot.Ammo_Loaded and pSlot.Ammo_Loaded.Value > 0) or (pSlot.Ammo_Stored and pSlot.Ammo_Stored.Value > 0))
				and os.clock() - lastSwapAt > 0.8
			then
				lastSwapAt = os.clock()
				CMB.switchSlot(u0, 1)
				continue
			end

			if magVal <= 0 then
				if storedVal > 0 then
					ECO.tryInstantReload(u0, true)
					S.Run.Heartbeat:Wait()
					continue
				elseif st.autoAmmo and ECO.triggerArmoryRefill(u0) then
					ECO.tryInstantReload(u0, true)
					UI.setStatus(25, "Armory refilled · Resuming")
					task.wait(0.05)
					continue
				elseif
					u0.gunnaseo == 1
					and sSlot
					and ((sSlot.Ammo_Loaded and sSlot.Ammo_Loaded.Value > 0) or (sSlot.Ammo_Stored and sSlot.Ammo_Stored.Value > 0))
					and os.clock() - lastSwapAt > 0.8
				then
					lastSwapAt = os.clock()
					CMB.switchSlot(u0, 2)
					continue
				else
					st.currentAimPos = nil
					UI.setStatus(0, tostring(gunName) .. " out of ammo")
					task.wait(0.15)
					continue
				end
			end

			local now = os.clock()
			local myPos = hrp.Position
			local cam = S.WS.CurrentCamera
			local aimLook = if cam then cam.CFrame.LookVector else hrp.CFrame.LookVector
			local instaOn, dblOn = H.getActiveBuffs(u0)
			local needRescan = (now - lastScanAt >= 0.04)
				or (lockedModel ~= nil and (not lockedModel.Parent or not cachedByModel[lockedModel] or cachedByModel[lockedModel].hum.Health <= 0))

			if needRescan then
				lastScanAt = now
				cachedTargets, cachedTotalAlive, cachedBossTarget, cachedByModel =
					CMB.scanTargets(char, head.Position, myPos, aimLook)
			end

			if cachedTotalAlive == 0 then
				st.waveMax = 0
				st.currentAimPos = nil
				lockedModel = nil
				if
					st.autoAmmo
					and pSlot
					and pSlot.Ammo_Stored
					and pSlot.Net_Loaded
					and pSlot.Ammo_Stored.Value <= math.max(150, pSlot.Net_Loaded.Value * 1.5)
					and u0._stats
					and u0._stats.Points.Value >= 2000
				then
					ECO.triggerArmoryRefill(u0)
				end
				UI.setStatus(100, "Wave cleared · " .. (st.autoWalk and st.walkStatus or "Waiting"))
				task.wait(0.12)
				continue
			end

			if cachedTotalAlive > st.waveMax then
				st.waveMax = cachedTotalAlive
			end

			local muzzlePos = (u0.t and u0.t:FindFirstChild("Barrel") and u0.t.Barrel.Position) or head.Position
			local tertName = (u0.mala and u0.mala[3]) or (tSlot and tSlot.Value) or ""

			if
				st.autoRpg
				and not st.swappingRpg
				and not instaOn
				and ROCKET_WEAPONS[tertName] == true
				and tSlot
				and ((tSlot.Ammo_Loaded and tSlot.Ammo_Loaded.Value > 0) or (tSlot.Ammo_Stored and tSlot.Ammo_Stored.Value > 0))
				and (now - st.lastRpgAt >= 5.0)
			then
				local bossPos: Vector3? = if cachedBossTarget then cachedBossTarget.part.Position else nil
				local rpgPos, rpgVel, rpgCnt = CMB.findRpgTarget(char, head.Position, myPos, bossPos)
				if rpgPos and rpgCnt >= 3 then
					local prevSlot = tonumber(u0.gunnaseo) or 1
					st.swappingRpg = true
					pcall(function()
						if CMB.switchSlot(u0, 3) then
							local rMod = u0.module or {}
							if u0.ammo and u0.ammo.Mag and u0.ammo.Mag.Value <= 0 and u0.ammo.Stored and u0.ammo.Stored.Value > 0 then
								ECO.tryInstantReload(u0, true)
								local rDead = os.clock() + 0.55
								while u0.ammo.Mag.Value <= 0 and os.clock() < rDead do
									S.Run.Heartbeat:Wait()
								end
							end
							local freshPos, freshVel = CMB.findRpgTarget(char, head.Position, hrp.Position, bossPos)
							local firePos = freshPos or rpgPos
							local fireVel = freshVel or rpgVel or Vector3.zero
							if rMod.Rocket == true and u0.ammo and u0.ammo.Mag and u0.ammo.Mag.Value > 0 and firePos then
								st.currentAimPos = firePos
								st.aimUpdatedAt = os.clock()
								st.lastRpgAt = os.clock()
								S.Run.Heartbeat:Wait()
								REM.EvF:FireServer({
									ModelType = "Character",
									PlayerName = lp.Name,
									WeaponName = tertName,
									Model = char,
									SourcePart = head,
									SourcePos = head.Position,
									TargetPos = firePos,
									SourceVelocity = Vector3.new(),
									TargetVelocity = fireVel,
								})
								u0.ammo.Mag.Value = 0
								CMB.replicateFire(u0, rMod, os.clock())
								VIS.spawnBulletLine(muzzlePos, firePos, Color3.fromRGB(255, 115, 45))
								task.wait(0.16)
								if u0.ammo.Stored and u0.ammo.Stored.Value > 0 then
									ECO.tryInstantReload(u0, true)
									task.wait(0.06)
								end
							end
							CMB.switchSlot(u0, prevSlot)
						end
					end)
					st.swappingRpg = false
					lastSwapAt = os.clock()
					lastScanAt = 0
					continue
				end
			end

			local chosenTgt: any = nil
			if st.stickyAim and lockedModel then
				local lm = lockedModel
				local lHum = lm:FindFirstChildOfClass("Humanoid")
				if lm.Parent and lHum and lHum.Health > 0 then
					local entry = cachedByModel[lm]
					if entry then
						if entry.isBoss and cachedTargets[1] and not cachedTargets[1].isBoss and cachedTargets[1].dist <= 18 then
							chosenTgt = cachedTargets[1]
							lockedModel = chosenTgt.model
						else
							chosenTgt = entry
							lockLostAt = 0
						end
					else
						if lockLostAt == 0 then
							lockLostAt = now
						end
						if now - lockLostAt > 0.12 then
							lockedModel = nil
						end
					end
				else
					lockedModel = nil
					lockLostAt = 0
				end
			end

			if not chosenTgt and #cachedTargets > 0 then
				for _, cand in ipairs(cachedTargets) do
					if cand.part.Parent and cand.hum.Health > 0 then
						chosenTgt = cand
						lockedModel = cand.model
						lockLostAt = 0
						break
					end
				end
			end

			if chosenTgt then
				st.currentAimPos = chosenTgt.part.Position
				st.aimUpdatedAt = now
			else
				st.currentAimPos = nil
			end

			if chosenTgt and (now - lastShotAt >= minInterval) then
				if now - lastShotAt > minInterval * 1.5 then
					lastShotAt = now - minInterval
				end
				local shotsThisFrame = math.min(3, math.floor((now - lastShotAt) / minInterval))

				for _ = 1, shotsThisFrame do
					if not chosenTgt.part.Parent or chosenTgt.hum.Health <= 0 then
						lockedModel = nil
						lastScanAt = 0
						break
					end

					lastShotAt += minInterval
					local hitPartName = if chosenTgt.hasHeadLOS then "Head" else chosenTgt.part.Name

					if isRocket then
						pcall(function()
							REM.EvF:FireServer({
								ModelType = "Character",
								PlayerName = lp.Name,
								WeaponName = gunName,
								Model = char,
								SourcePart = head,
								SourcePos = head.Position,
								TargetPos = chosenTgt.part.Position,
								SourceVelocity = Vector3.new(),
								TargetVelocity = chosenTgt.part.AssemblyLinearVelocity,
							})
						end)
						CMB.replicateFire(u0, mod, now)
						VIS.spawnBulletLine(muzzlePos, chosenTgt.part.Position, Color3.fromRGB(255, 120, 45))
						break
					else
						local shootKey = u0.f
						if shootKey then
							local pellets = math.max(1, tonumber(mod.pellets) or 1)
							local hits = {}
							for _ = 1, pellets do
								table.insert(hits, { chosenTgt.modelName, hitPartName, CFrame.new() })
							end
							pcall(function()
								REM.Ev:FireServer(shootKey, head.Position, hits, tick())
							end)
							CMB.replicateFire(u0, mod, now)
							VIS.spawnBulletLine(
								muzzlePos,
								chosenTgt.part.Position,
								chosenTgt.isBoss and Color3.fromRGB(220, 90, 255)
									or (instaOn and Color3.fromRGB(255, 65, 65) or Color3.fromRGB(255, 225, 80))
							)
						end
					end
				end

				if st.instantReload and u0.ammo and u0.ammo.Mag and u0.ammo.Mag.Value <= 1 then
					ECO.tryInstantReload(u0, true)
				end
			end

			local cleared = math.max(0, st.waveMax - cachedTotalAlive)
			local pct = st.waveMax > 0 and (cleared / st.waveMax) * 100 or 15
			local tag = st.autoWalk and st.walkStatus or (cachedBossTarget and "Boss + Mob Fire" or "Angle Lock Fire")
			local buffTag = if instaOn and dblOn
				then " · INSTA+2X"
				elseif instaOn then " · INSTA-KILL"
				elseif dblOn then " · 2X DMG"
				else ""
			UI.setStatus(
				pct,
				string.format("%s%s (%d/%d · %d RPM)", tag, buffTag, cachedTotalAlive, st.waveMax, math.floor(rpm))
			)

			S.Run.Heartbeat:Wait()
		end
		st.currentAimPos = nil
		if st.gen == myGen and not st.destroyed and not st.autoWalk then
			UI.setStatus(0, "Idle")
		end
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
	st.autoRpg = false
	st.autoSelfRevive = false
	st.autoReviveTeam = false
	st.visualAim = false
	st.repSound = false
	st.bulletLines = false
	st.esp = false
	st.teamEsp = false
	st.currentAimPos = nil
	st.gen += 1
	st.puGen += 1
	st.rlGen += 1
	st.revGen += 1
	st.perkGen += 1
	st.joinGen += 1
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
	local win = Rayfield:CreateWindow({
		name = "Zombie Uprising Hub · Pro AI",
		subtitle = "Boss Hybrid AI & Smooth Roamer",
		toggleKeybind = Enum.KeyCode.K,
		configuration = {
			autoSave = false,
			autoLoad = false,
		},
	})
	UI.window = win

	local combatTab = win:CreateTab({ name = "Combat" })
	combatTab:CreateSection({ name = "Live Monitor" })
	UI.progBar = combatTab:CreateProgress({
		name = "Wave & AI Status",
		range = { 0, 100 },
		value = 0,
		text = "0% · Initializing...",
	})
	UI.statsText = combatTab:CreateText({
		name = "Kills: 0 | Gun: None",
		text = "WS: 0 | Z: 0 | Pts: 0 | Drops: 0",
	})

	combatTab:CreateSection({ name = "Auto Kill & Weapons" })
	combatTab:CreateToggle({
		name = "Auto Kill (Boss + Zombies)",
		value = st.autoFarm,
		flag = "AutoFarm",
		callback = function(v)
			st.autoFarm = v
			if v then
				CMB.start()
			else
				st.currentAimPos = nil
				st.gen += 1
			end
		end,
	})
	combatTab:CreateToggle({
		name = "Sticky Angle Target Lock",
		value = st.stickyAim,
		flag = "StickyAim",
		callback = function(v)
			st.stickyAim = v
		end,
	})
	combatTab:CreateToggle({
		name = "Visual Character & Gun Aim",
		value = st.visualAim,
		flag = "VisualAim",
		callback = function(v)
			st.visualAim = v
		end,
	})
	combatTab:CreateToggle({
		name = "Replicate Gun Sounds to Others",
		value = st.repSound,
		flag = "RepSound",
		callback = function(v)
			st.repSound = v
		end,
	})
	combatTab:CreateToggle({
		name = "Auto RPG Clusters",
		value = st.autoRpg,
		flag = "AutoRPG",
		callback = function(v)
			st.autoRpg = v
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
	moveTab:CreateSection({ name = "Smart Roaming & Dodge" })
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
		name = "Pro Train & Orbit Strafe",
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
	moveTab:CreateSlider({
		name = "Preferred Combat Range",
		range = { 12, 36 },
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
		name = "Walk to Care Package & PowerUps",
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
			if st.autoPerks or st.autoUpgrade then
				ECO.runAutoPerks()
			else
				st.perkGen += 1
			end
		end,
	})
	econTab:CreateToggle({
		name = "Auto Upgrade Primary",
		value = st.autoUpgrade,
		flag = "AutoUpgrade",
		callback = function(v)
			st.autoUpgrade = v
			if st.autoPerks or st.autoUpgrade then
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
						content = ok and "Ammo refilled successfully." or "Need points or wait cooldown.",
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
		name = "Upgrade Primary Now",
		callback = function()
			task.spawn(function()
				local u0 = H.getU0(false)
				local ok = ECO.tryUpgradePrimary(u0, true)
				pcall(function()
					win:Notify({
						title = "Upgrader",
						content = ok and "Primary weapon upgraded." or "Already upgraded or need 4000 pts.",
						duration = 2.5,
					})
				end)
			end)
		end,
	})

	local visTab = win:CreateTab({ name = "Visuals" })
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

task.spawn(function()
	while not st.destroyed do
		local ls = lp:FindFirstChild("leaderstats")
		local killsVal = ls and ls:FindFirstChild("Kills")
		local kills = if killsVal and killsVal:IsA("ValueBase") then (killsVal :: any).Value else 0
		local u0 = H.getU0(false)
		local gunName = (u0 and u0.mala and u0.gunnaseo and u0.mala[u0.gunnaseo]) or "None"
		local magVal = (u0 and u0.ammo and u0.ammo.Mag and u0.ammo.Mag.Value) or 0
		local storedVal = (u0 and u0.ammo and u0.ammo.Stored and u0.ammo.Stored.Value) or 0
		local pts = (u0 and u0._stats and u0._stats:FindFirstChild("Points") and u0._stats.Points.Value) or 0
		local charHum = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
		local ws = charHum and math.floor(charHum.WalkSpeed + 0.5) or 0
		local zf = S.WS:FindFirstChild("Zombies")
		local zc = zf and #zf:GetChildren() or 0
		local mm = S.RS:FindFirstChild("Matchmaking")
		local bossBool = mm and mm:FindFirstChild("Boss")
		local bossHealth = mm and mm:FindFirstChild("Health")
		local bossTxt = if bossBool
				and bossBool:IsA("BoolValue")
				and bossBool.Value
				and bossHealth
				and bossHealth:IsA("NumberValue")
			then (" | Boss: " .. tostring(bossHealth.Value))
			else ""
		UI.updateStats(
			string.format("Kills: %s | %s (%s/%s)", tostring(kills), tostring(gunName), tostring(magVal), tostring(storedVal)),
			string.format("WS: %d | Z: %d%s | Pts: %s | Drops: %d | Refills: %d", ws, zc, bossTxt, tostring(pts), st.powerupsCollected, st.ammoRefills)
		)
		if not st.autoFarm and st.autoWalk then
			UI.setStatus(0, st.walkStatus)
		end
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
NAV.start()
CMB.start()

if UI.window then
	pcall(function()
		UI.window:Notify({
			title = "Zombie Uprising (Auto Player)",
			content = "Bot Auto Farr Loaded",
			duration = 4,
		})
	end)
end
