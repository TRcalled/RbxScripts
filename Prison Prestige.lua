local E = getgenv()
if type(E._PP_STOP) == "function" then pcall(E._PP_STOP) end
local S: { [string]: any } = {
	mine = true, mineMode = "Auto", mineDelay = 0.05, autoPace = false, multiMine = 2, minePrio = true, essHop = true, essInstant = true, moveDelay = 0.25, mineAnchor = nil, mineAnchorAt = 0, lastHop = 0, lastVoidPortal = 0, lastMineGo = 0, lastPrio = nil, lastPrioAt = 0, reachCnt = 0, prioInReach = false, badBlk = {}, lastBlkSeen = 0, lastBlkAt = 0, stallCnt = 0, flyRoam = true, flySpeed = 95, flyHeight = 4, adminAuto = true, adminActive = false, hideBlocks = false,
	sell = true, sellDelay = 0, sellFull = true, sellFullSlots = 20, wildSellMode = "Step to Signs + Sell", reset = false, resetPct = 10, lastBagSell = 0,
	rankup = true, mineSelect = true, prestige = true, bankPrestige = true, bankState = "idle", bankTargetP = nil, bankAt = 0, bankPreVal = 0, bankWithdraw = false, bankLastOp = 0, bankCb = nil, masterAuto = false, pickUp = false, pickPres = true,
	mineUp = false, mineSize = false, minions = false, rewards = false, keys = false,
	kits = false, useItems = false, welcomeAuto = true, bestPetAuto = false, lastPetEquip = 0, petAutoBuy = false, petSelKey = "cerberus", petSelName = "Cerberus", lastPetBuy = 0, shopSell = false, ahSell = false, ahPrice = "5000",
	bmAutoBuy = false, bmBuyList = {"bm_token", "bm_crystal", "bm_frenzy"}, bmBuyNames = {"2x Token Boost (1 hour)", "Spawner Upgrade Crystal", "Server Sell Frenzy"}, lastBmBuy = 0,
	merchAuto = false, merchCap = true, merchBuyList = {"speed", "tokens", "xp", "blocks"}, merchBuyNames = {"3x Mining Speed", "2x Tokens", "2x Pickaxe XP", "2x Blocks Mined"}, merchSkip = {}, merchPending = nil, lastMerch = 0,
	chestSell = false, chestMode = "Wand + Fallback", chestOres = false, chestDelay = 15, chestBusy = false, lastChest = 0,
	chestOpen = false, chestSlots = nil, chestMs = nil, chestTitle = "", chestSeq = 0, chestSkip = {}, myChests = {},
	pvAuto = false, pvMode = "Auto (PV 1-4)", pvKeepGear = true, pvBusy = false, lastPv = 0,
	clrOn = false, clrMode = "Reach Aura", clrGrass = true, clrStone = true, clrCobble = true, clrDirt = false, clrGravel = false, clrProtect = true, clrSkipUnder = true, clrDelay = 0.05, clrBurst = 3, autoTool = true, plotFloor = {}, plotPlaced = {}, plotProtect = {}, plotSigns = {}, plotFloorN = 0, plotProtectN = 0, clrCell = nil, clrCellAt = 0, clrQueue = {}, clrQueueAt = 0, clrQueuePos = Vector3.zero, clrBroke = 0, lastClr = 0, lastToolChk = 0,
	autoArmor = false, autoSort = false, pvp = false, pvpRange = 10, pvpDelay = 0.5,
	pvpBlock = true, autoHeal = true, healHp = 60, autoLoot = false, lootStep = false, mobAura = false, mobChase = false, mobRange = 120, mobTarget = nil,
	antiAfk = true, autoRejoin = true, noVfx = false, no3d = false, alive = true, invBusy = false, invLockUntil = 0, selling = false,
	dunAuto = false, dunFarm = false, dunHover = true, dunHoverY = 11.0, dunDelay = 0.05, dunHealHp = 75,
	dunPortal = true, dunSup = true, dunUp = false, dunGear = false, dunRew = false, dunRewKey = "None",
	dunRun = nil, dunShop = nil, dunShopPending = false, dunShopSyncAt = 0, eappleUntil = 0, dunMobs = {}, worldMobs = {}, dunHitAt = {}, dunIFrame = {}, dunHpCache = {}, lastDunAct = 0, lastDunSup = 0, lastDunShop = 0, lastDunCreate = 0, lastDunStart = 0, dunBody = nil, dunMov = nil, eatUntil = 0, dodgePhase = 0, shotDodgeUntil = 0, dunShots = {},
	syncOn = true, syncRole = "Auto", syncSplit = true, syncWaitMax = 20, dunCoop = true, rkCoop = true, endCoop = true, bfMode = nil, bfLobby = nil, syncPeers = {}, syncPeersByName = {}, syncPick = {}, syncPickList = {}, syncLobbyAt = 0, syncLastWrite = 0, syncOff = 0, lastInvChk = 0,
	minionUp = false, contractsAuto = false, essReady = false,
	essAutoBuy = false, essBoostCap = true, essBuyList = {"finder", "speed", "tokens"}, essBuyNames = {"Essence Finder", "3x Mining Speed", "2x Tokens"}, essPending = nil, essPendAt = 0, essBoughtKey = nil, essBoughtAt = 0, essSkip = {}, lastEssBuy = 0,
	voidAutoBuy = false, voidBoostCap = true, voidBuyList = {"finder", "speed", "tokens"}, voidBuyNames = {"Shard Finder", "3x Mining Speed", "2x Tokens"}, voidPending = nil, voidPendAt = 0, voidBoughtKey = nil, voidBoughtAt = 0, voidSkip = {}, lastVoidBuy = 0,
	schedMode = "Balanced", lastMinionUp = 0, lastContract = 0,
	rkAuto = false, rkFarm = true, rkSkip = true, rkSignUp = false, rkDiff = 1, rkMode = "Auto (On Break)", rkAlwaysCrit = true, bowDrawAt = 0, rkRun = nil, rkState = nil, rkModel = nil, lastRkJoin = 0, lastRkAct = 0, lastRkMove = 0, lastBossExit = 0,
	endAuto = false, endFarm = true, endRun = nil, endState = nil, endModel = nil, lastEndJoin = 0, lastEndAct = 0,
	mineId = "", blocks = {}, blockPos = {}, prioBlocks = {}, blockHits = {}, minedAt = {}, blockCount = 0, wildCount = 0, essenceCount = 0, voidCount = 0, adminCount = 0, amRaw = nil, amInfo = nil, target = nil,
	nearBatch = {}, lastBatch = 0, batchPos = Vector3.zero, lastMove = 0, manualMoveUntil = 0, lastSwing = 0, burstIdx = 0,
	deathDrops = {}, groundDrops = {}, pvpTarget = nil,
	conns = {}, threads = {}, lastMine = 0, lastSell = 0, lastFastSell = 0, lastReset = 0, lastMinion = 0,
	lastReward = 0, lastUp = 0, lastKit = 0, lastInv = 0, lastPvp = 0, lastHeal = 0, lastRankup = 0, lastPres = 0, lastMineSel = 0, autoCloseUiUntil = 0, lastAutoClose = 0,
	startCoins = 0, startTime = os.clock(),
}
local G = {
	Players = game:GetService("Players"), RS = game:GetService("ReplicatedStorage"),
	Run = game:GetService("RunService"), VU = game:GetService("VirtualUser"),
	Cam = workspace.CurrentCamera, HTTP = game:GetService("HttpService"),
	GS = game:GetService("GuiService"), TS = game:GetService("TeleportService"), CSvc = game:GetService("CollectionService"),
}
G.LP = G.Players.LocalPlayer
S.mineId = "plot_" .. tostring(G.LP.UserId)
S.syncOff = (G.LP.UserId % 7) * 0.9
local R = {
	Mine = G.RS:WaitForChild("MC"):WaitForChild("Remotes"):WaitForChild("Action"),
	Slot = G.RS.MC.Remotes:WaitForChild("SelectSlot"),
	Setting = G.RS.MC.Remotes:WaitForChild("Setting"),
	Kits = G.RS.MC.Remotes:WaitForChild("Kits"),
	Combat = G.RS.MC.Remotes:WaitForChild("Combat"),
	Drop = G.RS.MC.Remotes:WaitForChild("Drop"),
	Move = G.RS.MC.Remotes:WaitForChild("MoveItem"),
	Act = G.RS:WaitForChild("PPPrison"):WaitForChild("Action"),
	Build = G.RS.PPPrison:WaitForChild("Build"),
	Minion = G.RS.PPPrison:WaitForChild("MinionRemote"),
	Dungeon = G.RS.PPPrison:WaitForChild("Dungeon"),
	MobEv = G.RS.PPMobs:WaitForChild("Event"),
	Reaper = G.RS.PPPrison:WaitForChild("ReaperBoss"),
	Souls = G.RS.PPPrison:WaitForChild("Souls"),
	BossFight = G.RS.PPPrison:WaitForChild("BossFight"),
	BMRemote = G.RS.PPPrison:FindFirstChild("BlackMarketRemote"),
	Essence = G.RS.PPPrison:WaitForChild("Essence"),
	VoidMine = G.RS.PPPrison:FindFirstChild("VoidMine"),
	Pets = G.RS.PPPrison:FindFirstChild("PetsRemote"),
	Merch = G.RS.PPPrison:FindFirstChild("MerchantRemote"),
	Welcome = G.RS.PPPrison:FindFirstChild("WelcomeSync"),
	ContractSync = G.RS.PPPrison:WaitForChild("ContractSync"),
	CS = require(G.RS.MC:WaitForChild("ClientState")),
	IC = require(G.RS.MC:WaitForChild("ItemConfig")),
	PB = require(G.RS:WaitForChild("PPBuildShared")),
	Prestige = require(G.RS.PPPrison:WaitForChild("Prestige")),
	MineMixes = require(G.RS.PPPrison:WaitForChild("MineMixes")),
	Perks = require(G.RS.PPPrison:WaitForChild("PickPerks")),
	MineOpt = require(G.RS.PPPrison:WaitForChild("MineOptions")),
	Minions = require(G.RS.PPPrison:WaitForChild("Minions")),
	Rewards = require(G.RS.PPPrison:WaitForChild("Rewards")),
	Shop = require(G.RS.PPPrison:WaitForChild("ShopData")),
	DunShop = require(G.RS.PPPrison:WaitForChild("DungeonShop")),
	MobDefs = require(G.RS.PPMobs:WaitForChild("Defs")),
	RkMod = require(G.RS.PPPrison:WaitForChild("ReaperKing")),
	EndMod = require(G.RS.PPPrison:WaitForChild("EndFight")),
	BM = require(G.RS.PPPrison:WaitForChild("BlackMarket")),
	EssShop = require(G.RS.PPPrison:WaitForChild("EssenceShop")),
	VoidShop = require(G.RS.PPPrison:WaitForChild("VoidShop")),
	PetList = require(G.RS.PPPrison:WaitForChild("PetList")),
	Merchant = require(G.RS.PPPrison:WaitForChild("Merchant")),
	Treasures = G.RS.PPPrison:FindFirstChild("Treasures") and require(G.RS.PPPrison.Treasures) or nil,
}
local K = {
	pickOrder = {"Fortune", "Speed", "TokenDetector", "TreasureFinder"},
	mineOrder = {"Blocks", "PickExp", "Tokens", "Cooldown", "Reset"},
	crates = {"Voting", "Christmas", "NewYear", "Cosmetic", "Ancient", "Mythical", "Event", "Molten", "Soul"},
	usable = {"Money Pouch", "Pickaxe Experience", "Hollow Fragment", "Sethome Voucher", "Auction Limit Voucher"},
	armorTier = {netherite = 5, diamond = 4, iron = 3, chain = 2, golden = 1, leather = 0},
	weaponTier = {reaper_scythe = 10, santa_sword = 9, diamond_sword = 8, diamond_axe = 7, iron_sword = 6, stone_sword = 5, golden_sword = 4, wooden_sword = 3},
	pickTier = {diamond_pickaxe = 10, iron_pickaxe = 8, stone_pickaxe = 6, golden_pickaxe = 4, wooden_pickaxe = 2},
	foodTier = {enchanted_golden_apple = 4, dsup_eapple = 5, dsup_apple = 3.5, golden_apple = 3, golden_carrot = 2, cooked_beef = 1, apple = 0},
	dunUpWeight = {up_defense = 1.5, up_damage = 1.4, up_regen = 1.35, up_health = 1.25, up_critchance = 1.15, up_credits = 1.1, up_critdmg = 1.0, up_apples = 0.7, up_speed = 0.6},
	dunWepTier = {dw_void = 80, dw_warden = 70, dw_shadow = 60, dw_frostbite = 50, dw_lightning = 40, dw_vampire = 30, dw_venom = 20, dw_rusted = 15},
	dunSupGoal = {{"dsup_rtotem", 1}, {"dsup_eapple", 3}, {"dsup_apple", 8}, {"dsup_freeze", 2}, {"dsup_lightning", 2}, {"dsup_tnt", 1}},
	rkDiffOpts = {"Normal (40 Souls)", "Nightmare (110 Souls)", "Death (260 Souls)"},
	rkModeOpts = {"Auto (On Break)", "Sword Only", "Bow Only"},
	syncRoles = {"Auto", "Leader", "Follower"},
	dunRewOpts = {"None", "tokens", "ancient", "backpack", "sell15", "token30", "pickexp1", "pickexp2", "pickexp3", "pickexp4"},
	chestModeOpts = {"Wand + Fallback", "Sell Wand", "No Wand"},
	pvModeOpts = {"Auto (PV 1-4)", "PV 1", "PV 2", "PV 3", "PV 4"},
	clrModeOpts = {"Reach Aura", "Auto Clear (Float)"},
	toolTier = {netherite = 5, diamond = 4, golden = 3, iron = 2, stone = 1, wooden = 0},
	chestTimerOpts = {"5s", "10s", "15s", "30s", "1m", "2m", "5m", "10m", "15m", "30m", "45m", "1h"},
	chestTimers = {["5s"] = 5, ["10s"] = 10, ["15s"] = 15, ["30s"] = 30, ["1m"] = 60, ["2m"] = 120, ["5m"] = 300, ["10m"] = 600, ["15m"] = 900, ["30m"] = 1800, ["45m"] = 2700, ["1h"] = 3600},
	wildPos = Vector3.new(0, 52, -187), wildSellPos = Vector3.new(0, 27.5, -288), essencePos = Vector3.new(-8838.3, 24, 124.1), essCenter = Vector3.new(-8838.3, 24, 1.7),
	voidCenter = Vector3.new(-8838.3, 24, -1698.3), voidArrive = Vector3.new(-8838.3, 24, -1575.9), voidPortal = Vector3.new(164.2, 56.7, 34.2), adminCenter = Vector3.new(-8838.3, 24, 2041.7), adminArrive = Vector3.new(-8838.3, 28, 2121.7),
	essOpts = {}, essMap = {}, voidOpts = {}, voidMap = {}, bmOpts = {}, bmMap = {}, merchOpts = {}, merchMap = {}, petOpts = {}, petMap = {},
	themeOpts = {"Obsidian Prism", "Crimson Ember", "Cobalt", "Ember", "Amethyst", "Frost", "Rose", "Default"},
	themes = {
		["Obsidian Prism"] = {
			CornerRoundness = UDim.new(0, 12), ElementCornerRadius = UDim.new(0, 8), PillCornerRadius = UDim.new(0, 8),
			LiveAnimation = false,
			WindowColor = ColorSequence.new(Color3.fromRGB(11, 14, 21), Color3.fromRGB(17, 22, 34)),
			ShadowColor = Color3.fromRGB(3, 5, 9), SurfaceStroke = Color3.fromRGB(39, 52, 77),
			TitlingColor = Color3.fromRGB(242, 246, 255), ContentColor = Color3.fromRGB(213, 222, 238),
			ElementTextHoverColor = Color3.fromRGB(255, 255, 255), ActionColor = Color3.fromRGB(142, 164, 200),
			PlaceholderColor = Color3.fromRGB(108, 124, 152),
			TabColor = Color3.fromRGB(238, 245, 255),
			TabBackground = ColorSequence.new(Color3.fromRGB(28, 134, 238), Color3.fromRGB(98, 70, 232)),
			TabStroke = ColorSequence.new(Color3.fromRGB(82, 186, 255), Color3.fromRGB(146, 122, 255)),
			ElementGradient = ColorSequence.new(Color3.fromRGB(22, 29, 44), Color3.fromRGB(17, 23, 35)),
			ElementStroke = Color3.fromRGB(38, 52, 78), ElementStrokeHover = Color3.fromRGB(72, 168, 255),
			StatBackground = Color3.fromRGB(15, 21, 33),
			AccentColor = Color3.fromRGB(56, 198, 255), AccentStroke = Color3.fromRGB(122, 220, 255), AccentGlow = 0.85,
			SliderBackground = Color3.fromRGB(27, 36, 54), SliderBackgroundHover = Color3.fromRGB(35, 47, 70),
			SliderProgress = ColorSequence.new(Color3.fromRGB(38, 166, 255), Color3.fromRGB(124, 92, 255)),
			SliderStroke = Color3.fromRGB(48, 66, 98), SliderHandle = Color3.fromRGB(244, 248, 255),
			ToggleTrack = Color3.fromRGB(34, 44, 65), ToggleKnobOff = Color3.fromRGB(112, 130, 162),
			DropdownHighlight = Color3.fromRGB(31, 56, 92),
			FieldBackground = Color3.fromRGB(14, 19, 30), FieldGlow = Color3.fromRGB(46, 124, 246),
			NeutralButton = Color3.fromRGB(28, 37, 56), NeutralButtonHover = Color3.fromRGB(38, 50, 74), NeutralButtonStroke = Color3.fromRGB(54, 72, 104),
			ErrorColor = Color3.fromRGB(255, 91, 110), ErrorStrokeColor = Color3.fromRGB(255, 135, 149),
		},
		["Crimson Ember"] = {
			CornerRoundness = UDim.new(0, 12), ElementCornerRadius = UDim.new(0, 8), PillCornerRadius = UDim.new(0, 8),
			LiveAnimation = false,
			WindowColor = ColorSequence.new(Color3.fromRGB(18, 12, 14), Color3.fromRGB(26, 16, 18)),
			ShadowColor = Color3.fromRGB(6, 3, 4), SurfaceStroke = Color3.fromRGB(72, 42, 46),
			TitlingColor = Color3.fromRGB(255, 244, 240), ContentColor = Color3.fromRGB(232, 212, 208),
			ElementTextHoverColor = Color3.fromRGB(255, 255, 255), ActionColor = Color3.fromRGB(196, 152, 146),
			TabColor = Color3.fromRGB(255, 246, 242),
			TabBackground = ColorSequence.new(Color3.fromRGB(214, 62, 54), Color3.fromRGB(234, 122, 42)),
			TabStroke = ColorSequence.new(Color3.fromRGB(255, 118, 92), Color3.fromRGB(255, 174, 88)),
			ElementGradient = ColorSequence.new(Color3.fromRGB(32, 21, 24), Color3.fromRGB(25, 17, 20)),
			ElementStroke = Color3.fromRGB(66, 38, 42), ElementStrokeHover = Color3.fromRGB(246, 118, 72),
			StatBackground = Color3.fromRGB(24, 15, 18),
			AccentColor = Color3.fromRGB(255, 126, 62), AccentStroke = Color3.fromRGB(255, 184, 124), AccentGlow = 0.85,
			SliderProgress = ColorSequence.new(Color3.fromRGB(224, 68, 56), Color3.fromRGB(255, 154, 58)),
			DropdownHighlight = Color3.fromRGB(78, 36, 32),
		},
		Cobalt = "cobalt", Ember = "ember", Amethyst = "amethyst", Frost = "frost", Rose = "rose", Default = "default",
	},
	up2 = Vector3.new(0, 2, 0), up3 = Vector3.new(0, 3, 0), up36 = Vector3.new(0, 3.6, 0), up4 = Vector3.new(0, 4, 0),
	critPrev = Vector3.new(0, 0.85, 0), critVel = Vector3.new(0, -16, 0),
	altarOff = Vector3.new(0, 4, 5), exitOff = Vector3.new(5, 0, 0), eyeOff = Vector3.new(0, 2.57, 0),
	shopSell = {}, wildSigns = {},
	blocksFolder = workspace:WaitForChild("PrisonPrestigeMap"):WaitForChild("Mine"):WaitForChild("Blocks"),
	wildSignFolder = workspace:WaitForChild("PrisonPrestigeMap"):WaitForChild("Gameplay"):WaitForChild("SellSigns"),
	placedFolder = workspace:WaitForChild("PPPlaced"),
	mobsFolder = workspace:WaitForChild("PPMobs"),
	deathFolder = workspace:WaitForChild("PPDeathDrops"),
	dropFolder = workspace:WaitForChild("PPDrops"),
}
if type(R.Perks.ORDER) == "table" then
	for i = #R.Perks.ORDER, 1, -1 do
		if R.Perks.LIST[R.Perks.ORDER[i]] and not R.Perks.LIST[R.Perks.ORDER[i]].robux then K.pickOrder[#K.pickOrder + 1] = R.Perks.ORDER[i] end
	end
end
for ci, cat in ipairs(R.Shop.categories) do
	for pi, page in ipairs(cat.pages) do
		for si, it in pairs(page.items) do
			if it.sell and it.name then K.shopSell[it.name:lower()] = {c = ci, p = pi, s = si, sell = it.sell} end
		end
	end
end
for _, it in ipairs(R.EssShop.SHOP or {}) do K.essOpts[#K.essOpts + 1] = it.name; K.essMap[it.name] = it.key end
for _, it in ipairs(R.VoidShop.SHOP or {}) do K.voidOpts[#K.voidOpts + 1] = it.name; K.voidMap[it.name] = it.key end
for _, it in ipairs(R.BM.ITEMS or {}) do K.bmOpts[#K.bmOpts + 1] = it.name; K.bmMap[it.name] = it.key end
for _, it in ipairs(R.Merchant.LIST or {}) do K.merchOpts[#K.merchOpts + 1] = it.name; K.merchMap[it.name] = it.key end
for _, pl in ipairs({R.PetList.LIST or {}, R.PetList.WILD or {}}) do
	for _, p in ipairs(pl) do
		if p.cost then
			S.tmpLbl = string.format("%s (%s | %s Tok)", p.name, p.rarity, tostring(p.cost))
			K.petOpts[#K.petOpts + 1] = S.tmpLbl; K.petMap[S.tmpLbl] = p.key; K.petMap[p.name] = p.key
		end
	end
end
if R.Treasures and type(R.Treasures.LIST) == "table" then
	for k in pairs(R.Treasures.LIST) do
		if type(k) == "string" and not table.find(K.crates, k) then K.crates[#K.crates + 1] = k end
	end
end
S.tmpAm = workspace.PrisonPrestigeMap:FindFirstChild("AdminMine")
if S.tmpAm and typeof(S.tmpAm:GetAttribute("Centre")) == "Vector3" then
	K.adminCenter = S.tmpAm:GetAttribute("Centre")
	K.adminArrive = K.adminCenter + Vector3.new(0, 4, 80)
end
if R.VoidShop.CENTRE then K.voidCenter = Vector3.new(R.VoidShop.CENTRE.X, R.VoidShop.CENTRE.Y, R.VoidShop.CENTRE.Z) end
if R.VoidShop.ARRIVE then K.voidArrive = R.VoidShop.ARRIVE.Position end
if R.VoidShop.PORTAL then K.voidPortal = Vector3.new(R.VoidShop.PORTAL.X, R.VoidShop.PORTAL.Y, R.VoidShop.PORTAL.Z) end
local F: { [string]: any }, U: { [string]: any }, T: { [string]: any }, W: any = {}, {}, {}, nil
function F.pick1(v, def)
	if type(v) == "table" then return v[1] ~= nil and tostring(v[1]) or def end
	return v ~= nil and tostring(v) or def
end
function F.conn(sig, fn)
	S.conns[#S.conns + 1] = sig:Connect(fn)
	return S.conns[#S.conns]
end
function F.spawn(fn)
	S.threads[#S.threads + 1] = task.spawn(fn)
	return S.threads[#S.threads]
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
	return (f and f:FindFirstChild(name) and f[name].Value) or 0
end
function F.attr(name, def)
	if G.LP:GetAttribute(name) ~= nil then return G.LP:GetAttribute(name) end
	return def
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
	if S.invBusy then return end
	S.invBusy = true
	S.invLockUntil = os.clock() + 0.18
	S.invOk = pcall(fn)
	S.invBusy = false
	S.invLockUntil = os.clock() + 0.02
	return S.invOk
end
function F.blockKind(b)
	S.tmpMid = b:GetAttribute("MineId")
	if S.tmpMid == S.mineId then return 1 end
	if S.tmpMid == "essence" then return 3 end
	if S.tmpMid == "void" then return 4 end
	if S.tmpMid == "admin" or S.tmpMid == "adminmine" then return 5 end
	if b:IsA("BasePart") then
		S.tmpBp = b.Position - K.adminCenter
		if math.abs(S.tmpBp.X) < 115.6 and S.tmpBp.Z > -122.4 and S.tmpBp.Z < 156.4 and S.tmpBp.Y > -68 and S.tmpBp.Y < 149.6 then return 5 end
	end
	if S.tmpMid == "wild" or (S.tmpMid ~= nil and not tostring(S.tmpMid):match("^plot_")) then return 2 end
	return nil
end
function F.wantWild()
	if S.adminActive and S.adminAuto and F.adminMineInfo() then return false end
	if S.mineMode == "Wilderness" then return true end
	if S.mineMode == "Private" or S.mineMode == "Essence" or S.mineMode == "Void" or S.mineMode == "Admin" then return false end
	if F.attr("InAdminMine", false) == true or F.attr("InVoid", false) == true or F.attr("InEssence", false) == true then return false end
	if F.attr("InSpawn", false) == true or os.clock() - S.lastBossExit < 6 then return false end
	if F.attr("InPvP", false) == true or F.attr("NearWild", false) == true then return true end
	return S.wildCount > 0 and S.blockCount == 0
end
function F.hideBlock(b, on)
	if b:IsA("BasePart") then
		b.LocalTransparencyModifier = on and 1 or 0
		b.CastShadow = not on
	end
end
function F.setHideBlocks(on)
	S.hideBlocks = on == true
	for _, b in ipairs(K.blocksFolder:GetChildren()) do F.hideBlock(b, S.hideBlocks) end
end
function F.goToSelectedMine()
	S.mineAnchor = nil; S.target = nil; table.clear(S.nearBatch); S.lastMineGo = os.clock()
	if S.adminAuto and F.adminMineInfo() and not S.dunRun and not S.rkRun and not S.endRun then
		S.adminActive = true
		F.tpTo(K.adminArrive); return
	end
	S.adminActive = false
	if S.mineMode == "Essence" then F.tpTo(K.essCenter)
	elseif S.mineMode == "Void" then
		if G.RS.PPPrison:GetAttribute("VoidOpen") == true then
			F.tpTo(F.attr("InVoid", false) and (K.voidArrive + K.up4) or K.voidPortal)
		end
	elseif S.mineMode == "Admin" then
		if F.adminMineInfo() then F.tpTo(K.adminArrive) end
	elseif S.mineMode == "Wilderness" then F.tpTo(K.wildPos)
	else R.Act:FireServer("MineHome") end
end
function F.returnAfterBoss()
	S.mineAnchor = nil; S.pvpTarget = nil; S.mobTarget = nil; S.manualMoveUntil = 0; S.lastBossExit = os.clock()
	for _, d in ipairs({0.2, 0.75}) do
		task.delay(d, function()
			if not S.alive or S.dunRun or S.rkRun or S.endRun or S.bfLobby then return end
			S.tmpHr = F.hrp()
			if d == 0.2 or (S.mineMode ~= "Wilderness" and ((S.tmpHr and S.tmpHr.Position.Z < -45) or F.attr("InPvP", false) == true or F.attr("NearWild", false) == true)) then
				if S.mine then F.goToSelectedMine() else R.Act:FireServer("Spawn") end
			end
		end)
	end
end
function F.adminMineCheck()
	S.tmpAmI = F.adminMineInfo()
	if S.adminAuto and S.tmpAmI then
		if not S.adminActive then
			S.adminActive = true; S.mineAnchor = nil; S.target = nil; table.clear(S.nearBatch)
			if not S.dunRun and not S.rkRun and not S.endRun and not S.bfLobby then
				F.tpTo(K.adminArrive, "Admin Mine LIVE!", string.format("%s | %sx Sell / %sx Blks / %sx XP", tostring(S.tmpAmI.block or "Ore"), tostring(S.tmpAmI.sell or 1), tostring(S.tmpAmI.blocks or 1), tostring(S.tmpAmI.xp or 1)))
			end
		end
	elseif S.adminActive then
		S.adminActive = false; S.mineAnchor = nil; S.target = nil; table.clear(S.nearBatch)
		if S.mine and not S.dunRun and not S.rkRun and not S.endRun and not S.bfLobby then F.goToSelectedMine() end
	end
end
function F.adminMineInfo()
	local raw = G.RS.PPPrison:GetAttribute("AdminMine")
	if type(raw) ~= "string" or raw == "" then S.amRaw, S.amInfo = raw, nil; return nil end
	if raw ~= S.amRaw then
		S.amRaw = raw
		local ok, d = pcall(G.HTTP.JSONDecode, G.HTTP, raw)
		S.amInfo = (ok and type(d) == "table") and d or nil
	end
	if S.amInfo and (tonumber(S.amInfo.ends) or 0) > os.time() then return S.amInfo end
	return nil
end
function F.addBlock(b)
	if S.hideBlocks then F.hideBlock(b, true) end
	if b:GetAttribute("MineId") == nil then
		task.delay(0.05, function()
			if S.alive and b.Parent and not S.blocks[b] then F.addBlock(b) end
		end)
		return
	end
	S.tmpK = F.blockKind(b)
	if S.tmpK and not S.blocks[b] then
		S.blocks[b] = S.tmpK
		S.blockPos[b] = b:IsA("BasePart") and b.Position or nil
		S.blockHits[b] = b:GetAttribute("HitsLeft") or b:GetAttribute("Hits") or 4
		S.tmpBt = b:GetAttribute("BlockType")
		if b.Name == "Beacon" or b.Name == "Essence Crystal" or b.Name == "Star Crystal" or S.tmpBt == "Beacon" or S.tmpBt == "Essence Crystal" or S.tmpBt == "Star Crystal" then
			S.prioBlocks[b] = S.tmpK
		end
		if S.tmpK == 1 then S.blockCount += 1 elseif S.tmpK == 3 then S.essenceCount += 1 elseif S.tmpK == 4 then S.voidCount += 1 elseif S.tmpK == 5 then S.adminCount += 1 else S.wildCount += 1 end
	end
end
function F.remBlock(b)
	if S.blocks[b] then
		if S.blocks[b] == 1 then S.blockCount -= 1 elseif S.blocks[b] == 3 then S.essenceCount -= 1 elseif S.blocks[b] == 4 then S.voidCount -= 1 elseif S.blocks[b] == 5 then S.adminCount -= 1 else S.wildCount -= 1 end
		S.blocks[b] = nil
		S.blockPos[b] = nil
		S.prioBlocks[b] = nil
		S.blockHits[b] = nil
		S.minedAt[b] = nil
		S.badBlk[b] = nil
		if S.target == b then S.target = nil end
		if S.lastPrio == b then S.lastPrio = nil end
	end
end
function F.addChest(c)
	if not c:IsA("BasePart") then return end
	if c:GetAttribute("Owner") == nil or c:GetAttribute("Item") == nil then
		task.delay(0.08, function()
			if S.alive and c.Parent and not S.myChests[c] then F.addChest(c) end
		end)
		return
	end
	if c:GetAttribute("Owner") == G.LP.UserId and (c:GetAttribute("Item") == "chest" or c:GetAttribute("Item") == "loot:Trapped Chest") then
		S.myChests[c] = true
		S.chestSkip[c] = nil
	end
end
function F.addMob(m)
	if not m:IsA("Model") then return end
	if m:GetAttribute("Dungeon") and not m:GetAttribute("PPEndFight") then
		S.dunMobs[m] = true
		S.worldMobs[m] = nil
	elseif m:GetAttribute("PPMob") then
		S.worldMobs[m] = true
	else
		task.delay(0.05, function()
			if S.alive and m.Parent and not S.dunMobs[m] and not S.worldMobs[m] then F.addMob(m) end
		end)
	end
end
function F.coopOptions()
	S.tmpSeen, S.tmpOpts = {}, {}
	for _, p in ipairs(G.Players:GetPlayers()) do
		if p ~= G.LP and not S.tmpSeen[p.Name] then S.tmpSeen[p.Name] = true; S.tmpOpts[#S.tmpOpts + 1] = p.Name end
	end
	for _, d in pairs(S.syncPeers) do
		if d.n and d.n ~= G.LP.Name and not S.tmpSeen[d.n] then S.tmpSeen[d.n] = true; S.tmpOpts[#S.tmpOpts + 1] = d.n end
	end
	for _, nm in ipairs(S.syncPickList) do
		if nm ~= "" and nm ~= G.LP.Name and not S.tmpSeen[nm] then S.tmpSeen[nm] = true; S.tmpOpts[#S.tmpOpts + 1] = nm end
	end
	table.sort(S.tmpOpts)
	return S.tmpOpts
end
function F.refreshCoopList()
	if U.SyncPick and U.SyncPick.Refresh then pcall(function() U.SyncPick:Refresh(F.coopOptions()) end) end
end
function F.initCaches()
	table.clear(S.blocks)
	table.clear(S.blockPos)
	table.clear(S.prioBlocks)
	table.clear(S.blockHits)
	table.clear(S.minedAt)
	table.clear(S.badBlk)
	table.clear(S.nearBatch)
	table.clear(S.myChests)
	table.clear(S.chestSkip)
	table.clear(S.plotFloor)
	table.clear(S.plotPlaced)
	table.clear(S.plotProtect)
	table.clear(S.plotSigns)
	S.clrCell = nil
	S.pvBusy = false
	S.blockCount = 0
	S.wildCount = 0
	S.essenceCount = 0
	S.voidCount = 0
	S.adminCount = 0
	for _, b in ipairs(K.blocksFolder:GetChildren()) do F.addBlock(b) end
	F.conn(K.blocksFolder.ChildAdded, F.addBlock)
	F.conn(K.blocksFolder.ChildRemoved, F.remBlock)
	for _, c in ipairs(K.placedFolder:GetChildren()) do F.addChest(c) end
	F.conn(K.placedFolder.ChildAdded, F.addChest)
	F.conn(K.placedFolder.ChildRemoved, function(c) S.myChests[c] = nil; S.chestSkip[c] = nil end)
	table.clear(K.wildSigns)
	for _, m in ipairs(K.wildSignFolder:GetChildren()) do
		if m:IsA("Model") and m:FindFirstChild("Board") then K.wildSigns[#K.wildSigns + 1] = m.Board end
	end
	table.clear(S.deathDrops)
	for _, d in ipairs(K.deathFolder:GetChildren()) do S.deathDrops[d] = true end
	F.conn(K.deathFolder.ChildAdded, function(d) S.deathDrops[d] = true end)
	F.conn(K.deathFolder.ChildRemoved, function(d) S.deathDrops[d] = nil end)
	table.clear(S.groundDrops)
	for _, d in ipairs(K.dropFolder:GetChildren()) do S.groundDrops[d] = true end
	F.conn(K.dropFolder.ChildAdded, function(d) S.groundDrops[d] = true end)
	F.conn(K.dropFolder.ChildRemoved, function(d) S.groundDrops[d] = nil end)
	table.clear(S.dunMobs)
	table.clear(S.worldMobs)
	for _, m in ipairs(K.mobsFolder:GetChildren()) do F.addMob(m) end
	F.conn(K.mobsFolder.ChildAdded, F.addMob)
	F.conn(K.mobsFolder.ChildRemoved, function(m)
		S.dunMobs[m] = nil; S.worldMobs[m] = nil; S.dunHitAt[m] = nil; S.dunIFrame[m] = nil; S.dunHpCache[m] = nil
		if S.mobTarget == m then S.mobTarget = nil end
	end)
	F.conn(G.Players.PlayerAdded, function() task.delay(0.2, function() if S.alive then F.refreshCoopList() end end) end)
	F.conn(G.Players.PlayerRemoving, function() task.delay(0.2, function() if S.alive then F.refreshCoopList() end end) end)
	F.conn(R.Build.OnClientEvent, function(a1, val, tbl, ms)
		if a1 == "Open" then
			S.chestOpen = true; S.chestTitle = tostring(val or ""); S.chestSlots = type(tbl) == "table" and tbl or {}; S.chestMs = ms; S.chestSeq = 0
		elseif a1 == "Slots" and S.chestOpen and type(val) == "table" then
			S.chestSlots = val; S.chestMs = tbl; S.chestSeq = tonumber(ms) or (S.chestSeq + 1)
		elseif a1 == "Close" then
			S.chestOpen = false; S.chestTitle = ""; S.chestSlots = nil; S.chestMs = nil
		end
	end)
	F.initPlotCache()
	F.conn(R.MobEv.OnClientEvent, function(ev, mob, plr, _, missOff)
		if ev == "shoot" and plr == G.LP then
			local now, hrp = os.clock(), F.hrp()
			S.dodgePhase = (S.dodgePhase + 2.39996) % 6.28318
			S.shotDodgeUntil = now + 0.9
			if typeof(mob) == "Instance" and hrp then
				local mp = F.mobPos(mob)
				if mp then
					local dst = hrp.Position + (typeof(missOff) == "Vector3" and missOff or Vector3.zero)
					S.dunShots[#S.dunShots + 1] = {p0 = mp, v = ((dst - mp).Magnitude > 0.2 and (dst - mp).Unit or Vector3.zAxis) * 30.6, t0 = now, till = now + 0.95}
					if #S.dunShots > 10 then table.remove(S.dunShots, 1) end
				end
			end
		end
	end)
	F.conn(R.Dungeon.OnClientEvent, function(key, a2)
		if key == "Run" then
			if S.dunRun and not a2 then
				S.dunShopPending = true
				R.Dungeon:FireServer("Shop")
				F.returnAfterBoss()
			end
			if not S.dunRun and a2 and a2.phase == "lobby" then S.syncLobbyAt = os.clock() end
			S.dunRun = a2
			if not a2 or a2.phase ~= "running" then table.clear(S.dunHitAt); table.clear(S.dunIFrame); table.clear(S.dunHpCache); table.clear(S.dunShots) end
			if a2 and a2.phase == "lobby" and a2.leader == G.LP.Name then
				local exp = S.dunCoop and F.syncExpected("dun") or 1
				if (S.dunAuto or S.bfMode == "dun") and (a2.total or 1) >= exp then
					S.lastDunStart = os.clock()
					if S.bfMode == "dun" then S.bfMode = nil end
					task.defer(function() if S.alive and S.dunRun and S.dunRun.phase == "lobby" then R.Dungeon:FireServer("Item", "Start") end end)
				elseif S.syncOn and S.dunCoop and exp > 1 then
					F.syncInvite("dun", R.Dungeon)
				end
			end
		elseif key == "Invite" and type(a2) == "string" then
			if S.syncOn and S.syncRole ~= "Leader" and not S.mine and not S.pvp and not S.dunRun and not S.rkRun and not S.endRun and not S.bfLobby and F.syncCanAccept(a2) then
				R.Dungeon:FireServer("Accept", "starter")
			end
		elseif key == "Shop" and type(a2) == "table" then
			S.dunShop = a2
			S.dunShopPending = false
			S.dunShopSyncAt = os.clock()
		end
	end)
	F.conn(R.Reaper.OnClientEvent, function(key, a1, a2, a3, a4)
		if key == "Run" then
			local wasRun = S.rkRun ~= nil
			S.rkRun = a1
			if type(a1) == "table" then
				if not S.rkState or S.rkState.C ~= a1.C then
					S.rkState = {C = a1.C, st = a1.st, dactName = "idle", ghosts = {}, hazards = {}, safe = nil, frozen = false, under = false, duel = false, du = nil, weakTill = 0, takeAt = nil, battle = false, cut = false, dead = false, exitAt = nil}
				else
					S.rkState.st = a1.st or S.rkState.st
				end
				if a1.state == "fight" then S.rkState.cut = false end
			else
				if wasRun then F.returnAfterBoss() end
				S.rkState = nil; S.rkModel = nil
			end
			return
		end
		local st, now = S.rkState, os.clock()
		if not st then return end
		if key == "State" then st.st = a1
		elseif key == "Intro" or key == "Fall" or key == "Climb" then st.cut = true
		elseif key == "IntroEnd" or key == "Wake" then st.cut = false
		elseif key == "DuelOn" then st.duel = true; st.du = a1; st.dactName = "idle"
		elseif key == "Duel" then st.du = a1; S.lastMove = 0
		elseif key == "DuelOff" then st.duel = false; st.du = nil; st.weakTill = 0; st.dactName = "idle"
		elseif key == "DAct" then
			st.dactName = a1
			S.lastMove = 0
			if a1 == "tired" then st.weakTill = now + (tonumber(a3) or 3)
			elseif (a1 == "slash" or a1 == "dash" or a1 == "spin" or a1 == "aim") and st.du then
				st.hazards[#st.hazards + 1] = {pos = st.C + st.du.p1, r = a1 == "dash" and 24 or 19, till = now + math.max(0.8, tonumber(a3) or 1)}
			end
		elseif key == "Act" and (a1 == "sweep" or a1 == "roar") then
			st.hazards[#st.hazards + 1] = {pos = st.C + R.RkMod.pose(st.st, workspace:GetServerTimeNow()), r = 26, till = now + (tonumber(a3) or 1.4)}
		elseif key == "Mark" and typeof(a1) == "Vector3" then
			st.hazards[#st.hazards + 1] = {pos = st.C + a1, r = (tonumber(a2) or 8) + 5, till = now + (tonumber(a3) or 1.5)}
		elseif key == "Line" and typeof(a1) == "Vector3" and typeof(a2) == "Vector3" then
			st.hazards[#st.hazards + 1] = {pos = st.C + (a1 + a2) * 0.5, r = (a1 - a2).Magnitude * 0.5 + (tonumber(a3) or 6) + 2, till = now + (tonumber(a4) or 1.5)}
		elseif key == "Arc" and typeof(a1) == "Vector3" then
			st.hazards[#st.hazards + 1] = {pos = st.C + a1, r = (tonumber(a3) or 18) + 5, till = now + (tonumber(a4) or 1.5)}
		elseif key == "Spin" and typeof(a1) == "Vector3" and typeof(a2) == "Vector3" then
			st.hazards[#st.hazards + 1] = {pos = st.C + (a1 + a2) * 0.5, r = (a1 - a2).Magnitude * 0.5 + 12, till = now + (tonumber(a4) or 1) * 2 + 0.4}
		elseif key == "Freeze" and typeof(a3) == "Vector3" then
			st.frozen = true
			st.safe = {at = st.C + a3, r = math.max(4, (tonumber(a4) or 10) - 2), till = now + (tonumber(a2) or 5) + 1.5}
			if S.rkFarm then
				if S.bowDrawAt > 0 then R.Combat:FireServer("draw", false); S.bowDrawAt = 0 end
				if F.hrp() then
					F.dunHoldFloat(F.hrp(), st.safe.at.Y + 4, false, st.safe.at + K.up4)
					F.hrp().CFrame = CFrame.new(st.safe.at + K.up4)
				end
			end
		elseif key == "Drop" then
			st.frozen = false
			if st.safe then st.safe.till = now + 0.9 end
		elseif key == "Unfreeze" or key == "Cut" then
			st.frozen = false; st.safe = nil
		elseif key == "Under" then st.under = a1 == true
		elseif key == "Scythe" and typeof(a1) == "Vector3" then st.takeAt = st.C + a1
		elseif key == "Ghost" then st.ghosts[a1] = {m = a2, at = st.C + a3}
		elseif key == "GhostGone" then st.ghosts[a1] = nil
		elseif key == "Steal" then st.battle = true; st.frozen = false; st.safe = nil; st.under = false; st.duel = false
		elseif key == "Battle" and a1 == "Turn" and type(a2) == "table" and S.rkFarm then
			task.delay(0.18, function()
				if S.alive and S.rkRun then
					R.Reaper:FireServer("Move", a2.charge and "guard" or ((tonumber(a2.me) or 100) < 45 and "drain" or ((tonumber(a2.foe) or 100) <= 26 and "reap" or "execute")))
				end
			end)
		elseif key == "Death" then
			st.dead = true; st.battle = false; st.takeAt = nil; st.frozen = false; st.safe = nil
			if S.bowDrawAt > 0 then R.Combat:FireServer("draw", false); S.bowDrawAt = 0 end
		elseif key == "Exit" then
			st.dead = true; st.battle = false; st.takeAt = nil; st.frozen = false; st.safe = nil
			st.exitAt = (typeof(a1) == "Vector3" and (st.C + a1)) or (st.C + K.exitOff * R.RkMod.B)
			if S.bowDrawAt > 0 then R.Combat:FireServer("draw", false); S.bowDrawAt = 0 end
		end
	end)
	F.conn(R.Combat.OnClientEvent, function(a1, a2)
		if a1 == "break" and a2 == G.LP then
			S.lastRkAct = 0; S.lastEndAct = 0
			if S.bowDrawAt > 0 then R.Combat:FireServer("draw", false); S.bowDrawAt = 0 end
		end
	end)
	F.conn(R.BossFight.OnClientEvent, function(key, a1, a2, a3, a4)
		if key == "Run" then
			if type(a1) == "table" and a1.phase == "lobby" then
				if not S.bfLobby then S.syncLobbyAt = os.clock() end
				S.bfLobby = a1; S.endRun = nil
				if a1.leader == G.LP.Name then
					local m, exp = (S.bfMode == "rk" or S.bfMode == "end") and S.bfMode or (G.RS.PPPrison:GetAttribute("ReaperKingOpen") == true and "rk" or "end"), 1
					exp = ((m == "rk" and S.rkCoop) or (m == "end" and S.endCoop)) and F.syncExpected(m) or 1
					if ((m == "rk" and S.rkAuto) or (m == "end" and S.endAuto) or S.bfMode == m) and (a1.total or 1) >= exp then
						if m == "rk" then S.lastRkJoin = os.clock() else S.lastEndJoin = os.clock() end
						S.bfMode = nil
						task.defer(function()
							if S.alive and S.bfLobby and S.bfLobby.phase == "lobby" then
								if m == "rk" then R.BossFight:FireServer("Start", S.rkDiff) else R.BossFight:FireServer("Start") end
							end
						end)
					elseif S.syncOn and exp > 1 then
						F.syncInvite(m, R.BossFight)
					end
				end
			elseif a1 == nil or (type(a1) == "table" and a1.crystalsTotal ~= nil) then
				local wasEnd = S.endRun ~= nil
				S.bfLobby = nil; S.endRun = a1
				if S.bfMode == "rk" or S.bfMode == "end" then S.bfMode = nil end
				if type(a1) == "table" then
					if not S.endState or S.endState.C ~= a1.C then
						S.endState = {C = a1.C, st = a1.st, healIdx = a1.healIdx, cDead = {}, orbs = {}, hazards = {}, dead = false, exitAt = nil}
					else
						S.endState.st = a1.st or S.endState.st; S.endState.healIdx = a1.healIdx
					end
				else
					if wasEnd then F.returnAfterBoss() end
					S.endState = nil; S.endModel = nil
				end
			end
			return
		elseif key == "Invite" and type(a1) == "string" then
			if S.syncOn and S.syncRole ~= "Leader" and not S.mine and not S.pvp and not S.dunRun and not S.rkRun and not S.endRun and not S.bfLobby and F.syncCanAccept(a1) then
				R.BossFight:FireServer("Accept")
			end
			return
		end
		local st, now = S.endState, os.clock()
		if not st then return end
		if key == "Dragon" then st.st = a1; st.C = a2 or st.C
		elseif key == "HealBeam" then st.healIdx = a1
		elseif key == "CrystalBoom" and a1 then st.cDead[a1] = true
		elseif key == "Orb" and typeof(a2) == "Vector3" and typeof(a3) == "Vector3" then
			st.orbs[a1] = {p0 = a2, vel = a3, t0 = tonumber(a4) or workspace:GetServerTimeNow(), till = now + 6}
		elseif key == "OrbEnd" then st.orbs[a1] = nil
		elseif key == "Cloud" and typeof(a1) == "Vector3" then
			st.hazards[#st.hazards + 1] = {pos = a1, r = (tonumber(a2) or 8) + 4, till = now + (tonumber(a3) or 5)}
		elseif key == "Breath" and typeof(a1) == "Vector3" and typeof(a2) == "Vector3" then
			st.hazards[#st.hazards + 1] = {pos = (a1 + a2) * 0.5, r = (a1 - a2).Magnitude * 0.5 + 8, till = now + 1.5}
		elseif key == "Exit" then
			st.dead = true; st.exitAt = typeof(a1) == "Vector3" and a1 or st.C
			if S.bowDrawAt > 0 then R.Combat:FireServer("draw", false); S.bowDrawAt = 0 end
		end
	end)
end
function F.wepScore(s)
	return K.weaponTier[s.id] and (K.weaponTier[s.id] * 100 + ((s.meta and s.meta.ench and s.meta.ench.sharpness) or 0) * 10) or nil
end
function F.glideTo(hrp, goal, minD)
	if os.clock() < S.manualMoveUntil or os.clock() - S.lastMove < 0.09 then return end
	local pos, delta = hrp.Position, goal - hrp.Position
	if delta.Magnitude < (minD or 1.5) then return end
	local nxt = pos + delta.Unit * math.min(delta.Magnitude, math.max(7.5, S.flySpeed * 0.11))
	F.dunHoldFloat(hrp, nxt.Y, false, nxt)
	hrp.CFrame = CFrame.new(nxt)
	S.lastMove = os.clock()
end
function F.findSlot(fn)
	if not R.CS.slots then return nil end
	local best, bestScore = nil, -1
	for i = 1, 36 do
		if R.CS.slots[i] and type(R.CS.slots[i].id) == "string" then
			local sc = fn(R.CS.slots[i], i)
			if sc and sc > bestScore then bestScore, best = sc, i end
		end
	end
	return best, bestScore
end
function F.freeHotbar()
	if not R.CS.slots then return 9 end
	for i = 9, 1, -1 do if not R.CS.slots[i] then return i end end
	for i = 9, 1, -1 do
		local s = R.CS.slots[i]
		if s and type(s.id) == "string" and not s.id:find("pickaxe") and not K.weaponTier[s.id] and not K.foodTier[s.id] and s.id ~= "ender_pearl" and s.id ~= "fishing_rod" and s.id ~= "bow" and s.id ~= "sell_wand" then return i end
	end
	return 9
end
function F.pickScore(s)
	return s.id:find("pickaxe") and ((K.pickTier[s.id] or 5) * 100 + ((s.meta and s.meta.ench and s.meta.ench.efficiency) or 0) * 5) or nil
end
function F.equipPick()
	if not R.CS.slots then return false end
	local cur = R.CS.slots[R.CS.selected or 1]
	if cur and type(cur.id) == "string" and cur.id:find("pickaxe") then return true end
	if not F.hotbarFree() then return false end
	local best = F.findSlot(F.pickScore)
	if not best then return false end
	if best <= 9 then F.sel(best); return true end
	F.withInvLock(function() F.move(best, 1); task.wait(0.05); F.sel(1) end)
	return true
end
function F.invCount()
	if not R.CS.slots then return 0 end
	local n = 0
	for i = 1, 36 do if R.CS.slots[i] then n += 1 end end
	return n
end
function F.shopMatch(id)
	if type(id) ~= "string" then return nil end
	if id == "ender_pearl" then return nil end
	if id == "arrow" and F.findSlot(function(s) return s.id == "bow" and 1 or nil end) then return nil end
	return K.shopSell[id:gsub("^loot:", ""):gsub("_", " "):lower()]
end
function F.sellShopDrops()
	if not R.CS.slots then return end
	local seen = {}
	for i = 1, 36 do
		local s = R.CS.slots[i]
		local entry = s and F.shopMatch(s.id)
		if entry and not seen[entry] then
			seen[entry] = true
			R.Act:FireServer("ShopSell", entry.c, entry.p, entry.s)
		end
	end
end
function F.isOreItem(id)
	if type(id) ~= "string" then return false end
	if id:sub(1, 6) == "block:" or id == "redstone" then return true end
	if id:sub(1, 5) == "loot:" and not K.shopSell[id:sub(6):lower()] then
		return not id:find("Money Pouch") and not id:find("Pickaxe") and not id:find("Voucher") and not id:find("Backpack") and not id:find("Token") and not id:find("Fragment")
	end
	return false
end
function F.hasSellableOres()
	if not R.CS.slots then return false end
	for i = 1, 36 do
		if R.CS.slots[i] and F.isOreItem(R.CS.slots[i].id) then return true end
	end
	return false
end
function F.walkTo(hrp, goalPos)
	local cur, d, steps = (S.dunBody and S.dunBody.pos) or (hrp.Position - Vector3.new(0, 3.53, 0)), Vector3.zero, 1
	d = goalPos - cur
	steps = math.max(1, math.ceil(d.Magnitude / 95))
	for i = 1, steps do
		if not S.alive or not hrp.Parent then break end
		local p = cur + d * (i / steps)
		F.dunHoldFloat(hrp, p.Y + 3.53, false, p)
		hrp.CFrame = CFrame.new(p + Vector3.new(0, 3.53, 0))
		if i < steps then task.wait(0.05) end
	end
end
function F.sellWildSigns(allowMove)
	local hrp = F.hrp()
	if not hrp or #K.wildSigns == 0 then return end
	local prevBody, moved = (S.dunBody and S.dunBody.pos) or (hrp.Position - Vector3.new(0, 3.53, 0)), false
	if allowMove and not S.pvpTarget and (hrp.Position - K.wildSellPos).Magnitude > 14 and (hrp.Position - K.wildSellPos).Magnitude <= 300 then
		S.invLockUntil = os.clock() + 0.55
		F.walkTo(hrp, K.wildSellPos - Vector3.new(0, 3.53, 0))
		moved = true
		task.wait(0.14)
	end
	for _, brd in ipairs(K.wildSigns) do if brd.Parent then R.Act:FireServer("SellSign", brd) end end
	if moved and hrp.Parent then task.wait(0.08); F.walkTo(hrp, prevBody) end
end
function F.hasBagItems()
	if F.attr("BackpackStored", 0) > 0 then return true end
	if not R.CS.slots then return false end
	for i = 1, 36 do
		S.tmpSl = R.CS.slots[i]
		if type(S.tmpSl) == "table" and type(S.tmpSl.bp) == "table" and type(S.tmpSl.bp.s) == "table" and next(S.tmpSl.bp.s) ~= nil then return true end
	end
	return false
end
function F.sellFast(now)
	if S.chestBusy or now - S.lastFastSell < math.max(0.015, S.sellDelay) then return end
	R.Act:FireServer("SellAll")
	if F.hasBagItems() or now - S.lastBagSell >= 0.25 then
		R.Act:FireServer("BagSell", "*")
		S.lastBagSell = now
	end
	if F.wantWild() and F.hasSellableOres() then
		for _, brd in ipairs(K.wildSigns) do if brd.Parent then R.Act:FireServer("SellSign", brd) end end
	end
	S.lastFastSell = now
end
function F.sell(forceMove)
	if S.selling or S.chestBusy then return end
	S.selling = true
	pcall(function()
		local now = os.clock()
		if forceMove or now - S.lastFastSell >= math.max(0.015, S.sellDelay) then
			R.Act:FireServer("SellAll")
			if forceMove or F.hasBagItems() or now - S.lastBagSell >= 0.2 then
				R.Act:FireServer("BagSell", "*")
				S.lastBagSell = now
			end
			S.lastFastSell = now
		end
		if F.wantWild() and F.hasSellableOres() then F.sellWildSigns(forceMove or S.wildSellMode == "Step to Signs + Sell") end
		if S.shopSell then F.sellShopDrops() end
		S.lastSell = os.clock()
	end)
	S.selling = false
end
function F.findWand()
	return F.findSlot(function(s)
		return s.id == "sell_wand" and (s.d == nil or s.d < (R.IC.WAND_USES or 2500)) and ((R.IC.WAND_USES or 2500) - (s.d or 0)) or nil
	end)
end
function F.isSpawner(s) return type(s) == "table" and type(s.id) == "string" and s.id:sub(1, 8) == "spawner_" end
function F.spawnerStackable(s) return type(s) == "table" and not (s.e or s.n or s.d or s.w or s.ub or s.pk or s.bp) end
function F.hasSpawners()
	if not R.CS.slots then return false end
	for i = 1, 36 do if F.isSpawner(R.CS.slots[i]) then return true end end
	return false
end
function F.sameSlot(a, b)
	if type(a) ~= "table" or type(b) ~= "table" then return a == b end
	return a.id == b.id and (a.count or 1) == (b.count or 1) and F.spawnerStackable(a) == F.spawnerStackable(b) and a.n == b.n
end
function F.pvPushOps(ops)
	if #ops == 0 then return true end
	local c = { idx = 1 }
	while c.idx <= #ops and S.alive do
		c.b, c.last = {}, math.min(#ops, c.idx + 23)
		for i = c.idx, c.last do c.b[#c.b + 1] = ops[i] end
		R.CS.moveSeq = (R.CS.moveSeq or 0) + 1; R.CS.boxSeq = R.CS.moveSeq; c.ps = S.chestSeq
		R.Build:FireServer("MoveTo", c.b, R.CS.moveSeq); c.t0 = os.clock()
		while S.alive and S.chestSeq == c.ps and os.clock() - c.t0 < 0.65 do task.wait(0.03) end
		c.idx = c.last + 1
	end
	return true
end
function F.pvWaitOpen(page)
	S.chestOpen = false; S.chestTitle = ""; S.chestSlots = nil; S.chestMs = nil; S.chestSeq = 0
	R.Act:FireServer("Perk", "pv", tostring(page))
	local c = { w = "Storage Page " .. tostring(page), t0 = os.clock() }
	while S.alive and os.clock() - c.t0 < 1.25 do
		if S.chestOpen and S.chestTitle == c.w and type(S.chestSlots) == "table" then return true end
		task.wait(0.04)
	end
	return false
end
function F.pvRunPage(page, stats)
	if not F.pvWaitOpen(page) then return false end
	local c = { sim = {}, inv = {}, open = {}, ops = {}, sp = {}, gr = {}, want = {} }
	for i = 1, 54 do
		c.v = S.chestSlots[i]; c.sim[i] = type(c.v) == "table" and table.clone(c.v) or false
		if not (type(c.v) == "table" and S.pvKeepGear and not F.isSpawner(c.v)) then c.open[#c.open + 1] = i end
	end
	for i = 1, 36 do c.v = R.CS.slots and R.CS.slots[i]; c.inv[i] = type(c.v) == "table" and table.clone(c.v) or false end
	for is = 1, 36 do
		c.it = c.inv[is]
		if c.it and F.isSpawner(c.it) then
			c.rem, c.cap, c.st = c.it.count or 1, (R.IC.stackOf and R.IC.stackOf(c.it.id)) or 64, F.spawnerStackable(c.it)
			if c.st then
				for _, cs in ipairs(c.open) do
					if c.rem <= 0 then break end
					c.cv = c.sim[cs]
					if c.cv and c.cv.id == c.it.id and F.spawnerStackable(c.cv) and (c.cv.count or 1) < c.cap then
						c.tk = math.min(c.rem, c.cap - (c.cv.count or 1))
						c.ops[#c.ops + 1] = { "i", is, "c", cs, (c.tk < c.rem) and c.tk or 0, c.it.id }
						c.cv.count = (c.cv.count or 1) + c.tk; c.rem -= c.tk; stats.moved += c.tk
					end
				end
			end
			if c.rem > 0 then
				for _, cs in ipairs(c.open) do
					if c.rem <= 0 then break end
					if not c.sim[cs] then
						c.tk = math.min(c.rem, c.cap)
						c.ops[#c.ops + 1] = { "i", is, "c", cs, (c.tk < c.rem) and c.tk or 0, c.it.id }
						c.cp = table.clone(c.it); c.cp.count = c.tk
						c.sim[cs] = c.cp; c.rem -= c.tk; stats.moved += c.tk
					end
				end
			end
			if c.rem <= 0 then c.inv[is] = false else c.it.count = c.rem end
		end
	end
	for i = 1, #c.open do
		c.sa = c.open[i]; c.va = c.sim[c.sa]
		if c.va and F.isSpawner(c.va) and F.spawnerStackable(c.va) then
			c.cap = (R.IC.stackOf and R.IC.stackOf(c.va.id)) or 64
			for j = #c.open, i + 1, -1 do
				if (c.va.count or 1) >= c.cap then break end
				c.sb = c.open[j]; c.vb = c.sim[c.sb]
				if c.vb and c.vb.id == c.va.id and F.spawnerStackable(c.vb) then
					c.tk = math.min(c.vb.count or 1, c.cap - (c.va.count or 1))
					c.ops[#c.ops + 1] = { "c", c.sb, "c", c.sa, (c.tk < (c.vb.count or 1)) and c.tk or 0, c.vb.id }
					c.va.count = (c.va.count or 1) + c.tk
					if c.tk >= (c.vb.count or 1) then c.sim[c.sb] = false else c.vb.count = (c.vb.count or 1) - c.tk end
					stats.merged += 1
				end
			end
		end
	end
	for _, cs in ipairs(c.open) do
		c.v = c.sim[cs]
		if c.v then if F.isSpawner(c.v) then c.sp[#c.sp + 1] = c.v else c.gr[#c.gr + 1] = c.v end end
	end
	table.sort(c.sp, function(a, b) if a.id ~= b.id then return a.id < b.id end return (a.count or 1) > (b.count or 1) end)
	if not S.pvKeepGear then
		table.sort(c.gr, function(a, b) return tostring(a.id) < tostring(b.id) end)
		for k = 1, #c.gr do c.want[c.open[k]] = c.gr[k] end
		for k = 1, #c.sp do c.want[c.open[#c.gr + k]] = c.sp[k] end
	else
		for k = 1, #c.sp do c.want[c.open[k]] = c.sp[k] end
	end
	for k = 1, #c.open do
		c.dst = c.open[k]; c.nd = c.want[c.dst]
		if c.nd and not F.sameSlot(c.sim[c.dst], c.nd) then
			for m = k + 1, #c.open do
				c.src = c.open[m]
				if c.sim[c.src] and F.sameSlot(c.sim[c.src], c.nd) then
					c.ops[#c.ops + 1] = { "c", c.src, "c", c.dst, 0, c.sim[c.src].id }
					c.sim[c.src], c.sim[c.dst] = c.sim[c.dst], c.sim[c.src]
					stats.sorted += 1; break
				end
			end
		end
	end
	if #c.ops > 0 then F.pvPushOps(c.ops); task.wait(0.14) end
	R.Build:FireServer("Close")
	if R.CS.closePrisonMenu then pcall(R.CS.closePrisonMenu) end
	S.chestOpen = false; S.chestTitle = ""; S.chestSlots = nil; S.chestMs = nil
	return true
end
function F.pvStep(force)
	if S.pvBusy or S.chestBusy or S.dunRun or S.rkRun or S.endRun or S.bfLobby or S.pvpTarget or S.mobTarget then return end
	if F.attr("InPvP", false) == true or (not force and not F.hasSpawners()) then return end
	S.pvBusy = true; S.invLockUntil = os.clock() + 10
	local c = { pg = S.pvMode == "PV 1" and { 1 } or (S.pvMode == "PV 2" and { 2 } or (S.pvMode == "PV 3" and { 3 } or (S.pvMode == "PV 4" and { 4 } or { 1, 2, 3, 4 }))), st = { moved = 0, merged = 0, sorted = 0, opened = 0 } }
	pcall(function()
		for i, pg in ipairs(c.pg) do
			if not S.alive or S.dunRun or S.rkRun or S.endRun or S.pvpTarget then break end
			if not force and i > 1 and not F.hasSpawners() then break end
			if i > 1 then task.wait(0.85) end
			if F.pvRunPage(pg, c.st) then c.st.opened += 1 end
		end
	end)
	if S.chestOpen then R.Build:FireServer("Close"); if R.CS.closePrisonMenu then pcall(R.CS.closePrisonMenu) end; S.chestOpen = false; S.chestTitle = ""; S.chestSlots = nil; S.chestMs = nil end
	S.lastPv = os.clock(); S.invLockUntil = S.lastPv + 0.1; S.pvBusy = false
	if U.PvInfo then U.PvInfo:Set(string.format("Last: %d moved | %d merged | %d swaps (%d PV)", c.st.moved, c.st.merged, c.st.sorted, c.st.opened)) end
	if force then W:Notify({ title = "Player Vault", content = string.format("Moved %d spawners, merged %d, sorted %d swaps across %d vault(s).", c.st.moved, c.st.merged, c.st.sorted, c.st.opened) }) end
end
function F.isClrAllowed(item)
	return (item == "block:Grass Block" and S.clrGrass) or (item == "block:Stone" and S.clrStone) or (item == "block:Cobblestone" and S.clrCobble) or ((item == "block:Dirt" or item == "block:Coarse Dirt") and S.clrDirt) or (item == "block:Gravel" and S.clrGravel)
end
function F.addPlotFloor(p)
	if not p:IsA("BasePart") or p:GetAttribute("PPFloor") ~= true then return end
	if p:GetAttribute("Owner") == G.LP.UserId and p:GetAttribute("Origin") and not S.plotFloor[p] then S.plotFloor[p] = p:GetAttribute("Item"); S.plotFloorN += 1 end
end
function F.addPlotPlaced(c)
	if not c:IsA("BasePart") then return end
	if c:GetAttribute("Owner") == nil or c:GetAttribute("Item") == nil then
		task.delay(0.08, function() if S.alive and c.Parent and not S.plotPlaced[c] and not S.plotProtect[c] then F.addPlotPlaced(c) end end)
		return
	end
	if c:GetAttribute("Owner") ~= G.LP.UserId then return end
	S.tmpIt = c:GetAttribute("Item")
	if S.tmpIt == "block:Grass Block" or S.tmpIt == "block:Stone" or S.tmpIt == "block:Cobblestone" or S.tmpIt == "block:Dirt" or S.tmpIt == "block:Coarse Dirt" or S.tmpIt == "block:Gravel" then
		if S.plotProtect[c] then S.plotProtect[c] = nil; S.plotProtectN -= 1 end
		S.plotPlaced[c] = S.tmpIt
	else
		if not S.plotProtect[c] then S.plotProtect[c] = true; S.plotProtectN += 1 end
		S.plotPlaced[c] = nil
	end
end
function F.initPlotCache()
	table.clear(S.plotFloor); table.clear(S.plotPlaced); table.clear(S.plotProtect); table.clear(S.plotSigns)
	S.plotFloorN, S.plotProtectN = 0, 0
	S.tmpPl = workspace:FindFirstChild("PPPlots") and workspace.PPPlots:FindFirstChild("Plot_" .. tostring(G.LP.UserId))
	if S.tmpPl then
		S.tmpFl = S.tmpPl:FindFirstChild("PPFloor")
		if S.tmpFl then
			for _, p in ipairs(S.tmpFl:GetChildren()) do F.addPlotFloor(p) end
			F.conn(S.tmpFl.ChildAdded, F.addPlotFloor)
			F.conn(S.tmpFl.ChildRemoved, function(p) if S.plotFloor[p] then S.plotFloor[p] = nil; S.plotFloorN -= 1 end; if S.clrCell and S.clrCell.part == p then S.clrCell = nil end end)
		end
		S.tmpSs = S.tmpPl:FindFirstChild("SellSigns")
		if S.tmpSs then
			for _, m in ipairs(S.tmpSs:GetChildren()) do
				if m:FindFirstChild("Board") and m.Board:IsA("BasePart") then S.plotSigns[#S.plotSigns + 1] = m.Board.Position end
			end
		end
		if S.tmpPl:FindFirstChild("GuideNPC") and S.tmpPl.GuideNPC:FindFirstChild("ClickBox") then S.plotSigns[#S.plotSigns + 1] = S.tmpPl.GuideNPC.ClickBox.Position end
	end
	for _, c in ipairs(K.placedFolder:GetChildren()) do F.addPlotPlaced(c) end
	F.conn(K.placedFolder.ChildAdded, F.addPlotPlaced)
	F.conn(K.placedFolder.ChildRemoved, function(c)
		S.plotPlaced[c] = nil
		if S.plotProtect[c] then S.plotProtect[c] = nil; S.plotProtectN -= 1 end
		if S.clrCell and S.clrCell.part == c then S.clrCell = nil end
	end)
end
function F.isProtectedCell(cx, cy, cz, hp)
	if S.clrSkipUnder and S.clrMode == "Reach Aura" and hp and math.abs(hp.X - cx) <= 2.3 and math.abs(hp.Z - cz) <= 2.3 and hp.Y >= cy + 1.0 and hp.Y <= cy + 6.5 then return true end
	if not S.clrProtect then return false end
	for pr in pairs(S.plotProtect) do
		if pr.Parent then
			S.tmpPp = pr.Position
			if math.abs(S.tmpPp.X - cx) <= 2.4 and math.abs(S.tmpPp.Z - cz) <= 2.4 and S.tmpPp.Y >= cy - 1.2 and S.tmpPp.Y <= cy + 5.6 then return true end
		else S.plotProtect[pr] = nil; S.plotProtectN -= 1 end
	end
	for i = 1, #S.plotSigns do
		S.tmpPp = S.plotSigns[i]
		if math.abs(S.tmpPp.X - cx) <= 2.5 and math.abs(S.tmpPp.Z - cz) <= 2.5 and S.tmpPp.Y >= cy - 1.2 and S.tmpPp.Y <= cy + 6.5 then return true end
	end
	for _, sp in ipairs(G.CSvc:GetTagged("PPSpawner")) do
		if sp:IsA("BasePart") then
			S.tmpPp = sp.Position
			if math.abs(S.tmpPp.X - cx) <= 2.4 and math.abs(S.tmpPp.Z - cz) <= 2.4 and S.tmpPp.Y >= cy - 1.2 and S.tmpPp.Y <= cy + 6.5 then return true end
		end
	end
	return false
end
function F.bestToolFor(item, wantTool)
	if not R.CS.slots then return nil end
	S.tmpDef = item and R.PB.defOf(item)
	S.tmpTk = wantTool or (S.tmpDef and S.tmpDef.tool)
	if not S.tmpTk then return nil end
	S.tmpBs, S.tmpBsc = nil, -1
	for i = 1, 36 do
		S.tmpSl = R.CS.slots[i]
		if type(S.tmpSl) == "table" and type(S.tmpSl.id) == "string" and (S.tmpSl.d == nil or S.tmpSl.d > 0) then
			S.tmpMt, S.tmpTp = S.tmpSl.id:match("^([^_]+)_([^_]+)$")
			if S.tmpTp == S.tmpTk then
				S.tmpSc = 10000 + (1 / ((item and R.PB.breakSeconds(item, S.tmpSl.id, S.tmpSl.e) or 0.1) + 0.05)) * 1000 + ((S.tmpSl.e and tonumber(S.tmpSl.e.efficiency)) or 0) * 10 + (K.toolTier[S.tmpMt] or 1)
				if S.tmpSc > S.tmpBsc then S.tmpBsc, S.tmpBs = S.tmpSc, i end
			end
		end
	end
	return S.tmpBs
end
function F.equipBestTool(item, wantTool)
	local s = F.bestToolFor(item, wantTool)
	if not s then return false end
	if s <= 9 then F.sel(s); return true end
	if not F.hotbarFree() then return false end
	F.withInvLock(function() S.tmpHs = F.freeHotbar(); F.move(s, S.tmpHs); task.wait(0.04); F.sel(S.tmpHs) end)
	return true
end
function F.autoToolStep()
	if not S.autoTool or S.chestBusy or S.pvBusy or S.dunRun or S.rkRun or S.endRun or S.bfLobby or S.pvpTarget or S.mobTarget then return end
	if os.clock() - S.lastToolChk < 0.06 or not F.hotbarFree() then return end
	S.lastToolChk = os.clock()
	if not K.toolRP then K.toolRP = RaycastParams.new(); K.toolRP.FilterType = Enum.RaycastFilterType.Exclude end
	if G.LP.Character then K.toolRP.FilterDescendantsInstances = { G.LP.Character } end
	S.tmpEy = R.CS.eyeCFrame or G.Cam.CFrame
	S.tmpRs = workspace:Raycast(S.tmpEy.Position, S.tmpEy.LookVector * 15.3, K.toolRP)
	if not S.tmpRs or not S.tmpRs.Instance then return end
	if S.tmpRs.Instance:GetAttribute("MineId") then F.equipBestTool(nil, "pickaxe")
	elseif S.tmpRs.Instance:GetAttribute("PPFloor") or S.tmpRs.Instance:GetAttribute("PPPlaced") then
		if type(S.tmpRs.Instance:GetAttribute("Item")) == "string" then F.equipBestTool(S.tmpRs.Instance:GetAttribute("Item")) end
	end
end
function F.buildClrQueue(ep, hp, auraOnly)
	table.clear(S.clrQueue)
	S.tmpFP, S.tmpFI, S.tmpFPos, S.tmpFSc = nil, nil, nil, math.huge
	S.tmpQ = {}
	for c, it in pairs(S.plotPlaced) do
		if c.Parent then
			if F.isClrAllowed(it) then
				S.tmpP = c.Position
				if not F.isProtectedCell(S.tmpP.X, S.tmpP.Y, S.tmpP.Z, hp) then
					S.tmpD2 = (S.tmpP.X - ep.X) ^ 2 + (S.tmpP.Y - ep.Y) ^ 2 + (S.tmpP.Z - ep.Z) ^ 2
					S.tmpSc = S.tmpD2 - S.tmpP.Y * 40
					if S.tmpD2 <= 234 then
						S.tmpQ[#S.tmpQ + 1] = { part = c, item = it, pos = S.tmpP, sc = S.tmpSc }
					elseif not auraOnly and S.tmpSc < S.tmpFSc then S.tmpFSc, S.tmpFP, S.tmpFI, S.tmpFPos = S.tmpSc, c, it, S.tmpP end
				end
			end
		else S.plotPlaced[c] = nil end
	end
	for p, it in pairs(S.plotFloor) do
		if p.Parent then
			if F.isClrAllowed(it) then
				S.tmpO = p:GetAttribute("Origin")
				if S.tmpO then
					S.tmpH = p.Size * 0.5 - Vector3.new(0.05, 0.05, 0.05); S.tmpPp = p.Position
					S.tmpIn = math.abs(S.tmpPp.X - ep.X) <= S.tmpH.X + 15.5 and math.abs(S.tmpPp.Y - ep.Y) <= S.tmpH.Y + 15.5 and math.abs(S.tmpPp.Z - ep.Z) <= S.tmpH.Z + 15.5
					S.tmpX0, S.tmpX1 = math.floor((S.tmpPp.X - S.tmpH.X - S.tmpO.X) / 3.4), math.floor((S.tmpPp.X + S.tmpH.X - S.tmpO.X) / 3.4)
					S.tmpY0, S.tmpY1 = math.floor((S.tmpPp.Y - S.tmpH.Y - S.tmpO.Y) / 3.4), math.floor((S.tmpPp.Y + S.tmpH.Y - S.tmpO.Y) / 3.4)
					S.tmpZ0, S.tmpZ1 = math.floor((S.tmpPp.Z - S.tmpH.Z - S.tmpO.Z) / 3.4), math.floor((S.tmpPp.Z + S.tmpH.Z - S.tmpO.Z) / 3.4)
					if S.tmpIn then
						for iy = math.min(S.tmpY1, math.floor((ep.Y + 15.3 - S.tmpO.Y) / 3.4)), math.max(S.tmpY0, math.floor((ep.Y - 15.3 - S.tmpO.Y) / 3.4)), -1 do
							S.tmpCY = S.tmpO.Y + (iy + 0.5) * 3.4
							S.tmpDY = (S.tmpCY - ep.Y) ^ 2
							if S.tmpDY <= 234 then
								for ix = math.max(S.tmpX0, math.floor((ep.X - 15.3 - S.tmpO.X) / 3.4)), math.min(S.tmpX1, math.floor((ep.X + 15.3 - S.tmpO.X) / 3.4)) do
									S.tmpCX = S.tmpO.X + (ix + 0.5) * 3.4
									S.tmpDX = S.tmpDY + (S.tmpCX - ep.X) ^ 2
									if S.tmpDX <= 234 then
										for iz = math.max(S.tmpZ0, math.floor((ep.Z - 15.3 - S.tmpO.Z) / 3.4)), math.min(S.tmpZ1, math.floor((ep.Z + 15.3 - S.tmpO.Z) / 3.4)) do
											S.tmpCZ = S.tmpO.Z + (iz + 0.5) * 3.4
											S.tmpD2 = S.tmpDX + (S.tmpCZ - ep.Z) ^ 2
											if S.tmpD2 <= 234 and not F.isProtectedCell(S.tmpCX, S.tmpCY, S.tmpCZ, hp) then
												S.tmpQ[#S.tmpQ + 1] = { part = p, item = it, pos = Vector3.new(S.tmpCX, S.tmpCY, S.tmpCZ), sc = S.tmpD2 - S.tmpCY * 40 }
												if #S.tmpQ >= 96 then break end
											end
										end
									end
									if #S.tmpQ >= 96 then break end
								end
							end
							if #S.tmpQ >= 96 then break end
						end
					end
					if not auraOnly and #S.tmpQ == 0 then
						S.tmpFX = S.tmpO.X + (math.clamp(math.floor((ep.X - S.tmpO.X) / 3.4), S.tmpX0, S.tmpX1) + 0.5) * 3.4
						S.tmpFY = S.tmpO.Y + (S.tmpY1 + 0.5) * 3.4
						S.tmpFZ = S.tmpO.Z + (math.clamp(math.floor((ep.Z - S.tmpO.Z) / 3.4), S.tmpZ0, S.tmpZ1) + 0.5) * 3.4
						if not F.isProtectedCell(S.tmpFX, S.tmpFY, S.tmpFZ, hp) then
							S.tmpSc = (S.tmpFX - ep.X) ^ 2 + (S.tmpFZ - ep.Z) ^ 2 - S.tmpFY * 60
							if S.tmpSc < S.tmpFSc then S.tmpFSc, S.tmpFP, S.tmpFI, S.tmpFPos = S.tmpSc, p, it, Vector3.new(S.tmpFX, S.tmpFY, S.tmpFZ) end
						end
					end
				end
			end
		else S.plotFloor[p] = nil; S.plotFloorN -= 1 end
	end
	if #S.tmpQ > 1 then table.sort(S.tmpQ, function(a, b) return a.sc < b.sc end) end
	for i = 1, #S.tmpQ do S.clrQueue[i] = S.tmpQ[i] end
	S.clrQueueAt, S.clrQueuePos = os.clock(), ep
	if #S.clrQueue > 0 then return S.clrQueue[1].part, S.clrQueue[1].item, S.clrQueue[1].pos, true end
	if S.tmpFP then return S.tmpFP, S.tmpFI, S.tmpFPos, false end
	return nil
end
function F.plotClearStep()
	if not S.clrOn or S.mine or S.chestBusy or S.pvBusy or S.dunRun or S.rkRun or S.endRun or S.bfLobby or S.pvpTarget or S.mobTarget or F.attr("InSpawn", false) == true or F.attr("InPvP", false) == true then return end
	S.tmpHrp, S.tmpHum, S.tmpNow = F.hrp(), F.hum(), os.clock()
	if not S.tmpHrp or not S.tmpHum or S.tmpHum.Health <= 0 or S.tmpNow - S.lastClr < S.clrDelay then return end
	if S.tmpHum.MoveDirection.Magnitude > 0.05 then S.manualMoveUntil = S.tmpNow + 0.4 end
	S.tmpAura, S.tmpEy = S.clrMode == "Reach Aura", S.tmpHrp.Position + K.eyeOff
	while #S.clrQueue > 0 do
		S.tmpEn = S.clrQueue[1]
		if not S.tmpEn.part.Parent or not F.isClrAllowed(S.tmpEn.item) or (S.tmpEn.pos - S.tmpEy).Magnitude > 15.5 then
			table.remove(S.clrQueue, 1)
		else break end
	end
	if #S.clrQueue == 0 or (S.tmpEy - S.clrQueuePos).Magnitude > 5 or S.tmpNow - S.clrQueueAt >= 0.45 then
		S.tmpPart, S.tmpIt, S.tmpPos, S.tmpIn = F.buildClrQueue(S.tmpEy, S.tmpHrp.Position, S.tmpAura)
		if not S.tmpPart then S.clrCell = nil; return end
		if not S.tmpIn then
			if not S.tmpAura and S.tmpNow >= S.manualMoveUntil then F.stepTo(S.tmpHrp, Vector3.new(S.tmpPos.X, S.tmpPos.Y + 6.5, S.tmpPos.Z), 115, false) end
			return
		end
	end
	S.tmpSent = 0
	S.tmpLim = S.tmpAura and math.max(1, S.clrBurst or 3) or 1
	while #S.clrQueue > 0 and S.tmpSent < S.tmpLim do
		S.tmpEn = S.clrQueue[1]
		if not S.tmpEn.part.Parent or not F.isClrAllowed(S.tmpEn.item) then table.remove(S.clrQueue, 1)
		else
			if S.tmpSent == 0 then
				if S.autoTool then F.equipBestTool(S.tmpEn.item) end
				if not F.hotbarFree() then return end
				S.tmpCs = R.CS.slots and R.CS.slots[R.CS.selected or 1]
				S.tmpBs = R.PB.breakSeconds(S.tmpEn.item, type(S.tmpCs) == "table" and S.tmpCs.id, type(S.tmpCs) == "table" and S.tmpCs.e)
			end
			R.Build:FireServer("Break", S.tmpEn.part, S.tmpEn.pos)
			S.tmpSent += 1
			if S.tmpBs <= 0.05 then table.remove(S.clrQueue, 1); S.clrBroke += 1
			elseif not S.clrCell or S.clrCell.part ~= S.tmpEn.part or (S.clrCell.pos - S.tmpEn.pos).Magnitude > 0.5 then
				S.clrCell = S.tmpEn; S.clrCellAt = S.tmpNow
			elseif S.tmpNow - S.clrCellAt >= S.tmpBs + 0.04 then
				table.remove(S.clrQueue, 1); S.clrBroke += 1; S.clrCellAt = S.tmpNow
			else break end
		end
	end
	S.lastClr = S.tmpNow
end
function F.sellChestDrops(forceAll)
	if S.chestBusy or S.dunRun or S.rkRun or S.endRun or S.bfLobby or S.pvpTarget or S.mobTarget then return end
	if F.attr("InPvP", false) == true or (not forceAll and F.attr("InSpawn", false) == true) then return end
	local hrp, hum, now = F.hrp(), F.hum(), os.clock()
	if not hrp or not hum or hum.Health <= 0 then return end
	local ctx = { wm = S.chestMode ~= "No Wand", ws = nil, ps = R.CS.selected or 1, hs = nil, mb = nil, ct = 0 }
	if ctx.wm then
		ctx.ws = F.findWand()
		if not ctx.ws then
			if S.chestMode == "Sell Wand" then
				S.lastChest = now
				if forceAll then W:Notify({ title = "Chest Auto-Sell", content = "No usable Sell Wand found." }) end
				return
			end
			ctx.wm = false
		end
	end
	if forceAll or ctx.wm then table.clear(S.chestSkip) end
	local list = {}
	for c in pairs(S.myChests) do
		if c.Parent then
			if forceAll or ctx.wm or now >= (S.chestSkip[c] or 0) then list[#list + 1] = c end
		else
			S.myChests[c] = nil; S.chestSkip[c] = nil
		end
	end
	if #list == 0 then S.lastChest = now; return end
	table.sort(list, function(a, b) return (a.Position - hrp.Position).Magnitude < (b.Position - hrp.Position).Magnitude end)
	if (hrp.Position - list[1].Position).Magnitude > 450 then
		if not forceAll then return end
		R.Act:FireServer("MineHome")
		task.wait(0.45)
		hrp = F.hrp()
		if not hrp or (hrp.Position - list[1].Position).Magnitude > 450 then return end
	end
	S.chestBusy = true
	S.invLockUntil = os.clock() + 12
	local prevBody, moved = (S.dunBody and S.dunBody.pos) or (hrp.Position - Vector3.new(0, 3.53, 0)), false
	pcall(function()
		if ctx.wm then
			ctx.hs = ctx.ws <= 9 and ctx.ws or F.freeHotbar()
			if ctx.ws > 9 then ctx.mb = ctx.ws; F.move(ctx.ws, ctx.hs); task.wait(0.06) end
			F.sel(ctx.hs)
			ctx.t0 = os.clock()
			while S.alive and F.attr("Held", "") ~= "sell_wand" and os.clock() - ctx.t0 < 0.35 do task.wait(0.03) end
			for i = 1, #list do
				if not S.alive or S.dunRun or S.rkRun or S.endRun or S.pvpTarget then break end
				if not (R.CS.slots and R.CS.slots[ctx.hs] and R.CS.slots[ctx.hs].id == "sell_wand" and (R.CS.slots[ctx.hs].d == nil or R.CS.slots[ctx.hs].d < (R.IC.WAND_USES or 2500))) then
					ctx.ws = F.findWand()
					if not ctx.ws then break end
					if ctx.ws > 9 then F.move(ctx.ws, ctx.hs); task.wait(0.06) else ctx.hs = ctx.ws end
					F.sel(ctx.hs); task.wait(0.06)
				end
				ctx.bi, ctx.bd = i, math.huge
				for j = i, #list do
					if list[j].Parent then
						ctx.d = (list[j].Position - hrp.Position).Magnitude
						if ctx.d < ctx.bd then ctx.bd, ctx.bi = ctx.d, j end
					end
				end
				if ctx.bi ~= i then list[i], list[ctx.bi] = list[ctx.bi], list[i] end
				if list[i].Parent then
					if (hrp.Position - list[i].Position).Magnitude > 11.5 or (hrp.Position + K.eyeOff - list[i].Position).Magnitude > 13.5 then
						F.walkTo(hrp, list[i].Position + K.up2)
						moved = true
						ctx.t0 = os.clock()
						while S.alive and os.clock() - ctx.t0 < 0.28 do F.dunHoldFloat(hrp, list[i].Position.Y + 5.53, false, list[i].Position + K.up2); task.wait(0.05) end
					end
					S.chestOpen = false
					R.Build:FireServer("Use", list[i], list[i].Position)
					ctx.ct += 1
					task.wait(0.08)
					if S.chestOpen then
						R.Build:FireServer("Close")
						if R.CS.closePrisonMenu then pcall(R.CS.closePrisonMenu) end
						S.chestOpen = false; S.chestSlots = nil; S.chestMs = nil
					end
				end
			end
			F.sel(ctx.ps)
			if ctx.mb and R.CS.slots and R.CS.slots[ctx.hs] and R.CS.slots[ctx.hs].id == "sell_wand" then
				F.move(ctx.hs, ctx.mb)
			end
			if forceAll then W:Notify({ title = "Chest Auto-Sell", content = "Sell Wand used on " .. ctx.ct .. "/" .. #list .. " chests." }) end
			return
		end
		for _, c in ipairs(list) do
			if not S.alive or S.dunRun or S.rkRun or S.endRun or S.pvpTarget or not c.Parent then break end
			if (hrp.Position - c.Position).Magnitude > 13 then
				F.walkTo(hrp, c.Position + K.up3)
				moved = true
				task.wait(0.28)
			end
			S.chestOpen = false; S.chestSlots = nil; S.chestMs = nil
			R.Build:FireServer("Use", c, c.Position)
			local t0 = os.clock()
			while S.alive and not S.chestOpen and os.clock() - t0 < 0.65 do task.wait(0.04) end
			if S.chestOpen and type(S.chestSlots) == "table" then
				local found = 0
				for pass = 1, 4 do
					local pulls, free = {}, math.max(0, 35 - F.invCount())
					if free <= 0 then
						F.sellShopDrops()
						if S.chestOres then R.Act:FireServer("SellAll") end
						task.wait(0.15)
						free = math.max(0, 35 - F.invCount())
					end
					for k, v in pairs(S.chestSlots) do
						if type(k) == "number" and v and (F.shopMatch(v.id) ~= nil or (S.chestOres and F.isOreItem(v.id))) then
							pulls[#pulls + 1] = k
						end
					end
					if #pulls == 0 or free <= 0 then break end
					found += #pulls
					table.sort(pulls)
					local took = math.min(#pulls, free)
					for idx = 1, took do
						R.Build:FireServer("Move", "c", pulls[idx], false)
						if idx % 6 == 0 then task.wait(0.04) end
					end
					task.wait(0.18)
					F.sellShopDrops()
					if S.chestOres then R.Act:FireServer("SellAll") end
					task.wait(0.12)
					if took == #pulls and pass == 1 then break end
				end
				S.chestSkip[c] = found > 0 and (os.clock() + S.chestDelay) or (os.clock() + 90)
				R.Build:FireServer("Close")
				if R.CS.closePrisonMenu then pcall(R.CS.closePrisonMenu) end
				S.chestOpen = false; S.chestSlots = nil; S.chestMs = nil
				task.wait(0.1)
			end
		end
	end)
	if moved and hrp.Parent then F.walkTo(hrp, prevBody) end
	S.lastChest = os.clock()
	S.invLockUntil = S.lastChest + 0.1
	S.chestBusy = false
end
function F.armorScore(s)
	if not s or type(s.id) ~= "string" then return -1 end
	local mat, kind = s.id:match("^([^_]+)_([^_]+)$")
	if not K.armorTier[mat] or not kind then return -1 end
	return K.armorTier[mat] * 100 + ((s.meta and s.meta.ench and s.meta.ench.protection) or 0) * 10
end
function F.isJunkGear(s)
	if not s or type(s.id) ~= "string" then return false end
	if s.id:find("pickaxe") or s.id == "sell_wand" or s.id == "ender_pearl" or s.id == "fishing_rod" or s.id == "arrow" or K.foodTier[s.id] or s.id:sub(1, 5) == "loot:" then return false end
	local mat, kind = s.id:match("^([^_]+)_([^_]+)$")
	if kind and K.armorTier[mat] and (kind == "helmet" or kind == "chestplate" or kind == "leggings" or kind == "boots") then return true end
	return K.weaponTier[s.id] ~= nil or s.id == "bow" or s.id == "enchanted_book"
end
function F.equipBestArmor()
	if not R.CS.slots then return end
	local worn = {}
	for i, kind in ipairs(R.IC.ARMOR_SLOTS) do worn[kind] = R.CS.slots[36 + i] and F.armorScore(R.CS.slots[36 + i]) or -1 end
	for i = 1, 36 do
		local s = R.CS.slots[i]
		if s and type(s.id) == "string" then
			local _, kind = s.id:match("^([^_]+)_([^_]+)$")
			local sc = F.armorScore(s)
			if kind and worn[kind] and sc > worn[kind] then
				F.withInvLock(function()
					local hs = i <= 9 and i or F.freeHotbar()
					if i > 9 then F.move(i, hs); task.wait(0.05) end
					F.sel(hs); F.move(hs, -1); worn[kind] = sc; task.wait(0.05)
				end)
			end
		end
	end
end
function F.cleanOrSellGear(dropMode)
	if not R.CS.slots then return end
	local bestWep, bestAxe, bestBow, look, acted = F.findSlot(F.wepScore), F.findSlot(function(s) return s.id == "diamond_axe" and (100 + ((s.meta and s.meta.ench and s.meta.ench.sharpness) or 0) * 10) or nil end), F.findSlot(function(s) return s.id == "bow" and (100 + ((s.meta and s.meta.ench and s.meta.ench.power) or 0) * 10) or nil end), (R.CS.eyeCFrame or G.Cam.CFrame).LookVector, 0
	for i = 1, 36 do
		local s = R.CS.slots[i]
		if s and i ~= bestWep and i ~= bestAxe and i ~= bestBow and F.isJunkGear(s) then
			if dropMode then
				R.Drop:FireServer(i, true, look); acted += 1
				if acted >= 8 then break end
			else
				F.withInvLock(function()
					local hs = i <= 9 and i or F.freeHotbar()
					if i > 9 then F.move(i, hs); task.wait(0.06) end
					if R.CS.slots[hs] and F.isJunkGear(R.CS.slots[hs]) then F.sel(hs); task.wait(0.05); R.Act:FireServer("AH", "sell", R.CS.slots[hs].count or 1, S.ahPrice); acted += 1 end
				end)
				if acted >= 2 then break end
			end
		end
	end
end
function F.sortInventory()
	if not R.CS.slots then return end
	local pick, wep, axe, food, util = F.findSlot(F.pickScore), F.findSlot(F.wepScore), F.findSlot(function(s) return (s.id == "diamond_axe" or s.id == "bow") and 1 or nil end), F.findSlot(function(s) return K.foodTier[s.id] end), F.findSlot(function(s) return (s.id == "ender_pearl" or s.id == "fishing_rod") and 1 or nil end)
	if not ((pick and pick ~= 1) or (wep and wep ~= 2) or (axe and axe ~= 3) or (food and food ~= 4) or (util and util ~= 5)) then return end
	F.withInvLock(function()
		if pick and pick ~= 1 then F.move(pick, 1); task.wait(0.04) end
		if wep and wep ~= 2 then F.move(wep, 2); task.wait(0.04) end
		if axe and axe ~= 3 then F.move(axe, 3); task.wait(0.04) end
		if food and food ~= 4 then F.move(food, 4); task.wait(0.04) end
		if util and util ~= 5 then F.move(util, 5); task.wait(0.04) end
	end)
end
function F.anchorFor(pos, wantK)
	if wantK == 3 or wantK == 4 then
		return Vector3.new(pos.X, math.clamp(pos.Y - 1.5, 4.0, 14.0), pos.Z)
	end
	if wantK == 5 then return Vector3.new(pos.X, pos.Y + 5.23, pos.Z) end
	return Vector3.new(pos.X, pos.Y + math.min(S.flyHeight, 3.0), pos.Z)
end
function F.refreshBatch(eyePos, wantK)
	table.clear(S.nearBatch)
	S.tmpSp = wantK == 3 or wantK == 4
	S.tmpNow, S.tmpPrio, S.tmpNorm, S.tmpR2 = os.clock(), {}, {}, (S.tmpSp and 316 or 230)
	S.tmpBest, S.tmpBSc, S.tmpPN, S.tmpPND, S.tmpPF, S.tmpPFD, S.tmpNN, S.tmpNNS, S.tmpFarN, S.tmpFarND = nil, math.huge, nil, math.huge, nil, math.huge, nil, math.huge, nil, math.huge
	S.reachCnt, S.prioInReach = 0, false
	if S.minePrio then
		for b, bk in pairs(S.prioBlocks) do
			if not b.Parent then F.remBlock(b)
			elseif bk == wantK and (not S.badBlk[b] or S.tmpNow >= S.badBlk[b]) then
				S.tmpP = S.blockPos[b] or b.Position
				S.tmpD2 = (S.tmpP.X - eyePos.X) ^ 2 + (S.tmpP.Y - eyePos.Y) ^ 2 + (S.tmpP.Z - eyePos.Z) ^ 2
				if S.tmpD2 <= S.tmpR2 then
					S.prioInReach = true
					if not S.minedAt[b] or S.tmpNow >= S.minedAt[b] then
						S.tmpPrio[#S.tmpPrio + 1] = b
						if S.tmpD2 < S.tmpPND then S.tmpPND, S.tmpPN = S.tmpD2, b end
					end
				elseif S.tmpD2 < S.tmpPFD then
					S.tmpPFD, S.tmpPF = S.tmpD2, b
				end
			end
		end
	end
	for b, bk in pairs(S.blocks) do
		if not b.Parent then F.remBlock(b)
		elseif bk == wantK and (not S.badBlk[b] or S.tmpNow >= S.badBlk[b]) then
			S.tmpP = S.blockPos[b] or b.Position
			S.tmpD2 = (S.tmpP.X - eyePos.X) ^ 2 + (S.tmpP.Y - eyePos.Y) ^ 2 + (S.tmpP.Z - eyePos.Z) ^ 2
			if S.tmpD2 <= S.tmpR2 then
				S.reachCnt += 1
				if not S.minedAt[b] or S.tmpNow >= S.minedAt[b] then
					if not (S.minePrio and S.prioBlocks[b]) then S.tmpNorm[#S.tmpNorm + 1] = b end
					S.tmpNsc = (S.tmpSp and 1 or (S.blockHits[b] or 4)) * 1000 + S.tmpD2 - (S.tmpSp and 0 or S.tmpP.Y * 10)
					if S.tmpNsc < S.tmpNNS then S.tmpNNS, S.tmpNN = S.tmpNsc, b end
				end
			elseif S.tmpD2 < S.tmpFarND then
				S.tmpFarND, S.tmpFarN = S.tmpD2, b
			end
			S.tmpFsc = S.tmpD2 - (S.tmpSp and 0 or S.tmpP.Y * 8)
			if S.tmpFsc < S.tmpBSc then S.tmpBSc, S.tmpBest = S.tmpFsc, b end
		end
	end
	for i = 1, #S.tmpPrio do S.nearBatch[#S.nearBatch + 1] = S.tmpPrio[i] end
	for i = 1, #S.tmpNorm do S.nearBatch[#S.nearBatch + 1] = S.tmpNorm[i] end
	S.tmpFarTgt = S.tmpPF or S.tmpFarN or S.tmpBest
	if S.tmpPN then S.target = S.tmpPN
	elseif S.minePrio and S.essHop and S.tmpSp and not S.prioInReach and S.tmpPF then S.target = S.tmpPF
	elseif S.tmpNN then S.target = S.tmpNN
	else S.target = S.tmpFarTgt end
	S.lastBatch, S.batchPos = S.tmpNow, eyePos
end
function F.mineStep()
	if not S.mine or S.chestBusy or S.dunRun or S.rkRun or S.endRun or S.bfLobby or S.pvpTarget or S.mobTarget then return end
	local hrp, hum, now = F.hrp(), F.hum(), os.clock()
	if not hrp then return end
	S.tmpNow = now
	S.tmpAdminGo = S.adminAuto and F.adminMineInfo() ~= nil
	if S.tmpAdminGo and not S.adminActive then S.adminActive = true; S.mineAnchor = nil; S.target = nil; table.clear(S.nearBatch) end
	if S.adminActive and not S.tmpAdminGo then S.adminActive = false; S.mineAnchor = nil; S.target = nil; table.clear(S.nearBatch) end
	S.tmpWK = (S.adminActive and S.tmpAdminGo) and 5 or (S.mineMode == "Essence" and 3 or (S.mineMode == "Void" and 4 or (S.mineMode == "Admin" and 5 or (S.mineMode == "Auto" and F.attr("InAdminMine", false) == true and 5 or (F.wantWild() and 2 or 1)))))
	S.tmpSp = S.tmpWK == 3 or S.tmpWK == 4
	S.tmpR2 = S.tmpSp and 316 or 230
	if F.attr("InSpawn", false) == true then
		if S.tmpNow - S.lastMineGo >= 1.2 then F.goToSelectedMine() end
		return
	end
	if (S.sell and S.tmpNow - S.lastFastSell >= math.max(0.015, S.sellDelay)) or (S.sellFull and F.invCount() >= math.min(34, S.sellFullSlots) and S.tmpNow - S.lastFastSell >= 0.015) then F.sellFast(S.tmpNow) end
	if hum and hum.MoveDirection.Magnitude > 0.05 then S.manualMoveUntil = S.tmpNow + 0.5; S.mineAnchor = nil end
	if S.tmpWK == 4 and S.voidCount == 0 and G.RS.PPPrison:GetAttribute("VoidOpen") == true then
		if not F.attr("InVoid", false) then
			if S.tmpNow - S.lastVoidPortal >= 1.5 then
				S.lastVoidPortal = S.tmpNow; S.mineAnchor = nil
				F.dunHoldFloat(hrp, K.voidPortal.Y, false, K.voidPortal)
				hrp.CFrame = CFrame.new(K.voidPortal)
			end
			return
		elseif (hrp.Position - K.voidCenter).Magnitude > 140 then
			S.mineAnchor = K.voidCenter
			F.dunHoldFloat(hrp, K.voidCenter.Y, false, K.voidCenter)
			hrp.CFrame = CFrame.new(K.voidCenter)
			S.lastHop = S.tmpNow; S.mineAnchorAt = S.tmpNow; return
		end
	end
	if S.tmpWK == 3 and S.essenceCount == 0 and (hrp.Position - K.essCenter).Magnitude > 120 then
		S.mineAnchor = K.essCenter
		F.dunHoldFloat(hrp, K.essCenter.Y, false, K.essCenter)
		hrp.CFrame = CFrame.new(K.essCenter)
		S.lastHop = S.tmpNow; S.mineAnchorAt = S.tmpNow; return
	end
	if S.tmpWK == 5 and F.adminMineInfo() and S.adminCount == 0 and (hrp.Position - K.adminCenter).Magnitude > 140 then
		S.mineAnchor = K.adminArrive
		F.dunHoldFloat(hrp, K.adminArrive.Y, false, K.adminArrive)
		hrp.CFrame = CFrame.new(K.adminArrive)
		S.lastHop = S.tmpNow; S.mineAnchorAt = S.tmpNow; return
	end
	if S.tmpWK == 5 and S.adminCount == 0 then return end
	if S.tmpWK == 1 and S.mineMode == "Private" and F.attr("InMine", false) == false and S.blockCount == 0 and not (F.attr("InPvP", false) or F.attr("NearWild", false) or F.attr("InAdminMine", false)) then
		S.mineAnchor = nil; R.Act:FireServer("MineHome"); return
	end
	if S.mineAnchor and S.tmpNow - S.mineAnchorAt >= 0.08 and (hrp.Position - S.mineAnchor).Magnitude > 2.5 then S.mineAnchor = nil; S.lastBatch = 0 end
	if S.mineAnchor and S.tmpNow >= S.manualMoveUntil then
		F.dunHoldFloat(hrp, S.mineAnchor.Y, false, S.mineAnchor)
		hrp.CFrame = CFrame.new(S.mineAnchor)
	end
	S.tmpPos = (S.mineAnchor or hrp.Position) + K.eyeOff
	S.tmpCurBlk = F.ls("Blocks")
	if S.tmpCurBlk ~= S.lastBlkSeen then
		S.lastBlkSeen, S.lastBlkAt, S.stallCnt = S.tmpCurBlk, S.tmpNow, 0
	elseif S.lastBlkAt > 0 and S.tmpNow - S.lastBlkAt >= 0.7 then
		S.stallCnt = (S.stallCnt or 0) + 1
		table.clear(S.minedAt); S.lastPrio = nil; S.lastBatch = 0
		if S.stallCnt >= 2 and S.target then S.badBlk[S.target] = S.tmpNow + 3; S.target = nil; S.mineAnchor = nil; S.stallCnt = 0 end
		S.lastBlkAt = S.tmpNow
	end
	S.tmpNeed = #S.nearBatch == 0 or (S.tmpNow - S.lastBatch >= 0.35) or (S.tmpPos - S.batchPos).Magnitude > 3.0
	if not S.tmpNeed then
		for i = #S.nearBatch, 1, -1 do
			if not S.nearBatch[i].Parent or S.blocks[S.nearBatch[i]] ~= S.tmpWK or (S.minedAt[S.nearBatch[i]] and S.tmpNow < S.minedAt[S.nearBatch[i]]) then table.remove(S.nearBatch, i) end
		end
		if #S.nearBatch == 0 then S.tmpNeed = true end
	end
	if S.tmpNeed then F.refreshBatch(S.tmpPos, S.tmpWK) end
	S.tmpB = S.target
	if S.tmpB and (not S.tmpB.Parent or S.blocks[S.tmpB] ~= S.tmpWK) then
		F.refreshBatch(S.tmpPos, S.tmpWK)
		S.tmpB = S.target
	end
	S.tmpMove = false
	if S.tmpSp and S.reachCnt <= 3 and not S.prioInReach and S.tmpFarTgt and S.tmpFarTgt.Parent then
		S.tmpB = S.tmpFarTgt
	end
	if S.tmpB then
		S.tmpD = S.tmpB.Position - S.tmpPos
		S.tmpMove = (S.tmpD.X * S.tmpD.X + S.tmpD.Y * S.tmpD.Y + S.tmpD.Z * S.tmpD.Z) > S.tmpR2
	end
	S.tmpWantHop = S.tmpMove and (S.reachCnt <= (S.tmpSp and 3 or 0) or (S.tmpSp and S.minePrio and S.essHop and not S.prioInReach and S.prioBlocks[S.tmpB]))
	if S.tmpWantHop and S.tmpNow >= S.manualMoveUntil then
		S.tmpWaitPrio = S.lastPrio ~= nil and S.lastPrio.Parent ~= nil and S.blocks[S.lastPrio] == S.tmpWK and (S.tmpNow - S.lastPrioAt < S.moveDelay)
		if not S.tmpWaitPrio then
			S.tmpGoal = F.anchorFor(S.tmpB.Position, S.tmpWK)
			if S.essInstant or not S.flyRoam then
				S.mineAnchor = S.tmpGoal
				F.dunHoldFloat(hrp, S.tmpGoal.Y, false, S.tmpGoal)
				hrp.CFrame = CFrame.new(S.tmpGoal)
				S.lastHop = S.tmpNow; S.mineAnchorAt = S.tmpNow; S.lastMove = S.tmpNow
				F.refreshBatch(S.tmpGoal + K.eyeOff, S.tmpWK)
			else
				S.tmpCur = S.mineAnchor or hrp.Position
				S.tmpDel = S.tmpGoal - S.tmpCur
				S.tmpNxt = S.tmpDel.Magnitude > 1 and (S.tmpCur + S.tmpDel.Unit * math.min(S.tmpDel.Magnitude, math.max(8, S.flySpeed * 0.04))) or S.tmpGoal
				S.mineAnchor = S.tmpNxt
				F.dunHoldFloat(hrp, S.tmpNxt.Y, false, S.tmpNxt)
				hrp.CFrame = CFrame.new(S.tmpNxt)
				S.lastMove = S.tmpNow
				if (S.tmpGoal - S.tmpNxt).Magnitude < 1.5 then F.refreshBatch(S.tmpNxt + K.eyeOff, S.tmpWK) end
			end
		end
	end
	if not F.equipPick() or S.tmpNow < S.invLockUntil or #S.nearBatch == 0 then return end
	if S.tmpNow - S.lastMine < (S.autoPace and (R.CS.mineIv and R.CS.mineIv() or 0.12) or S.mineDelay) then return end
	if S.tmpNow - S.lastSwing >= 0.25 then R.Mine:FireServer("swing"); S.lastSwing = S.tmpNow end
	S.tmpCd = (S.tmpNow - S.mineAnchorAt < 0.09) and 0.10 or 0.18
	if S.multiMine <= 1 or #S.nearBatch <= 1 then
		S.tmpTgt = S.nearBatch[1]
		if S.tmpTgt and S.tmpTgt.Parent then
			R.Mine:FireServer("mine", S.tmpTgt)
			if S.prioBlocks[S.tmpTgt] then S.lastPrio, S.lastPrioAt = S.tmpTgt, S.tmpNow end
			if S.tmpSp or (S.blockHits[S.tmpTgt] or 4) <= 1 then S.minedAt[S.tmpTgt] = S.tmpNow + S.tmpCd end
		end
	elseif S.mineDelay == 0 and not S.autoPace then
		S.tmpSent = 0
		for i = 1, #S.nearBatch do
			if S.tmpSent >= S.multiMine then break end
			S.tmpTgt = S.nearBatch[i]
			if S.tmpTgt and S.tmpTgt.Parent and (not S.minedAt[S.tmpTgt] or S.tmpNow >= S.minedAt[S.tmpTgt]) then
				R.Mine:FireServer("mine", S.tmpTgt)
				if S.prioBlocks[S.tmpTgt] then S.lastPrio, S.lastPrioAt = S.tmpTgt, S.tmpNow end
				if S.tmpSp or (S.blockHits[S.tmpTgt] or 4) <= 1 then S.minedAt[S.tmpTgt] = S.tmpNow + S.tmpCd end
				S.tmpSent += 1
			end
		end
	else
		S.tmpTgt = (S.minePrio and S.prioBlocks[S.nearBatch[1]]) and S.nearBatch[1] or nil
		if not S.tmpTgt then
			S.burstIdx = (S.burstIdx % #S.nearBatch) + 1
			S.tmpTgt = (S.nearBatch[S.burstIdx] and S.nearBatch[S.burstIdx].Parent) and S.nearBatch[S.burstIdx] or S.nearBatch[1]
		end
		if S.tmpTgt and S.tmpTgt.Parent then
			R.Mine:FireServer("mine", S.tmpTgt)
			if S.prioBlocks[S.tmpTgt] then S.lastPrio, S.lastPrioAt = S.tmpTgt, S.tmpNow end
			if S.tmpSp or (S.blockHits[S.tmpTgt] or 4) <= 1 then S.minedAt[S.tmpTgt] = S.tmpNow + S.tmpCd end
		end
	end
	S.lastMine = S.tmpNow
	if S.sell or (S.sellFull and F.invCount() >= math.min(34, S.sellFullSlots)) then F.sellFast(S.tmpNow) end
end
function F.eatBestFood(now)
	if now - S.lastHeal < 2 or not F.hotbarFree() then return false end
	local godReady, inDun = (F.attr("GodAppleUntil", 0) or 0) <= workspace:GetServerTimeNow(), S.dunRun ~= nil
	local fSlot = F.findSlot(function(s)
		if not K.foodTier[s.id] then return nil end
		if s.id == "enchanted_golden_apple" and not godReady then return nil end
		if (s.id == "dsup_apple" or s.id == "dsup_eapple") and not inDun then return nil end
		return K.foodTier[s.id]
	end)
	if not fSlot then return false end
	F.withInvLock(function()
		local hs = fSlot <= 9 and fSlot or F.freeHotbar()
		if fSlot > 9 then F.move(fSlot, hs); task.wait(0.04) end
		F.sel(hs); R.Combat:FireServer("eat", true); S.lastHeal = now; S.eatUntil = now + 1.65; S.invLockUntil = now + 1.7
		task.delay(1.62, function() if S.alive then R.Combat:FireServer("eatDone") end end)
	end)
	return true
end
function F.pvpStep()
	if S.dunRun then S.pvpTarget = nil; return end
	local hrp, hum, now = F.hrp(), F.hum(), os.clock()
	if not hrp or not hum or hum.Health <= 0 then S.pvpTarget = nil; return end
	if S.autoHeal and (hum.Health / math.max(1, hum.MaxHealth)) * 100 <= S.healHp and F.eatBestFood(now) then return end
	local bestChar, bestD2, myPos = nil, S.pvpRange * S.pvpRange, hrp.Position
	for _, pl in ipairs(G.Players:GetPlayers()) do
		if pl ~= G.LP and pl.Character then
			local tHrp, tHum = F.hrp(pl.Character), F.hum(pl.Character)
			if tHrp and tHum and tHum.Health > 0 then
				local d2 = (tHrp.Position.X - myPos.X) ^ 2 + (tHrp.Position.Y - myPos.Y) ^ 2 + (tHrp.Position.Z - myPos.Z) ^ 2
				if d2 <= bestD2 then bestD2, bestChar = d2, pl.Character end
			end
		end
	end
	S.pvpTarget = bestChar
	if bestChar and now - S.lastPvp >= S.pvpDelay and now >= S.eatUntil and F.hotbarFree() then
		local wSlot = F.findSlot(F.wepScore)
		if wSlot then
			if wSlot > 9 then F.withInvLock(function() F.move(wSlot, 2); task.wait(0.04); F.sel(2) end) else F.sel(wSlot) end
		end
		if F.attr("Blocking", false) == true then R.Combat:FireServer("block", false) end
		if R.CS.sprintHit then pcall(R.CS.sprintHit) end
		R.Combat:FireServer("sprint", true)
		R.Mine:FireServer("attack", bestChar)
		if S.pvpBlock then R.Combat:FireServer("block", true) end
		S.lastPvp = now
	end
	if S.lootStep and not bestChar and now - S.lastPvp >= 0.4 then
		for drop in pairs(S.deathDrops) do
			if drop.Parent then
				if typeof(drop:GetAttribute("To")) == "Vector3" and (drop:GetAttribute("To") - myPos).Magnitude <= 30 then
					hrp.CFrame = CFrame.new(drop:GetAttribute("To") + K.up2); break
				end
			else S.deathDrops[drop] = nil end
		end
	end
end
function F.mobPos(m)
	local p = m.PrimaryPart or m:FindFirstChild("HumanoidRootPart") or m:FindFirstChildWhichIsA("BasePart")
	return p and p.Position or nil
end
function F.dunInitMC()
	if S.dunBody and S.dunMov then return true end
	if type(getconnections) ~= "function" or type(debug) ~= "table" or type(debug.getupvalues) ~= "function" then return false end
	for _, c in ipairs(getconnections(R.Combat.OnClientEvent)) do
		local ok, uvs = pcall(debug.getupvalues, c.Function)
		if ok and type(uvs) == "table" then
			for _, uv in pairs(uvs) do
				if type(uv) == "table" then
					if rawget(uv, "shown") ~= nil and rawget(uv, "fall") ~= nil then S.dunBody = uv end
					if rawget(uv, "vx") ~= nil and rawget(uv, "vy") ~= nil then S.dunMov = uv end
				end
			end
		end
		if S.dunBody and S.dunMov then return true end
	end
	return S.dunBody ~= nil and S.dunMov ~= nil
end
function F.dunHoldFloat(hrp, targetY, crit, posXZ)
	if F.dunInitMC() and S.dunBody.pos then
		local p = posXZ or S.dunBody.pos
		local fp = Vector3.new(p.X, targetY - 3.53, p.Z)
		S.dunBody.pos, S.dunBody.prev, S.dunBody.shown, S.dunBody.onGround, S.dunBody.fall = fp, crit and (fp + K.critPrev) or fp, fp, false, crit and 1.6 or 0
		S.dunMov.airborne, S.dunMov.vy, S.dunMov.fall = crit == true, crit and -0.45 or 0, crit and 1.6 or 0
		hrp.AssemblyLinearVelocity = crit and K.critVel or Vector3.zero
	else
		hrp.AssemblyLinearVelocity = crit and K.critVel or Vector3.zero
		if posXZ or math.abs(hrp.Position.Y - targetY) > 0.35 then
			hrp.CFrame = CFrame.new(posXZ and posXZ.X or hrp.Position.X, targetY, posXZ and posXZ.Z or hrp.Position.Z)
		end
	end
end
function F.tpTo(pos, msgTitle, msgText)
	local hrp = F.hrp()
	if not hrp then return end
	S.mineAnchor = nil; S.manualMoveUntil = os.clock() + 0.6
	pcall(function() G.LP:RequestStreamAroundAsync(pos, 3) end)
	if hrp.Parent then F.dunHoldFloat(hrp, pos.Y, false, pos); hrp.CFrame = CFrame.new(pos) end
	if msgTitle and msgText then W:Notify({ title = msgTitle, content = msgText }) end
end
function F.stepTo(hrp, goal, maxStep, crit)
	local d = goal - hrp.Position
	local nxt = d.Magnitude > 0.8 and (hrp.Position + d.Unit * math.min(d.Magnitude, maxStep)) or goal
	F.dunHoldFloat(hrp, nxt.Y, crit, nxt)
	hrp.CFrame = CFrame.new(nxt)
	S.lastMove = os.clock()
end
function F.equipSlot(fn, bagSlot)
	local s = F.findSlot(fn)
	if not s then return nil end
	if s > 9 then
		if F.hotbarFree() then
			F.withInvLock(function() F.move(s, bagSlot or 2); task.wait(0.04); F.sel(bagSlot or 2) end)
		end
	else
		F.sel(s)
	end
	return s
end
function F.dunEquipWeapon()
	return F.equipSlot(function(s)
		return (s.d == nil or s.d > 0) and (K.dunWepTier[s.id] or (K.weaponTier[s.id] and K.weaponTier[s.id] * 2 or nil)) or nil
	end, 2)
end
function F.dunUseSup(id)
	local sSlot = F.findSlot(function(s) return s.id == id and 1 or nil end)
	if not sSlot then return false end
	if sSlot > 9 then
		if not F.hotbarFree() then return false end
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
function F.mobCombatStep(mobSet, allowMove, allowHover, hoverY, delay, maxRange2, minY, floorY, ceilY, run)
	local hrp, hum, now = F.hrp(), F.hum(), os.clock()
	if not hrp or not hum or hum.Health <= 0 then return nil end
	local myPos, moveMob, movePos, moveScore, atkMob, atkScore, nearCnt, rangedNear, maxTopY, anyReadyNearXZ = hrp.Position, nil, nil, math.huge, nil, math.huge, 0, false, -9999, false
	local splitDir = (S.syncOn and S.syncSplit and run and (run.total or 1) > 1 and run.leader ~= G.LP.Name) and -1 or 0
	if not run and hum.MoveDirection.Magnitude > 0.15 then S.manualMoveUntil = now + 0.5 end
	for m in pairs(mobSet) do
		if m.Parent then
			if m:GetAttribute("Dead") ~= true then
				local mp = F.mobPos(m)
				if mp and mp.Y >= minY then
					local hp, mh, mKind = tonumber(m:GetAttribute("Health")) or 40, tonumber(m:GetAttribute("Height")) or 5.7, m:GetAttribute("PPMob") or ""
					local isRng = R.MobDefs[mKind] and (R.MobDefs[mKind].ranged or R.MobDefs[mKind].shot or R.MobDefs[mKind].explode) or false
					if S.dunHpCache[m] and hp < S.dunHpCache[m] then S.dunIFrame[m] = now + 0.51 end
					S.dunHpCache[m] = hp
					local dx, dz, dy = mp.X - myPos.X, mp.Z - myPos.Z, mp.Y - myPos.Y
					local d2, hz2 = math.min(dx * dx + (dy + mh * 0.5) ^ 2 + dz * dz, dx * dx + dy * dy + dz * dz), dx * dx + dz * dz
					if hz2 <= 484 and (mp.Y + mh) > maxTopY then maxTopY = mp.Y + mh end
					if d2 <= 3600 and isRng then rangedNear = true end
					if hz2 <= 225 and (S.dunIFrame[m] or 0) <= now + 0.09 and now - (S.dunHitAt[m] or 0) >= 0.14 then anyReadyNearXZ = true end
					if d2 <= maxRange2 then
						if hz2 <= 324 then nearCnt += 1 end
						local msc = math.sqrt(d2) + math.ceil(hp / 35) * 18 + ((S.dunIFrame[m] or 0) > now and 14 or 0) - (isRng and 240 or 0) + (splitDir ~= 0 and (mp.X * 0.35 * splitDir) or 0)
						if msc < moveScore then moveScore, moveMob, movePos = msc, m, mp end
						if d2 <= 212 and now >= (S.dunIFrame[m] or 0) and now - (S.dunHitAt[m] or 0) >= 0.07 and ((hp * 10 + d2 * 0.05) * (isRng and 0.18 or 1)) < atkScore then
							atkScore, atkMob = (hp * 10 + d2 * 0.05) * (isRng and 0.18 or 1), m
						end
					end
				end
			end
		else mobSet[m] = nil; S.dunHitAt[m] = nil; S.dunIFrame[m] = nil; S.dunHpCache[m] = nil end
	end
	if run and now - S.lastDunSup >= 2.2 then
		if (run.alive or 1) < (run.total or 1) and F.dunUseSup("dsup_revive") then return moveMob end
		if now >= S.eappleUntil and (hum.Health / math.max(1, hum.MaxHealth) <= 0.85 or (run.wave or 1) >= 15 or nearCnt >= 5) and F.dunUseSup("dsup_eapple") then
			S.eappleUntil = now + 9.5; return moveMob
		end
		if nearCnt >= 3 and (F.dunUseSup("dsup_freeze") or F.dunUseSup("dsup_lightning") or F.dunUseSup("dsup_tnt")) then return moveMob end
		if moveMob and (hum.Health / math.max(1, hum.MaxHealth)) >= 0.8 and now - S.lastDunSup >= 8 then F.dunUseSup("dsup_bossscroll") end
	end
	if allowMove and movePos then
		local evading, mh, waitPerch, floatY = rangedNear or nearCnt >= 2 or now < S.shotDodgeUntil, tonumber(moveMob:GetAttribute("Height")) or 5.7, false, 0
		waitPerch = allowHover and evading and not atkMob and not anyReadyNearXZ
		floatY = waitPerch and math.clamp(math.max(movePos.Y + mh + 18, maxTopY > -9000 and maxTopY + 16 or 0), floorY, ceilY - 1)
			or math.clamp(math.min(math.max(movePos.Y + mh + 6.4, maxTopY > -9000 and maxTopY + 6.8 or 0), movePos.Y + mh + 8.4), floorY, ceilY)
		if allowHover then F.dunHoldFloat(hrp, floatY, S.rkAlwaysCrit and not waitPerch) end
		if waitPerch and rangedNear and S.pvpBlock and F.attr("Blocking", false) ~= true and now - S.lastDunAct >= 0.14 then
			R.Combat:FireServer("block", true)
		end
		if now >= S.manualMoveUntil then
			local ang, rad, gx, gz = now * (waitPerch and 14.5 or 12.2) + S.dodgePhase + S.syncOff, waitPerch and 10.5 or (evading and (5.4 + math.sin(now * 8.7) * 1.8) or (allowHover and 2.5 or 0)), 0, 0
			gx, gz = movePos.X + math.cos(ang) * rad, movePos.Z + math.sin(ang) * rad
			if not waitPerch then
				local rd = math.sqrt((gx - movePos.X) ^ 2 + (gz - movePos.Z) ^ 2)
				if rd > 7.2 then gx, gz = movePos.X + (gx - movePos.X) / rd * 7.2, movePos.Z + (gz - movePos.Z) / rd * 7.2 end
			end
			for i = #S.dunShots, 1, -1 do
				if now >= S.dunShots[i].till then table.remove(S.dunShots, i)
				else
					local sp = S.dunShots[i].p0 + S.dunShots[i].v * (now - S.dunShots[i].t0)
					if math.abs(sp.Y - floatY) < 9.5 then
						local qx, qz = gx - sp.X, gz - sp.Z
						local qd = math.sqrt(qx * qx + qz * qz)
						if qd < 9.5 then
							gx, gz = sp.X + (qd > 0.2 and (qx / qd) or 1) * 10.5, sp.Z + (qd > 0.2 and (qz / qd) or 0) * 10.5
							floatY = math.min(ceilY - 1, math.max(floatY + 4.5, sp.Y + 6.5))
						end
					end
				end
			end
			local goal = Vector3.new(gx, floatY, gz)
			if (goal - myPos).Magnitude >= (evading and 0.2 or 2.4) then
				local nxt = myPos + (goal - myPos).Unit * math.min((goal - myPos).Magnitude, 120)
				if allowHover or evading then F.dunHoldFloat(hrp, nxt.Y, S.rkAlwaysCrit and not waitPerch, nxt) end
				hrp.CFrame = CFrame.new(nxt); S.lastMove = now
			end
		end
	elseif run and allowHover then
		if myPos.Y < math.min(ceilY - 1, floorY + 24) - 1 then
			F.stepTo(hrp, Vector3.new(myPos.X, math.min(ceilY - 1, floorY + 24), myPos.Z), 120, false)
		else F.dunHoldFloat(hrp, math.min(ceilY - 1, floorY + 24), false) end
	end
	if atkMob and now >= S.eatUntil and now - S.lastDunAct >= delay and F.hotbarFree() then
		if F.attr("Blocking", false) == true then R.Combat:FireServer("block", false) end
		F.dunEquipWeapon()
		if S.rkAlwaysCrit and (allowMove or allowHover) then F.dunHoldFloat(hrp, hrp.Position.Y, true, hrp.Position) end
		R.Mine:FireServer("attack", atkMob); S.dunHitAt[atkMob] = now; S.lastDunAct = now
		S.dodgePhase = (S.dodgePhase + 2.39996) % 6.28318
	end
	return moveMob
end
function F.dunStep()
	local run = S.dunRun
	if not run or run.phase ~= "running" or F.attr("PPDungeonOut", false) == true then return end
	local hrp, hum, now = F.hrp(), F.hum(), os.clock()
	if not hrp or not hum or hum.Health <= 0 then return end
	local baseY = run.chest and run.chest.Y or 306.8
	if hrp.Position.Y < math.max(298, baseY - 6) - 3 then
		F.dunHoldFloat(hrp, baseY + 7)
		if S.dunBody and S.dunBody.pos then hrp.CFrame = CFrame.new(hrp.Position.X, baseY + 7, hrp.Position.Z) end
	end
	if not S.dunFarm and not (S.syncOn and (run.total or 1) > 1) then return end
	if (hum.Health / math.max(1, hum.MaxHealth)) * 100 <= S.dunHealHp and F.eatBestFood(now) then return end
	F.mobCombatStep(S.dunMobs, true, S.dunHover, S.dunHoverY - 2.8, S.dunDelay, math.huge, baseY - 30, math.max(298, baseY - 6), baseY + 34, run)
end
function F.worldMobStep()
	if S.dunRun or S.pvpTarget or S.chestBusy or not (S.mobAura or S.mobChase) then S.mobTarget = nil; return end
	if S.autoHeal and F.hum() and F.hum().Health > 0 and (F.hum().Health / math.max(1, F.hum().MaxHealth)) * 100 <= S.healHp and F.eatBestFood(os.clock()) then return end
	local myY = F.hrp() and F.hrp().Position.Y or 30
	S.mobTarget = F.mobCombatStep(S.worldMobs, S.mobChase, S.mobChase and S.dunHover, S.dunHoverY - 2.8, S.dunDelay, S.mobChase and (S.mobRange * S.mobRange) or 212, -500, myY - 20, myY + 120, nil)
end
function F.dunShopStep()
	if S.dunRun or not (S.dunUp or S.dunGear or S.dunSup or (S.dunRew and S.dunRewKey ~= "None")) then S.dunShopPending = false; return end
	local now = os.clock()
	if not S.dunShop or (S.dunShopPending and now - S.dunShopSyncAt > 1.2) then
		if now - S.lastDunShop >= 0.8 then
			R.Dungeon:FireServer("Shop")
			S.lastDunShop = now
		end
		return
	end
	if now - S.lastDunShop < 0.4 then return end
	S.lastDunShop = now
	local sh, gearOwned = S.dunShop, {}
	local cr = tonumber(sh.credits) or F.attr("DungeonCredits", 0)
	for _, k in ipairs(sh.gear or {}) do gearOwned[k] = true end
	if S.dunGear then
		for _, pair in ipairs({ {R.DunShop.WEAPONS, "weapons"}, {R.DunShop.ARMOR, "armor"} }) do
			local topOwned, bestBuy = nil, nil
			for i = #pair[1], 1, -1 do
				if gearOwned[pair[1][i].key] then if not topOwned then topOwned = pair[1][i] end
				elseif not bestBuy and cr >= pair[1][i].price then bestBuy = pair[1][i] end
			end
			if bestBuy and (not topOwned or bestBuy.price > topOwned.price) then
				R.Dungeon:FireServer("ShopBuy", bestBuy.key); S.dunShopPending = true
				task.delay(0.35, function() if S.alive then R.Dungeon:FireServer("GearUse", bestBuy.key); R.Dungeon:FireServer("Shop") end end)
				return
			elseif topOwned and type(sh.gearUse) == "table" and sh.gearUse[pair[2]] ~= nil and sh.gearUse[pair[2]] ~= topOwned.key then
				R.Dungeon:FireServer("GearUse", topOwned.key); S.dunShopPending = true
				task.delay(0.3, function() if S.alive then R.Dungeon:FireServer("Shop") end end)
				return
			end
		end
	end
	if S.dunSup then
		local supByKey, owned = {}, sh.supplies or {}
		for _, it in ipairs(R.DunShop.SUPPLIES) do supByKey[it.key] = it end
		for _, g in ipairs(K.dunSupGoal) do
			if supByKey[g[1]] and (tonumber(owned[g[1]]) or 0) < g[2] and cr >= supByKey[g[1]].price then
				R.Dungeon:FireServer("ShopBuy", g[1]); S.dunShopPending = true
				task.delay(0.35, function() if S.alive then R.Dungeon:FireServer("Shop") end end)
				return
			end
		end
	end
	if S.dunUp then
		local ups, bestIt, bestScore = sh.ups or {}, nil, -1
		for _, it in ipairs(R.DunShop.UPGRADES) do
			if math.floor(tonumber(ups[it.key]) or 0) < it.max then
				local cost = R.DunShop.upgradeCost(it, math.floor(tonumber(ups[it.key]) or 0))
				local sc = ((K.dunUpWeight[it.key] or 1) * 1000) / math.max(1, cost)
				if cr - cost >= (S.dunSup and 450 or 0) and sc > bestScore then bestScore, bestIt = sc, it end
			end
		end
		if bestIt then
			R.Dungeon:FireServer("ShopBuy", bestIt.key); S.dunShopPending = true
			task.delay(0.35, function() if S.alive then R.Dungeon:FireServer("Shop") end end)
			return
		end
	end
	if S.dunRew and S.dunRewKey ~= "None" then
		for _, it in ipairs(R.DunShop.REWARDS) do
			if it.key == S.dunRewKey then
				if (not it.daily or (tonumber((sh.daily or {})[it.key]) or 0) < it.daily) and cr >= it.price then
					R.Dungeon:FireServer("ShopBuy", it.key); S.dunShopPending = true
					task.delay(0.35, function() if S.alive then R.Dungeon:FireServer("Shop") end end)
					return
				end
				break
			end
		end
	end
	S.dunShopPending = false
end
function F.syncPayload()
	return {
		u = G.LP.UserId, n = G.LP.Name, j = game.JobId, t = os.time(), rk = F.attr("RankIndex", 1),
		role = S.syncRole, dun = S.dunAuto, df = S.dunFarm, rkAuto = S.rkAuto, ed = S.endAuto,
		idle = not S.mine and not S.pvp and not S.mobChase and not S.dunRun and not S.rkRun and not S.endRun and not S.bfLobby and F.attr("InPvP", false) == false,
		lob = (S.dunRun and S.dunRun.phase == "lobby") or (S.bfLobby ~= nil),
		run = (S.dunRun and S.dunRun.id) or (S.bfLobby and S.bfLobby.id) or (S.rkRun and "rk") or (S.endRun and "end") or "",
	}
end
function F.syncStep(force)
	if not force and os.clock() - S.syncLastWrite < 0.65 then return end
	S.syncLastWrite = os.clock()
	if type(writefile) == "function" then
		pcall(writefile, "_pp_sync_" .. G.LP.UserId .. ".json", S.syncOn and G.HTTP:JSONEncode(F.syncPayload()) or "{}")
	end
	local oldN, newN = 0, 0
	for _ in pairs(S.syncPeers) do oldN += 1 end
	table.clear(S.syncPeers); table.clear(S.syncPeersByName)
	if not S.syncOn or type(isfile) ~= "function" or type(readfile) ~= "function" then return end
	for _, p in ipairs(G.Players:GetPlayers()) do
		if p.UserId ~= G.LP.UserId and isfile("_pp_sync_" .. p.UserId .. ".json") then
			local ok, raw = pcall(readfile, "_pp_sync_" .. p.UserId .. ".json")
			if ok and type(raw) == "string" and #raw > 2 then
				ok, raw = pcall(function() return G.HTTP:JSONDecode(raw) end)
				if ok and type(raw) == "table" and raw.u == p.UserId and raw.j == game.JobId and os.time() - (tonumber(raw.t) or 0) <= 15 then
					S.syncPeers[p.UserId] = raw; S.syncPeersByName[p.Name] = raw; newN += 1
				end
			end
		end
	end
	if newN ~= oldN then F.refreshCoopList() end
	if F.attr("NoInvites", false) == true and os.clock() - S.lastInvChk >= 3 then S.lastInvChk = os.clock(); R.BossFight:FireServer("ToggleInvites") end
end
function F.syncPeerReady(d, mode)
	if d.role == "Follower" or (d.role == "Auto" and d.idle) then return true end
	if mode == "dun" then return d.dun or d.df end
	if mode == "rk" then return d.rkAuto end
	return d.ed
end
function F.syncLeaderBeat(a, b)
	if (a.role == "Leader") ~= (b.role == "Leader") then return a.role == "Leader" end
	if (a.rk or 0) ~= (b.rk or 0) then return (a.rk or 0) > (b.rk or 0) end
	return (a.u or 0) < (b.u or 0)
end
function F.syncGroup(mode)
	if not S.syncOn then return true, 1, {} end
	local host, list = nil, {}
	if S.syncRole ~= "Follower" and ((mode == "dun" and S.dunAuto) or (mode == "rk" and S.rkAuto) or (mode == "end" and S.endAuto)) then host = F.syncPayload() end
	if #S.syncPickList > 0 then
		for _, nm in ipairs(S.syncPickList) do
			local p = nm ~= G.LP.Name and G.Players:FindFirstChild(nm)
			if p then
				local d = S.syncPeersByName[nm]
				if not d or d.run == "" then list[#list + 1] = d or {n = nm, u = p.UserId, role = "Follower", rk = 1} end
				if d and d.role ~= "Follower" and (d.run == "" or d.lob) and ((mode == "dun" and d.dun) or (mode == "rk" and d.rkAuto) or (mode == "end" and d.ed)) then
					if not host or F.syncLeaderBeat(d, host) then host = d end
				end
			end
		end
	else
		for _, d in pairs(S.syncPeers) do
			if d.run == "" and F.syncPeerReady(d, mode) then list[#list + 1] = d end
			if d.role ~= "Follower" and (d.run == "" or d.lob) and ((mode == "dun" and d.dun) or (mode == "rk" and d.rkAuto) or (mode == "end" and d.ed)) then
				if not host or F.syncLeaderBeat(d, host) then host = d end
			end
		end
	end
	return S.syncRole ~= "Follower" and (not host or host.u == G.LP.UserId), 1 + math.min(3, #list), list
end
function F.syncExpected(mode) local _, exp = F.syncGroup(mode); return exp end
function F.syncCanAccept(name)
	if #S.syncPickList > 0 then return S.syncPick[name] == true or S.syncPeersByName[name] ~= nil end
	return S.syncPeersByName[name] ~= nil
end
function F.syncInvite(mode, rem)
	local _, _, list = F.syncGroup(mode)
	for _, d in ipairs(list) do rem:FireServer("Invite", d.n) end
end
function F.dunAutoLoop()
	local run, now = S.dunRun, os.clock()
	if run then
		if (S.dunAuto or S.bfMode == "dun") and run.phase == "lobby" and run.leader == G.LP.Name then
			if (run.total or 1) >= (S.dunCoop and F.syncExpected("dun") or 1) or (now - S.syncLobbyAt >= (S.syncWaitMax or 20) and now - S.lastDunStart >= 1.2) then
				S.lastDunStart = now; if S.bfMode == "dun" then S.bfMode = nil end; R.Dungeon:FireServer("Item", "Start")
			elseif S.syncOn and S.dunCoop and now - S.lastDunStart >= 1.5 then
				S.lastDunStart = now; F.syncInvite("dun", R.Dungeon)
			end
		elseif S.dunPortal and run.phase == "running" and (run.souls or 0) >= (run.portalCost or 50) then R.Dungeon:FireServer("Buy", "portal")
		elseif (S.dunAuto or (S.syncOn and (run.total or 1) > 1)) and (run.phase == "over" or F.attr("PPDungeonOut", false) == true) and now - S.lastDunStart >= 2 then S.lastDunStart = now; R.Dungeon:FireServer("Leave") end
	elseif S.dunAuto and not S.rkRun and not S.endRun and not S.bfLobby and now - S.lastDunCreate >= 3.5 and F.attr("InPvP", false) == false then
		if S.mine and S.schedMode == "Mine First" then return end
		if S.schedMode == "Boss First" and (S.rkAuto and G.RS.PPPrison:GetAttribute("ReaperKingOpen") == true) then return end
		if S.dunShopPending and now - S.lastDunShop < 5 then return end
		if S.dunCoop and not F.syncGroup("dun") then return end
		S.lastDunCreate = now; R.Dungeon:FireServer("Create", "starter")
	end
end
function F.bossUseBow()
	local hasSword = F.findSlot(function(s)
		return (s.d == nil or s.d > 0) and (K.dunWepTier[s.id] or ((s.id:find("sword", 1, true) or s.id == "reaper_scythe") and K.weaponTier[s.id])) or nil
	end) ~= nil
	return (S.rkMode == "Bow Only" or (S.rkMode == "Auto (On Break)" and not hasSword))
		and F.findSlot(function(s) return s.id == "bow" and (s.d == nil or s.d > 0) and 1 or nil end) ~= nil
		and F.findSlot(function(s) return s.id == "arrow" and 1 or nil end) ~= nil
end
function F.bossAttack(hrp, now, model, useBow, tPos, tTopY, weakTill, actField)
	if useBow then
		F.equipSlot(function(s) return s.id == "bow" and (s.d == nil or s.d > 0) and 1 or nil end, 2)
		if S.bowDrawAt == 0 and now >= S.eatUntil and F.hotbarFree() then
			R.Combat:FireServer("draw", true); S.bowDrawAt = now
		elseif S.bowDrawAt > 0 and now - S.bowDrawAt >= (now < (weakTill or 0) and 0.52 or 0.72) then
			local eye = (R.CS.eyeCFrame and R.CS.eyeCFrame.Position) or (hrp.Position + Vector3.new(0, 2.45, 0))
			R.Combat:FireServer("shoot", (tPos + K.up2 - eye + Vector3.new(0, (tPos - eye).Magnitude * 0.015, 0)).Unit)
			S.bowDrawAt = 0; S[actField] = now
		end
	else
		if S.bowDrawAt > 0 then R.Combat:FireServer("draw", false); S.bowDrawAt = 0 end
		if now >= S.eatUntil and F.hotbarFree() and (now - S[actField] >= 0.45) and ((Vector3.new(tPos.X, math.clamp(hrp.Position.Y, tPos.Y - 10, tTopY), tPos.Z) - hrp.Position).Magnitude <= 12) then
			F.dunEquipWeapon()
			if S.rkAlwaysCrit then F.dunHoldFloat(hrp, hrp.Position.Y, true, hrp.Position) end
			if model then R.Mine:FireServer("attack", model) else R.Mine:FireServer("swing") end
			S[actField] = now
		end
	end
end
function F.reaperStep()
	local run, st, now = S.rkRun, S.rkState, os.clock()
	if not run or not st or not S.rkFarm then return end
	if S.rkSkip and (st.cut or run.state == "countdown") and now - S.lastRkAct >= 0.45 then R.Reaper:FireServer("Skip"); S.lastRkAct = now end
	if run.state ~= "fight" and run.state ~= "won" then
		if S.bowDrawAt > 0 then R.Combat:FireServer("draw", false); S.bowDrawAt = 0 end
		return
	end
	local hrp, hum = F.hrp(), F.hum()
	if not hrp or not hum or hum.Health <= 0 then return end
	if run.state == "won" or st.exitAt then
		if S.bowDrawAt > 0 then R.Combat:FireServer("draw", false); S.bowDrawAt = 0 end
		S.tmpEx = (st.exitAt or (st.C + K.exitOff * R.RkMod.B)) + K.up36
		if (hrp.Position - S.tmpEx).Magnitude < 180 then F.stepTo(hrp, S.tmpEx, 120, false) end
		if not st.wonAt then st.wonAt = now elseif now - st.wonAt > 2.2 then st.wonAt = now; R.Reaper:FireServer("Leave") end
		return
	end
	if st.dead or st.battle or run.goal == "FINISH HIM" then
		if S.bowDrawAt > 0 then R.Combat:FireServer("draw", false); S.bowDrawAt = 0 end
		return
	end
	if (hum.Health / math.max(1, hum.MaxHealth)) * 100 <= 78 and F.eatBestFood(now) then
		if S.bowDrawAt > 0 then R.Combat:FireServer("draw", false); S.bowDrawAt = 0 end
		return
	end
	if st.under then
		if S.bowDrawAt > 0 then R.Combat:FireServer("draw", false); S.bowDrawAt = 0 end
		F.stepTo(hrp, st.C + R.RkMod.UNDER + R.RkMod.ALTAR * R.RkMod.B + K.altarOff, 120, false); return
	end
	if st.takeAt and run.goal == "TAKE HIS SCYTHE" then
		if S.bowDrawAt > 0 then R.Combat:FireServer("draw", false); S.bowDrawAt = 0 end
		F.stepTo(hrp, st.takeAt + K.up4, 120, false); return
	end
	if st.safe and (st.frozen or now < st.safe.till) then
		if S.bowDrawAt > 0 then R.Combat:FireServer("draw", false); S.bowDrawAt = 0 end
		F.stepTo(hrp, st.safe.at + K.up4, 120, false); return
	end
	if not (S.rkModel and S.rkModel.Parent) or S.rkModel:GetAttribute("Dead") == true then
		S.rkModel = workspace:FindFirstChild("PPReaperArena_1") and workspace.PPReaperArena_1:FindFirstChild("ReaperKing") or nil
		if not S.rkModel then
			for _, ch in ipairs(workspace:GetChildren()) do
				if ch.Name:sub(1, 14) == "PPReaperArena_" then S.rkModel = ch:FindFirstChild("ReaperKing"); break end
			end
		end
		if not S.rkModel or S.rkModel:GetAttribute("Dead") == true then
			for _, g in pairs(st.ghosts) do
				if g.m and g.m.Parent then S.rkModel = g.m; break end
			end
		end
	end
	local rkBody, useBow = S.rkModel and S.rkModel:FindFirstChild("Body"), F.bossUseBow()
	local tPos, tTopY = (rkBody and rkBody.Position) or (st.duel and st.du and (st.C + st.du.p1)) or (st.C + R.RkMod.pose(st.st, workspace:GetServerTimeNow())), (rkBody and (rkBody.Position.Y + rkBody.Size.Y * 0.5)) or (st.C.Y + 33.3)
	local orbR = useBow and 18 or (((now >= S.eatUntil and F.hotbarFree() and st.dactName ~= "cast" and (now - S.lastRkAct >= 0.45)) and S.rkModel) and 3.5 or ((run.part or 1) >= 4 and 20 or 14))
	local ang = now * ((run.part or 1) >= 4 and 11 or 7.5) + S.syncOff
	local sx, sy, sz = tPos.X + math.cos(ang) * orbR, math.max(st.C.Y + ((run.part or 1) >= 4 and 40.5 or 37.5), tTopY + (orbR > 10 and 6.5 or 4.2)), tPos.Z + math.sin(ang) * orbR
	if ((sx - st.C.X) ^ 2 + (sy - st.C.Y) ^ 2 + (sz - st.C.Z) ^ 2) > 3844 then
		local sc = 54 / math.max(0.1, math.sqrt((sx - st.C.X) ^ 2 + (sz - st.C.Z) ^ 2))
		sx, sz = st.C.X + (sx - st.C.X) * sc, st.C.Z + (sz - st.C.Z) * sc
	end
	for i = #st.hazards, 1, -1 do
		if now >= st.hazards[i].till then table.remove(st.hazards, i)
		elseif orbR > 10 then
			local hx, hz = sx - st.hazards[i].pos.X, sz - st.hazards[i].pos.Z
			local hd = math.sqrt(hx * hx + hz * hz)
			if hd < st.hazards[i].r then
				sx, sz = st.hazards[i].pos.X + (hd > 0.1 and (hx / hd) or 1) * (st.hazards[i].r + 3), st.hazards[i].pos.Z + (hd > 0.1 and (hz / hd) or 0) * (st.hazards[i].r + 3)
			end
		end
	end
	for _, g in pairs(st.ghosts) do
		local gp = (g.m and g.m:FindFirstChild("Body") and g.m.Body.Position) or g.at
		if gp then
			local gx, gz = sx - gp.X, sz - gp.Z
			local gd = math.sqrt(gx * gx + gz * gz)
			if gd < 13 then sx, sz = gp.X + (gd > 0.1 and (gx / gd) or 1) * 14, gp.Z + (gd > 0.1 and (gz / gd) or 0) * 14 end
		end
	end
	F.stepTo(hrp, Vector3.new(sx, sy, sz), 120, S.rkAlwaysCrit and not useBow)
	if st.dactName ~= "cast" or useBow then
		if S.rkModel or useBow then F.bossAttack(hrp, now, S.rkModel, useBow, tPos, tTopY, st.weakTill, "lastRkAct") end
	elseif S.bowDrawAt > 0 then R.Combat:FireServer("draw", false); S.bowDrawAt = 0 end
end
function F.endStep()
	local run, st, now = S.endRun, S.endState, os.clock()
	if not run or not st or not S.endFarm then return end
	if run.phase ~= "fight" and run.phase ~= "won" then
		if S.bowDrawAt > 0 then R.Combat:FireServer("draw", false); S.bowDrawAt = 0 end
		return
	end
	local hrp, hum = F.hrp(), F.hum()
	if not hrp or not hum or hum.Health <= 0 then return end
	if run.phase == "won" or st.exitAt then
		if S.bowDrawAt > 0 then R.Combat:FireServer("draw", false); S.bowDrawAt = 0 end
		S.tmpEx = (st.exitAt or st.C) + K.up36
		if (hrp.Position - S.tmpEx).Magnitude < 180 then F.stepTo(hrp, S.tmpEx, 120, false) end
		if not st.wonAt then st.wonAt = now elseif now - st.wonAt > 2.2 then st.wonAt = now; R.BossFight:FireServer("Leave") end
		return
	end
	if (hum.Health / math.max(1, hum.MaxHealth)) * 100 <= 78 and F.eatBestFood(now) then
		if S.bowDrawAt > 0 then R.Combat:FireServer("draw", false); S.bowDrawAt = 0 end
		return
	end
	local srvNow, cIdx, bestD = workspace:GetServerTimeNow(), nil, math.huge
	if (run.crystals or 0) > 0 then
		if st.healIdx and not st.cDead[st.healIdx] then cIdx = st.healIdx
		else
			for i = 1, (run.crystalsTotal or 10) do
				if not st.cDead[i] then
					local d = (st.C + R.EndMod.crystalAt(i) - hrp.Position).Magnitude
					if d < bestD then bestD, cIdx = d, i end
				end
			end
		end
	end
	local tPos = cIdx and (st.C + R.EndMod.crystalAt(cIdx)) or (st.C + R.EndMod.pose(st.st, srvNow))
	local useBow = cIdx ~= nil or (st.st and st.st.m ~= "perch") or (tPos.Y - st.C.Y) > 22 or F.bossUseBow()
	if not cIdx and not (S.endModel and S.endModel.Parent and S.endModel:GetAttribute("Dead") ~= true) then
		S.endModel = nil
		for m in pairs(S.worldMobs) do
			if m.Parent then
				if m:GetAttribute("PPEndFight") and m:GetAttribute("PPMob") ~= "enderman" and m:GetAttribute("Dead") ~= true then S.endModel = m; break end
			else S.worldMobs[m] = nil end
		end
	end
	local dragonMob = not cIdx and S.endModel or nil
	local orbR, ang = useBow and 18 or 3.5, now * 8 + S.syncOff
	local sx, sy, sz = tPos.X + math.cos(ang) * orbR, cIdx and math.max(st.C.Y + 26, tPos.Y + 4) or math.max(st.C.Y + 22, tPos.Y + 8), tPos.Z + math.sin(ang) * orbR
	for k, ob in pairs(st.orbs) do
		if now >= ob.till then st.orbs[k] = nil
		else
			local op = ob.p0 + ob.vel * (srvNow - ob.t0)
			if math.abs(op.Y - sy) < 12 then
				local ox, oz = sx - op.X, sz - op.Z
				local od = math.sqrt(ox * ox + oz * oz)
				if od < 12 then sx, sz = op.X + (od > 0.1 and (ox / od) or 1) * 14, op.Z + (od > 0.1 and (oz / od) or 0) * 14 end
			end
		end
	end
	for i = #st.hazards, 1, -1 do
		if now >= st.hazards[i].till then table.remove(st.hazards, i)
		else
			local hx, hz = sx - st.hazards[i].pos.X, sz - st.hazards[i].pos.Z
			local hd = math.sqrt(hx * hx + hz * hz)
			if hd < st.hazards[i].r then sx, sz = st.hazards[i].pos.X + (hd > 0.1 and (hx / hd) or 1) * (st.hazards[i].r + 3), st.hazards[i].pos.Z + (hd > 0.1 and (hz / hd) or 0) * (st.hazards[i].r + 3) end
		end
	end
	F.stepTo(hrp, Vector3.new(sx, sy, sz), 120, S.rkAlwaysCrit and not useBow)
	F.bossAttack(hrp, now, dragonMob, useBow, tPos, tPos.Y + 6, 0, "lastEndAct")
end
function F.reaperAutoLoop()
	local now = os.clock()
	if S.rkSignUp and F.attr("KingSignedUp", false) ~= true and type(G.RS.PPPrison:GetAttribute("KingAt")) == "number" and workspace:GetServerTimeNow() < G.RS.PPPrison:GetAttribute("KingAt") and now - S.lastRkJoin >= 5 then
		R.Souls:FireServer("SignUp")
		S.lastRkJoin = now
	end
	if S.bfLobby and S.bfLobby.leader == G.LP.Name then
		local m = (S.bfMode == "rk" or S.bfMode == "end") and S.bfMode or ((G.RS.PPPrison:GetAttribute("ReaperKingOpen") == true and S.rkAuto) and "rk" or (S.endAuto and "end" or nil))
		if not m then R.BossFight:FireServer("Leave"); return end
		if (S.bfLobby.total or 1) >= (((m == "rk" and S.rkCoop) or (m == "end" and S.endCoop)) and F.syncExpected(m) or 1) or (now - S.syncLobbyAt >= (S.syncWaitMax or 20) and now - S.lastRkJoin >= 1.2) then
			S.lastRkJoin = now; S.bfMode = nil
			if m == "rk" then R.BossFight:FireServer("Start", S.rkDiff) else R.BossFight:FireServer("Start") end
		elseif S.syncOn and now - S.lastRkJoin >= 1.5 then
			S.lastRkJoin = now; F.syncInvite(m, R.BossFight)
		end
		return
	end
	if not S.rkRun and not S.endRun and not S.dunRun and not S.bfLobby and F.attr("InPvP", false) == false and F.attr("PPEvent", "") == "" then
		if (S.mine and S.schedMode == "Mine First") or (S.dunAuto and S.schedMode == "Dungeon First") then return end
		local isLead, exp = false, 1
		if S.rkAuto and G.RS.PPPrison:GetAttribute("ReaperKingOpen") == true and now - S.lastRkJoin >= 4 then
			isLead, exp = F.syncGroup("rk")
			if S.syncOn and S.rkCoop and (S.syncRole == "Follower" or exp > 1) then
				if isLead then S.lastRkJoin = now; S.bfMode = "rk"; R.BossFight:FireServer("Create") end
			else S.lastRkJoin = now; R.Reaper:FireServer("Solo", S.rkDiff) end
		elseif S.endAuto and G.RS.PPPrison:GetAttribute("ReaperKingOpen") ~= true and G.RS.PPPrison:GetAttribute("DragonRevealed") == true and (tonumber(F.attr("EndFightAt", 0)) or 0) + R.EndMod.COOLDOWN <= os.time() and now - S.lastEndJoin >= 4 then
			isLead, exp = F.syncGroup("end")
			if S.syncOn and S.endCoop and (S.syncRole == "Follower" or exp > 1) then
				if isLead then S.lastEndJoin = now; S.bfMode = "end"; R.BossFight:FireServer("Create") end
			else S.lastEndJoin = now; R.BossFight:FireServer("Solo") end
		end
	end
end
function F.closeAutoUI(dur, forceNow)
	S.autoCloseUiUntil = math.max(S.autoCloseUiUntil, os.clock() + (dur or 1.4))
	if forceNow then
		if R.CS.closePrisonMenu then pcall(R.CS.closePrisonMenu) end
		if R.CS.screenOpen and R.CS.screenOpen() and R.CS.closeScreen then pcall(R.CS.closeScreen) end
		if R.CS.kitClose and R.CS.kitCurrent and R.CS.kitCurrent() then pcall(R.CS.kitClose) end
	end
	for _, d in ipairs({0.06, 0.22, 0.55, 1.0, 1.6}) do
		task.delay(d, function()
			if not S.alive or os.clock() > S.autoCloseUiUntil then return end
			if (forceNow or (R.CS.prisonMenuOpen and R.CS.prisonMenuOpen()) or R.CS.chestTitle == "Prestige" or R.CS.chestTitle == "Master" or R.CS.chestTitle == "Ascension") and R.CS.closePrisonMenu then pcall(R.CS.closePrisonMenu) end
			if R.CS.screenOpen and R.CS.screenOpen() and R.CS.closeScreen then pcall(R.CS.closeScreen) end
			if R.CS.kitClose and R.CS.kitCurrent and R.CS.kitCurrent() then pcall(R.CS.kitClose) end
		end)
	end
end
function F.bestMineIndex()
	local reach = R.Prestige.mineReach(G.LP)
	if reach > 0 then return (R.MineMixes.PRESTIGE or 100) + math.min(reach, R.MineMixes.GEMS or 129) end
	return math.clamp(F.attr("RankIndex", 1), 1, R.MineMixes.COUNT or 26)
end
function F.selectBestMine()
	if not S.mineSelect then return end
	local best, now = F.bestMineIndex(), os.clock()
	if F.attr("MineLetter", 1) ~= best and now - S.lastMineSel >= 0.15 then
		S.lastMineSel = now
		R.Act:FireServer("MineSelect", best)
	end
end
function F.tryRankup()
	if not S.rankup then return end
	local now, coins, cost, idx = os.clock(), F.ls("Coins"), F.attr("RankCost", math.huge), F.attr("RankIndex", 1)
	if idx < 26 and cost > 0 and coins >= cost and now - S.lastRankup >= 0.08 then
		S.lastRankup = now
		R.Act:FireServer("Rankup", "max")
		if S.mineSelect then F.selectBestMine() end
	elseif idx >= 26 and (S.prestige or S.masterAuto) then
		F.tryPrestige()
	elseif S.mineSelect then
		F.selectBestMine()
	end
end
function F.prestigePrice(p)
	if R.Prestige.priceOf then return R.Prestige.priceOf(G.LP, p) end
	return R.Prestige.priceFor(p)
end
function F.bankOp(dir, amt)
	if os.clock() - S.bankLastOp < 0.35 then return false end
	S.bankLastOp = os.clock()
	R.Act:FireServer("Bank", dir, type(amt) == "number" and string.format("%.0f", math.floor(amt)) or tostring(amt))
	return true
end
function F.bankFireCb()
	if S.bankCb and S.bankState == "depositing" then
		S.tmpCb = S.bankCb; S.bankCb = nil
		pcall(S.tmpCb)
	end
end
function F.bankStep()
	S.tmpNow, S.tmpBk, S.tmpP = os.clock(), math.max(0, math.floor(tonumber(F.attr("Bank", 0)) or 0)), F.attr("Prestige", 0)
	if S.bankWithdraw then
		if S.tmpBk <= 0 then S.bankWithdraw = false; S.bankState = "idle"; S.bankTargetP = nil
		elseif S.tmpNow - S.bankLastOp >= 0.4 then F.bankOp("withdraw", "all") end
		return true
	end
	if S.bankState == "depositing" then
		if S.tmpBk > S.bankPreVal then F.bankFireCb(); return true end
		if S.tmpNow - S.bankAt >= 1.5 then F.bankFireCb(); S.bankState = "idle" end
		return true
	elseif S.bankState == "prestiging" then
		if (S.bankTargetP ~= nil and S.tmpP ~= S.bankTargetP) or S.tmpNow - S.bankAt >= 1.4 then
			S.bankState = "idle"; S.bankWithdraw = S.tmpBk > 0
			if S.bankWithdraw then F.bankOp("withdraw", "all") end
			if S.prestige then F.closeAutoUI(1.8, true) end
			if S.mineSelect then F.selectBestMine() end
			if S.rankup then F.tryRankup() end
		end
		return true
	end
	return false
end
function F.tryPrestige()
	if F.bankStep() then return end
	local p, now = F.attr("Prestige", 0), os.clock()
	local coins, idx = F.ls("Coins"), F.attr("RankIndex", 1)
	if S.masterAuto and idx >= 26 and now - S.lastPres >= 0.15 then
		if R.Prestige.canAscend(G.LP) then
			if S.bankPrestige and coins > 0 then
				S.bankPreVal = math.max(0, math.floor(tonumber(F.attr("Bank", 0)) or 0))
				if F.bankOp("deposit", "all") then
					S.bankState = "depositing"; S.bankAt = now; S.bankTargetP = p
					S.bankCb = function()
						if S.alive and S.masterAuto and R.Prestige.canAscend(G.LP) then
							S.lastPres = os.clock(); S.bankState = "prestiging"; S.bankAt = S.lastPres; S.bankWithdraw = true
							R.Act:FireServer("Perk", "ascendgo", ""); F.closeAutoUI(1.8, true)
						else S.bankState = "idle" end
					end
					task.delay(1.15, function() if S.alive then F.bankFireCb() end end)
				end
				return
			end
			S.lastPres = now; R.Act:FireServer("Perk", "ascendgo", ""); F.closeAutoUI(1.8, true); return
		elseif p >= R.Prestige.MAX and R.Prestige.master(G.LP) < R.Prestige.masterMax(G.LP) and R.Prestige.opensIn() <= 0 then
			if S.bankPrestige and coins > 0 then
				S.bankPreVal = math.max(0, math.floor(tonumber(F.attr("Bank", 0)) or 0))
				if F.bankOp("deposit", "all") then
					S.bankState = "depositing"; S.bankAt = now; S.bankTargetP = p
					S.bankCb = function()
						if S.alive and S.masterAuto and F.attr("Prestige", 0) >= R.Prestige.MAX then
							S.lastPres = os.clock(); S.bankState = "prestiging"; S.bankAt = S.lastPres; S.bankWithdraw = true
							R.Act:FireServer("Perk", "mastergo", ""); F.closeAutoUI(1.8, true)
						else S.bankState = "idle" end
					end
					task.delay(1.15, function() if S.alive then F.bankFireCb() end end)
				end
				return
			end
			S.lastPres = now; R.Act:FireServer("Perk", "mastergo", ""); F.closeAutoUI(1.8, true); return
		end
	end
	if not S.prestige or idx < 26 or p >= R.Prestige.MAX or now - S.lastPres < 0.15 then return end
	if R.Prestige.mined(G.LP) < R.Prestige.needFor(G.LP, p + 1) or coins < F.prestigePrice(p + 1) then return end
	local extra = math.floor(coins - F.prestigePrice(p + 1))
	if S.bankPrestige and extra > 1000 then
		S.bankPreVal = math.max(0, math.floor(tonumber(F.attr("Bank", 0)) or 0))
		if F.bankOp("deposit", extra) then
			S.bankState = "depositing"; S.bankAt = now; S.bankTargetP = p
			S.bankCb = function()
				if not S.alive or not S.prestige then S.bankState = "idle"; return end
				if F.attr("Prestige", 0) == p and F.attr("RankIndex", 1) >= 26 and F.ls("Coins") >= F.prestigePrice(p + 1) then
					S.lastPres = os.clock(); S.bankState = "prestiging"; S.bankAt = S.lastPres; S.bankWithdraw = true
					R.Act:FireServer("Perk", "prestigego", ""); F.closeAutoUI(1.8, true)
					if S.mineSelect then task.delay(0.18, function() if S.alive then F.selectBestMine() end end) end
				else
					S.bankState = "idle"; S.bankWithdraw = (tonumber(F.attr("Bank", 0)) or 0) > 0
				end
			end
			task.delay(1.15, function() if S.alive then F.bankFireCb() end end)
		end
		return
	end
	S.lastPres = now
	R.Act:FireServer("Perk", "prestigego", ""); F.closeAutoUI(1.8, true)
	if (tonumber(F.attr("Bank", 0)) or 0) > 0 then S.bankWithdraw = true; S.bankState = "prestiging"; S.bankAt = now; S.bankTargetP = p end
	if S.mineSelect then task.delay(0.18, function() if S.alive then F.selectBestMine() end end) end
end
function F.canUpgradePick()
	S.tmpLv, S.tmpPp = F.attr("PickLevel", 1), F.attr("PickPrestige", 0)
	if F.attr("PickFortune", 1) < 50 and S.tmpLv >= F.attr("PickFortune", 1) + 1 then return true end
	if F.attr("PickSpeed", 1) < 50 and S.tmpLv >= F.attr("PickSpeed", 1) + 1 then return true end
	if F.attr("PickTokenDetector", 0) < 10 and S.tmpLv >= 20 + F.attr("PickTokenDetector", 0) * 5 then return true end
	for _, info in pairs(R.Perks.LIST or {}) do
		if type(info) == "table" and not info.robux and S.tmpPp >= (info.prestige or 0) then
			S.tmpPc = F.attr(info.attr, info.start or 0)
			if S.tmpPc < (info.max or 0) and S.tmpLv >= (info.need and info.need(S.tmpPc + 1) or (info.unlock or (S.tmpPc + 1))) then return true end
		end
	end
	return false
end
function F.tryPickPrestige()
	if not S.pickPres then return end
	S.tmpPp, S.tmpLv, S.tmpPm = F.attr("PickPrestige", 0), F.attr("PickLevel", 1), (R.Perks.PRESTIGE_MAX or 105000)
	if S.tmpPp >= S.tmpPm then return end
	S.tmpCnt = S.tmpPp
	while S.tmpCnt < S.tmpPm do
		S.tmpNd = R.Perks.prestigeNeed and R.Perks.prestigeNeed(S.tmpCnt + 1) or ((S.tmpCnt + 1) * 100)
		if S.tmpNd <= S.tmpLv then S.tmpCnt += 1 else break end
	end
	if S.tmpCnt > S.tmpPp + 1 then R.Act:FireServer("PickPrestige", "all")
	elseif S.tmpCnt == S.tmpPp + 1 then R.Act:FireServer("PickPrestige") end
end
function F.tryUpgrades()
	if S.pickUp and F.canUpgradePick() then R.Act:FireServer("PickUpgradeAll") end
	if S.pickPres then F.tryPickPrestige() end
	if S.mineUp then
		for _, k in ipairs(K.mineOrder) do
			S.tmpMi = R.MineOpt.UPGRADES[k]
			if S.tmpMi and F.attr(S.tmpMi.attr, 0) < S.tmpMi.max and F.attr("PickLevel", 1) >= (F.attr(S.tmpMi.attr, 0) + 1) * 5 then R.Act:FireServer("MineUpgrade", k) end
		end
	end
	if S.mineSize then
		S.tmpCn = F.ls("Coins")
		for _, k in ipairs({"Wide", "Deep"}) do
			S.tmpSi = R.MineOpt.SIZES[k]
			if S.tmpSi then
				S.tmpSc = R.MineOpt.sizeLevel(k, F.attr(S.tmpSi.attr, 0))
				if S.tmpSc < S.tmpSi.max and S.tmpSi.cost[S.tmpSc + 1] and S.tmpCn >= S.tmpSi.cost[S.tmpSc + 1] then R.Act:FireServer("MineSize", k); S.tmpCn -= S.tmpSi.cost[S.tmpSc + 1] end
			end
		end
	end
end
function F.tryMinionUp()
	if not S.minionUp or F.ls("Blocks") < 100000 then return end
	S.tmpOk, S.tmpMt = pcall(function() return G.HTTP:JSONDecode(F.attr("MinionUp", "[]")) end)
	if not S.tmpOk or type(S.tmpMt) ~= "table" then return end
	S.tmpMs = 0
	for mi = 1, math.max(0, math.min(R.Minions.COUNT or 100, F.attr("MinionsOwned", 0))) do
		if type(S.tmpMt[mi]) == "table" then
			for ui = 1, 3 do
				if (tonumber(S.tmpMt[mi][ui]) or 0) < (R.Minions.MAX or 10) and F.ls("Coins") >= R.Minions.cost(tonumber(S.tmpMt[mi][ui]) or 0, ui) then
					R.Minion:FireServer("up", mi, ui); S.tmpMs += 1
					if S.tmpMs >= 6 then return end
				end
			end
		end
	end
end
function F.bestPets()
	S.tmpPo = R.PetList.owned and R.PetList.owned(G.LP) or {}
	if #S.tmpPo == 0 then return {}, 0 end
	S.tmpHv, S.tmpSl = {}, (R.PetList.slots and R.PetList.slots(G.LP) or 1)
	for _, k in ipairs(S.tmpPo) do if R.PetList.byKey[k] and not table.find(S.tmpHv, k) then S.tmpHv[#S.tmpHv + 1] = k end end
	S.tmpTop, S.tmpMaxOff = {}, 0
	for _ = 1, math.min(S.tmpSl, #S.tmpHv) do
		S.tmpBk, S.tmpBs = nil, -1
		for _, k in ipairs(S.tmpHv) do
			if not table.find(S.tmpTop, k) then
				S.tmpP = R.PetList.byKey[k]
				S.tmpSc = (S.tmpP.money or 0) * 1.5 + math.max(0, (S.tmpP.off or 0) - S.tmpMaxOff) * 2 + (S.tmpP.xp or 0) * 0.25
				if S.tmpSc > S.tmpBs then S.tmpBs, S.tmpBk = S.tmpSc, k end
			end
		end
		if S.tmpBk then
			S.tmpTop[#S.tmpTop + 1] = S.tmpBk
			S.tmpMaxOff = math.max(S.tmpMaxOff, R.PetList.byKey[S.tmpBk].off or 0)
		end
	end
	return S.tmpTop, S.tmpSl
end
function F.equipBestPet()
	if not R.Pets or os.clock() - S.lastPetEquip < 1.2 then return nil end
	S.tmpWant, S.tmpMax = F.bestPets()
	if #S.tmpWant == 0 then return nil end
	S.tmpOut, S.tmpCur, S.tmpAdd = (R.PetList.outs and R.PetList.outs(G.LP) or {}), {}, nil
	for _, p in ipairs(S.tmpOut) do S.tmpCur[#S.tmpCur + 1] = p.key end
	for _, k in ipairs(S.tmpWant) do if not table.find(S.tmpCur, k) then S.tmpAdd = k; break end end
	if not S.tmpAdd and #S.tmpCur <= S.tmpMax then return nil end
	if #S.tmpCur >= S.tmpMax then
		for i = #S.tmpCur, 1, -1 do
			if not table.find(S.tmpWant, S.tmpCur[i]) then
				S.lastPetEquip = os.clock(); R.Pets:FireServer("Wear", S.tmpCur[i]); return nil
			end
		end
	end
	if S.tmpAdd then
		S.lastPetEquip = os.clock(); R.Pets:FireServer("Wear", S.tmpAdd)
		return R.PetList.byKey[S.tmpAdd] and R.PetList.byKey[S.tmpAdd].name or S.tmpAdd
	end
	return nil
end
function F.buySelectedPet(force)
	if not R.Pets or not S.petSelKey then return nil, false end
	S.tmpP = R.PetList.byKey[S.petSelKey]
	if not S.tmpP or not S.tmpP.cost then return nil, false end
	S.tmpOk, S.tmpPo = pcall(function() return G.HTTP:JSONDecode(F.attr("PetsOwned", "[]")) end)
	if S.tmpOk and type(S.tmpPo) == "table" and table.find(S.tmpPo, S.petSelKey) then return S.tmpP.name .. " (Owned)", false end
	if (tonumber(F.attr("Tokens", 0)) or 0) < S.tmpP.cost then
		if force then return string.format("%s (Need %s Tok)", S.tmpP.name, F.fmt(S.tmpP.cost)), false end
		return nil, false
	end
	S.lastPetBuy = os.clock()
	R.Pets:FireServer("Buy", S.petSelKey)
	if S.bestPetAuto then task.delay(0.4, F.equipBestPet) end
	return S.tmpP.name, true
end
function F.tryBmBuy(force)
	if not R.BMRemote then return nil end
	S.tmpOk, S.tmpBm = pcall(function() return G.HTTP:JSONDecode(F.attr("BMBought", "{}")) end)
	S.tmpRot = math.floor(workspace:GetServerTimeNow() / (R.BM.ROTATE or 21600))
	S.tmpBn = (S.tmpOk and type(S.tmpBm) == "table" and S.tmpBm.r == S.tmpRot and type(S.tmpBm.n) == "table") and S.tmpBm.n or {}
	S.tmpCn = F.ls("Coins")
	for _, k in ipairs(S.bmBuyList) do
		S.tmpIt = nil
		for _, it in ipairs(R.BM.ITEMS or {}) do if it.key == k then S.tmpIt = it; break end end
		if S.tmpIt and (tonumber(S.tmpBn[k]) or 0) < (S.tmpIt.limit or 1) and S.tmpCn >= (S.tmpIt.price or 1e18) then
			if k == "bm_crystal" and not F.hotbarFree() then
				continue
			end
			S.lastBmBuy = os.clock()
			R.BMRemote:FireServer("Buy", k)
			return S.tmpIt.name
		end
	end
	if force then return nil end
	return nil
end
function F.tryMerchant()
	if not S.merchAuto or not R.Merch then return end
	if (tonumber(G.RS.PPPrison:GetAttribute("MerchantEnds")) or 0) <= workspace:GetServerTimeNow() then return end
	S.tmpMg = R.Merchant.bought(G.LP, G.RS.PPPrison:GetAttribute("MerchantVisit"))
	for _, k in ipairs(S.merchBuyList) do
		S.tmpIt = R.Merchant.byKey[k]
		if S.tmpIt and (tonumber(S.tmpMg[k]) or 0) < (R.Merchant.LIMIT or 3)
			and (not S.merchCap or F.attr(S.tmpIt.attr, 0) < 900)
			and F.attr("Tokens", 0) >= (S.tmpIt.tokens or 0) and F.ls("Coins") >= (R.Merchant.price(G.LP, S.tmpIt) or 1e18) then
			R.Merch:FireServer("Buy", k); S.lastMerch = os.clock(); return
		end
	end
end
function F.openAllKeys()
	local opened = false
	for _, k in ipairs(K.crates) do
		if F.attr(k .. "Keys", 0) > 0 then R.Act:FireServer("TreasureOpen", k, math.min(F.attr(k .. "Keys", 0), 100)); opened = true end
	end
	if opened then F.closeAutoUI(1.8) end
end
function F.spinAllWheel()
	if F.attr("WheelSpins", 0) > 0 then
		if not F.attr("WheelSkip", false) then R.Setting:FireServer("WheelSkip", true) end
		for _ = 1, math.min(F.attr("WheelSpins", 0), 20) do R.Act:FireServer("WheelSpin") end
	end
end
function F.tryRewards()
	if S.rewards then
		F.spinAllWheel()
		if F.attr("DailyAt", 0) == 0 or workspace:GetServerTimeNow() - F.attr("DailyAt", 0) >= R.Rewards.DAILY_WAIT then R.Act:FireServer("DailyClaim") end
		local claimed, playSec = F.attr("PlayClaimed", 0), F.attr("PlaySec", 0) + math.max(0, workspace:GetServerTimeNow() - F.attr("PlayStart", workspace:GetServerTimeNow()))
		for i, rw in ipairs(R.Rewards.PLAYTIME) do
			if bit32.band(claimed, bit32.lshift(1, i - 1)) == 0 and playSec >= rw.sec then R.Act:FireServer("TimeClaim", i) end
		end
	end
	if S.keys then F.openAllKeys() end
end
function F.tryKits()
	if not S.kits then return end
	local ok, list = pcall(function() return R.Kits:InvokeServer("list") end)
	if ok and type(list) == "table" then
		for _, kit in ipairs(list) do
			if (kit.wait or 0) <= 0 and not kit.need then pcall(function() R.Kits:InvokeServer("claim", kit.name) end) end
		end
	end
end
function F.tryUseItems()
	if not S.useItems or not R.CS.slots or S.pvpTarget or S.chestBusy then return end
	local prevSel, used, didXp = R.CS.selected or 1, 0, false
	S.tmpCap = S.mine and 1 or 6
	for i = 1, 36 do
		if used >= S.tmpCap then break end
		local sl = R.CS.slots[i]
		if sl and type(sl.id) == "string" then
			if sl.id:find("Pickaxe Experience", 1, true) then
				if not didXp then
					didXp = true
					R.Act:FireServer("Perk", "useitem", "allxp")
					used += 1
				end
			else
				local match = false
				for _, pat in ipairs(K.usable) do if sl.id:find(pat, 1, true) then match = true; break end end
				if match then
					local cnt = math.min(tonumber(sl.count) or 1, S.tmpCap - used)
					F.withInvLock(function()
						local hs = i <= 9 and i or F.freeHotbar()
						if i > 9 then F.move(i, hs); task.wait(0.08) end
						for _ = 1, cnt do
							if not S.alive or not S.useItems or not R.CS.slots[hs] then break end
							F.sel(hs)
							task.wait(0.08)
							if R.CS.closePrisonMenu and R.CS.prisonMenuOpen and R.CS.prisonMenuOpen() then pcall(R.CS.closePrisonMenu) end
							R.Act:FireServer("Perk", "useitem")
							used += 1
							task.wait(0.45)
						end
						F.sel(prevSel)
					end)
				end
			end
		end
	end
end
function F.essCanFit(id)
	if not id or not R.CS.slots then return true end
	for i = 1, 36 do
		if not R.CS.slots[i] or (R.CS.slots[i].id == id and (R.CS.slots[i].count or 1) < (R.IC.STACK or 64)) then return true end
	end
	return false
end
function F.applyShopList(map, listField, nameField, skipField, pendField, lastField, list)
	table.clear(S[listField]); table.clear(S[nameField]); table.clear(S[skipField])
	S[lastField] = 0; S[pendField] = nil
	if type(list) == "table" then
		if #list > 0 then
			for _, nm in ipairs(list) do
				S.tmpEk = map[tostring(nm)]
				if S.tmpEk and not table.find(S[listField], S.tmpEk) then
					S[nameField][#S[nameField] + 1] = tostring(nm); S[listField][#S[listField] + 1] = S.tmpEk
				end
			end
		else
			for nm, on in pairs(list) do
				if on == true then
					S.tmpEk = map[tostring(nm)]
					if S.tmpEk and not table.find(S[listField], S.tmpEk) then
						S[nameField][#S[nameField] + 1] = tostring(nm); S[listField][#S[listField] + 1] = S.tmpEk
					end
				end
			end
		end
	elseif type(list) == "string" and map[list] then
		S[nameField][1] = list; S[listField][1] = map[list]
	end
end
function F.tryCurrencyShop(cfg, waitConfirm)
	if not cfg.rem then return nil end
	local skip, pend = S[cfg.skip], S[cfg.pend]
	if waitConfirm then table.clear(skip) end
	if pend then
		if S[cfg.boughtAt] >= S[cfg.pendAt] and S[cfg.boughtKey] == pend then S[cfg.pend] = nil
		elseif os.clock() - S[cfg.pendAt] >= 1.8 then skip[pend] = os.clock() + 10; S[cfg.pend] = nil
		elseif not waitConfirm then return nil end
	end
	S.tmpCb, S.tmpCs, S.tmpCn, S.tmpEk, S.tmpIt = F.attr(cfg.balAttr, 0), workspace:GetServerTimeNow(), os.clock(), nil, nil
	for _, k in ipairs(S[cfg.list]) do
		if cfg.mod.byKey[k] and (skip[k] or 0) <= S.tmpCn
			and (not cfg.mod.owned or not cfg.mod.owned(G.LP, cfg.mod.byKey[k]))
			and (not cfg.mod.byKey[k].hourly or not cfg.mod.left or cfg.mod.left(G.LP, k, S.tmpCs) > 0)
			and (not (S[cfg.cap] and cfg.mod.byKey[k].n and cfg.mod.byKey[k].attr) or F.attr(cfg.mod.byKey[k].attr, 0) < 900)
			and (not cfg.mod.byKey[k].item or F.essCanFit(cfg.mod.byKey[k].item))
			and S.tmpCb >= ((cfg.mod.price and cfg.mod.price(G.LP, cfg.mod.byKey[k])) or cfg.mod.byKey[k].price or 1e12) then
			S.tmpEk, S.tmpIt = k, cfg.mod.byKey[k]; break
		end
	end
	if not S.tmpEk then return nil end
	S.tmpT0 = os.clock()
	S[cfg.pend], S[cfg.pendAt], S[cfg.last] = S.tmpEk, S.tmpT0, S.tmpT0
	cfg.rem:FireServer("Buy", S.tmpEk)
	if waitConfirm then
		while os.clock() - S.tmpT0 < 1.0 do
			if S[cfg.boughtAt] >= S.tmpT0 and S[cfg.boughtKey] == S.tmpEk then S[cfg.pend] = nil; return S.tmpIt.name, true end
			task.wait(0.05)
		end
		skip[S.tmpEk] = os.clock() + 10
		if S[cfg.pend] == S.tmpEk then S[cfg.pend] = nil end
		return S.tmpIt.name, false
	end
	return S.tmpIt.name
end
K.essCfg = { mod = R.EssShop, rem = R.Essence, balAttr = "EssenceNow", list = "essBuyList", cap = "essBoostCap", skip = "essSkip", pend = "essPending", pendAt = "essPendAt", boughtAt = "essBoughtAt", boughtKey = "essBoughtKey", last = "lastEssBuy" }
K.voidCfg = { mod = R.VoidShop, rem = R.VoidMine, balAttr = "VoidNow", list = "voidBuyList", cap = "voidBoostCap", skip = "voidSkip", pend = "voidPending", pendAt = "voidPendAt", boughtAt = "voidBoughtAt", boughtKey = "voidBoughtKey", last = "lastVoidBuy" }
function F.tryEssBuy(w) return F.tryCurrencyShop(K.essCfg, w) end
function F.tryVoidBuy(w) return F.tryCurrencyShop(K.voidCfg, w) end
function F.applyEssList(l) F.applyShopList(K.essMap, "essBuyList", "essBuyNames", "essSkip", "essPending", "lastEssBuy", l) end
function F.applyVoidList(l) F.applyShopList(K.voidMap, "voidBuyList", "voidBuyNames", "voidSkip", "voidPending", "lastVoidBuy", l) end
function F.applyBmList(l)
	table.clear(S.bmBuyList); table.clear(S.bmBuyNames)
	if type(l) == "table" then
		for _, nm in ipairs(l) do
			S.tmpEk = K.bmMap[tostring(nm)]
			if S.tmpEk and not table.find(S.bmBuyList, S.tmpEk) then S.bmBuyNames[#S.bmBuyNames + 1] = tostring(nm); S.bmBuyList[#S.bmBuyList + 1] = S.tmpEk end
		end
	elseif type(l) == "string" and K.bmMap[l] then S.bmBuyNames[1] = l; S.bmBuyList[1] = K.bmMap[l] end
end
function F.applyMerchList(l) F.applyShopList(K.merchMap, "merchBuyList", "merchBuyNames", "merchSkip", "merchPending", "lastMerch", l) end
function F.fmt(n)
	if n >= 1e12 then return string.format("%.2fT", n / 1e12)
	elseif n >= 1e9 then return string.format("%.2fB", n / 1e9)
	elseif n >= 1e6 then return string.format("%.2fM", n / 1e6)
	elseif n >= 1e3 then return string.format("%.1fK", n / 1e3) end
	return tostring(math.floor(n))
end
local Rayfield = loadstring(game:HttpGet("https://sirius.menu/gen2"))()
W = Rayfield:CreateWindow({
	name = "Prison Prestige", subtitle = "v2.1  |  v1406 Ready", sidebarLayout = true, theme = K.themes["Obsidian Prism"],
	configuration = { autoSave = true, autoLoad = true, fileName = "PrisonPrestige" },
})
W:CreateSection({ name = "Overview" })
T.Dash = W:CreateTab({ name = "Dashboard", icon = "layout-dashboard" })
W:CreateSection({ name = "Farming" })
T.Farm = W:CreateTab({ name = "Mining & Economy", icon = "pickaxe" })
T.Prog = W:CreateTab({ name = "Progression", icon = "trending-up" })
W:CreateSection({ name = "Combat & Bosses" })
T.PvP = W:CreateTab({ name = "PvP & Mobs", icon = "swords" })
T.Dun = W:CreateTab({ name = "Dungeons", icon = "castle" })
T.Reap = W:CreateTab({ name = "Reaper Event", icon = "skull" })
T.Boss = W:CreateTab({ name = "Void Dragon", icon = "flame" })
W:CreateSection({ name = "Utility" })
T.Inv = W:CreateTab({ name = "Inventory & Sell", icon = "backpack" })
T.Rew = W:CreateTab({ name = "Keys & Rewards", icon = "gift" })
T.Misc = W:CreateTab({ name = "Settings & Perf", icon = "settings" })

T.Dash:CreateSection({ name = "Live Telemetry" })
U.StatsRow = T.Dash:CreateGroup({ direction = "row" })
U.Coins = U.StatsRow:CreateStat({ name = "Coins", prefix = "$", value = F.ls("Coins") })
U.Bank = U.StatsRow:CreateStat({ name = "Bank", prefix = "$", value = F.attr("Bank", 0) })
U.Blocks = U.StatsRow:CreateStat({ name = "Blocks", value = F.ls("Blocks") })
U.Rate = U.StatsRow:CreateStat({ name = "Per Min", prefix = "$", value = 0 })
U.Info = T.Dash:CreateText({ name = "Status", text = "Initializing..." })

T.Dash:CreateSection({ name = "Master Control" })
U.FullAuto = T.Dash:CreateToggle({ name = "Full Auto Play", flag = "FullAuto", value = false, callback = function(v)
	for _, el in ipairs(U.autoToggles) do el:Set(v) end
end })
T.Dash:CreateDropdown({ name = "Priority Scheduler", flag = "SchedMode", options = { "Balanced", "Boss First", "Dungeon First", "Mine First" }, value = "Balanced", callback = function(v) S.schedMode = F.pick1(v, "Balanced") end })
U.G1 = T.Dash:CreateGroup({ direction = "row" })
U.G1:CreateButton({ name = "Mine", callback = function() R.Act:FireServer("MineHome") end })
U.G1:CreateButton({ name = "Essence", callback = function() F.tpTo(K.essCenter) end })
U.G1:CreateButton({ name = "Void", callback = function()
	F.tpTo(K.voidArrive + K.up4, "Void Mine", G.RS.PPPrison:GetAttribute("VoidOpen") == true and "Teleported to Void Mine." or "Void Mine (preview - officially opens Dec 31 8 AM CST).")
end })
U.G1:CreateButton({ name = "Admin", callback = function()
	local am = F.adminMineInfo()
	local left = am and math.max(0, math.floor((tonumber(am.ends) or 0) - os.time())) or 0
	F.tpTo(K.adminArrive, "Admin Mine", am and string.format("%s | %sx Sell / %sx Blks / %sx XP | %d:%02d left", tostring(am.block or "Ore"), tostring(am.sell or 1), tostring(am.blocks or 1), tostring(am.xp or 1), left // 60, left % 60) or "Admin Mine (preview - no active event right now).")
end })
U.G1:CreateButton({ name = "Spawn", callback = function() R.Act:FireServer("Spawn") end })
U.G1B = T.Dash:CreateGroup({ direction = "row" })
U.G1B:CreateButton({ name = "Sell All", callback = F.sell })
U.G1B:CreateButton({ name = "Reset Mine", callback = function() R.Act:FireServer("MineReset") end })
U.G1B:CreateButton({ name = "Rankup Max", callback = function() R.Act:FireServer("Rankup", "max"); if S.mineSelect then task.delay(0.25, function() if S.alive then F.selectBestMine() end end) end end })
U.G1B:CreateButton({ name = "Best Pet", callback = function()
	S.lastPetEquip = 0; S.tmpPm = F.equipBestPet()
	W:Notify({ title = "Pets", content = S.tmpPm and ("Swapping: " .. S.tmpPm) or "Best pets already equipped." })
end })

T.Dash:CreateSection({ name = "Multi-Account Co-Op Setup", collapsible = true, collapsed = true, flag = "SecCoop" })
U.SyncDash = T.Dash:CreateText({ name = "Co-Op Status", text = "Co-Op Peers: 0 | Role: Auto" })
U.CoopRow = T.Dash:CreateGroup({ direction = "row" })
U.CoopRow:CreateToggle({ name = "Co-Op Sync", flag = "SyncOn", value = true, callback = function(v) S.syncOn = v; F.syncStep(true) end })
U.CoopRow:CreateSlider({ name = "Wait Timeout", flag = "SyncWaitMax", range = { 5, 45 }, increment = 1, value = 20, suffix = "s", callback = function(v) S.syncWaitMax = v end })
T.Dash:CreateDropdown({ name = "Co-Op Role", flag = "SyncRole", options = K.syncRoles, value = "Auto", forgetState = true, callback = function(v) S.syncRole = F.pick1(v, "Auto"); F.syncStep(true) end })
U.SyncPick = T.Dash:CreateDropdown({ name = "Co-Op Accounts", multiSelect = true, options = F.coopOptions(), value = {}, placeholder = "All Synced (Auto)", flag = "SyncTargets", callback = function(list)
	table.clear(S.syncPick); table.clear(S.syncPickList)
	if type(list) == "table" then
		for _, nm in ipairs(list) do
			if tostring(nm) ~= "" and tostring(nm) ~= G.LP.Name and not S.syncPick[tostring(nm)] then
				S.syncPick[tostring(nm)] = true; S.syncPickList[#S.syncPickList + 1] = tostring(nm)
			end
		end
	elseif type(list) == "string" and list ~= "" and list ~= G.LP.Name then
		S.syncPick[list] = true; S.syncPickList[1] = list
	end
end })
T.Dash:CreateInput({ name = "Manual Co-Op Partner(s) (Comma-Sep)", flag = "SyncManual", value = "", placeholder = "e.g. alt1, alt2", callback = function(v)
	table.clear(S.syncPick); table.clear(S.syncPickList)
	for nm in tostring(v or ""):gmatch("[^,%s]+") do
		if nm ~= G.LP.Name and not S.syncPick[nm] then S.syncPick[nm] = true; S.syncPickList[#S.syncPickList + 1] = nm end
	end
end })
U.GCoop = T.Dash:CreateGroup({ direction = "row" })
U.GCoop:CreateButton({ name = "Refresh Peers", callback = F.refreshCoopList })
U.GCoop:CreateButton({ name = "Invite Reaper", callback = function() S.bfMode = "rk"; R.BossFight:FireServer("Create") end })
U.GCoop:CreateButton({ name = "Invite Dungeon", callback = function() S.bfMode = "dun"; R.Dungeon:FireServer("Create", "starter") end })
U.GCoop:CreateButton({ name = "Invite Dragon", callback = function() S.bfMode = "end"; R.BossFight:FireServer("Create") end })

T.Farm:CreateSection({ name = "Mining Engine" })
T.Farm:CreateDropdown({ name = "Target Mode", flag = "MineTargetMode", options = { "Auto", "Private", "Wilderness", "Essence", "Void", "Admin" }, value = "Auto", callback = function(v)
	S.mineMode = F.pick1(v, "Auto"); S.target = nil; S.mineAnchor = nil; table.clear(S.nearBatch)
end })
U.MineGrid = T.Farm:CreateGroup({ direction = "row" })
U.MineL = U.MineGrid:CreateGroup({ direction = "column" })
U.Mine = U.MineL:CreateToggle({ name = "Auto Mine", flag = "AutoMine", value = true, forgetState = true, callback = function(v)
	S.mine = v; S.lastBlkAt = 0; S.stallCnt = 0; S.mineAnchor = nil
	if v then F.goToSelectedMine() else S.target = nil; table.clear(S.nearBatch) end
end })
U.MineL:CreateToggle({ name = "Crystal Priority", flag = "MinePrio", value = true, callback = function(v) S.minePrio = v; S.lastBatch = 0 end })
U.MineL:CreateToggle({ name = "Auto Admin Mine", flag = "AdminAuto", value = true, callback = function(v)
	S.adminAuto = v; F.adminMineCheck()
end })
U.MineR = U.MineGrid:CreateGroup({ direction = "column" })
U.MineR:CreateToggle({ name = "Server Pace", flag = "AutoPaceV2", value = false, callback = function(v) S.autoPace = v end })
U.MineR:CreateToggle({ name = "Crystal Hop", flag = "EssHop", value = true, callback = function(v) S.essHop = v; S.lastBatch = 0 end })
U.MineR:CreateToggle({ name = "Hide Blocks (Anti-Lag)", flag = "HideMineBlocks", value = false, callback = F.setHideBlocks })
T.Farm:CreateToggle({ name = "Instant Anchor TP (No Stall)", flag = "EssInstant", value = true, callback = function(v) S.essInstant = v; S.mineAnchor = nil end })
U.MineSRow = T.Farm:CreateGroup({ direction = "row" })
U.MineSRow:CreateSlider({ name = "Mine Delay", flag = "MineDelayV2", range = { 0, 0.30 }, increment = 0.01, value = 0.05, suffix = "s", callback = function(v) S.mineDelay = v end })
U.MineSRow:CreateSlider({ name = "Burst Targets", flag = "MultiMineV2", range = { 1, 50 }, increment = 1, value = 2, suffix = " blks", callback = function(v) S.multiMine = v end })
T.Farm:CreateButton({ name = "Max Speed + Zero-Lag Preset", callback = function()
	S.mineDelay, S.multiMine, S.autoPace, S.essInstant, S.noVfx, S.sellDelay = 0, 50, false, true, true, 0
	F.setHideBlocks(true)
	if (F.attr("PPNoVfx", false) == true) ~= true then R.Act:FireServer("Vfx") end
	R.Setting:FireServer("Fx", 0)
	W:Notify({ title = "Max Speed", content = "0s mine/sell, 50 burst, Hidden Blocks, Instant Hop, and Server FX=0 enabled!" })
end })

T.Farm:CreateSection({ name = "Glide & Movement", collapsible = true, collapsed = true, flag = "SecGlide" })
T.Farm:CreateToggle({ name = "Surface Glide Roam", flag = "FlyRoam", value = true, callback = function(v) S.flyRoam = v end })
U.GlideRow = T.Farm:CreateGroup({ direction = "row" })
U.GlideRow:CreateSlider({ name = "Glide Speed", flag = "FlySpeed", range = { 40, 200 }, increment = 5, value = 95, suffix = " s/s", callback = function(v) S.flySpeed = v end })
U.GlideRow:CreateSlider({ name = "Glide Height", flag = "FlyHeight", range = { 2, 12 }, increment = 0.5, value = 4, suffix = " st", callback = function(v) S.flyHeight = v end })
T.Farm:CreateSlider({ name = "Move / Hop Delay", flag = "MoveDelay", range = { 0.05, 0.80 }, increment = 0.05, value = 0.25, suffix = "s", callback = function(v) S.moveDelay = v end })

T.Farm:CreateSection({ name = "Selling & Mine Reset" })
U.SellGrid = T.Farm:CreateGroup({ direction = "row" })
U.SellL = U.SellGrid:CreateGroup({ direction = "column" })
U.Sell = U.SellL:CreateToggle({ name = "Auto Sell", flag = "AutoSell", value = true, callback = function(v) S.sell = v end })
U.SellFull = U.SellL:CreateToggle({ name = "Sell When Full", flag = "AutoSellFull", value = true, callback = function(v) S.sellFull = v end })
U.Reset = U.SellL:CreateToggle({ name = "Auto Reset", flag = "AutoReset", value = false, callback = function(v) S.reset = v end })
U.SellR = U.SellGrid:CreateGroup({ direction = "column" })
U.SellR:CreateSlider({ name = "Sell Interval", flag = "SellDelay", range = { 0, 15 }, increment = 0.05, value = 0, suffix = "s", callback = function(v) S.sellDelay = v end })
U.SellR:CreateSlider({ name = "Full Bag Slots", flag = "SellFullSlots", range = { 10, 36 }, increment = 1, value = 20, suffix = " slots", callback = function(v) S.sellFullSlots = v end })
U.SellR:CreateSlider({ name = "Reset Threshold", flag = "ResetPct", range = { 0, 50 }, increment = 5, value = 10, suffix = "%", callback = function(v) S.resetPct = v end })
T.Farm:CreateDropdown({ name = "Wilderness Sell Method", flag = "WildSellMode", options = { "Step to Signs + Sell", "Remote Signs (No Move)" }, value = "Step to Signs + Sell", callback = function(v) S.wildSellMode = F.pick1(v, "Step to Signs + Sell") end })
T.Farm:CreateButton({ name = "Sell Wilderness Signs Now", callback = function() F.sellWildSigns(true) end })

T.Farm:CreateSection({ name = "Plot Clearer & Auto Tool" })
U.ClrInfo = T.Farm:CreateText({ name = "Plot Clear Status", text = "Idle | Cleared: 0 | Whitelist: Grass, Stone, Cobble" })
T.Farm:CreateDropdown({ name = "Clear Mode", flag = "ClrMode", options = K.clrModeOpts, value = "Reach Aura", callback = function(v) S.clrMode = F.pick1(v, "Reach Aura"); S.clrCell = nil end })
U.ClrGrid = T.Farm:CreateGroup({ direction = "row" })
U.ClrL = U.ClrGrid:CreateGroup({ direction = "column" })
U.ClrL:CreateToggle({ name = "Auto Tool Switch", flag = "AutoToolSwitch", value = true, callback = function(v) S.autoTool = v end })
U.ClrL:CreateToggle({ name = "Auto Clear Plot", flag = "ClrOn", value = false, callback = function(v) S.clrOn = v; S.clrCell = nil end })
U.ClrL:CreateToggle({ name = "Break Grass", flag = "ClrGrass", value = true, callback = function(v) S.clrGrass = v end })
U.ClrL:CreateToggle({ name = "Break Stone", flag = "ClrStone", value = true, callback = function(v) S.clrStone = v end })
U.ClrR = U.ClrGrid:CreateGroup({ direction = "column" })
U.ClrR:CreateToggle({ name = "Break Cobble", flag = "ClrCobble", value = true, callback = function(v) S.clrCobble = v end })
U.ClrR:CreateToggle({ name = "Protect Chests/Farms", flag = "ClrProtect", value = true, callback = function(v) S.clrProtect = v end })
U.ClrR:CreateToggle({ name = "Ignore Under Feet", flag = "ClrSkipUnder", value = true, callback = function(v) S.clrSkipUnder = v end })
U.ClrR:CreateToggle({ name = "Break Dirt/Gravel", flag = "ClrDirtGravel", value = false, callback = function(v) S.clrDirt = v; S.clrGravel = v end })
U.ClrSRow = T.Farm:CreateGroup({ direction = "row" })
U.ClrSRow:CreateSlider({ name = "Break Pulse", flag = "ClrDelay", range = { 0.02, 0.25 }, increment = 0.01, value = 0.05, suffix = "s", callback = function(v) S.clrDelay = v end })
U.ClrSRow:CreateSlider({ name = "Aura Burst", flag = "ClrBurst", range = { 1, 6 }, increment = 1, value = 3, suffix = " blks", callback = function(v) S.clrBurst = v end })

U.ProgGrid = T.Prog:CreateGroup({ direction = "row" })
U.ProgL = U.ProgGrid:CreateGroup({ direction = "column" })
U.ProgL:CreateSection({ name = "Ranks & Prestige" })
U.Rankup = U.ProgL:CreateToggle({ name = "Auto Rankup", flag = "AutoRankup", value = true, forgetState = true, callback = function(v) S.rankup = v; if v then F.tryRankup() end end })
U.ProgL:CreateToggle({ name = "Best Mine Auto", flag = "AutoMineSelect", value = true, callback = function(v) S.mineSelect = v; if v then F.selectBestMine() end end })
U.Prestige = U.ProgL:CreateToggle({ name = "Auto Prestige", flag = "AutoPrestige", value = true, forgetState = true, callback = function(v) S.prestige = v; if v then F.tryPrestige() end end })
U.ProgL:CreateToggle({ name = "Bank Extra (Prestige)", flag = "BankPrestige", value = true, callback = function(v) S.bankPrestige = v end })
U.ProgL:CreateToggle({ name = "Auto Master / Ascend", flag = "MasterAuto", value = false, callback = function(v) S.masterAuto = v end })
U.ProgR = U.ProgGrid:CreateGroup({ direction = "column" })
U.ProgR:CreateSection({ name = "Pickaxe, Mine & Pets" })
U.PickUp = U.ProgR:CreateToggle({ name = "Pick Upgrades (All)", flag = "AutoPickUp", value = false, callback = function(v) S.pickUp = v end })
U.PickPres = U.ProgR:CreateToggle({ name = "Pick Prestige", flag = "AutoPickPres", value = true, forgetState = true, callback = function(v) S.pickPres = v end })
U.MineUp = U.ProgR:CreateToggle({ name = "Mine Upgrades", flag = "AutoMineUp", value = false, callback = function(v) S.mineUp = v end })
U.MineSize = U.ProgR:CreateToggle({ name = "Mine Size", flag = "AutoMineSize", value = false, callback = function(v) S.mineSize = v end })
U.ProgR:CreateToggle({ name = "Auto Best Pet", flag = "BestPetAuto", value = false, callback = function(v) S.bestPetAuto = v; if v then F.equipBestPet() end end })

T.Prog:CreateSection({ name = "Buy Selected Pet (Tokens)" })
T.Prog:CreateDropdown({ name = "Select Pet", flag = "PetBuyTarget", options = K.petOpts, value = K.petOpts[#K.petOpts], callback = function(v)
	S.tmpNm = F.pick1(v, "")
	if K.petMap[S.tmpNm] then S.petSelKey = K.petMap[S.tmpNm]; S.petSelName = S.tmpNm end
end })
U.PetRow = T.Prog:CreateGroup({ direction = "row" })
U.PetRow:CreateToggle({ name = "Auto Buy Pet", flag = "PetAutoBuy", value = false, callback = function(v) S.petAutoBuy = v; if v then F.buySelectedPet(false) end end })
U.PetRow:CreateButton({ name = "Buy Selected Pet Now", callback = function()
	S.tmpBought, S.tmpOk = F.buySelectedPet(true)
	W:Notify({ title = "Pets", content = S.tmpOk and ("Purchased: " .. S.tmpBought) or (S.tmpBought or "Select a Token pet first.") })
end })
T.Prog:CreateSection({ name = "BlackMarket Auto-Buy" })
U.BmRow = T.Prog:CreateGroup({ direction = "row" })
U.BmRow:CreateToggle({ name = "Auto Buy BlackMarket", flag = "AutoBmBuy", value = false, callback = function(v) S.bmAutoBuy = v; if v then F.tryBmBuy(false) end end })
U.BmRow:CreateButton({ name = "Buy Next BM Item", callback = function()
	S.tmpBought = F.tryBmBuy(true)
	W:Notify({ title = "BlackMarket", content = S.tmpBought and ("Purchased: " .. S.tmpBought) or "No selected BM item ready." })
end })
T.Prog:CreateDropdown({ name = "BlackMarket Items", multiSelect = true, options = K.bmOpts, value = S.bmBuyNames, placeholder = "Select BM items", flag = "BmBuyTargets", callback = F.applyBmList })

T.Prog:CreateSection({ name = "Bank Safe & Passive" })
U.BankInfo = T.Prog:CreateText({ name = "Bank Status", text = "Bank: $0 | Next Prestige: - | Pet: -" })
U.BankRow = T.Prog:CreateGroup({ direction = "row" })
U.BankRow:CreateButton({ name = "Deposit All", callback = function() F.bankOp("deposit", "all") end })
U.BankRow:CreateButton({ name = "Withdraw All", callback = function() F.bankOp("withdraw", "all") end })
U.BankRow:CreateButton({ name = "Deposit Extra", callback = function()
	S.tmpEx = math.floor(F.ls("Coins") - F.prestigePrice(F.attr("Prestige", 0) + 1))
	if S.tmpEx > 0 then F.bankOp("deposit", S.tmpEx) else W:Notify({ title = "Bank", content = "No extra coins above next prestige cost." }) end
end })
U.MinRow = T.Prog:CreateGroup({ direction = "row" })
U.Minions = U.MinRow:CreateToggle({ name = "Sell Minions", flag = "AutoMinions", value = false, callback = function(v) S.minions = v end })
U.MinRow:CreateToggle({ name = "Upgrade Minions", flag = "AutoMinionUp", value = false, callback = function(v) S.minionUp = v end })
U.MinRow:CreateToggle({ name = "Contracts", flag = "AutoContracts", value = false, callback = function(v) S.contractsAuto = v end })
U.MinRow:CreateToggle({ name = "Auto Welcome", flag = "WelcomeAuto", value = true, callback = function(v) S.welcomeAuto = v end })

T.Prog:CreateSection({ name = "Essence Shop Auto-Buy", collapsible = true, collapsed = true, flag = "SecEssShop" })
U.EssInfo = T.Prog:CreateText({ name = "Essence Status", text = "Essence: 0 | Finder: 0/10 | Speed: 0m | Tokens: 0m" })
U.EssRow = T.Prog:CreateGroup({ direction = "row" })
U.EssAuto = U.EssRow:CreateToggle({ name = "Auto Buy Essence", flag = "AutoEssBuy", value = false, callback = function(v)
	S.essAutoBuy = v
	if v and S.essReady then table.clear(S.essSkip); S.lastEssBuy = 0; S.essPending = nil; F.tryEssBuy() end
end })
U.EssRow:CreateToggle({ name = "Cap Boosts <15m", flag = "EssBoostCap", value = true, callback = function(v)
	S.essBoostCap = v; table.clear(S.essSkip); S.lastEssBuy = 0
end })
U.EssPick = T.Prog:CreateDropdown({ name = "Essence Shop Items", multiSelect = true, options = K.essOpts, value = S.essBuyNames, placeholder = "Select Essence items", flag = "EssBuyTargets", callback = F.applyEssList })
T.Prog:CreateButton({ name = "Buy Next Essence Item", callback = function()
	S.tmpBought, S.tmpOk = F.tryEssBuy(true)
	W:Notify({ title = "Essence Shop", content = S.tmpOk and ("Purchased: " .. S.tmpBought) or (S.tmpBought and ("Rejected: " .. S.tmpBought) or "No selected item ready.") })
end })

T.Prog:CreateSection({ name = "Void Shop Auto-Buy (Upcoming)", collapsible = true, collapsed = true, flag = "SecVoidShop" })
U.VoidInfo = T.Prog:CreateText({ name = "Void Status", text = "Open: false | Shards: 0 | Finder: 0/10" })
U.VoidRow = T.Prog:CreateGroup({ direction = "row" })
U.VoidRow:CreateToggle({ name = "Auto Buy Void", flag = "AutoVoidBuy", value = false, callback = function(v)
	S.voidAutoBuy = v; if v then table.clear(S.voidSkip); S.lastVoidBuy = 0; S.voidPending = nil; F.tryVoidBuy() end
end })
U.VoidRow:CreateToggle({ name = "Cap Boosts <15m", flag = "VoidBoostCap", value = true, callback = function(v)
	S.voidBoostCap = v; table.clear(S.voidSkip); S.lastVoidBuy = 0
end })
T.Prog:CreateDropdown({ name = "Void Shop Items", multiSelect = true, options = K.voidOpts, value = S.voidBuyNames, placeholder = "Select Void items", flag = "VoidBuyTargets", callback = F.applyVoidList })

T.Prog:CreateSection({ name = "Traveling Merchant", collapsible = true, collapsed = true, flag = "SecMerch" })
U.MerchInfo = T.Prog:CreateText({ name = "Merchant Status", text = "Away | Next visit check..." })
U.MerchRow = T.Prog:CreateGroup({ direction = "row" })
U.MerchRow:CreateToggle({ name = "Auto Buy Merchant", flag = "AutoMerch", value = false, callback = function(v) S.merchAuto = v; if v then F.tryMerchant() end end })
U.MerchRow:CreateToggle({ name = "Cap Boosts <15m", flag = "MerchCap", value = true, callback = function(v) S.merchCap = v end })
T.Prog:CreateDropdown({ name = "Merchant Boosts", multiSelect = true, options = K.merchOpts, value = S.merchBuyNames, placeholder = "Select boosts", flag = "MerchTargets", callback = F.applyMerchList })

T.PvP:CreateSection({ name = "Combat Assist (Manual Movement)" })
U.PvPGrid = T.PvP:CreateGroup({ direction = "row" })
U.PvPL = U.PvPGrid:CreateGroup({ direction = "column" })
U.PvPL:CreateToggle({ name = "Auto Combat", flag = "AutoPvP", value = false, callback = function(v) S.pvp = v; if not v then S.pvpTarget = nil end end })
U.PvPL:CreateToggle({ name = "Auto Block", flag = "PvPBlock", value = true, callback = function(v) S.pvpBlock = v end })
U.PvPL:CreateToggle({ name = "Auto Heal", flag = "AutoHeal", value = true, callback = function(v) S.autoHeal = v end })
U.PvPR = U.PvPGrid:CreateGroup({ direction = "column" })
U.PvPR:CreateSlider({ name = "Attack Range", flag = "PvPRange", range = { 5, 10.2 }, increment = 0.2, value = 10, suffix = " st", callback = function(v) S.pvpRange = v end })
U.PvPR:CreateSlider({ name = "Attack Cooldown", flag = "PvPDelay", range = { 0.2, 0.8 }, increment = 0.05, value = 0.5, suffix = "s", callback = function(v) S.pvpDelay = v end })
U.PvPR:CreateSlider({ name = "Heal Below %", flag = "HealHp", range = { 20, 95 }, increment = 5, value = 60, suffix = "%", callback = function(v) S.healHp = v end })
T.PvP:CreateSection({ name = "World Mobs & Bosses (Spawners / Wild / End)" })
U.MobRow = T.PvP:CreateGroup({ direction = "row" })
U.MobRow:CreateToggle({ name = "Mob Aura", flag = "AutoMobAura", value = false, callback = function(v) S.mobAura = v; if not v and not S.mobChase then S.mobTarget = nil end end })
U.MobRow:CreateToggle({ name = "Chase Mobs", flag = "AutoMobChase", value = false, callback = function(v) S.mobChase = v; if not v and not S.mobAura then S.mobTarget = nil end end })
T.PvP:CreateSlider({ name = "Mob Chase Range", flag = "MobRange", range = { 20, 220 }, increment = 10, value = 120, suffix = " st", callback = function(v) S.mobRange = v end })
T.PvP:CreateSection({ name = "Wilderness Loot & Actions", collapsible = true, collapsed = true, flag = "SecLoot" })
U.LootRow = T.PvP:CreateGroup({ direction = "row" })
U.AutoLoot = U.LootRow:CreateToggle({ name = "Auto Sell Loot", flag = "AutoLoot", value = false, callback = function(v) S.autoLoot = v end })
U.LootRow:CreateToggle({ name = "Step-Collect", flag = "LootStep", value = false, callback = function(v) S.lootStep = v end })
U.GPvP = T.PvP:CreateGroup({ direction = "row" })
U.GPvP:CreateButton({ name = "Go to Wilderness", callback = function() if F.hrp() then F.walkTo(F.hrp(), K.wildPos - Vector3.new(0, 3.53, 0)) end end })
U.GPvP:CreateButton({ name = "Throw Ender Pearl", callback = function()
	S.tmpPS = F.findSlot(function(s) return s.id == "ender_pearl" and 1 or nil end)
	if S.tmpPS then
		F.withInvLock(function()
			if S.tmpPS > 9 then F.move(S.tmpPS, 5); task.wait(0.04); S.tmpPS = 5 end
			F.sel(S.tmpPS); R.Combat:FireServer("pearl", (R.CS.eyeCFrame or G.Cam.CFrame).LookVector)
		end)
	end
end })

U.DunInfo = T.Dun:CreateText({ name = "Dungeon Run", text = "Idle | Credits: 0 | Equipped: - / -" })
T.Dun:CreateSection({ name = "Run Control" })
U.DunGrid = T.Dun:CreateGroup({ direction = "row" })
U.DunL = U.DunGrid:CreateGroup({ direction = "column" })
U.DunL:CreateToggle({ name = "Auto Dungeons", flag = "DunAuto", value = false, callback = function(v) S.dunAuto = v end })
U.DunL:CreateToggle({ name = "Wave Combat", flag = "DunFarm", value = false, callback = function(v) S.dunFarm = v end })
U.DunL:CreateToggle({ name = "Hover Mobs", flag = "DunHover", value = true, callback = function(v) S.dunHover = v end })
U.DunL:CreateToggle({ name = "Auto Portal", flag = "DunPortal", value = true, callback = function(v) S.dunPortal = v end })
U.DunR = U.DunGrid:CreateGroup({ direction = "column" })
U.DunR:CreateSlider({ name = "Hover Height", flag = "DunHoverY5", range = { 5, 13 }, increment = 0.5, value = 11, suffix = " st", callback = function(v) S.dunHoverY = v end })
U.DunR:CreateSlider({ name = "Attack Cooldown", flag = "DunDelay5", range = { 0.03, 0.35 }, increment = 0.01, value = 0.05, suffix = "s", callback = function(v) S.dunDelay = v end })
U.DunR:CreateSlider({ name = "Heal Below %", flag = "DunHealHp", range = { 30, 95 }, increment = 5, value = 75, suffix = "%", callback = function(v) S.dunHealHp = v end })
U.GDun = T.Dun:CreateGroup({ direction = "row" })
U.GDun:CreateButton({ name = "Create Run", callback = function() R.Dungeon:FireServer("Create", "starter") end })
U.GDun:CreateButton({ name = "Start Now", callback = function() R.Dungeon:FireServer("Item", "Start") end })
U.GDun:CreateButton({ name = "Buy Portal", callback = function() R.Dungeon:FireServer("Buy", "portal") end })
U.GDun:CreateButton({ name = "Leave", callback = function() R.Dungeon:FireServer("Leave") end })
U.GDun:CreateButton({ name = "Shop & Buy", callback = function()
	S.lastDunShop = 0; R.Dungeon:FireServer("Shop")
	task.delay(0.4, function() if S.alive then S.lastDunShop = 0; F.dunShopStep() end end)
end })
T.Dun:CreateSection({ name = "Co-Op Party", collapsible = true, collapsed = true, flag = "SecDunCoop" })
U.SyncInfo = T.Dun:CreateText({ name = "Dungeon Co-Op", text = "Co-Op Peers: 0 | Role: Auto" })
U.DunCRow = T.Dun:CreateGroup({ direction = "row" })
U.DunCRow:CreateToggle({ name = "Co-Op Party", flag = "DunCoop", value = true, callback = function(v) S.dunCoop = v; F.syncStep(true) end })
U.DunCRow:CreateToggle({ name = "Split Targets", flag = "SyncSplit", value = true, callback = function(v) S.syncSplit = v end })
T.Dun:CreateSection({ name = "Armory, Upgrades & Supplies", collapsible = true, collapsed = true, flag = "SecDunShop" })
U.DunSGrid = T.Dun:CreateGroup({ direction = "row" })
U.DunSL = U.DunSGrid:CreateGroup({ direction = "column" })
U.DunSL:CreateToggle({ name = "Auto Gear", flag = "DunGear", value = false, callback = function(v) S.dunGear = v end })
U.DunSL:CreateToggle({ name = "Auto Upgrades", flag = "DunUp", value = false, callback = function(v) S.dunUp = v end })
U.DunSR = U.DunSGrid:CreateGroup({ direction = "column" })
U.DunSR:CreateToggle({ name = "Auto Supplies", flag = "DunSup", value = true, callback = function(v) S.dunSup = v end })
U.DunSR:CreateToggle({ name = "Auto Rewards", flag = "DunRew", value = false, callback = function(v) S.dunRew = v end })
T.Dun:CreateDropdown({ name = "Credit Reward Target", flag = "DunRewKey", options = K.dunRewOpts, value = "None", callback = function(v) S.dunRewKey = F.pick1(v, "None") end })

U.RkInfo = T.Reap:CreateText({ name = "Reaper Status", text = "Idle | Souls: 0 | Soul Keys: 0" })
T.Reap:CreateSection({ name = "Reaper King Controls" })
T.Reap:CreateDropdown({ name = "Difficulty", flag = "RkDiff", options = K.rkDiffOpts, value = K.rkDiffOpts[1], callback = function(v)
	S.tmpS = F.pick1(v, K.rkDiffOpts[1]); S.rkDiff = S.tmpS:sub(1, 5) == "Night" and 2 or (S.tmpS:sub(1, 5) == "Death" and 3 or 1)
end })
T.Reap:CreateDropdown({ name = "Weapon Mode", flag = "RkMode", options = K.rkModeOpts, value = K.rkModeOpts[1], callback = function(v) S.rkMode = F.pick1(v, K.rkModeOpts[1]) end })
U.RkGrid = T.Reap:CreateGroup({ direction = "row" })
U.RkL = U.RkGrid:CreateGroup({ direction = "column" })
U.RkL:CreateToggle({ name = "Auto Reaper", flag = "RkAuto", value = false, callback = function(v) S.rkAuto = v end })
U.RkL:CreateToggle({ name = "Auto Fight", flag = "RkFarm", value = true, callback = function(v) S.rkFarm = v end })
U.RkL:CreateToggle({ name = "Skip Cutscenes", flag = "RkSkip", value = true, callback = function(v) S.rkSkip = v end })
U.RkR = U.RkGrid:CreateGroup({ direction = "column" })
U.RkR:CreateToggle({ name = "Co-Op Party", flag = "RkCoop", value = true, callback = function(v) S.rkCoop = v; F.syncStep(true) end })
U.RkR:CreateToggle({ name = "Always Crit", flag = "RkCrit", value = true, callback = function(v) S.rkAlwaysCrit = v end })
U.RkR:CreateToggle({ name = "Auto SignUp", flag = "RkSignUp", value = false, callback = function(v) S.rkSignUp = v end })
U.GRk = T.Reap:CreateGroup({ direction = "row" })
U.GRk:CreateButton({ name = "Create Co-Op", callback = function() S.bfMode = "rk"; R.BossFight:FireServer("Create") end })
U.GRk:CreateButton({ name = "Join Solo", callback = function() R.Reaper:FireServer("Solo", S.rkDiff) end })
U.GRk:CreateButton({ name = "Skip Cutscene", callback = function() R.Reaper:FireServer("Skip") end })
U.GRk:CreateButton({ name = "Leave Boss", callback = function() R.Reaper:FireServer("Leave") end })
U.GRk:CreateButton({ name = "Souls Shop UI", callback = function() if R.CS.openKitFrame then R.CS.openKitFrame("SoulsShop") end end })

U.BossInfo = T.Boss:CreateText({ name = "Boss Status", text = "Dragon Rev: -" })
U.BossR = T.Boss:CreateGroup({ direction = "column" })
U.BossR:CreateSection({ name = "Void Dragon (End Fight)" })
U.BossR:CreateToggle({ name = "Auto Dragon", flag = "EndAuto", value = false, callback = function(v) S.endAuto = v end })
U.BossR:CreateToggle({ name = "Co-Op Party", flag = "EndCoop", value = true, callback = function(v) S.endCoop = v; F.syncStep(true) end })
U.BossR:CreateToggle({ name = "Auto Fight", flag = "EndFarm", value = true, callback = function(v) S.endFarm = v end })
U.BossR:CreateButton({ name = "Create Dragon Co-Op", callback = function() S.bfMode = "end"; R.BossFight:FireServer("Create") end })
U.BossR:CreateButton({ name = "Join Void Dragon", callback = function() R.BossFight:FireServer("Solo") end })
U.BossR:CreateButton({ name = "Leave / Boss UI", callback = function() if S.endRun then R.BossFight:FireServer("Leave") elseif R.CS.openKitFrame then R.CS.openKitFrame("BossFight") end end })

T.Inv:CreateSection({ name = "Player Vault Spawners" })
U.PvInfo = T.Inv:CreateText({ name = "Vault Status", text = "Idle | Target: Auto (PV 1-4)" })
T.Inv:CreateDropdown({ name = "Vault Target", flag = "PvMode", options = K.pvModeOpts, value = "Auto (PV 1-4)", callback = function(v) S.pvMode = F.pick1(v, "Auto (PV 1-4)") end })
U.PvRow = T.Inv:CreateGroup({ direction = "row" })
U.PvRow:CreateToggle({ name = "Auto Vault Spawners", flag = "PvAuto", value = false, callback = function(v) S.pvAuto = v; if v then task.spawn(F.pvStep, false) end end })
U.PvRow:CreateToggle({ name = "Keep Gear Fixed", flag = "PvKeepGear", value = true, callback = function(v) S.pvKeepGear = v end })
U.PvRow:CreateButton({ name = "Vault & Sort Now", callback = function() task.spawn(F.pvStep, true) end })

T.Inv:CreateSection({ name = "Chest Auto-Sell" })
T.Inv:CreateDropdown({ name = "Chest Sell Mode", flag = "ChestMode", options = K.chestModeOpts, value = "Wand + Fallback", callback = function(v) S.chestMode = F.pick1(v, "Wand + Fallback"); table.clear(S.chestSkip) end })
T.Inv:CreateDropdown({ name = "Check Interval", flag = "ChestTimer", options = K.chestTimerOpts, value = "15s", callback = function(v) S.chestDelay = K.chestTimers[F.pick1(v, "15s")] or 15 end })
U.ChestRow = T.Inv:CreateGroup({ direction = "row" })
U.ChestSell = U.ChestRow:CreateToggle({ name = "Chest Auto-Sell", flag = "AutoChestSell", value = false, callback = function(v) S.chestSell = v end })
U.ChestRow:CreateToggle({ name = "Include Ores", flag = "ChestSellOres", value = false, callback = function(v) S.chestOres = v; table.clear(S.chestSkip) end })
U.ChestRow:CreateButton({ name = "Sell Chests Now", callback = function() task.spawn(F.sellChestDrops, true) end })
T.Inv:CreateSection({ name = "Shop, AH & Equip" })
U.InvGrid = T.Inv:CreateGroup({ direction = "row" })
U.InvL = U.InvGrid:CreateGroup({ direction = "column" })
U.ShopSell = U.InvL:CreateToggle({ name = "ShopSell Drops", flag = "AutoShopSell", value = false, callback = function(v) S.shopSell = v; if v then F.sellShopDrops() end end })
U.InvL:CreateToggle({ name = "AH Sell Gear", flag = "AutoAHSell", value = false, callback = function(v) S.ahSell = v end })
U.InvR = U.InvGrid:CreateGroup({ direction = "column" })
U.AutoArmor = U.InvR:CreateToggle({ name = "Auto Armor", flag = "AutoArmor", value = false, callback = function(v) S.autoArmor = v end })
U.AutoSort = U.InvR:CreateToggle({ name = "Auto Sort", flag = "AutoSort", value = false, callback = function(v) S.autoSort = v end })
T.Inv:CreateInput({ name = "AH Sell Price", flag = "AHPrice", value = "5000", placeholder = "e.g. 5000 or 10k", callback = function(v) if tostring(v):match("^%S+$") then S.ahPrice = tostring(v) end end })
U.GInv = T.Inv:CreateGroup({ direction = "row" })
U.GInv:CreateButton({ name = "Sell Drops", callback = F.sellShopDrops })
U.GInv:CreateButton({ name = "Collect AH", callback = function() R.Act:FireServer("AH", "collect") end })
U.GInv:CreateButton({ name = "Sort & Equip", callback = function() F.equipBestArmor(); F.sortInventory() end })
U.GInv:CreateButton({ name = "Drop Junk Gear", callback = function() F.cleanOrSellGear(true) end })

T.Rew:CreateSection({ name = "Keys, Wheel, Kits & Pouches" })
U.RewGrid = T.Rew:CreateGroup({ direction = "row" })
U.RewL = U.RewGrid:CreateGroup({ direction = "column" })
U.Keys = U.RewL:CreateToggle({ name = "Open Keys", flag = "AutoKeys", value = false, callback = function(v) S.keys = v; if v then F.openAllKeys() end end })
U.Rewards = U.RewL:CreateToggle({ name = "Auto Rewards", flag = "AutoRewards", value = false, callback = function(v) S.rewards = v; if v then F.tryRewards() end end })
U.RewR = U.RewGrid:CreateGroup({ direction = "column" })
U.Kits = U.RewR:CreateToggle({ name = "Auto Kits", flag = "AutoKits", value = false, callback = function(v) S.kits = v; if v then F.tryKits() end end })
U.UseItems = U.RewR:CreateToggle({ name = "Use Pouches/XP", flag = "AutoUseItems", value = false, callback = function(v) S.useItems = v end })
U.G2 = T.Rew:CreateGroup({ direction = "row" })
U.G2:CreateButton({ name = "Open All Keys Now", callback = F.openAllKeys })
U.G2:CreateButton({ name = "Spin All Wheel Now", callback = F.spinAllWheel })
U.G2:CreateButton({ name = "Claim Kits Now", callback = function() S.tmpPk = S.kits; S.kits = true; F.tryKits(); S.kits = S.tmpPk end })

T.Misc:CreateSection({ name = "Appearance & Theme" })
T.Misc:CreateDropdown({ name = "GUI Theme", flag = "PPTheme", options = K.themeOpts, value = "Obsidian Prism", callback = function(v)
	S.tmpTh = K.themes[F.pick1(v, "Obsidian Prism")]
	if S.tmpTh and W.ChangeTheme then pcall(function() W:ChangeTheme(S.tmpTh) end) end
end })
T.Misc:CreateSection({ name = "Optimization & AFK" })
U.MiscGrid = T.Misc:CreateGroup({ direction = "row" })
U.MiscL = U.MiscGrid:CreateGroup({ direction = "column" })
U.MiscL:CreateToggle({ name = "Anti-AFK", flag = "AntiAFK", value = true, callback = function(v) S.antiAfk = v end })
U.MiscL:CreateToggle({ name = "Auto Rejoin", flag = "AutoRejoin", value = true, callback = function(v) S.autoRejoin = v end })
U.MiscR = U.MiscGrid:CreateGroup({ direction = "column" })
U.NoVfx = U.MiscR:CreateToggle({ name = "No Ability VFX (Server FX=0)", flag = "NoVfx", value = false, callback = function(v)
	S.noVfx = v
	if (F.attr("PPNoVfx", false) == true) ~= v then R.Act:FireServer("Vfx") end
	R.Setting:FireServer("Fx", v and 0 or 33)
end })
U.MiscR:CreateToggle({ name = "No 3D Render", flag = "No3D", value = false, forgetState = true, callback = function(v)
	S.no3d = v; G.Run:Set3dRenderingEnabled(not v)
end })
T.Misc:CreateDivider({ text = "Session" })
T.Misc:CreateButton({ name = "Unload Script", callback = function() if E._PP_STOP then E._PP_STOP() end end })

U.autoToggles = { U.Mine, U.Sell, U.SellFull, U.Reset, U.Rankup, U.Prestige, U.PickUp, U.PickPres, U.MineUp, U.MineSize, U.Minions, U.Keys, U.Rewards, U.UseItems, U.ShopSell, U.ChestSell, U.AutoArmor, U.AutoSort }
F.initCaches()
R.Dungeon:FireServer("Shop")
if S.mineSelect then F.selectBestMine() end
S.startCoins = F.ls("Coins")
F.conn(G.LP.Idled, function()
	if S.antiAfk then
		G.VU:CaptureController()
		G.VU:ClickButton2(Vector2.zero)
	end
end)
F.conn(G.LP:GetAttributeChangedSignal("RankCost"), F.tryRankup)
F.conn(G.LP:GetAttributeChangedSignal("RankIndex"), function() F.tryRankup(); F.selectBestMine() end)
F.conn(G.LP:GetAttributeChangedSignal("MineLetter"), F.selectBestMine)
F.conn(G.LP:GetAttributeChangedSignal("Prestige"), function()
	if S.prestige or S.masterAuto then F.closeAutoUI(1.8, true) end
	F.selectBestMine(); F.bankStep(); F.tryRankup()
end)
F.conn(G.LP:GetAttributeChangedSignal("Master"), function()
	if S.masterAuto then F.closeAutoUI(1.8, true) end
	F.selectBestMine(); F.bankStep(); F.tryRankup()
end)
F.conn(G.LP:GetAttributeChangedSignal("Ascension"), function()
	if S.masterAuto then F.closeAutoUI(1.8, true) end
	F.selectBestMine(); F.bankStep(); F.tryRankup()
end)
F.conn(G.LP:GetAttributeChangedSignal("Bank"), function()
	U.Bank:Set(F.attr("Bank", 0))
	if S.bankState == "depositing" and math.max(0, math.floor(tonumber(F.attr("Bank", 0)) or 0)) > S.bankPreVal then F.bankFireCb() end
	if S.bankWithdraw and F.attr("Bank", 0) <= 0 then S.bankWithdraw = false; S.bankState = "idle"; S.bankTargetP = nil end
end)
F.conn(G.RS.PPPrison:GetAttributeChangedSignal("AdminMine"), F.adminMineCheck)
if R.CS.Changed and R.CS.Changed.Event then
	F.conn(R.CS.Changed.Event, function(k)
		if k == "inventory" and not S.dunRun and not S.rkRun and not S.endRun then
			if S.sell or (S.sellFull and F.invCount() >= math.min(34, S.sellFullSlots)) then
				F.sellFast(os.clock())
			end
		end
	end)
end
F.conn(R.Essence.OnClientEvent, function(a, v)
	if a == "Bought" then
		S.essBoughtKey, S.essBoughtAt = v, os.clock()
		if S.essPending == v then S.essPending = nil end
		if v then S.essSkip[v] = nil end
		S.lastEssBuy = 0
	end
end)
if R.VoidMine then
	F.conn(R.VoidMine.OnClientEvent, function(a, v)
		if a == "Bought" then
			S.voidBoughtKey, S.voidBoughtAt = v, os.clock()
			if S.voidPending == v then S.voidPending = nil end
			if v then S.voidSkip[v] = nil end
			S.lastVoidBuy = 0
		end
	end)
end
if R.Welcome then
	F.conn(R.Welcome.OnClientEvent, function(data)
		if S.welcomeAuto and type(data) == "table" and type(data.minions) == "table" and (tonumber(data.minions.worth) or 0) > 0 and not data.minions.sold then
			task.delay(0.5, function() if S.alive and S.welcomeAuto then R.Welcome:FireServer("Sell"); F.closeAutoUI(1.2) end end)
		end
	end)
end
task.delay(1.0, function()
	if not S.alive then return end
	S.essReady = true
	if S.essAutoBuy then S.lastEssBuy = 0 end
	S.mine, S.rankup, S.prestige, S.pickPres = true, true, true, true
	pcall(function() U.Mine:Set(true) end)
	pcall(function() U.Rankup:Set(true) end)
	pcall(function() U.Prestige:Set(true) end)
	pcall(function() U.PickPres:Set(true) end)
	S.mine, S.rankup, S.prestige, S.pickPres = true, true, true, true
	F.adminMineCheck()
	if not S.adminActive then F.goToSelectedMine() end
	F.tryRankup()
	F.tryPrestige()
end)
F.conn(K.deathFolder.ChildRemoved, function(drop)
	if S.autoLoot and not S.dunRun and not S.rkRun and not S.endRun then
		local hrp = F.hrp()
		local toPos = drop:GetAttribute("To")
		if hrp and typeof(toPos) == "Vector3" and (toPos - hrp.Position).Magnitude <= 25 then
			task.defer(F.sell)
		end
	end
end)
F.conn(G.GS.ErrorMessageChanged, function(msg)
	if S.autoRejoin and S.alive and type(msg) == "string" and #msg > 0 then
		task.delay(3, function() pcall(function() G.TS:TeleportToPlaceInstance(game.PlaceId, game.JobId, G.LP) end) end)
	end
end)
F.conn(G.LP:WaitForChild("leaderstats"):WaitForChild("Coins").Changed, function(v)
	U.Coins:Set(v)
	F.tryRankup()
	F.tryPrestige()
end)
F.conn(G.LP.leaderstats:WaitForChild("Blocks").Changed, function(v)
	U.Blocks:Set(v)
	F.tryPrestige()
end)
F.conn(G.Run.Heartbeat, function()
	if not S.alive then return end
	pcall(function()
		if S.rkRun then S.pvpTarget = nil; F.reaperStep(); return end
		if S.endRun then S.pvpTarget = nil; F.endStep(); return end
		if S.dunRun then S.pvpTarget = nil; F.dunStep(); return end
		if S.pvp then F.pvpStep() else S.pvpTarget = nil end
		F.worldMobStep()
		if S.mine then F.mineStep() end
		if S.clrOn then F.plotClearStep() elseif S.autoTool then F.autoToolStep() end
	end)
end)
F.spawn(function()
	while S.alive do
		pcall(function()
			local now = os.clock()
			F.syncStep(false)
			if not S.dunRun and not S.rkRun and not S.endRun and not S.bfLobby then
				if (S.sell and now - S.lastSell >= math.max(0.015, S.sellDelay)) or (S.sellFull and F.invCount() >= math.min(34, S.sellFullSlots) and now - S.lastSell >= 0.03) then
					F.sell(false)
				end
				if S.rankup then F.tryRankup() end
				if S.prestige or S.masterAuto or S.bankState ~= "idle" or S.bankWithdraw then F.tryPrestige() end
				if S.reset and not F.wantWild() and S.mineMode ~= "Essence" and S.mineMode ~= "Void" and S.mineMode ~= "Admin" and not S.adminActive and F.attr("InSpawn", false) == false and now - S.lastReset >= 3 and S.blockCount <= math.max(5, S.resetPct * 14) then
					R.Act:FireServer("MineReset")
					S.lastReset = now
				end
			end
		end)
		task.wait(0.04)
	end
end)
F.spawn(function()
	while S.alive do
		pcall(function()
			local now = os.clock()
			if S.minions and now - S.lastMinion >= 10 and F.ls("Blocks") >= 100000 then
				R.Minion:FireServer("sellall", 1)
				F.closeAutoUI(1.4)
				S.lastMinion = now
			end
			if S.minionUp and now - S.lastMinionUp >= 15 then
				S.lastMinionUp = now
				F.tryMinionUp()
			end
			if S.contractsAuto and now - S.lastContract >= 30 then
				S.lastContract = now
				for ci = 1, 3 do R.ContractSync:FireServer("Claim", ci) end
				R.ContractSync:FireServer("Claim", "bonus")
			end
			if S.bestPetAuto then F.equipBestPet() end
			if S.petAutoBuy and now - S.lastPetBuy >= 3 then F.buySelectedPet(false) end
			if S.bmAutoBuy and now - S.lastBmBuy >= 5 then F.tryBmBuy(false) end
			if S.merchAuto and now - S.lastMerch >= 4 then F.tryMerchant() end
			if S.essAutoBuy and (S.essPending or now - S.lastEssBuy >= 0.9) then F.tryEssBuy() end
			if S.voidAutoBuy and G.RS.PPPrison:GetAttribute("VoidOpen") == true and (S.voidPending or now - S.lastVoidBuy >= 0.9) then F.tryVoidBuy() end
			F.adminMineCheck()
			F.tryPrestige()
			if S.rankup then F.tryRankup() elseif S.mineSelect then F.selectBestMine() end
			if (S.rewards or S.keys) and now - S.lastReward >= 3 then F.tryRewards(); S.lastReward = now end
			if (S.pickUp or S.pickPres or S.mineUp or S.mineSize) and now - S.lastUp >= 0.5 then F.tryUpgrades(); S.lastUp = now end
			if S.kits and now - S.lastKit >= 30 then F.tryKits(); S.lastKit = now end
			if not S.dunRun and not S.rkRun and not S.endRun and not S.bfLobby and not S.pvpTarget and not S.mobTarget and now - S.lastInv >= 2 then
				if S.useItems then F.tryUseItems() end
				if S.autoArmor then F.equipBestArmor() end
				if S.shopSell then F.sellShopDrops() end
				if S.ahSell and F.attr("InPvP", false) == false then F.cleanOrSellGear(false); R.Act:FireServer("AH", "collect") end
				if S.autoSort then F.sortInventory() end
				if S.chestSell and now - S.lastChest >= S.chestDelay then F.sellChestDrops(false) end
				if S.pvAuto and not S.pvBusy and not S.chestBusy and F.hasSpawners() and now - S.lastPv >= 4 then task.spawn(F.pvStep, false) end
				S.lastInv = now
			end
			F.dunShopStep()
			F.dunAutoLoop()
			F.reaperAutoLoop()
			if S.rkRun then
				U.RkInfo:Set(string.format("Boss: %s | Goal: %s | HP: %s/%s | Souls: %s",
					tostring(S.rkRun.state), tostring(S.rkRun.goal or "-"), F.fmt(S.rkRun.hp or 0), F.fmt(S.rkRun.maxHp or 0), F.fmt(F.attr("ReaperSouls", 0))))
			else
				U.RkInfo:Set(string.format("Idle | Open: %s | Souls: %s | Soul Keys: %d",
					tostring(G.RS.PPPrison:GetAttribute("ReaperKingOpen") == true), F.fmt(F.attr("ReaperSouls", 0)), F.attr("SoulKeys", 0)))
			end
			if S.endRun then
				U.BossInfo:Set(string.format("Dragon: %s | Crystals: %d/%d | HP: %s/%s",
					tostring(S.endRun.phase), S.endRun.crystals or 0, S.endRun.crystalsTotal or 10, F.fmt(S.endRun.hp or 0), F.fmt(S.endRun.maxHp or 0)))
			else
				U.BossInfo:Set(string.format("Dragon Rev: %s | Void Open: %s",
					tostring(G.RS.PPPrison:GetAttribute("DragonRevealed") == true), tostring(G.RS.PPPrison:GetAttribute("VoidOpen") == true)))
			end
			if S.dunRun then
				U.DunInfo:Set(string.format("Phase: %s | Wave %d (Zone %d) | Mobs:%d Souls:%d/%d | Alive:%d/%d",
					tostring(S.dunRun.phase), S.dunRun.wave or 0, S.dunRun.zone or 1, S.dunRun.mobs or 0, S.dunRun.souls or 0, S.dunRun.portalCost or 50, S.dunRun.alive or 1, S.dunRun.total or 1))
			else
				U.DunInfo:Set(string.format("Idle | Credits: %s | Equipped: %s / %s",
					F.fmt((S.dunShop and S.dunShop.credits) or F.attr("DungeonCredits", 0)),
					tostring(S.dunShop and S.dunShop.gearUse and S.dunShop.gearUse.weapons or "iron_sword"),
					tostring(S.dunShop and S.dunShop.gearUse and S.dunShop.gearUse.armor or "none")))
			end
			local pn = {}
			for _, d in pairs(S.syncPeers) do pn[#pn + 1] = d.n end
			S.tmpPtxt = string.format("Co-Op Peers: %d%s | Sync: %s (%s)%s", #pn, #pn > 0 and (" [" .. table.concat(pn, ", ") .. "]") or "", S.syncOn and "ON" or "OFF", tostring(S.syncRole), #S.syncPickList > 0 and (" | Selected: " .. table.concat(S.syncPickList, ", ")) or " | Targets: All")
			U.SyncInfo:Set(S.tmpPtxt)
			U.SyncDash:Set(S.tmpPtxt)
			S.tmpSrv, S.tmpBagTxt = workspace:GetServerTimeNow(), ""
			for _, ek in ipairs(S.essBuyList) do
				S.tmpIt = R.EssShop.byKey[ek]
				if S.tmpIt and S.tmpIt.item and not F.essCanFit(S.tmpIt.item) then S.tmpBagTxt = " | BAG FULL" break end
			end
			U.EssInfo:Set(string.format("Essence: %s | Finder: %d/10 | Spd: %dm | Tok: %dm | Keys(A/M): %d/%d%s",
				F.fmt(F.attr("EssenceNow", 0)), F.attr("EssFinder", 0), math.floor(F.attr("MineSpeedLeft", 0) / 60),
				math.floor(F.attr("TokenBoostLeft", 0) / 60), R.EssShop.left(G.LP, "ancient", S.tmpSrv), R.EssShop.left(G.LP, "mythical", S.tmpSrv), S.tmpBagTxt))
			U.VoidInfo:Set(string.format("Open: %s | Shards: %s | Finder: %d/10 | Keys(A/M): %d/%d",
				tostring(G.RS.PPPrison:GetAttribute("VoidOpen") == true), F.fmt(F.attr("VoidNow", 0)), F.attr("VoidFinder", 0),
				R.VoidShop.left(G.LP, "ancient", S.tmpSrv), R.VoidShop.left(G.LP, "mythical", S.tmpSrv)))
			S.tmpME = tonumber(G.RS.PPPrison:GetAttribute("MerchantEnds")) or 0
			U.MerchInfo:Set(S.tmpME > S.tmpSrv and string.format("ACTIVE | Leaves in %dm %ds", math.floor((S.tmpME - S.tmpSrv) / 60), math.floor((S.tmpME - S.tmpSrv) % 60)) or "Away | Waiting for visit")
			S.tmpP = F.attr("Prestige", 0)
			S.tmpPk = F.prestigePrice(S.tmpP + 1)
			S.tmpPetOff = math.floor((1 - (R.PetList.off and R.PetList.off(G.LP) or 1)) * 100 + 0.5)
			U.Bank:Set(F.attr("Bank", 0))
			U.BankInfo:Set(string.format("Bank: $%s | Next P%d: $%s (%d%% pet off) | Safe: %s",
				F.fmt(F.attr("Bank", 0)), S.tmpP + 1, F.fmt(S.tmpPk), S.tmpPetOff, S.bankState))
			U.Rate:Set(math.floor(math.max(0, F.ls("Coins") - S.startCoins) / math.max(0.05, (now - S.startTime) / 60)))
			U.ClrInfo:Set(string.format("%s | Cleared: %d | Floor: %d | Protect: %d", S.clrOn and S.clrMode or "Idle", S.clrBroke, S.plotFloorN, S.plotProtectN))
			U.Info:Set(string.format("Rank %s (P%d M%d A%d) | Mine %s | Pick %d | Pet %s | Bag %d/36 | Ess %s",
				tostring(F.attr("Rank", "A")), S.tmpP, R.Prestige.master(G.LP), R.Prestige.ascension(G.LP), tostring(R.MineMixes.letter(F.attr("MineLetter", 1))),
				F.attr("PickLevel", 1), tostring(F.attr("PetOn", "-")), F.invCount(), F.fmt(F.attr("EssenceNow", 0))))
		end)
		task.wait(1)
	end
end)
E._PP = { S = S, F = F, W = W, T = T }
function E._PP_STOP()
	S.alive = false
	F.setHideBlocks(false)
	G.Run:Set3dRenderingEnabled(true)
	for _, c in ipairs(S.conns) do pcall(function() c:Disconnect() end) end
	for _, t in ipairs(S.threads) do pcall(task.cancel, t) end
	table.clear(S.conns)
	table.clear(S.threads)
	table.clear(S.blocks)
	table.clear(S.blockPos)
	table.clear(S.prioBlocks)
	table.clear(S.blockHits)
	table.clear(S.minedAt)
	table.clear(S.badBlk)
	table.clear(S.nearBatch)
	table.clear(S.myChests)
	table.clear(S.chestSkip)
	table.clear(S.plotFloor)
	table.clear(S.plotPlaced)
	table.clear(S.plotProtect)
	table.clear(S.plotSigns)
	S.clrCell = nil
	S.pvBusy = false
	table.clear(S.deathDrops)
	table.clear(S.groundDrops)
	table.clear(S.dunMobs)
	table.clear(S.worldMobs)
	table.clear(S.dunHitAt)
	table.clear(S.dunIFrame)
	table.clear(S.dunHpCache)
	table.clear(S.dunShots)
	table.clear(S.syncPeers)
	table.clear(S.syncPeersByName)
	table.clear(S.syncPick)
	table.clear(S.syncPickList)
	table.clear(S.essSkip)
	table.clear(S.voidSkip)
	table.clear(S.merchSkip)
	table.clear(S.clrQueue)
	S.essPending = nil
	S.voidPending = nil
	S.merchPending = nil
	S.bankWithdraw = false
	S.bankState = "idle"
	S.bankTargetP = nil
	S.bankCb = nil
	S.adminActive = false
	S.amRaw = nil
	S.amInfo = nil
	S.essReady = false
	if type(writefile) == "function" then pcall(writefile, "_pp_sync_" .. G.LP.UserId .. ".json", "{}") end
	S.mobTarget = nil
	S.lastPrio = nil
	S.mineAnchor = nil
	S.dunRun = nil
	S.bfLobby = nil
	S.dunShop = nil
	S.rkRun = nil
	S.rkState = nil
	S.rkModel = nil
	S.endRun = nil
	S.endState = nil
	S.endModel = nil
	S.dunBody = nil
	S.dunMov = nil
	pcall(function() W:Destroy() end)
	E._PP = nil
	E._PP_STOP = nil
end

