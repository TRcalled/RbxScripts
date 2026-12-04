local SCRIPT_VERSION = "3.8.0"
local TARGET_PLACE_ID = 89346234653070

if not game:IsLoaded() then
    game.Loaded:Wait()
end
if game.PlaceId ~= TARGET_PLACE_ID then
    return
end

local envGlobal: { [string]: any } = (type(getgenv) == "function" and getgenv()) or {}
if type(envGlobal._AutoFishCleanup) == "function" then
    pcall(envGlobal._AutoFishCleanup)
end

local Svc = {
    Players = game:GetService("Players"),
    VirtualUser = game:GetService("VirtualUser"),
    ReplicatedStorage = game:GetService("ReplicatedStorage"),
    RunService = game:GetService("RunService"),
    Collection = game:GetService("CollectionService"),
    Http = game:GetService("HttpService"),
    Gui = game:GetService("GuiService"),
    CoreGui = game:GetService("CoreGui"),
    Lighting = game:GetService("Lighting"),
    Teleport = game:GetService("TeleportService"),
}

local LocalPlayer = Svc.Players.LocalPlayer
while not LocalPlayer do
    task.wait()
    LocalPlayer = Svc.Players.LocalPlayer
end

if type(envGlobal._AntiAFKState) == "table" then
    envGlobal._AntiAFKState.Active = false
end
local AntiAFKState = { Active = true, Interval = 120 }
envGlobal._AntiAFKState = AntiAFKState

local function sendAntiAFKPulse()
    pcall(function()
        Svc.VirtualUser:CaptureController()
        Svc.VirtualUser:ClickButton2(Vector2.zero)
    end)
end

task.spawn(function()
    while AntiAFKState.Active do
        task.wait(AntiAFKState.Interval)
        if not AntiAFKState.Active then
            break
        end
        sendAntiAFKPulse()
    end
end)

local PlayerGui = LocalPlayer:WaitForChild("PlayerGui", 10)

local THEME = {
    WindowColor = ColorSequence.new(Color3.fromRGB(0, 0, 0), Color3.fromRGB(8, 8, 8)),
    ShadowColor = Color3.fromRGB(0, 0, 0),
    SurfaceStroke = Color3.fromRGB(58, 58, 58),
    LiveAnimation = true,
    TitlingColor = Color3.fromRGB(255, 255, 255),
    ContentColor = Color3.fromRGB(232, 232, 232),
    ElementTextHoverColor = Color3.fromRGB(255, 255, 255),
    ActionColor = Color3.fromRGB(215, 215, 215),
    TabColor = Color3.fromRGB(255, 255, 255),
    TabBackground = ColorSequence.new(Color3.fromRGB(64, 64, 64), Color3.fromRGB(30, 30, 30)),
    TabStroke = ColorSequence.new(Color3.fromRGB(235, 235, 235), Color3.fromRGB(105, 105, 105)),
    ElementGradient = ColorSequence.new(Color3.fromRGB(10, 10, 10), Color3.fromRGB(16, 16, 16)),
    ElementTransparency = 0.06,
    ElementStroke = Color3.fromRGB(38, 38, 38),
    ElementStrokeTransparency = 0.35,
    ElementStrokeHover = Color3.fromRGB(220, 220, 220),
    ElementStrokeHoverTransparency = 0.12,
    StatBackground = Color3.fromRGB(10, 10, 10),
    AccentColor = Color3.fromRGB(235, 235, 235),
    AccentStroke = Color3.fromRGB(255, 255, 255),
    AccentGlow = 0.55,
    SliderBackground = Color3.fromRGB(14, 14, 14),
    SliderBackgroundHover = Color3.fromRGB(24, 24, 24),
    SliderProgress = ColorSequence.new(Color3.fromRGB(175, 175, 175), Color3.fromRGB(255, 255, 255)),
    SliderStroke = Color3.fromRGB(72, 72, 72),
    SliderHandle = Color3.fromRGB(255, 255, 255),
    ToggleTrack = Color3.fromRGB(24, 24, 24),
    ToggleKnobOff = Color3.fromRGB(110, 110, 110),
    DropdownHighlight = Color3.fromRGB(56, 56, 56),
    FieldBackground = Color3.fromRGB(6, 6, 6),
    FieldGlow = Color3.fromRGB(210, 210, 210),
    PlaceholderColor = Color3.fromRGB(120, 120, 120),
}

local CONST = {
    DEFAULT_MINIGAME = { StartingProgress = 0.4, MinSecondsPerTap = 0.06, AutoSecondsPerTap = 0.1 },
    DEFAULT_FISH_XP = {
        Common = 5,
        Uncommon = 8,
        Rare = 15,
        Epic = 30,
        Mythic = 120,
        Secret = 600,
        Supremacy = 3000,
        Primordial = 8000,
    },
    DEFAULT_PLAYTIME_QUESTS = {
        { Minutes = 5, Coin = 25000 },
        { Minutes = 10, Coin = 50000 },
        { Minutes = 15, Coin = 75000 },
        { Minutes = 30, Coin = 150000 },
        { Minutes = 45, Coin = 200000 },
        { Minutes = 60, Coin = 300000 },
        { Minutes = 90, Coin = 400000 },
        { Minutes = 120, Coin = 600000 },
        { Minutes = 180, Coin = 900000 },
        { Minutes = 240, Coin = 1200000 },
        { Minutes = 300, Coin = 1600000 },
        { Minutes = 360, Coin = 2000000 },
        { Minutes = 480, Coin = 3500000 },
        { Minutes = 720, Coin = 4000000 },
    },
    DEFAULT_MAZE_MIN_SECONDS = { Easy = 6, Medium = 12, Hard = 20, Extreme = 30, Nightmare = 30 },
    DEFAULT_CHALLENGE_MIN = { Easy = 5, Medium = 8, Hard = 12, Extreme = 16, Nightmare = 20 },
    DEFAULT_WEATHER_PRICES = { Rain = 40000000, Storm = 75000000, Meteor = 125000000, Winter = 220000000 },
    RARITIES_ORDERED = { "Common", "Uncommon", "Rare", "Epic", "Mythic", "Secret", "Supremacy", "Primordial" },
    AUTO_FAV_MIN_RANK = {
        ["Off"] = 99,
        ["Primordial Only"] = 8,
        ["Supremacy+"] = 7,
        ["Secret+"] = 6,
        ["Mythic+"] = 5,
    },
    ENHANCE_RANK = {
        LuckI = 1,
        LuckII = 2,
        LuckIII = 3,
        SecretMasterI = 4,
        SecretMasterII = 5,
        SecretMasterIII = 6,
        SupremacyMasterI = 7,
        SupremacyMasterII = 8,
        SupremacyMasterIII = 9,
        PrimordialMasterI = 10,
        PrimordialMasterII = 11,
        PrimordialMasterIII = 12,
    },
    ENHANCE_TARGETS = {
        ["SecretMaster I+"] = 4,
        ["SecretMaster III+"] = 6,
        ["SupremacyMaster I+"] = 7,
        ["SupremacyMaster III+"] = 9,
        ["PrimordialMaster I+"] = 10,
        ["PrimordialMaster III"] = 12,
    },
    BLESS_CODES = {
        ["None"] = 0,
        ["Blessing I (3 Az)"] = 101,
        ["Blessing II (6 Az)"] = 102,
        ["Blessing III (12 Az)"] = 103,
    },
    RESERVE_MAP = {
        ["0 (Spend All)"] = 0,
        ["10M"] = 10000000,
        ["50M"] = 50000000,
        ["100M"] = 100000000,
        ["350M"] = 350000000,
        ["850M"] = 850000000,
    },
    AUTO_SELL_MAX_RANK = {
        ["Common Only"] = 1,
        ["Keep Rare+"] = 2,
        ["Keep Epic+"] = 3,
        ["Keep Mythic+"] = 4,
        ["Keep Secret+"] = 5,
        ["Keep Supremacy+"] = 6,
    },
    MAZE_TIMING_EXTRA = {
        ["Instant (+0.08s)"] = 0.08,
        ["Turbo (+0.35s)"] = 0.35,
        ["Safe (+0.9s)"] = 0.9,
    },
    DEXTER_PRESETS = {
        ["Azure Crystal (8 Secret)"] = { "Azure" },
        ["Verdant Crystal (3 Sup + 200M)"] = { "Verdant" },
        ["Amethyst Crystal (8 Sup + 2 Ver + 335M)"] = { "Amethyst" },
        ["Crystals (Am -> Ver -> Az)"] = { "Amethyst", "Verdant", "Azure" },
        ["Enhance Tickets (Enh3 -> Enh1)"] = { "Enhance3", "Enhance1" },
        ["Coffee Tickets (Sig -> Lucky -> Fort)"] = { "CoffeeSignature", "CoffeeLucky", "CoffeeFortune" },
        ["Celestial Egg (2 Am + 300M)"] = { "EggCelestial" },
        ["Best Crystals + Tickets"] = { "Amethyst", "Verdant", "Azure", "Enhance3", "Enhance1", "CoffeeSignature", "CoffeeLucky" },
    },
    STANDBY_AREAS = {
        "Crystal Hollow (Default)",
        "Current Spot (No TP)",
        "Frosthaven",
        "Everwinter",
        "Sore Kraken Island",
        "Moonveil Bridge",
        "Captain's Paradise",
        "Saujana Sanctuary",
        "Saujana Serenity",
        "Saujana Beach",
        "Nocturne Cave Celestra",
        "Crimson Volcano Thalvyra",
    },
    NPC_POSITIONS = {
        SellFish = Vector3.new(-16945.44140625, 3951.434326171875, -3616.546630859375),
        Fellicia = Vector3.new(-17306.89453125, 3964.056884765625, -3306.010009765625),
        Honeymoon = Vector3.new(-15983.029296875, 3934.513671875, -3623.4814453125),
        Kapten = Vector3.new(-16425.119140625, 4039.66943359375, -3339.495361328125),
        Voidwalker = Vector3.new(-16274.9150390625, 4197.279296875, -2799.8125),
        Aqualith = Vector3.new(-17035.93359375, 3956.458740234375, -3653.16259765625),
        Dexter = Vector3.new(-16359.66796875, 4112.57763671875, -2972.414794921875),
        Yubae = Vector3.new(-17367.16015625, 4585.15380859375, -2052.412109375),
        Audy = Vector3.new(-16442.75390625, 4229.71484375, -2689.032470703125),
        Belle = Vector3.new(-17415.28125, 4633.849609375, -1726.3948974609375),
        Floryn = Vector3.new(-17134.18359375, 4635.81494140625, -1740.9678955078125),
        Renjana = Vector3.new(-17530.5625, 4804.63134765625, -1538.1707763671875),
        AstriNova = Vector3.new(-16974.005859375, 4832.9814453125, -1252.5606689453125),
        Ryota = Vector3.new(-16629.580078125, 3773.1123046875, -4189.32373046875),
    },
    FROSTHAVEN_SHORE_CF = CFrame.new(-17173.4941, 4606.84766, -1877.8822, 0.971019328, 0, 0.238999933, 0, 1, 0, -0.238999933, 0, 0.971019328),
    PERSONAL_BOOST_IDS = { "Coin", "Exp", "Supremacy", "Primordial" },
    FPS_ATTRS = {
        "HideTitles",
        "HideOtherTitles",
        "HidePlayers",
        "DisableEffects",
        "DisableBlur",
        "DisableShadow",
        "HideOwnPet",
        "HideOtherPets",
        "HideWarPowerNotif",
        "HideLuckUI",
    },
    RARITY_RANK = {
        Common = 1,
        Uncommon = 2,
        Rare = 3,
        Epic = 4,
        Mythic = 5,
        Secret = 6,
        Supremacy = 7,
        Primordial = 8,
    },
    RARITY_COLORS = {
        Mythic = 0xFF6048,
        Secret = 0xFFD65A,
        Supremacy = 0xFF48D6,
        Primordial = 0x1DFFB0,
        Galatama = 0x38BDF8,
        Crystal = 0x2DD4BF,
        Magnet = 0x818CF8,
        Report = 0xD4D4D8,
        Alert = 0xEF4444,
        Resume = 0x22C55E,
        Coffee = 0xD97706,
        Quest = 0xF59E0B,
        Event = 0xFF8CC3,
        Afk = 0xA855F7,
        Market = 0x34D399,
    },
    NOTIFY_RARITIES = { Mythic = true, Secret = true, Supremacy = true, Primordial = true },
    CLOSE_KEYWORDS = { "close", "ok", "okay", "claim", "continue", "confirm", "dismiss", "exit", "skip", "done" },
    MODAL_POPUP_GUIS = {
        LevelUpUI = true,
        UpdateLogUI = true,
        BoostEventIntro = true,
        VipJoinNotifyUI = true,
        GalatamaResult = true,
        UnlockBanner = true,
        PrimordialRodWarn = true,
        QuestReminder = true,
        GiftRevealUI = true,
        WelcomeLetterUI = true,
        MajestyWelcomeUI = true,
        LevelNotifUI = true,
    },
    MUSIC_GENRES = { "All Mix", "Indonesia", "English", "DJ", "Japanese", "Philippines", "Malaysia", "Java" },
    COFFEE_DEFAULT_LIMIT = 5,
    COFFEE_MEMBER_LIMIT = 12,
    COFFEE_ORDER = { "SaujanaSignature", "LuckyShot", "FortuneBrew" },
    COFFEE_DEFAULT_COSTS = {
        FortuneBrew = { Cost = { Mythic = 28 }, MemberCost = { Mythic = 18 } },
        LuckyShot = { Cost = { Secret = 12 }, MemberCost = { Secret = 6 } },
        SaujanaSignature = { Cost = { Supremacy = 3 }, MemberCost = { Supremacy = 1 } },
    },
    COFFEE_NAMES = { ["Fortune Brew"] = true, ["Lucky Shot"] = true, ["Saujana Signature"] = true },
    ADVENTURE_QUEST_CHECKS = {
        Boat = function()
            return LocalPlayer:GetAttribute("NpcTalkedBoatkeeper") == true
        end,
        Clan = function()
            local cid = LocalPlayer:GetAttribute("ClanId")
            return (type(cid) == "string" and cid ~= "") or LocalPlayer:GetAttribute("ClanQuestDone") == true
        end,
        Forge = function()
            return (tonumber(LocalPlayer:GetAttribute("RodEnhanceCount")) or 0) >= 1
                or LocalPlayer:GetAttribute("RodAscended") == true
        end,
        Honeymoon = function()
            return LocalPlayer:GetAttribute("HoneymoonQuestDone") == true
        end,
        Nocturne = function()
            return LocalPlayer:GetAttribute("NpcTalkedRevano") == true
        end,
        CrystalHollow = function()
            return LocalPlayer:GetAttribute("NpcTalkedTono") == true
        end,
        Market = function()
            return LocalPlayer:GetAttribute("NpcTalkedNana") == true
        end,
        Coffee = function()
            return LocalPlayer:GetAttribute("CoffeeQuestDone") == true
                or (tonumber(LocalPlayer:GetAttribute("CoffeeQuestStep")) or 0) >= 3
        end,
        Crimson = function()
            return LocalPlayer:GetAttribute("CrimsonUnlocked") == true
        end,
        Snow = function()
            return LocalPlayer:GetAttribute("SnowWarmed") == true
                or (tonumber(LocalPlayer:GetAttribute("SnowStep")) or 0) >= 5
        end,
        VoidForge = function()
            return (tonumber(LocalPlayer:GetAttribute("PrimordialForgeCount")) or 0) >= 1
        end,
        SoreKraken = function()
            return (tonumber(LocalPlayer:GetAttribute("SoreKrakenStep")) or 0) >= 4
        end,
        Frosthydra = function()
            return LocalPlayer:GetAttribute("FrosthydraUnlocked") == true
                or (tonumber(LocalPlayer:GetAttribute("FrostStep")) or 0) >= 9
        end,
    },
    CRYSTAL_HOLLOW_POS = Vector3.new(-17102, 4109, -2699),
    BLOCKED_FX_GUIS = {
        FishFxGui = true,
        CelestraVignette = true,
        ThalvyraVignette = true,
        SoreKrakenVignette = true,
        FrosthydraVignette = true,
        SoreKrakenHitFx = true,
        FrosthydraHitFx = true,
        SoreAmuletFx = true,
        AstriNovaSmiteFx = true,
        FrostPermitReveal = true,
        FlorynLaugh = true,
        PyroObtainedFx = true,
        PyroGuardText = true,
        YubaeScold = true,
        PyroWarnCard = true,
        SnowColdFx = true,
        PyroCollectFx = true,
        SoreJewelFx = true,
        CoinGainFxUI = true,
        WeatherFlash = true,
        SoreKrakenSignArt = true,
        ThalvyraSignArt = true,
        FrosthydraSignArt = true,
        PrimordialCinema = true,
        SupremacyCinema = true,
        FirstCatchUI = true,
    },
    BLUR_FX_NAMES = {
        LevelUpBlur = true,
        SaujanaCoffeeBlur = true,
        VipBenefitsBlur = true,
        UpdateLogBlur = true,
        LemonadeGraphicsBlur = true,
        PrimordialCinemaCC = true,
        SupremacyCinemaCC = true,
        RegaliaGrade = true,
    },
    WORKSPACE_FX_NAMES = {
        SoreKrakenPreview = true,
        FrosthydraPreview = true,
        CrystalCatch = true,
        PyroGhost = true,
        JewelGhost = true,
        RegaliaFx = true,
        XmasTreeFx = true,
        ClashFx = true,
        ViviNewSlash = true,
        ViviShatter = true,
        ViviSpirit = true,
    },
    CAMERA_FX_NAMES = {
        WeatherRain = true,
        WeatherWind = true,
        WeatherSnow = true,
        WeatherMeteors = true,
        FrostpireGlowFx = true,
        PyroGhost = true,
        JewelGhost = true,
    },
    RENDER_STEPS_FX = {
        "PrimordialCinemaCam",
        "SupremacyCinemaCam",
        "FrosthydraShake",
        "AstriNovaShake",
        "SoreKrakenShake",
    },
    CONFIG_LIST = {
        "FishConfig",
        "FishAreaConfig",
        "RodConfig",
        "RodSkinConfig",
        "BaitConfig",
        "RodEnhanceConfig",
        "RodAscensionConfig",
        "PrimordialForgeConfig",
        "PrimordialRodCheck",
        "LevelConfig",
        "DailyQuestConfig",
        "WeeklyQuestConfig",
        "AdventureConfig",
        "DailyLoginConfig",
        "EventConfig",
        "CelestraConfig",
        "ThalvyraConfig",
        "SoreKrakenConfig",
        "FrosthydraConfig",
        "FrosthydraStories",
        "SnowGateConfig",
        "GalatamaConfig",
        "LocationConfig",
        "CrystalConfig",
        "AqualithConfig",
        "DexterConfig",
        "CoffeeConfig",
        "WeatherConfig",
        "MazeChallengeConfig",
        "AfkConfig",
        "MarketConfig",
        "BoostEventConfig",
        "ServerBoostDisplay",
    },
    PRIMORDIAL_ORDER = { "Frosthydra", "SoreKraken", "Thalvyra", "Celestra" },
    PRIMORDIAL_SPOTS = {
        Frosthydra = {
            Key = "Frosthydra",
            Name = "Frosthydra",
            Priority = 4,
            CfgName = "FrosthydraConfig",
            StateName = "FrosthydraState",
            NotifUI = "FrosthydraNotifUI",
            UnlockAttr = "FrosthydraUnlocked",
            CaughtAttr = "FrosthydraCaught",
            PreferRod = "Frosthydra Rod",
            AreaPart = "Frosthydra Area",
            SignPart = "Frosthydra UI",
            PreviewFolder = "FrosthydraAssets",
            PreviewModel = "Frosthydra Preview",
            MinKg = 1550,
            RequiresPrimordialRod = true,
            RequiresPyrostone = true,
            CFrame = CFrame.new(-17315.4795, 4809.61963, -1202.31323, 0.996401548, 0, -0.0847583786, 0, 1, 0, 0.0847583786, 0, 0.996401548),
            CachedCFrame = nil,
        },
        SoreKraken = {
            Key = "SoreKraken",
            Name = "Sore Kraken",
            Priority = 3,
            CfgName = "SoreKrakenConfig",
            StateName = "SoreKrakenState",
            NotifUI = "SoreKrakenNotifUI",
            UnlockAttr = "SoreKrakenUnlocked",
            CaughtAttr = "SoreKrakenCaught",
            PreferRod = "Sore Kraken Rod",
            AreaPart = "SoreKrakenArea",
            MinKg = 1000,
            CFrame = CFrame.new(-16547.748, 3776.079, -4804.017, 0.3007, 0, 0.9537, 0, 1, 0, -0.9537, 0, 0.3007),
        },
        Thalvyra = {
            Key = "Thalvyra",
            Name = "Thalvyra",
            Priority = 2,
            CfgName = "ThalvyraConfig",
            StateName = "ThalvyraState",
            NotifUI = "ThalvyraNotifUI",
            UnlockAttr = "CrimsonUnlocked",
            CaughtAttr = "ThalvyraCaught",
            PreferRod = "Thalvyra Rod",
            AreaPart = "CrimsonVolcanoArea",
            MinKg = 900,
            CFrame = CFrame.new(-16408.523, 4193.781, -2052.475, 0.7052, 0, -0.7090, 0, 1, 0, 0.7090, 0, 0.7052),
        },
        Celestra = {
            Key = "Celestra",
            Name = "Celestra",
            Priority = 1,
            CfgName = "CelestraConfig",
            StateName = "CelestraState",
            NotifUI = "CelestraNotifUI",
            UnlockAttr = "NpcTalkedRevano",
            CaughtAttr = "CelestraCaught",
            PreferRod = "Celestra Rod",
            AreaPart = "NocturneCaveArea",
            MinKg = 750,
            CFrame = CFrame.new(-16322.375, 3885.807, -2916.187, 0.6414, 0, 0.7672, 0, 1, 0, -0.7672, 0, 0.6414),
        },
    },
}

local Cache: { [string]: any } = {
    Configs = {},
    States = {},
    Fallbacks = {},
    SkinDisplays = nil,
    CoffeeNames = nil,
    CoffeeOrder = nil,
    FishingGui = nil,
    RodContent = nil,
    ItemsFrame = nil,
    GearSummary = nil,
    GearSummaryAt = 0,
    ServerStats = nil,
    ServerStatsAt = 0,
    Npcs = {},
    VipCached = false,
    VipCheckedAt = 0,
    SafeUiContainer = nil,
    CheckedUiContainer = false,
    AnchorLock = nil,
}

do
    local function makeChanceFn(cMin, cMax, lFloor, lCap)
        return function(luck, capOverride)
            local v1 = math.log(lFloor)
            local v2 = math.log(lCap)
            local capVal = math.max(lCap, tonumber(capOverride) or 0)
            local lVal = math.min(math.max(tonumber(luck) or 1, 1), capVal)
            return cMin + (cMax - cMin) * math.max((math.log(lVal) - v1) / (v2 - v1), 0)
        end
    end

    local function attachForceWindow(tbl, getWinFn)
        function tbl.isActive(nowEp)
            local t = nowEp or os.time()
            local f = tonumber(Svc.ReplicatedStorage:GetAttribute(tbl.ForceAttribute)) or 0
            if (f - t) > 0 then
                return true
            end
            return getWinFn(t) ~= nil
        end
        function tbl.secondsLeft(nowEp)
            local t = nowEp or os.time()
            local f = tonumber(Svc.ReplicatedStorage:GetAttribute(tbl.ForceAttribute)) or 0
            if (f - t) > 0 then
                return f - t
            end
            local wEnd = getWinFn(t)
            return wEnd and math.max(0, wEnd - t) or 0
        end
    end

    local nerf = 0.85
    local buffCel, buffTha, buffSk = 1.2, 1.15, 1.1
    local cel = {
        FishName = "Celestra",
        WindowSeconds = 1800,
        CycleSeconds = 7200,
        ChanceMin = 6.12366238e-05 * 0.5 * 1.1 * (2 / 3) * 1.05 * nerf * buffCel,
        ChanceMax = 0.00018345682749999997 * 0.5 * 1.1 * (2 / 3) * 1.05 * nerf * buffCel,
        LuckFloor = 9,
        LuckCap = 70,
        RequireLevel = 80,
        ForceAttribute = "CelestraForceUntil",
    }
    cel.chance = makeChanceFn(cel.ChanceMin, cel.ChanceMax, cel.LuckFloor, cel.LuckCap)
    attachForceWindow(cel, function(t)
        local ph = t % cel.CycleSeconds
        return ph < cel.WindowSeconds and (t - ph + cel.WindowSeconds) or nil
    end)
    Cache.Fallbacks.CelestraConfig = cel

    local thaDiff = 0.6380296631758927 * (0.9 / nerf) * (buffTha / buffCel)
    local tha = {
        FishName = "Thalvyra",
        WindowSeconds = 1800,
        CycleSeconds = 14400,
        Offset = 3600,
        AvoidGap = 120,
        ChanceMin = cel.ChanceMin * thaDiff,
        ChanceMax = cel.ChanceMax * thaDiff,
        LuckFloor = 9,
        LuckCap = 70,
        RequireLevel = 150,
        ForceAttribute = "ThalvyraForceUntil",
    }
    tha.chance = makeChanceFn(tha.ChanceMin, tha.ChanceMax, tha.LuckFloor, tha.LuckCap)
    attachForceWindow(tha, function(t)
        local base = math.floor((t - tha.Offset) / tha.CycleSeconds)
        for i = base - 1, base do
            local st = i * tha.CycleSeconds + tha.Offset
            for _ = 1, 3 do
                local cb = math.floor(st / cel.CycleSeconds)
                local ov = nil
                for j = cb - 1, cb + 1 do
                    local cs = j * cel.CycleSeconds
                    if st < cs + cel.WindowSeconds and cs < st + tha.WindowSeconds then
                        ov = cs + cel.WindowSeconds
                        break
                    end
                end
                if not ov then
                    break
                end
                st = ov + tha.AvoidGap
            end
            if st <= t and t < st + tha.WindowSeconds then
                return st + tha.WindowSeconds
            end
        end
        return nil
    end)
    Cache.Fallbacks.ThalvyraConfig = tha

    local skDiff = 0.34425405010186544 * (0.9 / nerf) * 1.1 * (buffSk / buffCel)
    local sk = {
        FishName = "Sore Kraken",
        WindowSeconds = 1800,
        CycleSeconds = 14400,
        Offset = 10800,
        ChanceMin = cel.ChanceMin * skDiff,
        ChanceMax = cel.ChanceMax * skDiff,
        LuckFloor = 9,
        LuckCap = 70,
        RequireLevel = 300,
        ForceAttribute = "SoreKrakenForceUntil",
    }
    sk.chance = makeChanceFn(sk.ChanceMin, sk.ChanceMax, sk.LuckFloor, sk.LuckCap)
    attachForceWindow(sk, function(t)
        local st = math.floor((t - sk.Offset) / sk.CycleSeconds) * sk.CycleSeconds + sk.Offset
        return (st <= t and t < st + sk.WindowSeconds) and (st + sk.WindowSeconds) or nil
    end)
    Cache.Fallbacks.SoreKrakenConfig = sk

    local fh = {
        FishName = "Frosthydra",
        RequireLevel = 450,
        RodAccess = "Primordial",
        RodAttr = "FrostRodOk",
        RodNames = { "Celestra Rod", "Thalvyra Rod", "Sore Kraken Rod" },
        AreaPart = "Frosthydra Area",
        SignPart = "Frosthydra UI",
        WinterName = "Winter",
        ForceAttribute = "FrosthydraForceUntil",
        UnlockAttr = "FrosthydraUnlocked",
        StepAttr = "FrostStep",
        FedAttr = "FrostFed",
        FeedModeAttr = "FrostFeedMode",
        DailyDoneAttr = "FrostDailyDone",
        StoryAttr = "FrostStory",
        HeardAttr = "FrostHeard",
        SpireAttr = "FrostSpires",
        PenguinCount = 10,
        SpirePrefix = "FROSTSPIRE",
        SpireCount = 5,
        Difficulty = 1 / 12,
        BelleNpc = "Belle Yaw",
        FlorynNpc = "Floryn",
        RenjanaNpc = "Renjana",
        QueenNpc = "Astri Nova",
        Spires = {
            { Fish = { Secret = 20 }, Crystals = {} },
            { Fish = { Secret = 10, Supremacy = 5 }, Crystals = {} },
            { Fish = { Secret = 5 }, Crystals = { Azure = 25 } },
            { Fish = { Supremacy = 5 }, Crystals = { Verdant = 2 } },
            { Fish = { Supremacy = 5 }, Crystals = { Amethyst = 1 } },
        },
    }
    function fh.chance(luck, capOverride)
        return sk.chance(luck, capOverride) * fh.Difficulty
    end
    attachForceWindow(fh, function(t)
        if workspace:GetAttribute("Weather") == fh.WinterName then
            local wEnd = tonumber(workspace:GetAttribute("WeatherEndsAt")) or 0
            return wEnd > t and wEnd or nil
        end
        return nil
    end)
    function fh.parseList(str)
        local res = {}
        for v in string.gmatch(tostring(str or ""), "%d+") do
            local n = tonumber(v)
            if n then
                res[n] = true
            end
        end
        return res
    end
    Cache.Fallbacks.FrosthydraConfig = fh

    Cache.Fallbacks.SnowGateConfig = {
        AreaName = "Frosthaven",
        RequireLevel = 165,
        YubaeNpc = "Yubae",
        AudyNpc = "Audy Valtheris",
        UnlockAttr = "SnowWarmed",
        StepAttr = "SnowStep",
        PyroAttr = "PyroSeconds",
        PyroOwnedAttr = "PyroOwned",
        PyroMaxHours = 30,
        PyroAzurePerHour = 1,
        Crystals = { Azure = 30, Verdant = 1 },
        Fish = { Secret = 5, Supremacy = 2 },
    }

    Cache.Fallbacks.GalatamaConfig = { MinLevel = 50, MinPlayers = 10, TeleportCost = 5000000 }

    local crys = {
        AreaPart = "Saujana Crystal Hollow",
        UnlockLevel = 90,
        TalkAttr = "NpcTalkedTono",
        MagnetMax = 50,
        Order = { "Verdant", "Azure", "Amethyst" },
        Crystals = {
            Verdant = { Id = "Verdant", Name = "Verdant Crystal", Attr = "VerdantCrystals" },
            Azure = { Id = "Azure", Name = "Azure Crystal", Attr = "AzureCrystals" },
            Amethyst = { Id = "Amethyst", Name = "Amethyst Crystal", Attr = "AmethystCrystals" },
        },
    }
    function crys.magnetMult(lv)
        local n = math.floor(tonumber(lv) or 0)
        if n <= 1 then
            return 1
        elseif n <= 10 then
            return 1 + (n - 1) * 0.005
        end
        return 1.045 + (n - 10) * 0.023875
    end
    function crys.magnetCost(nextLv)
        local lv = math.floor(tonumber(nextLv) or 0)
        if lv < 2 or lv > crys.MagnetMax then
            return nil
        end
        if lv <= 10 then
            return { coin = math.floor(10 + (lv - 2) * 90 / 8 + 0.5) * 1000000, crystals = {} }
        end
        local r = (lv % 10 == 0) and 10 or (lv % 10)
        local req = {}
        if lv <= 20 then
            req.Azure = r
        elseif lv <= 30 then
            req.Verdant = r
        elseif lv <= 40 then
            req.Amethyst = r
        elseif lv <= 45 then
            req.Amethyst = 5
        else
            req.Azure, req.Verdant, req.Amethyst = r, r, r
        end
        return { coin = r * 10000000, crystals = req }
    end
    Cache.Fallbacks.CrystalConfig = crys
end

local Cfg = {}

function Cfg.get(name: string)
    if Cache.Configs[name] then
        return Cache.Configs[name]
    end
    local shared = Svc.ReplicatedStorage:FindFirstChild("Shared")
    local cfgFolder = shared and shared:FindFirstChild("Config")
    local mod = cfgFolder and cfgFolder:FindFirstChild(name)
    if mod then
        local okCfg, tbl = pcall(require, mod)
        if okCfg and type(tbl) == "table" then
            Cache.Configs[name] = tbl
            return tbl
        end
    end
    return Cache.Fallbacks[name]
end

function Cfg.sharedMod(name: string)
    if Cache.States[name] then
        return Cache.States[name]
    end
    local shared = Svc.ReplicatedStorage:FindFirstChild("Shared")
    local mod = shared and shared:FindFirstChild(name)
    if mod then
        local okMod, tbl = pcall(require, mod)
        if okMod and type(tbl) == "table" then
            Cache.States[name] = tbl
            return tbl
        end
    end
    return nil
end

function Cfg.minigame()
    local fc = Cfg.get("FishConfig")
    return (fc and type(fc.Minigame) == "table") and fc.Minigame or CONST.DEFAULT_MINIGAME
end

function Cfg.rodSkin()
    local rsc = Cfg.get("RodSkinConfig")
    if rsc and not Cache.SkinDisplays and type(rsc.Skins) == "table" then
        Cache.SkinDisplays = {}
        for k, info in pairs(rsc.Skins) do
            Cache.SkinDisplays[k] = true
            if type(info) == "table" and type(info.Display) == "string" then
                Cache.SkinDisplays[info.Display] = true
            end
        end
    end
    return rsc
end

function Cfg.syncCoffeeCache()
    local cc = Cfg.get("CoffeeConfig")
    if cc and not Cache.CoffeeOrder and type(cc.Coffees) == "table" then
        local names, ordered = {}, {}
        for _, entry in ipairs(cc.Coffees) do
            if type(entry) == "table" and type(entry.Id) == "string" then
                table.insert(ordered, entry)
                if type(entry.Name) == "string" then
                    names[entry.Name] = true
                end
            end
        end
        table.sort(ordered, function(a, b)
            return (tonumber(a.Order) or tonumber(a.Duration) or 0) > (tonumber(b.Order) or tonumber(b.Duration) or 0)
        end)
        local idList = {}
        for _, entry in ipairs(ordered) do
            table.insert(idList, entry.Id)
        end
        if #idList > 0 then
            Cache.CoffeeOrder, Cache.CoffeeNames = idList, names
        end
    end
    return cc
end

local Util = {}

function Util.trim(s)
    return type(s) == "string" and (string.match(s, "^%s*(.-)%s*$") or "") or ""
end

function Util.isValidWebhookUrl(url)
    return string.match(Util.trim(url), "^https?://[%w%.%-]+/api/webhooks/") ~= nil
end

function Util.normalizeGenre(raw)
    if type(raw) ~= "string" then
        return "All Mix"
    end
    local low = string.lower(Util.trim(raw))
    for _, g in ipairs(CONST.MUSIC_GENRES) do
        if string.lower(g) == low then
            return g
        end
    end
    return "All Mix"
end

function Util.serverNow()
    local okT, t = pcall(workspace.GetServerTimeNow, workspace)
    return (okT and type(t) == "number" and t > 100000) and math.floor(t) or os.time()
end

function Util.formatNum(n)
    local num = math.floor((tonumber(n) or 0) + 0.5)
    local f = tostring(math.abs(num)):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
    return num < 0 and ("-" .. f) or f
end

function Util.formatShort(n)
    local v = tonumber(n) or 0
    if v >= 1000000000 then
        return string.format("%.2fB", v / 1000000000)
    elseif v >= 1000000 then
        return string.format("%.2fM", v / 1000000)
    elseif v >= 1000 then
        return string.format("%.1fK", v / 1000)
    end
    return tostring(math.floor(v + 0.5))
end

function Util.formatDur(seconds)
    local secNum = tonumber(seconds)
    if not secNum or secNum ~= secNum or secNum == math.huge then
        return "N/A"
    elseif secNum <= 0 then
        return "Now"
    end
    local total = math.floor(secNum + 0.5)
    local days, hours, mins, secs = math.floor(total / 86400), math.floor((total % 86400) / 3600), math.floor((total % 3600) / 60), total % 60
    if days > 0 then
        return string.format("%dd %dh", days, hours)
    elseif hours > 0 then
        return string.format("%dh %dm", hours, mins)
    elseif mins > 0 then
        return string.format("%dm %ds", mins, secs)
    end
    return string.format("%ds", secs)
end

function Util.formatClock(seconds)
    local total = math.floor(math.max(0, tonumber(seconds) or 0))
    return string.format("%02d:%02d:%02d", math.floor(total / 3600), math.floor((total % 3600) / 60), total % 60)
end

function Util.formatOneIn(prob)
    local pNum = tonumber(prob)
    return (pNum and pNum > 0) and ("1 in " .. Util.formatNum(math.max(1, math.floor((1 / pNum) + 0.5)))) or "N/A"
end

function Util.getExecutorFunc(name)
    local fenv: { [string]: any } = (type(getfenv) == "function" and getfenv()) or {}
    local fn = envGlobal[name] or fenv[name]
    return type(fn) == "function" and fn or nil
end

function Util.canUseContainerInSpawn(target)
    if typeof(target) ~= "Instance" then
        return false
    end
    local finished, passed = false, false
    task.spawn(function()
        passed = pcall(function()
            local sg = Instance.new("ScreenGui")
            sg.Name = "_CapProbe"
            sg.Enabled = false
            sg.Parent = target
            local fr = Instance.new("Frame")
            fr.Name = "_ProbeFrame"
            fr.Parent = sg
            local found = sg:FindFirstChild("_ProbeFrame")
            if found then
                found:Destroy()
            end
            sg:Destroy()
        end) == true
        finished = true
    end)
    local t0 = os.clock()
    while not finished and (os.clock() - t0) < 0.4 do
        task.wait()
    end
    return finished and passed
end

function Util.getSafeUiContainer(forceRefresh)
    if Cache.CheckedUiContainer and not forceRefresh and Cache.SafeUiContainer and Cache.SafeUiContainer.Parent then
        return Cache.SafeUiContainer, (Cache.SafeUiContainer == PlayerGui)
    end
    Cache.CheckedUiContainer = true
    local getHuiFn = Util.getExecutorFunc("gethui")
    if getHuiFn then
        local okH, hui = pcall(getHuiFn)
        if okH and Util.canUseContainerInSpawn(hui) then
            Cache.SafeUiContainer = hui
            return hui, false
        end
    end
    if Util.canUseContainerInSpawn(Svc.CoreGui) then
        Cache.SafeUiContainer = Svc.CoreGui
        return Svc.CoreGui, false
    end
    Cache.SafeUiContainer = PlayerGui
    return PlayerGui, true
end

function Util.fireSignals(signalObj, ...)
    if not signalObj then
        return false
    end
    local fired, args = false, table.pack(...)
    local getConnsFn, fireSigFn = Util.getExecutorFunc("getconnections"), Util.getExecutorFunc("firesignal")
    if getConnsFn then
        local okConns, conns = pcall(getConnsFn, signalObj)
        if okConns and type(conns) == "table" and #conns > 0 then
            for _, conn in ipairs(conns) do
                local okFire = pcall(conn.Fire, conn, table.unpack(args, 1, args.n))
                if not okFire and args.n > 0 then
                    okFire = pcall(conn.Fire, conn)
                end
                if okFire then
                    fired = true
                end
            end
        end
    end
    if not fired and fireSigFn then
        local okSig = pcall(fireSigFn, signalObj, table.unpack(args, 1, args.n))
        if not okSig and args.n > 0 then
            okSig = pcall(fireSigFn, signalObj)
        end
        if okSig then
            fired = true
        end
    end
    return fired
end

function Util.triggerBtn(btn)
    if not btn then
        return
    end
    pcall(function()
        local cx, cy = btn.AbsolutePosition.X + (btn.AbsoluteSize.X / 2), btn.AbsolutePosition.Y + (btn.AbsoluteSize.Y / 2)
        local bIn = {
            UserInputType = Enum.UserInputType.MouseButton1,
            UserInputState = Enum.UserInputState.Begin,
            KeyCode = Enum.KeyCode.Unknown,
            Position = Vector3.new(cx, cy, 0),
            Delta = Vector3.zero,
        }
        Util.fireSignals(btn.MouseButton1Down, cx, cy)
        Util.fireSignals(btn.Activated, bIn, 1)
        Util.fireSignals(btn.MouseButton1Click)
        Util.fireSignals(btn.MouseButton1Up, cx, cy)
        if btn:IsA("GuiButton") then
            pcall(Util.fireSignals, btn.TouchTap, { Vector2.new(cx, cy) })
        end
    end)
end

function Util.isZonePart(inst)
    if not inst or not inst:IsA("BasePart") then
        return false
    end
    if inst.Transparency >= 0.7 or not inst.CanCollide then
        return true
    end
    if inst.Name == "Frosthydra Area" then
        return true
    end
    return inst.Parent ~= nil and inst.Parent.Name == "Location"
end

function Util.buildSolidExclude(extra)
    local exclude = {}
    for _, plr in ipairs(Svc.Players:GetPlayers()) do
        if plr.Character then
            table.insert(exclude, plr.Character)
        end
    end
    local wsLoc = workspace:FindFirstChild("Location")
    if wsLoc then
        table.insert(exclude, wsLoc)
    end
    local fhFolder = workspace:FindFirstChild("FROSTHYDRA")
    local fhZone = fhFolder and fhFolder:FindFirstChild("Frosthydra Area")
    if fhZone then
        table.insert(exclude, fhZone)
    end
    if extra then
        table.insert(exclude, extra)
    end
    return exclude
end

function Util.groundCFrame(rawCF, lookAtPos)
    local exclude = Util.buildSolidExclude(nil)
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = exclude
    params.IgnoreWater = true
    local finalPos = rawCF.Position
    for _ = 1, 4 do
        local hit = workspace:Raycast(rawCF.Position + Vector3.new(0, 6, 0), Vector3.new(0, -24, 0), params)
        if not hit then
            break
        elseif Util.isZonePart(hit.Instance) then
            table.insert(exclude, hit.Instance)
            params.FilterDescendantsInstances = exclude
        else
            if hit.Instance and hit.Instance.CanCollide then
                finalPos = Vector3.new(rawCF.Position.X, hit.Position.Y + 3, rawCF.Position.Z)
            end
            break
        end
    end
    if lookAtPos then
        local flatTarget = Vector3.new(lookAtPos.X, finalPos.Y, lookAtPos.Z)
        if (flatTarget - finalPos).Magnitude > 0.1 then
            return CFrame.lookAt(finalPos, flatTarget)
        end
    end
    return CFrame.new(finalPos) * rawCF.Rotation
end

function Util.findNpcCFrame(npcModelName, cacheKey)
    local function findRoot()
        local found = workspace:FindFirstChild(npcModelName, true)
        if found then
            return found:IsA("BasePart") and found
                or found:FindFirstChild("HumanoidRootPart")
                or found.PrimaryPart
                or found:FindFirstChildWhichIsA("BasePart")
        end
        return nil
    end
    local root = findRoot()
    if root then
        if cacheKey then
            Cache.Npcs[cacheKey] = root.CFrame
        end
        return root.CFrame
    end
    local knownPos = cacheKey and CONST.NPC_POSITIONS[cacheKey] or nil
    if knownPos then
        pcall(LocalPlayer.RequestStreamAroundAsync, LocalPlayer, knownPos)
        task.wait(0.2)
        root = findRoot()
        if root then
            Cache.Npcs[cacheKey] = root.CFrame
            return root.CFrame
        end
        return Cache.Npcs[cacheKey] or CFrame.new(knownPos)
    end
    return cacheKey and Cache.Npcs[cacheKey] or nil
end

local Remotes: { [string]: any } = {}

local Conns: { [string]: any } = {
    Global = {},
    Char = {},
    ModalConns = {},
    EggConns = {},
    PrimNotif = {},
    DisabledFxConns = {},
}

local UI: { [string]: any } = {}

local State: { [string]: any } = {
    EnabledCast = true,
    CastMode = "Smart Cast",
    EnabledFastSafeReel = true,
    EnabledSell = false,
    AutoSellFilter = "Keep Mythic+",
    EnabledAutoEquip = true,
    EnabledAutoEquipBait = true,
    EnabledAutoClosePopups = true,
    EnabledPauseNoWater = true,
    EnabledSmartWaterAim = true,
    AutoFavoriteRarity = "Off",
    SyncedAutoFav = {},
    SyncedAutoSell = nil,
    LowPowerMode = false,
    ReelTimingMode = "Fastest Zero-Fail (Auto)",
    AutoTunePingBuffer = true,
    AutoTuneTier = 1,
    AutoTuneLockedTier = 1,
    AutoTuneFloorBuffer = 0.01,
    PingBuffer = 0.01,
    LastBufferAdjustAt = 0,
    ConsecutiveCatches = 0,
    ConsecutiveInvalidFails = 0,
    ConsecutiveBusyFails = 0,
    IsUpdatingPingSlider = false,
    DetectedBait = nil,
    RodData = {
        rods = {},
        baits = {},
        rodEnh = {},
        rodEnh2 = {},
        rodEnh3 = {},
        rodAsc = {},
        rodSlots = {},
        rodEvo = {},
        sellEverywhere = false,
        autoSell = false,
        autoSellOn = false,
        autoSellRarities = {},
        invLevel = 0,
    },
    BagFishCounts = nil,
    BagFishCountsAt = 0,
    NeedFavoritePass = false,
    LastFavoritePassAt = 0,
    LastSlowTickAt = 0,
    LastBaitRefreshAt = 0,
    LastBaitSwapAt = 0,
    LastSellTime = 0,
    ProactiveSellCooldownUntil = 0,
    LastCastSentAt = 0,
    CastPendingUntil = 0,
    CastBusyUntil = 0,
    LastAutoCheckTime = 0,
    LastRemoteResolveTime = 0,
    LastServerActivityAt = os.clock(),
    LastPopupClose = 0,
    LastUiRodClickAt = 0,
    LastRodCheckAt = 0,
    LastWaterCheckAt = 0,
    LastFullWaterScanAt = 0,
    LastWaterScanPos = nil,
    LastWaterHitPos = nil,
    IsSelling = false,
    IsSellingTp = false,
    SellingTpStartedAt = 0,
    WarnedSellTooFar = false,
    IsNearWater = true,
    IsFarmPausedNoWater = false,
    InAfkServer = false,
    AfkEnteredAt = 0,
    AfkNudged = false,
    CachedWaterDir = nil,
    WaitingForBite = false,
    WaitingSince = 0,
    BiteActive = false,
    BiteAt = 0,
    BiteTaps = 13,
    BiteIsAuto = false,
    BiteHasReeled = false,
    LastReelAttemptAt = 0,
    SafeReelAt = 0,
    SellInterval = 6,
    CastPos = (typeof(vector) == "table" and vector.create) and vector.create(0, 0, -1) or Vector3.new(0, 0, -1),
    CastPower = 1,
    Coordinator = {
        IsTeleporting = false,
        TeleportStartedAt = 0,
        LastCheckAt = 0,
        LastTeleportAt = 0,
        JustTeleportedUntil = 0,
        HomeCFrame = nil,
        ActiveMode = "Normal",
    },
    Primordial = {
        Enabled = true,
        CheckUnlocks = true,
        PriorityMode = "Rarest First",
        SwapEventRod = true,
        ReturnHome = false,
        CurrentEvent = nil,
        ActivatedAt = {},
        BlockedUntil = {},
        NotifUntil = {},
    },
    Galatama = {
        Enabled = true,
        RequireMinPlayers = true,
        Priority = "Primordial First",
        TpMethod = "Free Area TP (LocationConfig)",
        InEvent = false,
        JoinedArea = nil,
        JoinedAt = 0,
        BoardMode = nil,
        Players = 0,
        MyRank = nil,
        MyScore = nil,
        MyCatches = 0,
        LastBoardAt = 0,
        LastAreaAdjustAt = 0,
        BlockedUntil = 0,
        LastWarnAt = 0,
    },
    Magnet = {
        AutoUpgrade = true,
        CrystalHollowStandby = (envGlobal.AutoFishCrystalStandby ~= false),
        InCrystalHollow = false,
        IsUpgrading = false,
        UpgradeCooldownUntil = 0,
        StandbyBlockedUntil = 0,
        LastUpgradeCheckAt = 0,
        LastCrystalFxAt = 0,
        LastCrystalFxId = "",
        WarnedTono = false,
        SessionCrystals = { Verdant = 0, Azure = 0, Amethyst = 0 },
    },
    Standby = {
        Area = "Crystal Hollow (Default)",
        ActiveArea = nil,
        CachedSpots = {
            Frosthaven = CONST.FROSTHAVEN_SHORE_CF,
            Everwinter = CONST.PRIMORDIAL_SPOTS.Frosthydra.CFrame,
        },
        BlockedUntil = {},
    },
    SnowGate = {
        AutoRefillPyro = true,
        RefillHours = 2,
        LastRefillAt = 0,
        CooldownUntil = 0,
        WarnedNoPyro = false,
        WarnedLowPyroAt = 0,
    },
    Coffee = {
        Enabled = true,
        TriggerMode = "Primordial Events Only",
        Preference = "Best Available",
        AllowFishTrade = true,
        AutoVisitFellicia = true,
        IsDrinking = false,
        HoldingTool = false,
        DrinkStartedAt = 0,
        LastAttemptAt = 0,
        BrewCooldownUntil = 0,
        DailyLimitDay = nil,
        LevelLockedUntil = 0,
        NoFelliciaUntil = 0,
        FelliciaCFrame = typeof(envGlobal._SaujanaFelliciaCF) == "CFrame" and envGlobal._SaujanaFelliciaCF or nil,
        WarnedHotbar = false,
    },
    Perf = {
        LowestGraphics = true,
        DisableCutscenes = true,
        HideCatchToast = false,
        MuteFishSounds = true,
        StripAnimOnTp = true,
        MorphOnTp = true,
        LastMorphAt = 0,
        LastMorphUserId = 0,
        AutoDismissLoading = true,
        MusicGenre = Util.normalizeGenre(envGlobal.AutoFishMusicGenre),
        LoadingHandled = false,
        EscapeAfkServer = true,
        StandaloneAutoRejoin = true,
        IsRejoining = false,
    },
    Quests = {
        Mode = "Auto-Claim & Notify",
        AutoDailyLogin = true,
        AutoSakuraEvent = true,
        AutoSakuraBlooms = true,
        AutoAdventure = true,
        AutoSakuraExchange = "Off",
        NotifyWebhook = true,
        IsClaiming = false,
        IsClaimingEvent = false,
        IsCollectingBlooms = false,
        IsCheckingDaily = false,
        LastPlaytimeAlert = "",
        LastWeeklyAlert = "",
        LastEventAlert = "",
        LastDailyLoginDay = nil,
        DailyLoginNextCheckAt = 0,
        LastQuestCheckAt = 0,
        LastBloomCheckAt = 0,
        BloomCooldownUntil = 0,
        ExchangeCooldownUntil = 0,
    },
    Maze = {
        AutoDaily = true,
        TimingMode = "Turbo (+0.35s)",
        VisitHoneymoon = true,
        IsRunning = false,
        StartedAt = 0,
        LastAutoCheckAt = 0,
        CooldownUntil = 0,
        HoneymoonCFrame = typeof(envGlobal._SaujanaHoneymoonCF) == "CFrame" and envGlobal._SaujanaHoneymoonCF or nil,
        LastStatus = "Idle",
    },
    MazeChal = {
        AutoAccept = false,
        MinRewardM = 1,
        SkipDuringEvents = true,
        AutoDeclineLow = false,
        ChallengesWon = 0,
        CoinsEarned = 0,
        HandledIds = {},
    },
    Progression = {
        ReserveCoins = 50000000,
        AutoBuySellEverywhere = false,
        AutoUpgradeBag = false,
        AutoBuyBetterRod = false,
        AutoBuyBetterBait = false,
        AutoAscendRod = false,
        AutoForgePrimordial = false,
        NotifyAscendReady = true,
        NotifiedAscendKey = "",
        NotifiedForgeKey = "",
        LastProgressionAt = 0,
        LastAscendAt = 0,
        LastForgeCheckAt = 0,
        EnhanceSlot = 1,
        EnhanceTarget = "SupremacyMaster I+",
        EnhanceBlessing = "None",
        AllowFishForEnhance = false,
        IsRollingEnhance = false,
    },
    Social = {
        AutoLikeProfiles = true,
        LikeCooldowns = {},
        LastLikeScanAt = 0,
        IsLiking = false,
        SessionLikesSent = 0,
    },
    Extras = {
        AutoAqualith = true,
        AqualithReserveSecret = 0,
        AqualithCooldownUntil = 0,
        LastAqualithCheckAt = 0,
        AutoDexter = false,
        DexterPreset = "Crystals (Am -> Ver -> Az)",
        DexterStateAt = 0,
        DexterCooldownUntil = 0,
        LastDexterCheckAt = 0,
        AutoBuyWeather = "Off",
        WeatherCooldownUntil = 0,
        LastWeatherCheckAt = 0,
        IsBusy = false,
        BusyStartedAt = 0,
    },
}

do
    local envUrl = Util.trim(envGlobal.AutoFishWebhook or "")
    local envValid = Util.isValidWebhookUrl(envUrl)
    State.Webhook = {
        Active = true,
        Enabled = envValid,
        Url = envValid and envUrl or "",
        NotifyRareCatches = true,
        NotifyPrimordial = true,
        NotifyGalatamaMagnet = true,
        NotifyConnections = true,
        PeriodicReport = true,
        AlertOnIssues = true,
        IntervalMinutes = 15,
        LastReportAt = os.clock(),
        LastAlertAt = 0,
        Queue = {},
        SentCount = 0,
        FailedCount = 0,
    }
end

State.Monitor = {
    Active = true,
    SessionStart = os.clock(),
    TotalCaught = 0,
    TotalFailed = 0,
    InvalidFails = 0,
    SessionFishXp = 0,
    StartObservedXp = nil,
    LastCatchTime = 0,
    RecentCatches = {},
    CycleTimeSum = 0,
    CycleTimeCount = 0,
    RarityCounts = {},
    FailReasons = { Invalid = 0, Lost = 0, Timeout = 0, Full = 0, Other = 0 },
}

local function clearConnList(list)
    for _, conn in ipairs(list) do
        if conn and conn.Connected then
            conn:Disconnect()
        end
    end
    table.clear(list)
end

envGlobal._AutoFishCleanup = function()
    AntiAFKState.Active = false
    State.Monitor.Active = false
    State.Webhook.Active = false
    if State.LowPowerMode then
        State.LowPowerMode = false
        pcall(Svc.RunService.Set3dRenderingEnabled, Svc.RunService, true)
    end
    if PlayerGui then
        local fnGui = PlayerGui:FindFirstChild("FishingNotifications")
        if fnGui and fnGui:IsA("LayerCollector") then
            pcall(function()
                fnGui.Enabled = true
            end)
        end
    end
    for _, conn in ipairs(Conns.DisabledFxConns) do
        pcall(conn.Enable, conn)
    end
    table.clear(Conns.DisabledFxConns)
    for k, conn in pairs(Conns) do
        if type(conn) == "table" then
            if k ~= "DisabledFxConns" then
                clearConnList(conn)
            end
        elseif conn then
            conn:Disconnect()
            Conns[k] = nil
        end
    end
end

table.insert(Conns.Global, LocalPlayer.Idled:Connect(function()
    if AntiAFKState.Active then
        sendAntiAFKPulse()
    end
end))

local Monitor, RodSys, Webhook, Water, Reel, Primordial, Galatama, Magnet, Coordinator, Coffee, Perf, Quests, Maze, Extras, Binder, Engine =
    {}, {}, {}, {}, {}, {}, {}, {}, {}, {}, {}, {}, {}, {}, {}, {}

function Util.updateStatusTag()
    if not UI.StatusTag or type(UI.StatusTag.Set) ~= "function" then
        return
    end
    pcall(function()
        if State.InAfkServer then
            UI.StatusTag:Set({ text = "AFK SRV", color = Color3.fromRGB(168, 85, 247) })
        elseif State.Galatama.InEvent then
            UI.StatusTag:Set({ text = "GALATAMA", color = Color3.fromRGB(56, 189, 248) })
        elseif State.Primordial.CurrentEvent then
            UI.StatusTag:Set({ text = "EVENT", color = Color3.fromRGB(234, 179, 8) })
        elseif State.Magnet.InCrystalHollow then
            UI.StatusTag:Set({ text = "CRYSTAL", color = Color3.fromRGB(45, 212, 191) })
        elseif State.Standby.ActiveArea then
            UI.StatusTag:Set({ text = "AREA", color = Color3.fromRGB(96, 165, 250) })
        elseif State.IsFarmPausedNoWater then
            UI.StatusTag:Set({ text = "PAUSED", color = Color3.fromRGB(239, 68, 68) })
        elseif State.EnabledCast then
            UI.StatusTag:Set({ text = "ACTIVE", color = Color3.fromRGB(235, 235, 235) })
        else
            UI.StatusTag:Set({ text = "IDLE", color = Color3.fromRGB(100, 100, 100) })
        end
    end)
end

function Util.waitIdleCast()
    local bWait = os.clock()
    while (State.BiteActive or State.WaitingForBite) and (os.clock() - bWait) < 10 do
        task.wait(0.08)
    end
    if (State.BiteActive or State.WaitingForBite) and Remotes.Cancel and Remotes.Cancel.Parent then
        pcall(Remotes.Cancel.FireServer, Remotes.Cancel)
        task.wait(0.1)
    end
    State.WaitingForBite, State.BiteActive, State.BiteHasReeled = false, false, false
    State.CastPendingUntil, State.CastBusyUntil, State.ConsecutiveBusyFails = 0, 0, 0
end

function Util.morphRandomServerAvatar(forceNotify)
    local avRem = Remotes.ChangeAvatar
    if not avRem or not avRem.Parent then
        return false
    end
    local pool, filtered = {}, {}
    for _, plr in ipairs(Svc.Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.UserId > 0 then
            table.insert(pool, plr)
            if plr.UserId ~= State.Perf.LastMorphUserId then
                table.insert(filtered, plr)
            end
        end
    end
    if #pool == 0 then
        return false
    end
    local pickList = #filtered > 0 and filtered or pool
    local chosen = pickList[math.random(1, #pickList)]
    State.Perf.LastMorphUserId, State.Perf.LastMorphAt = chosen.UserId, os.clock()
    local done, okRes = false, false
    task.spawn(function()
        local ok, res = pcall(avRem.InvokeServer, avRem, chosen.UserId)
        okRes = ok and (res ~= false)
        done = true
    end)
    local t0 = os.clock()
    while not done and (os.clock() - t0) < 0.75 do
        task.wait(0.05)
    end
    if forceNotify and UI.Window then
        UI.Window:Notify({ title = "Avatar Disguise", content = string.format("Morphed to @%s (%d)", chosen.Name, chosen.UserId), duration = 3 })
    end
    return okRes
end

function Util.stealthTeleport(targetCF, lookAtPos, jitterXZ, opts)
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not char or not char.Parent or not hrp or not hrp.Parent or not hum or hum.Health <= 0 then
        return false
    end
    if RodSys.findEquipped(char) then
        RodSys.unequip()
        task.wait(0.08)
    end
    if hum.Sit then
        hum.Sit = false
        task.wait(0.05)
    end
    local animScript = char:FindFirstChild("Animate")
    local hadAnimateEnabled = animScript and animScript:IsA("LocalScript") and not animScript.Disabled
    if State.Perf.StripAnimOnTp then
        Perf.stripCharAnimations(char, hum)
    end
    local function restoreAnim()
        if State.Perf.StripAnimOnTp and hadAnimateEnabled and char and char.Parent then
            Perf.restoreCharAnimate(char, hum)
        end
    end

    local destCF = targetCF
    local j = tonumber(jitterXZ) or 0
    if j > 0 then
        destCF = targetCF + Vector3.new((math.random() - 0.5) * 2 * j, 0, (math.random() - 0.5) * 2 * j)
    end
    if (destCF.Position - hrp.Position).Magnitude > 60 then
        pcall(LocalPlayer.RequestStreamAroundAsync, LocalPlayer, destCF.Position)
    end
    char = LocalPlayer.Character
    hrp = char and char:FindFirstChild("HumanoidRootPart")
    hum = char and char:FindFirstChildOfClass("Humanoid")
    if not char or not char.Parent or not hrp or not hrp.Parent or not hum or hum.Health <= 0 then
        restoreAnim()
        return false
    end
    if lookAtPos then
        destCF = Util.groundCFrame(destCF, lookAtPos)
    end
    local wasAnchored = hrp.Anchored
    hrp.Anchored = true
    hrp.AssemblyLinearVelocity, hrp.AssemblyAngularVelocity = Vector3.zero, Vector3.zero
    char:PivotTo(destCF)
    hrp.CFrame = destCF
    if State.Perf.StripAnimOnTp then
        Perf.stripCharAnimations(char, hum)
    end
    local fastMode = type(opts) == "table" and opts.fast == true
    local skipMorph = type(opts) == "table" and opts.noMorph == true
    if State.Perf.MorphOnTp and not skipMorph and Remotes.ChangeAvatar and Remotes.ChangeAvatar.Parent then
        local morphCD = (type(opts) == "table" and opts.forceMorph) and 2.5 or 10
        if (os.clock() - State.Perf.LastMorphAt) >= morphCD then
            Util.morphRandomServerAvatar(false)
        end
    end
    task.wait(fastMode and 0.08 or 0.2)
    char = LocalPlayer.Character
    hrp = char and char:FindFirstChild("HumanoidRootPart")
    hum = char and char:FindFirstChildOfClass("Humanoid")
    if not char or not char.Parent or not hrp or not hrp.Parent or not hum or hum.Health <= 0 then
        restoreAnim()
        return false
    end
    hrp.Anchored = wasAnchored
    hrp.AssemblyLinearVelocity, hrp.AssemblyAngularVelocity = Vector3.zero, Vector3.zero
    task.wait(fastMode and 0.06 or 0.18)
    restoreAnim()
    return char.Parent ~= nil and hrp.Parent ~= nil and hum.Health > 0
end

function Util.withReturnHop(workFn)
    Util.waitIdleCast()
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not char or not hrp or not hum or hum.Health <= 0 then
        return false
    end
    local savedCF = Coordinator.getResumeCFrame(hrp.CFrame)
    local hopped = false
    local function hopTo(targetCF, lookPos, fast)
        if not char.Parent or not hrp.Parent or hum.Health <= 0 then
            return false
        end
        local ok = Util.stealthTeleport(targetCF, lookPos, 0, { fast = fast ~= false, forceMorph = not hopped, noMorph = hopped })
        if ok then
            hopped = true
        end
        return ok
    end
    local okRun, res = pcall(workFn, char, hrp, hum, hopTo)
    if hopped and char.Parent and hrp.Parent and hum.Health > 0 then
        Util.stealthTeleport(savedCF, nil, 0.35, { fast = true, noMorph = true })
    end
    Water.refresh(false, true)
    if RodSys.canAutoEquip() then
        task.delay(0.15, RodSys.equip)
    end
    return okRun and res
end

function Util.findNonFavFish(reqMap, sortAsc)
    local gf = Remotes.GetFish
    local fc = Cfg.get("FishConfig")
    local byName = fc and fc.ByName
    if not gf or not gf.Parent or not byName then
        return false, nil
    end
    local okF, list = pcall(gf.InvokeServer, gf)
    if not okF or type(list) ~= "table" then
        return false, nil
    end
    local pools = {}
    for _, item in ipairs(list) do
        if type(item) == "table" and not item.f and item.u ~= nil and byName[item.n] then
            local rar = byName[item.n].Rarity
            if rar and reqMap[rar] then
                pools[rar] = pools[rar] or {}
                table.insert(pools[rar], item)
            end
        end
    end
    local uids = {}
    for _, rar in ipairs(CONST.RARITIES_ORDERED) do
        local need = tonumber(reqMap[rar]) or 0
        if need > 0 then
            local pool = pools[rar] or {}
            if sortAsc ~= false then
                table.sort(pool, function(a, b)
                    return (tonumber(a.w) or 0) < (tonumber(b.w) or 0)
                end)
            end
            if #pool < need then
                return false, nil, pools
            end
            for i = 1, need do
                table.insert(uids, pool[i].u)
            end
        end
    end
    return true, uids, pools
end

function Util.triggerRejoin()
    if State.Perf.IsRejoining then
        return
    end
    State.Perf.IsRejoining = true
    task.spawn(function()
        while State.Monitor.Active do
            local okTp = pcall(Svc.Teleport.Teleport, Svc.Teleport, TARGET_PLACE_ID, LocalPlayer)
            task.wait(okTp and 12 or 5)
        end
    end)
end

function Util.isActionLocked()
    return State.Coordinator.IsTeleporting
        or State.Coffee.IsDrinking
        or State.Maze.IsRunning
        or State.Quests.IsCollectingBlooms
        or State.Extras.IsBusy
        or State.IsSellingTp
        or State.Progression.IsRollingEnhance
end

function Monitor.syncRodState(st)
    if type(st) ~= "table" then
        return
    end
    local rd, changed = State.RodData, false
    if type(st.equippedBait) == "string" and st.equippedBait ~= "" and st.equippedBait ~= State.DetectedBait then
        State.DetectedBait, changed = st.equippedBait, true
    end
    if type(st.sellEverywhere) == "boolean" then
        rd.sellEverywhere = st.sellEverywhere
    end
    if type(st.autoSell) == "boolean" then
        rd.autoSell = st.autoSell
    end
    if type(st.autoSellOn) == "boolean" then
        rd.autoSellOn = st.autoSellOn
    end
    if type(st.autoSellRarities) == "table" then
        rd.autoSellRarities = st.autoSellRarities
    end
    if tonumber(st.invLevel) ~= nil then
        rd.invLevel = tonumber(st.invLevel)
    end
    for _, k in ipairs({ "rods", "baits", "rodEnh", "rodEnh2", "rodEnh3", "rodAsc", "rodSlots", "rodEvo" }) do
        if type(st[k]) == "table" then
            rd[k], changed = st[k], true
        end
    end
    if type(st.autoFav) == "table" then
        State.SyncedAutoFav = st.autoFav
    end
    if changed then
        Cache.GearSummary = nil
        if State.EnabledAutoEquipBait then
            task.defer(RodSys.checkBestBait)
        end
    end
    if State.EnabledSell and rd.autoSell == true then
        task.defer(Reel.syncServerAutoSell)
    end
end

function Monitor.refreshState()
    local gs = Remotes.GetState
    if gs and gs.Parent then
        task.spawn(function()
            local okS, st = pcall(gs.InvokeServer, gs)
            if okS and type(st) == "table" then
                Monitor.syncRodState(st)
            end
        end)
    end
end

function Monitor.getServerStats(forceRefresh)
    local now = os.clock()
    if not forceRefresh and Cache.ServerStats and (now - Cache.ServerStatsAt) < 12 then
        return Cache.ServerStats
    end
    local gst = Remotes.GetStats
    if not gst or not gst.Parent then
        return Cache.ServerStats
    end
    local okS, res = pcall(gst.InvokeServer, gst)
    if okS and type(res) == "table" then
        Cache.ServerStats, Cache.ServerStatsAt = res, now
    end
    return Cache.ServerStats
end

function Monitor.detectVip()
    local now = os.clock()
    if (now - Cache.VipCheckedAt) < 30 then
        return Cache.VipCached
    end
    Cache.VipCheckedAt, Cache.VipCached = now, false
    for k, v in pairs(LocalPlayer:GetAttributes()) do
        local kl = string.lower(k)
        if (kl == "vip" or kl == "isvip" or kl == "hasvip" or kl == "gamepassvip") and v == true then
            Cache.VipCached = true
            break
        end
    end
    return Cache.VipCached
end

function Monitor.getBagCounts()
    local fc = Cfg.get("FishConfig")
    return tonumber(LocalPlayer:GetAttribute("FishCount")),
        tonumber(LocalPlayer:GetAttribute("FishLimit")) or (fc and tonumber(fc.InventoryLimit)) or 700
end

function Monitor.getBoostTelemetry()
    local nowEp = Util.serverNow()
    local srvParts = {}
    local sbd = Cfg.get("ServerBoostDisplay")
    local sLuck = (sbd and type(sbd.display) == "function") and (tonumber(sbd.display()) or 8) or 8
    local sEnd = (sbd and type(sbd.endsAt) == "function") and (tonumber(sbd.endsAt()) or 0) or 0
    if sLuck > 8 and sEnd > nowEp then
        table.insert(srvParts, string.format("Server Luck %gx (%s)", sLuck, Util.formatDur(sEnd - nowEp)))
    end
    local bev = Cfg.get("BoostEventConfig")
    if bev and type(bev.active) == "function" then
        local okB, list = pcall(bev.active, nowEp)
        if okB and type(list) == "table" then
            for _, item in ipairs(list) do
                if type(item) == "table" and item.ev then
                    table.insert(srvParts, string.format("%s %s (%s)", tostring(item.ev.Short or item.ev.Id), tostring(item.ev.Tag or "+3.5%"), Util.formatDur((tonumber(item.endsAt) or 0) - nowEp)))
                end
            end
        end
    end
    local expMult = tonumber(Svc.ReplicatedStorage:GetAttribute("ExpEventMult")) or 1
    local expEnd = tonumber(Svc.ReplicatedStorage:GetAttribute("ExpEventEndsAt")) or 0
    if expMult > 1 and expEnd > nowEp then
        table.insert(srvParts, string.format("EXP x%g (%s)", expMult, Util.formatDur(expEnd - nowEp)))
    end
    local wName = tostring(workspace:GetAttribute("Weather") or "Clear")
    if wName ~= "Clear" and wName ~= "" then
        local wEnd = tonumber(workspace:GetAttribute("WeatherEndsAt")) or 0
        table.insert(srvParts, wName .. (wEnd > nowEp and (" (" .. Util.formatDur(wEnd - nowEp) .. ")") or ""))
    end
    if workspace:GetAttribute("IsNight") == true then
        table.insert(srvParts, "Night (+7% Sell)")
    end
    if Svc.ReplicatedStorage:GetAttribute("GalaState") == "Live" then
        local gEnd = tonumber(Svc.ReplicatedStorage:GetAttribute("GalaEndsAt")) or 0
        table.insert(srvParts, string.format("Galatama: %s (%s)", tostring(Svc.ReplicatedStorage:GetAttribute("GalaMode") or "Tourney"), Util.formatDur(gEnd - nowEp)))
    end
    local frCount = math.min(tonumber(LocalPlayer:GetAttribute("FishFriendCount")) or 0, 5)
    local frLuck = tonumber(LocalPlayer:GetAttribute("FishFriendLuck")) or 0
    if frCount > 0 then
        table.insert(srvParts, string.format("Friends x%d (+%d%%)", frCount, math.floor(frLuck * 100 + 0.5)))
    end
    local pParts = {}
    for _, bid in ipairs(CONST.PERSONAL_BOOST_IDS) do
        local pEnd = tonumber(LocalPlayer:GetAttribute("PBoost" .. bid .. "End")) or 0
        local pPaused = tonumber(LocalPlayer:GetAttribute("PBoost" .. bid .. "Paused")) or 0
        local pQ = tonumber(LocalPlayer:GetAttribute("PBoost" .. bid .. "Q")) or 0
        if pEnd > nowEp then
            table.insert(pParts, string.format("%s %s", bid, Util.formatDur(pEnd - nowEp)))
        elseif pPaused > 0 then
            table.insert(pParts, string.format("%s %s (paused)", bid, Util.formatDur(pPaused)))
        elseif pQ > 0 then
            table.insert(pParts, string.format("%s %s (queued)", bid, Util.formatDur(pQ)))
        end
    end
    return {
        ServerSummary = #srvParts > 0 and table.concat(srvParts, " | ") or "Base (8x)",
        PersonalSummary = #pParts > 0 and table.concat(pParts, " | ") or "None",
    }
end

function Monitor.readLevelXp()
    local lvlCfg = Cfg.get("LevelConfig")
    local attrLvl = tonumber(LocalPlayer:GetAttribute("Level"))
    if attrLvl and attrLvl >= 1 then
        local cLvl = math.floor(attrLvl)
        local cInto = math.max(0, tonumber(LocalPlayer:GetAttribute("LevelXpInto")) or 0)
        local cNeed = math.max(0, tonumber(LocalPlayer:GetAttribute("LevelXpNeed")) or ((lvlCfg and lvlCfg.xpToNext and tonumber(lvlCfg.xpToNext(cLvl))) or 0))
        local cTot = (lvlCfg and type(lvlCfg.totalForLevel) == "function") and ((tonumber(lvlCfg.totalForLevel(cLvl)) or 0) + cInto) or nil
        return cLvl, cInto, cNeed, cTot
    end
    return nil, 0, 0, nil
end

function Monitor.extractRodMods(rodName, tool)
    local enhanceCfg, ascCfg, rd = Cfg.get("RodEnhanceConfig"), Cfg.get("RodAscensionConfig"), State.RodData
    local ascLv, ascLuck = 0, 0
    if type(rodName) == "string" and type(rd.rodAsc) == "table" and rd.rodAsc[rodName] then
        ascLv = math.max(0, math.floor(tonumber(rd.rodAsc[rodName]) or 0))
        if ascCfg and type(ascCfg.luckAt) == "function" then
            ascLuck = tonumber(ascCfg.luckAt(ascLv)) or 0
        else
            ascLuck = math.min(ascLv, (ascCfg and tonumber(ascCfg.MaxLevel)) or 30) * ((ascCfg and tonumber(ascCfg.LuckPerLevel)) or 0.25)
        end
    end
    local slots = {}
    if type(rodName) == "string" then
        for _, tbl in ipairs({ rd.rodEnh, rd.rodEnh2, rd.rodEnh3 }) do
            local eid = type(tbl) == "table" and tbl[rodName] or nil
            if type(eid) == "string" and eid ~= "" then
                table.insert(slots, eid)
            end
        end
    end
    if #slots == 0 and tool then
        for _, attr in ipairs({ "Enhance", "Enhance1", "Enhance2", "Enhance3" }) do
            local val = tool:GetAttribute(attr)
            if type(val) == "string" and val ~= "" then
                for part in string.gmatch(val, "[^,;]+") do
                    local t = Util.trim(part)
                    if t ~= "" then
                        table.insert(slots, t)
                    end
                end
            end
        end
    end
    local directLuck = tool and tonumber(tool:GetAttribute("EnhanceLuck")) or nil
    local res = { AscLevel = ascLv, AscLuck = ascLuck, EnhanceLuck = directLuck or 0, PrimordialMult = 1 }
    if enhanceCfg and #slots > 0 and type(enhanceCfg.combine) == "function" then
        local comb = enhanceCfg.combine(slots)
        if comb then
            if directLuck == nil then
                res.EnhanceLuck = tonumber(comb.Luck) or 0
            end
            res.PrimordialMult = tonumber(comb.PrimordialMult) or 1
        end
    end
    return res
end

function Monitor.getBaitName()
    for _, attr in ipairs({ "EquippedBait", "Bait", "CurrentBait", "FishBait" }) do
        local val = LocalPlayer:GetAttribute(attr)
        if type(val) == "string" and val ~= "" then
            return val
        end
    end
    if type(State.DetectedBait) == "string" and State.DetectedBait ~= "" then
        return State.DetectedBait
    end
    local bc = Cfg.get("BaitConfig")
    return (bc and bc.Default) or "Basic Bait"
end

function Monitor.getGearSummary(forceRefresh)
    local now = os.clock()
    if not forceRefresh and Cache.GearSummary and (now - Cache.GearSummaryAt) < 4 then
        return Cache.GearSummary
    end
    local rc, bc = Cfg.get("RodConfig"), Cfg.get("BaitConfig")
    local activeTool = RodSys.findEquipped(LocalPlayer.Character) or RodSys.findBestBackpack(LocalPlayer:FindFirstChild("Backpack"))
    local rodName = (activeTool and (activeTool:GetAttribute("RodName") or activeTool.Name))
        or LocalPlayer:GetAttribute("FishRod")
        or (rc and rc.Default)
        or "Basic Rod"
    local rodInfo = (rc and type(rc.get) == "function" and rc.get(rodName)) or nil
    local rodLuck = (rodInfo and tonumber(rodInfo.Luck)) or 1
    local mods = Monitor.extractRodMods(rodName, activeTool)
    local baitName = Monitor.getBaitName()
    local baitInfo = (bc and type(bc.get) == "function" and bc.get(baitName)) or nil
    local baitLuck = (baitInfo and tonumber(baitInfo.Luck)) or 2
    local globalLuck = math.max(1, tonumber(Svc.ReplicatedStorage:GetAttribute("FishGlobalLuck")) or 0)
    Cache.GearSummary = {
        RodName = rodName,
        RodInfo = rodInfo,
        AscLevel = mods.AscLevel,
        PrimordialMult = mods.PrimordialMult,
        BaitName = baitName,
        TotalLuck = ((rodLuck + mods.AscLuck + mods.EnhanceLuck) * (1 + State.CastPower * 0.2) + baitLuck) * globalLuck,
    }
    Cache.GearSummaryAt = now
    return Cache.GearSummary
end

function Monitor.snapshot()
    local now, m = os.clock(), State.Monitor
    local elapsed = math.max(1, now - m.SessionStart)
    local eMin, eHr = elapsed / 60, elapsed / 3600
    while #m.RecentCatches > 0 and (now - m.RecentCatches[1]) > 120 do
        table.remove(m.RecentCatches, 1)
    end
    local rollWin = math.min(120, math.max(15, elapsed))
    local liveHr, sessHr = (#m.RecentCatches / rollWin) * 3600, m.TotalCaught / eHr
    local totAtt = m.TotalCaught + m.TotalFailed
    local sucPct = totAtt > 0 and ((m.TotalCaught / totAtt) * 100) or 100
    local lvlCfg = Cfg.get("LevelConfig")
    local curLvl, curInto, curReq, curTot = Monitor.readLevelXp()
    if not m.StartObservedXp and curTot then
        m.StartObservedXp = curTot
    end
    local estXp = m.SessionFishXp + eMin * ((lvlCfg and tonumber(lvlCfg.XpPerMinute)) or 10)
    local obsGain = (curTot and m.StartObservedXp) and math.max(0, curTot - m.StartObservedXp) or 0
    local activeXp = obsGain > 0 and obsGain or estXp
    local xpHr, lvHr = activeXp / eHr, 0
    if xpHr > 0 and lvlCfg and type(lvlCfg.fromXp) == "function" and type(lvlCfg.xpToNext) == "function" then
        if curLvl and curTot and curLvl < (tonumber(lvlCfg.MaxLevel) or 2000) then
            local fLvlRaw, fInto = lvlCfg.fromXp(curTot + xpHr)
            local fLvl = tonumber(fLvlRaw) or curLvl
            local cReq = math.max(1, tonumber(lvlCfg.xpToNext(curLvl)) or 1)
            local fReq = math.max(1, tonumber(lvlCfg.xpToNext(fLvl)) or 1)
            local cTot = tonumber(lvlCfg.totalForLevel(curLvl)) or 0
            lvHr = math.max(0, (fLvl + ((tonumber(fInto) or 0) / fReq)) - (curLvl + ((curTot - cTot) / cReq)))
        else
            lvHr = xpHr / math.max(1, tonumber(lvlCfg.xpToNext(1)) or 60)
        end
    end
    return {
        elapsed = elapsed,
        liveFishPerHr = liveHr,
        liveFishPerMin = liveHr / 60,
        sessionFishPerHr = sessHr,
        successPct = sucPct,
        avgCycle = m.CycleTimeCount > 0 and (m.CycleTimeSum / m.CycleTimeCount) or 0,
        curLevel = curLvl,
        curXpInto = curInto,
        curXpReq = curReq,
        curTotalXp = curTot,
        xpPerHr = xpHr,
        xpPerSec = activeXp / elapsed,
        levelsPerHr = lvHr,
    }
end

function Monitor.reset()
    local m = State.Monitor
    m.SessionStart, m.TotalCaught, m.TotalFailed, m.InvalidFails, m.SessionFishXp, m.LastCatchTime = os.clock(), 0, 0, 0, 0, 0
    table.clear(m.RecentCatches)
    m.CycleTimeSum, m.CycleTimeCount = 0, 0
    table.clear(m.RarityCounts)
    m.FailReasons = { Invalid = 0, Lost = 0, Timeout = 0, Full = 0, Other = 0 }
    State.Magnet.SessionCrystals = { Verdant = 0, Azure = 0, Amethyst = 0 }
    State.Social.SessionLikesSent, State.MazeChal.ChallengesWon, State.MazeChal.CoinsEarned = 0, 0, 0
    local okTot, _, _, _, tot = pcall(Monitor.readLevelXp)
    m.StartObservedXp = okTot and tot or nil
end

function Webhook.getHttpFuncs()
    local list, seen = {}, {}
    local fenv: { [string]: any } = (type(getfenv) == "function" and getfenv()) or {}
    local httpTbl, synTbl, fluxTbl = envGlobal.http or fenv.http, envGlobal.syn or fenv.syn, envGlobal.fluxus or fenv.fluxus
    for _, fn in ipairs({
        envGlobal.request or fenv.request,
        envGlobal.http_request or fenv.http_request,
        type(httpTbl) == "table" and httpTbl.request or nil,
        type(synTbl) == "table" and synTbl.request or nil,
        type(fluxTbl) == "table" and fluxTbl.request or nil,
    }) do
        if type(fn) == "function" and not seen[fn] then
            seen[fn] = true
            table.insert(list, fn)
        end
    end
    return list
end

function Webhook.extractStatus(res)
    if type(res) ~= "table" then
        return 0, "Non-table response"
    end
    local raw = res.StatusCode or res.status_code or res.statusCode or res.Status or res.status or res.code or res.Code
    local code = tonumber(raw) or (res.Success == true and 200 or 0)
    local detail = tostring(res.StatusMessage or res.status_message or res.Error or res.error or res.Body or res.body or "")
    if #detail > 140 then
        detail = string.sub(detail, 1, 140) .. "..."
    end
    return code, detail
end

function Webhook.enqueue(embed)
    local w = State.Webhook
    if not w.Enabled or not Util.isValidWebhookUrl(w.Url) then
        return
    end
    if #w.Queue >= 25 then
        table.remove(w.Queue, 1)
    end
    embed.timestamp = embed.timestamp or os.date("!%Y-%m-%dT%H:%M:%SZ")
    embed.footer = embed.footer or { text = string.format("Saujana Hub v%s | %s", SCRIPT_VERSION, LocalPlayer.Name) }
    table.insert(w.Queue, { embeds = { embed } })
end

function Webhook.sendNow(payload)
    local funcs = Webhook.getHttpFuncs()
    if #funcs == 0 then
        return false, "Executor has no HTTP request function"
    end
    local cleanUrl = Util.trim(State.Webhook.Url)
    if not Util.isValidWebhookUrl(cleanUrl) then
        return false, "Invalid Discord Webhook URL"
    end
    local okEnc, jsonBody = pcall(Svc.Http.JSONEncode, Svc.Http, payload)
    if not okEnc or type(jsonBody) ~= "string" then
        return false, "JSON encode failed"
    end
    local urls = { cleanUrl }
    if (string.find(cleanUrl, "discord.com/api/webhooks/", 1, true) or string.find(cleanUrl, "discordapp.com/api/webhooks/", 1, true))
        and not string.find(cleanUrl, "wait=", 1, true)
    then
        local sep = string.find(cleanUrl, "?", 1, true) and "&" or "?"
        table.insert(urls, cleanUrl .. sep .. "wait=true")
    end
    local lastErr = "HTTP 0"
    for _, targetUrl in ipairs(urls) do
        for _, reqFn in ipairs(funcs) do
            local okReq, res = pcall(reqFn, {
                Url = targetUrl,
                Method = "POST",
                Headers = { ["Content-Type"] = "application/json", ["Accept"] = "application/json" },
                Body = jsonBody,
            })
            if okReq then
                local code, detail = Webhook.extractStatus(res)
                if code >= 200 and code < 300 then
                    State.Webhook.SentCount += 1
                    return true, code
                elseif code == 429 then
                    local retryAfter = 3
                    if type(res) == "table" and type(res.Body) == "string" then
                        local okDec, dec = pcall(Svc.Http.JSONDecode, Svc.Http, res.Body)
                        if okDec and type(dec) == "table" and tonumber(dec.retry_after) then
                            retryAfter = math.clamp(tonumber(dec.retry_after) or 3, 1, 15)
                        end
                    end
                    task.wait(retryAfter)
                    return false, "429 Rate Limited"
                elseif code > 0 then
                    State.Webhook.FailedCount += 1
                    return false, (detail ~= "" and string.format("HTTP %d (%s)", code, detail)) or ("HTTP " .. tostring(code))
                else
                    lastErr = (detail ~= "" and string.format("HTTP 0 (%s)", detail)) or "HTTP 0"
                end
            else
                lastErr = tostring(res)
            end
        end
    end
    State.Webhook.FailedCount += 1
    return false, lastErr
end

function Webhook.buildReport(titleOverride, colorOverride)
    local snap = Monitor.snapshot()
    local gear = Monitor.getGearSummary()
    local boosts = Monitor.getBoostTelemetry()
    local srvStats = Monitor.getServerStats(false)
    local bagCnt, bagLim = Monitor.getBagCounts()
    local lvlCfg = Cfg.get("LevelConfig")
    local m = State.Monitor
    local statusText = State.InAfkServer and "In AFK Server"
        or (State.IsFarmPausedNoWater and "Paused (Away from water)"
        or (State.EnabledCast and "Active" or "Idle (Auto Cast OFF)"))
    local locText = tostring(LocalPlayer:GetAttribute("LocationName") or "Normal Spot")
    if State.InAfkServer then
        locText = "AFK Server"
    elseif State.Galatama.InEvent then
        locText = Galatama.getReportLine()
    elseif State.Primordial.CurrentEvent then
        local sp = CONST.PRIMORDIAL_SPOTS[State.Primordial.CurrentEvent]
        local cfg = sp and Cfg.get(sp.CfgName)
        local leftSec = (cfg and type(cfg.secondsLeft) == "function") and (tonumber(cfg.secondsLeft(Util.serverNow())) or 0) or 0
        local evCaught = tonumber(Svc.ReplicatedStorage:GetAttribute(sp.CaughtAttr)) or 0
        locText = string.format("%s (%s left | Server %dx)", sp.Name, Util.formatDur(leftSec), evCaught)
    elseif State.Magnet.InCrystalHollow then
        locText = "Crystal Hollow (Standby)"
    elseif State.Standby.ActiveArea then
        locText = string.format("%s (Standby)", State.Standby.ActiveArea)
    end
    local pyro = Extras.getPyroInfo()
    local pyroLine = pyro.owned and string.format(" | Pyro: %s", pyro.secs > 0 and Util.formatDur(pyro.secs) or "Empty") or ""
    local bagText = bagCnt ~= nil and string.format("%d / %d", bagCnt, bagLim) or string.format("N/A / %d", bagLim)
    local ascStr = gear.AscLevel > 0 and string.format(" +%d", gear.AscLevel) or ""
    local levelText, etaNext = "N/A", "N/A"
    if snap.curLevel and lvlCfg then
        local rInfo = type(lvlCfg.rankFor) == "function" and lvlCfg.rankFor(snap.curLevel) or nil
        local xpReq = snap.curXpReq or (type(lvlCfg.xpToNext) == "function" and tonumber(lvlCfg.xpToNext(snap.curLevel)) or 0) or 0
        levelText = string.format("Lv. %d (%s)\n%s / %s XP", snap.curLevel, rInfo and rInfo.Title or "", Util.formatNum(snap.curXpInto or 0), Util.formatNum(xpReq))
        if snap.xpPerSec > 0 and snap.curTotalXp and type(lvlCfg.totalForLevel) == "function" and snap.curLevel < (tonumber(lvlCfg.MaxLevel) or 2000) then
            local nextNeed = math.max(0, (tonumber(lvlCfg.totalForLevel(snap.curLevel + 1)) or 0) - snap.curTotalXp)
            etaNext = Util.formatDur(nextNeed / snap.xpPerSec)
        end
    end
    local rarText = string.format(
        "Common: %d | Uncommon: %d | Rare: %d | Epic: %d\nMythic: %d | Secret: %d | Supremacy: %d | Primordial: %d",
        m.RarityCounts.Common or 0,
        m.RarityCounts.Uncommon or 0,
        m.RarityCounts.Rare or 0,
        m.RarityCounts.Epic or 0,
        m.RarityCounts.Mythic or 0,
        m.RarityCounts.Secret or 0,
        m.RarityCounts.Supremacy or 0,
        m.RarityCounts.Primordial or 0
    )
    local sc = State.Magnet.SessionCrystals
    if ((sc.Verdant or 0) + (sc.Azure or 0) + (sc.Amethyst or 0)) > 0 then
        rarText = rarText .. string.format("\nCrystals (Sess): V:%d | A:%d | Am:%d", sc.Verdant or 0, sc.Azure or 0, sc.Amethyst or 0)
    end
    if State.Social.SessionLikesSent > 0 or State.MazeChal.ChallengesWon > 0 then
        rarText = rarText .. string.format("\nLikes Sent: %d | PvP Mazes: %d (+%s)", State.Social.SessionLikesSent, State.MazeChal.ChallengesWon, Util.formatShort(State.MazeChal.CoinsEarned))
    end
    local pityStr = "N/A"
    if type(srvStats) == "table" then
        local mP, mG = math.floor(tonumber(srvStats.mythicPity) or 0), math.floor(tonumber(srvStats.mythicGuarantee) or 350)
        local sP, sG = math.floor(tonumber(srvStats.secretPity) or 0), math.floor(tonumber(srvStats.secretGuarantee) or 2600)
        local uP, uG = math.floor(tonumber(srvStats.supremacyPity) or 0), math.floor(tonumber(srvStats.supremacyGuarantee) or 5000)
        pityStr = string.format(
            "Mythic: %d/%d (%.2f%%) | Secret: %d/%d (%.3f%%) | Sup: %d/%d (%.3f%%)\nIndex: %d/%d | Pet +%d%% | Pass +%d%% | Coins: %s",
            math.min(mP, mG), mG, (tonumber(srvStats.mythicChance) or 0) * 100,
            math.min(sP, sG), sG, (tonumber(srvStats.secretChance) or 0) * 100,
            math.min(uP, uG), uG, (tonumber(srvStats.supremacyChance) or 0) * 100,
            math.floor(tonumber(srvStats.indexCount) or 0), math.floor(tonumber(srvStats.indexTotal) or 0),
            math.floor((tonumber(srvStats.petLuck) or 0) * 100 + 0.5),
            math.floor((tonumber(srvStats.permLuck) or 0) * 100 + 0.5),
            Util.formatShort(tonumber(LocalPlayer:GetAttribute("Coins")) or 0)
        )
    end
    return {
        title = titleOverride or "Overnight Farm Report",
        color = colorOverride or CONST.RARITY_COLORS.Report,
        fields = {
            { name = "Player & Status", value = string.format("%s (@%s)\n%s | Uptime: %s\nLocation: %s", LocalPlayer.DisplayName, LocalPlayer.Name, statusText, Util.formatClock(snap.elapsed), locText), inline = true },
            { name = "Gear, Bag & Coffee", value = string.format("%s%s | %s (Luck %.1fx)\nBag: %s | Coffee: %s%s", gear.RodName, ascStr, gear.BaitName, gear.TotalLuck, bagText, Coffee.getStatusSummary(), pyroLine), inline = true },
            { name = "Pity, Index & Wallet", value = pityStr, inline = false },
            { name = "Magnet & Crystals", value = Magnet.getStatusSummary(), inline = false },
            { name = "Active Boosts", value = string.format("Server: %s\nPersonal: %s", boosts.ServerSummary, boosts.PersonalSummary), inline = false },
            { name = "Catch Rates", value = string.format("Live: **%s/hr** (%.1f/m)\nAvg: %s/hr | Cycle: %.2fs (T%d %.2fs)", Util.formatNum(snap.liveFishPerHr), snap.liveFishPerMin, Util.formatNum(snap.sessionFishPerHr), snap.avgCycle, State.AutoTuneTier, State.PingBuffer), inline = true },
            { name = "Session Totals", value = string.format("Caught: **%s**\nFailed: %d (Inv: %d) | %.1f%%", Util.formatNum(m.TotalCaught), m.TotalFailed, m.InvalidFails, snap.successPct), inline = true },
            { name = "Level & XP", value = string.format("%s\n%s XP/hr (%.2f Lv/hr) | Next: %s", levelText, Util.formatNum(snap.xpPerHr), snap.levelsPerHr, etaNext), inline = true },
            { name = "Rarity Breakdown", value = rarText, inline = false },
        },
    }
end

function Webhook.rareCatch(fishName, rarity, weightKg, rawChance)
    local w = State.Webhook
    if not w.Enabled or not w.NotifyRareCatches or not CONST.NOTIFY_RARITIES[rarity] then
        return
    end
    local fc = Cfg.get("FishConfig")
    local oneInVal = tonumber(rawChance) or (fc and type(fc.oneIn) == "function" and tonumber(fc.oneIn(fishName))) or nil
    local chanceText = (oneInVal and oneInVal > 0) and ("1 in " .. Util.formatNum(oneInVal)) or "Rare Drop"
    if weightKg then
        chanceText = string.format("%s | %.1f kg", chanceText, weightKg)
    end
    local snap = Monitor.snapshot()
    local gear = Monitor.getGearSummary()
    Webhook.enqueue({
        title = string.format("[%s] %s Caught!", tostring(rarity), tostring(fishName)),
        color = CONST.RARITY_COLORS[rarity] or CONST.RARITY_COLORS.Report,
        fields = {
            { name = "Player", value = string.format("%s (@%s)", LocalPlayer.DisplayName, LocalPlayer.Name), inline = true },
            { name = "Rarity", value = tostring(rarity), inline = true },
            { name = "Odds / Info", value = chanceText, inline = true },
            { name = "Live Rate", value = string.format("%s fish/hr (%.1f/m)", Util.formatNum(snap.liveFishPerHr), snap.liveFishPerMin), inline = true },
            { name = "Level & XP", value = snap.curLevel and string.format("Lv. %d (%s XP/hr)", snap.curLevel, Util.formatNum(snap.xpPerHr)) or (Util.formatNum(snap.xpPerHr) .. " XP/hr"), inline = true },
            { name = "Session Stats", value = string.format("Caught: %s | Fails: %d (%.1f%%)\nUptime: %s | %s (%.1fx)", Util.formatNum(State.Monitor.TotalCaught), State.Monitor.TotalFailed, snap.successPct, Util.formatClock(snap.elapsed), gear.RodName, gear.TotalLuck), inline = false },
        },
    })
end

function Webhook.connected()
    local w = State.Webhook
    if not w.Enabled or not w.NotifyConnections then
        return
    end
    local snap = Monitor.snapshot()
    local gear = Monitor.getGearSummary(true)
    local evStr = State.InAfkServer and "AFK Server"
        or (State.Galatama.InEvent and ("Galatama: " .. tostring(State.Galatama.JoinedArea or "Live"))
        or (State.Primordial.CurrentEvent and CONST.PRIMORDIAL_SPOTS[State.Primordial.CurrentEvent].Name
        or (State.Magnet.InCrystalHollow and "Crystal Hollow"
        or (State.Standby.ActiveArea or "Normal Spot"))))
    Webhook.enqueue({
        title = "Connected / Session Online",
        color = CONST.RARITY_COLORS.Resume,
        fields = {
            { name = "Player", value = string.format("%s (@%s)", LocalPlayer.DisplayName, LocalPlayer.Name), inline = true },
            { name = "Level & Server", value = string.format("%s | Job `%s`", snap.curLevel and ("Lv. " .. tostring(snap.curLevel)) or "Loading", string.sub(tostring(game.JobId or "Private"), 1, 12)), inline = true },
            { name = "Gear & Location", value = string.format("%s | %s (%.1fx)\nLocation: %s", gear.RodName, gear.BaitName, gear.TotalLuck, evStr), inline = false },
        },
    })
end

function Webhook.notifyEvent(kindFlag, title, desc, color)
    if State.Webhook.Enabled and State.Webhook[kindFlag] then
        Webhook.enqueue({ title = title, description = desc, color = color })
    end
end

function Webhook.alert(title, message, color, force)
    local w = State.Webhook
    if not w.Enabled or not w.AlertOnIssues then
        return
    end
    local now = os.clock()
    if not force and (now - w.LastAlertAt) < 30 then
        return
    end
    w.LastAlertAt = now
    Webhook.enqueue({ title = title, description = message, color = color or CONST.RARITY_COLORS.Alert })
end

task.spawn(function()
    while State.Webhook.Active do
        local w = State.Webhook
        if #w.Queue > 0 and w.Enabled and Util.isValidWebhookUrl(w.Url) then
            local okSend = Webhook.sendNow(table.remove(w.Queue, 1))
            task.wait(okSend and 1.5 or 2.5)
        else
            task.wait(0.5)
        end
    end
end)

function Water.isHit(hit)
    if not hit then
        return false
    end
    if hit.Material == Enum.Material.Water then
        return true
    end
    local inst = hit.Instance
    for _ = 1, 8 do
        if not inst or inst == workspace then
            break
        end
        if (inst:IsA("BasePart") and inst.Material == Enum.Material.Water)
            or Svc.Collection:HasTag(inst, "FishWater")
            or inst:GetAttribute("FishWater") == true
        then
            return true
        end
        local lower = string.lower(inst.Name)
        if lower == "fishwater" or lower == "water" or lower == "air" or lower == "lava"
            or lower == "magma" or lower == "sea" or lower == "ocean" or lower == "pond" or lower == "lake"
        then
            return true
        end
        inst = inst.Parent
    end
    return false
end

function Water.castDown(probePos, baseExclude)
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    local exclude = {}
    for i = 1, #baseExclude do
        exclude[i] = baseExclude[i]
    end
    params.FilterDescendantsInstances = exclude
    params.IgnoreWater = false
    local rayOrigin, rayDir = probePos + Vector3.new(0, 4, 0), Vector3.new(0, -85, 0)
    for _ = 1, 5 do
        local hit = workspace:Raycast(rayOrigin, rayDir, params)
        if not hit then
            return nil
        elseif Water.isHit(hit) then
            return hit
        end
        local inst = hit.Instance
        if inst and Util.isZonePart(inst) then
            table.insert(exclude, inst)
            params.FilterDescendantsInstances = exclude
        else
            return nil
        end
    end
    return nil
end

function Water.findNearestHit(originPos, maxRadius)
    local exclude = Util.buildSolidExclude(nil)
    for radius = 3, tonumber(maxRadius) or 38, 4.5 do
        local steps = math.max(8, math.floor(radius * 0.7))
        for j = 0, steps - 1 do
            local angle = (j / steps) * (math.pi * 2)
            local hit = Water.castDown(originPos + Vector3.new(math.cos(angle) * radius, 0, math.sin(angle) * radius), exclude)
            if hit then
                return hit
            end
        end
    end
    return nil
end

function Water.refresh(forceNotify, forceFullScan)
    if Util.isActionLocked() or State.InAfkServer then
        return
    end
    local now = os.clock()
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local found, dir = false, nil
    if hrp then
        local originPos = hrp.Position
        local nearSafeSpot, safeRefCF = false, nil
        if State.Primordial.CurrentEvent then
            local spot = CONST.PRIMORDIAL_SPOTS[State.Primordial.CurrentEvent]
            safeRefCF = spot and Primordial.getSpotCFrame(spot)
            if safeRefCF and (originPos - safeRefCF.Position).Magnitude <= 45 then
                nearSafeSpot, State.IsNearWater, State.IsFarmPausedNoWater = true, true, false
            end
        elseif State.Magnet.InCrystalHollow and (originPos - CONST.CRYSTAL_HOLLOW_POS).Magnitude <= 45 then
            nearSafeSpot = true
        elseif State.Standby.ActiveArea then
            local sCF = State.Standby.CachedSpots[State.Standby.ActiveArea]
            if sCF and (originPos - sCF.Position).Magnitude <= 45 then
                nearSafeSpot, safeRefCF = true, sCF
            end
        end
        local movedFar = (not State.LastWaterScanPos) or ((originPos - State.LastWaterScanPos).Magnitude >= 4)
        if not forceFullScan and not movedFar and State.IsNearWater and State.CachedWaterDir and State.LastWaterHitPos and (now - State.LastFullWaterScanAt) < 12 then
            if (originPos - State.LastWaterHitPos).Magnitude <= 38 then
                return
            end
        end
        local exclude = Util.buildSolidExclude(nil)
        if State.LastWaterHitPos and (originPos - State.LastWaterHitPos).Magnitude <= 38 then
            local singleHit = Water.castDown(State.LastWaterHitPos, exclude)
            if singleHit then
                local flat = Vector3.new(singleHit.Position.X - originPos.X, 0, singleHit.Position.Z - originPos.Z)
                dir = flat.Magnitude > 0.5 and flat.Unit or nil
                found, State.LastWaterHitPos = true, singleHit.Position
            end
        end
        if not found then
            local nearHit = Water.findNearestHit(originPos, 38)
            if nearHit then
                local flat = Vector3.new(nearHit.Position.X - originPos.X, 0, nearHit.Position.Z - originPos.Z)
                dir = flat.Magnitude > 0.5 and flat.Unit or nil
                found, State.LastWaterHitPos = true, nearHit.Position
            else
                State.LastWaterHitPos = nil
            end
        end
        if not found and nearSafeSpot then
            found = true
            local refVec = safeRefCF and safeRefCF.LookVector or hrp.CFrame.LookVector
            local flatLook = Vector3.new(refVec.X, 0, refVec.Z)
            dir = flatLook.Magnitude > 0.01 and flatLook.Unit or nil
        end
        State.LastWaterScanPos, State.LastFullWaterScanAt = originPos, now
    end
    State.IsNearWater, State.CachedWaterDir = found, dir
    if State.EnabledPauseNoWater then
        if not found and now >= State.Coordinator.JustTeleportedUntil and not State.IsFarmPausedNoWater then
            State.IsFarmPausedNoWater, State.WaitingForBite = true, false
            if not State.BiteActive then
                RodSys.unequip()
            end
            Util.updateStatusTag()
            Webhook.alert("Farm Paused (Away From Water)", "Character moved away from water. Rod unequipped until returning.", CONST.RARITY_COLORS.Alert)
            if UI.Window and forceNotify ~= false then
                task.defer(function()
                    UI.Window:Notify({ title = "Farm Paused", content = "Moved away from water - rod unequipped", duration = 3 })
                end)
            end
        elseif found and State.IsFarmPausedNoWater then
            State.IsFarmPausedNoWater = false
            if RodSys.canAutoEquip() then
                task.defer(RodSys.equip)
            end
            Util.updateStatusTag()
            Webhook.alert("Farm Resumed", "Water detected nearby - rod equipped & casting resumed.", CONST.RARITY_COLORS.Resume)
            if UI.Window and forceNotify ~= false then
                task.defer(function()
                    UI.Window:Notify({ title = "Farm Resumed", content = "Water detected nearby - casting resumed", duration = 3 })
                end)
            end
        end
    elseif State.IsFarmPausedNoWater then
        State.IsFarmPausedNoWater = false
        if RodSys.canAutoEquip() then
            task.defer(RodSys.equip)
        end
        Util.updateStatusTag()
    end
end

function Reel.hideMinigameBar()
    if Cache.FishingGui and Cache.FishingGui.Parent then
        local fr = Cache.FishingGui:FindFirstChild("Fishing")
        if fr and fr:IsA("GuiObject") and fr.Visible then
            fr.Visible = false
        end
    end
end

function Reel.closeModalPopup(gui)
    if not State.EnabledAutoClosePopups or not gui or not gui.Parent then
        return
    end
    local now = os.clock()
    if (now - State.LastPopupClose) < 0.15 then
        return
    end
    local isVisible = (gui:IsA("LayerCollector") and gui.Enabled)
    if not isVisible then
        for _, child in ipairs(gui:GetChildren()) do
            if child:IsA("GuiObject") and child.Visible then
                isVisible = true
                break
            end
        end
    end
    if not isVisible then
        return
    end
    State.LastPopupClose = now
    for _, desc in ipairs(gui:GetDescendants()) do
        if desc:IsA("GuiButton") and desc.Visible then
            local nl, tl = string.lower(desc.Name), desc:IsA("TextButton") and string.lower(desc.Text or "") or ""
            local match = (nl == "x" or tl == "x")
            if not match then
                for _, kw in ipairs(CONST.CLOSE_KEYWORDS) do
                    if string.find(nl, kw, 1, true) or string.find(tl, kw, 1, true) then
                        match = true
                        break
                    end
                end
            end
            if match then
                Util.triggerBtn(desc)
            end
        end
    end
    task.delay(0.1, function()
        if not State.EnabledAutoClosePopups or not gui or not gui.Parent then
            return
        end
        pcall(function()
            if gui:IsA("LayerCollector") then
                gui.Enabled = false
            end
            for _, child in ipairs(gui:GetChildren()) do
                if child:IsA("GuiObject") and child.Visible then
                    child.Visible = false
                end
            end
        end)
    end)
end

function Reel.bindModalPopup(gui)
    if not gui or not CONST.MODAL_POPUP_GUIS[gui.Name] then
        return
    end
    local delaySec = (gui.Name == "GalatamaResult") and 3.0 or 0
    local function handleShow()
        if delaySec > 0 then
            task.delay(delaySec, Reel.closeModalPopup, gui)
        else
            Reel.closeModalPopup(gui)
        end
    end
    local function watchChild(child)
        if child:IsA("GuiObject") then
            table.insert(Conns.ModalConns, child:GetPropertyChangedSignal("Visible"):Connect(function()
                if child.Visible then
                    handleShow()
                end
            end))
            if child.Visible then
                handleShow()
            end
        end
    end
    if gui:IsA("LayerCollector") then
        table.insert(Conns.ModalConns, gui:GetPropertyChangedSignal("Enabled"):Connect(function()
            if gui.Enabled then
                handleShow()
            end
        end))
    end
    for _, child in ipairs(gui:GetChildren()) do
        watchChild(child)
    end
    table.insert(Conns.ModalConns, gui.ChildAdded:Connect(watchChild))
    if gui:IsA("LayerCollector") and gui.Enabled then
        handleShow()
    end
end

function Reel.bindPetEggGui(gui)
    if not gui or gui.Name ~= "PetEggGui" then
        return
    end
    clearConnList(Conns.EggConns)
    local function dismissEggGui()
        if not gui.Parent or not gui.Enabled or (not State.EnabledAutoClosePopups and not State.Perf.DisableCutscenes) then
            return
        end
        task.spawn(function()
            local deadline = os.clock() + 12
            while gui.Parent and gui.Enabled and os.clock() < deadline do
                if not State.EnabledAutoClosePopups and not State.Perf.DisableCutscenes then
                    break
                end
                local skipAll, skipBtn = gui:FindFirstChild("SkipAll", true), gui:FindFirstChild("Skip", true)
                local summary = gui:FindFirstChild("Summary", true)
                local closeBtn, dimBtn = summary and summary:FindFirstChild("Close", true), gui:FindFirstChild("Dim", true)
                if skipAll and skipAll:IsA("GuiButton") and skipAll.Visible then
                    Util.triggerBtn(skipAll)
                elseif skipBtn and skipBtn:IsA("GuiButton") and skipBtn.Visible then
                    Util.triggerBtn(skipBtn)
                end
                if closeBtn and closeBtn:IsA("GuiButton") then
                    Util.triggerBtn(closeBtn)
                end
                if dimBtn and dimBtn:IsA("GuiButton") then
                    Util.triggerBtn(dimBtn)
                end
                task.wait(0.25)
            end
        end)
    end
    if gui:IsA("LayerCollector") then
        table.insert(Conns.EggConns, gui:GetPropertyChangedSignal("Enabled"):Connect(function()
            if gui.Enabled then
                dismissEggGui()
            end
        end))
        if gui.Enabled then
            dismissEggGui()
        end
    end
end

function Reel.updatePingSlider()
    local slider = UI.PingSlider
    if slider and type(slider.Set) == "function" then
        State.IsUpdatingPingSlider = true
        pcall(slider.Set, slider, math.floor(State.PingBuffer * 100 + 0.5) / 100)
        State.IsUpdatingPingSlider = false
    end
end

function Reel.recalcSafeTime()
    if not State.BiteActive then
        return
    end
    local mg = Cfg.minigame()
    local startProg = tonumber(mg.StartingProgress) or 0.4
    local perTap = State.BiteIsAuto and (tonumber(mg.AutoSecondsPerTap) or 0.1) or (tonumber(mg.MinSecondsPerTap) or 0.06)
    local minTaps60 = math.max(1, math.ceil(State.BiteTaps * math.max(0.1, 1 - startProg)))
    local effTaps
    if State.ReelTimingMode == "Safe (100%)" then
        effTaps = State.BiteTaps
    elseif State.ReelTimingMode == "Aggressive (60%)" then
        effTaps = minTaps60
    else
        local tier = math.max(State.AutoTuneTier, State.AutoTuneLockedTier)
        effTaps = (tier == 1) and minTaps60 or (tier == 2 and math.min(State.BiteTaps, minTaps60 + 1) or State.BiteTaps)
    end
    State.SafeReelAt = State.BiteAt + (effTaps * perTap) + State.PingBuffer
end

function Reel.fire()
    local reelRem = Remotes.Reel
    if not reelRem or not reelRem.Parent then
        return
    end
    local now = os.clock()
    if (now - State.LastReelAttemptAt) < 0.12 then
        return
    end
    State.LastReelAttemptAt, State.BiteHasReeled = now, true
    pcall(reelRem.FireServer, reelRem, true)
    Reel.hideMinigameBar()
end

function Reel.syncServerAutoFav()
    local rem = Remotes.SetAutoFavorite
    if not rem or not rem.Parent then
        return false
    end
    local minRank = CONST.AUTO_FAV_MIN_RANK[State.AutoFavoriteRarity] or 99
    task.spawn(function()
        local changed = false
        for i, rar in ipairs(CONST.RARITIES_ORDERED) do
            local want = (i >= minRank)
            local cur = (State.SyncedAutoFav[rar] == true)
            if cur ~= want then
                local okR, okRes, newMap = pcall(rem.InvokeServer, rem, rar, want)
                if okR and okRes and type(newMap) == "table" then
                    State.SyncedAutoFav = newMap
                    changed = true
                elseif okR and okRes then
                    State.SyncedAutoFav[rar] = want
                    changed = true
                end
                task.wait(0.04)
            end
        end
        if changed then
            State.BagFishCounts = nil
        end
    end)
    return true
end

function Reel.syncServerAutoSell()
    if not State.EnabledSell or State.RodData.autoSell ~= true then
        return false
    end
    local togRem, rarRem = Remotes.ToggleAutoSell, Remotes.SetAutoSellRarity
    local maxRank = (State.AutoSellFilter == "Sell All (Unfav)") and 8 or (CONST.AUTO_SELL_MAX_RANK[State.AutoSellFilter] or 4)
    local key = State.AutoSellFilter
    if State.SyncedAutoSell == key and State.RodData.autoSellOn == true then
        return true
    end
    State.SyncedAutoSell = key
    task.spawn(function()
        if togRem and togRem.Parent and State.RodData.autoSellOn ~= true then
            local okT, resT = pcall(togRem.InvokeServer, togRem, true)
            if okT and resT then
                State.RodData.autoSellOn = true
            end
        end
        if rarRem and rarRem.Parent then
            for i, rar in ipairs(CONST.RARITIES_ORDERED) do
                local want = (i <= maxRank)
                local cur = (type(State.RodData.autoSellRarities) == "table" and State.RodData.autoSellRarities[rar] == true)
                if cur ~= want then
                    local okS, resS = pcall(rarRem.InvokeServer, rarRem, rar, want)
                    if okS and resS then
                        State.RodData.autoSellRarities = State.RodData.autoSellRarities or {}
                        State.RodData.autoSellRarities[rar] = want
                    end
                    task.wait(0.04)
                end
            end
        end
    end)
    return true
end

function Reel.isSellAllSafe()
    if State.AutoSellFilter == "Sell All (Unfav)" then
        return true
    end
    local keepMinRank = (CONST.AUTO_SELL_MAX_RANK[State.AutoSellFilter] or 4) + 1
    local favMinRank = CONST.AUTO_FAV_MIN_RANK[State.AutoFavoriteRarity] or 99
    if favMinRank <= keepMinRank then
        for i = keepMinRank, 8 do
            local rar = CONST.RARITIES_ORDERED[i]
            if State.SyncedAutoFav[rar] ~= true then
                return false
            end
        end
        return true
    end
    return false
end

function Reel.favoriteEligibleFish()
    local minRank = CONST.AUTO_FAV_MIN_RANK[State.AutoFavoriteRarity] or 99
    if minRank > 8 then
        return 0
    end
    local gf, tf = Remotes.GetFish, Remotes.ToggleFavorite
    if not gf or not gf.Parent or not tf or not tf.Parent then
        return 0
    end
    local okF, list = pcall(gf.InvokeServer, gf)
    if not okF or type(list) ~= "table" then
        return 0
    end
    local fc = Cfg.get("FishConfig")
    local byName = fc and fc.ByName
    local starred = 0
    for _, item in ipairs(list) do
        if type(item) == "table" and not item.f and item.u ~= nil then
            local info = byName and byName[item.n]
            local rnk = info and (CONST.RARITY_RANK[info.Rarity] or 0) or 0
            if rnk >= minRank then
                local okT = pcall(tf.InvokeServer, tf, item.u)
                if okT then
                    starred += 1
                end
            end
        end
    end
    if starred > 0 then
        State.BagFishCounts = nil
    end
    return starred
end

function Reel.burstSellFishList(uids)
    local sf = Remotes.SellFish
    if not sf or not sf.Parent or #uids == 0 then
        return false, false
    end
    local soldAny, needTp = false, false
    local idx, n = 1, #uids
    while idx <= n and State.Monitor.Active and not State.BiteActive do
        local endIdx = math.min(n, idx + 19)
        local pending = 0
        for i = idx, endIdx do
            pending += 1
            local uid = uids[i]
            task.spawn(function()
                local okS, res, info = pcall(sf.InvokeServer, sf, uid)
                if okS and res then
                    soldAny = true
                elseif okS and res == false and info == "TooFar" then
                    needTp = true
                end
                pending -= 1
            end)
        end
        local t0 = os.clock()
        while pending > 0 and (os.clock() - t0) < 2.5 do
            task.wait(0.01)
        end
        if needTp then
            break
        end
        idx = endIdx + 1
    end
    return soldAny, needTp
end

function Reel.sellFilteredBatch(isProactive, forceTrip)
    local gf, sf = Remotes.GetFish, Remotes.SellFish
    if not gf or not gf.Parent or not sf or not sf.Parent then
        State.IsSelling = false
        return
    end
    local maxRank = CONST.AUTO_SELL_MAX_RANK[State.AutoSellFilter] or 4
    local okF, list = pcall(gf.InvokeServer, gf)
    if not okF or type(list) ~= "table" then
        State.ProactiveSellCooldownUntil, State.IsSelling = os.clock() + 8, false
        return
    end
    local fc = Cfg.get("FishConfig")
    local byName = fc and fc.ByName
    local toSell = {}
    for _, item in ipairs(list) do
        if type(item) == "table" and not item.f and item.u ~= nil then
            local info = byName and byName[item.n]
            local rnk = info and CONST.RARITY_RANK[info.Rarity] or nil
            if rnk and rnk <= maxRank then
                table.insert(toSell, item.u)
            end
        end
    end
    if #toSell == 0 then
        State.ProactiveSellCooldownUntil, State.IsSelling = os.clock() + State.SellInterval, false
        return
    end
    local soldAny, needTp = Reel.burstSellFishList(toSell)
    if needTp then
        local bagCnt, bagLim = Monitor.getBagCounts()
        local isNearFull = forceTrip or (bagCnt ~= nil and bagLim > 0 and bagCnt >= (bagLim - 5)) or #toSell >= 25
        if isNearFull and not State.InAfkServer and not Util.isActionLocked() and not State.BiteActive then
            local sCF = Util.findNpcCFrame("SellFish", "SellFish")
            if sCF then
                State.IsSellingTp, State.SellingTpStartedAt = true, os.clock()
                Util.withReturnHop(function(_, _, _, hopTo)
                    if hopTo(sCF * CFrame.new(0, 0, -4), sCF.Position, true) then
                        local s2 = Reel.burstSellFishList(toSell)
                        if s2 then
                            soldAny = true
                        end
                    end
                end)
                State.IsSellingTp = false
            end
        elseif not State.WarnedSellTooFar and UI.Window then
            State.WarnedSellTooFar = true
            UI.Window:Notify({ title = "Auto Sell Warning", content = "Too far from SellFish NPC & Sell Everywhere not owned.", duration = 4 })
        end
        State.ProactiveSellCooldownUntil = os.clock() + 8
    elseif isProactive and soldAny then
        State.ProactiveSellCooldownUntil = os.clock() + 2
    else
        State.ProactiveSellCooldownUntil = os.clock() + State.SellInterval
    end
    if soldAny then
        State.BagFishCounts = nil
    end
    State.IsSelling = false
end

function Reel.invokeSellAll(isProactive, forceTrip)
    if State.IsSelling then
        return
    end
    State.LastSellTime, State.IsSelling = os.clock(), true
    if not Reel.isSellAllSafe() and Remotes.SellFish and Remotes.SellFish.Parent and Remotes.GetFish and Remotes.GetFish.Parent then
        task.spawn(Reel.sellFilteredBatch, isProactive, forceTrip)
        return
    end
    local sellRem = Remotes.SellAll
    if not sellRem or not sellRem.Parent then
        State.IsSelling = false
        return
    end
    task.spawn(function()
        if State.AutoFavoriteRarity ~= "Off" and State.NeedFavoritePass then
            State.NeedFavoritePass = false
            Reel.favoriteEligibleFish()
        end
        local okS, res, info = pcall(sellRem.InvokeServer, sellRem)
        State.BagFishCounts = nil
        if okS and res == false and info == "TooFar" then
            local bagCnt, bagLim = Monitor.getBagCounts()
            local isNearFull = forceTrip or (bagCnt ~= nil and bagLim > 0 and bagCnt >= (bagLim - 5))
            if isNearFull and not State.InAfkServer and not Util.isActionLocked() and not State.BiteActive then
                local sCF = Util.findNpcCFrame("SellFish", "SellFish")
                if sCF then
                    State.IsSellingTp, State.SellingTpStartedAt = true, os.clock()
                    Util.withReturnHop(function(_, _, _, hopTo)
                        if hopTo(sCF * CFrame.new(0, 0, -4), sCF.Position, true) then
                            pcall(sellRem.InvokeServer, sellRem)
                            task.wait(0.05)
                        end
                    end)
                    State.IsSellingTp = false
                end
            elseif not State.WarnedSellTooFar and UI.Window then
                State.WarnedSellTooFar = true
                UI.Window:Notify({ title = "Auto Sell Warning", content = "Too far from SellFish NPC & Sell Everywhere not owned.", duration = 4 })
            end
            State.ProactiveSellCooldownUntil = os.clock() + 8
        elseif okS and (res == false or info == 0 or info == "Nothing") then
            State.ProactiveSellCooldownUntil = os.clock() + State.SellInterval
        elseif isProactive then
            State.ProactiveSellCooldownUntil = os.clock() + 2
        end
        State.IsSelling = false
    end)
end

function Reel.onCleanCatch(now)
    State.WaitingForBite, State.BiteActive, State.BiteHasReeled = false, false, true
    State.CastPendingUntil, State.CastBusyUntil, State.ConsecutiveBusyFails = 0, 0, 0
    State.ConsecutiveCatches += 1
    State.ConsecutiveInvalidFails = 0
    if State.EnabledFastSafeReel then
        Reel.hideMinigameBar()
    end
    local m = State.Monitor
    if m.LastCatchTime > 0 and (now - m.LastCatchTime) <= 60 then
        m.CycleTimeSum += (now - m.LastCatchTime)
        m.CycleTimeCount += 1
    end
    m.LastCatchTime = now
    if State.AutoTunePingBuffer and State.ConsecutiveCatches >= 30 and (now - State.LastBufferAdjustAt) >= 45 then
        local floorTarget = math.max(0.01, State.AutoTuneFloorBuffer)
        if State.PingBuffer > floorTarget + 0.005 then
            State.PingBuffer = math.max(floorTarget, math.floor((State.PingBuffer - 0.01) * 100 + 0.5) / 100)
            State.LastBufferAdjustAt, State.ConsecutiveCatches = now, 0
            Reel.updatePingSlider()
        end
    end
    if State.EnabledCast and State.CastMode == "Smart Cast" and Remotes.Cast and Remotes.Cast.Parent and not Util.isActionLocked() and not State.InAfkServer and not State.IsFarmPausedNoWater and not State.Coffee.HoldingTool then
        State.LastCastSentAt, State.CastPendingUntil = now, now + 0.35
        pcall(Remotes.Cast.FireServer, Remotes.Cast, Engine.getCastTargetVector(), State.CastPower)
    end
end

function Reel.onServerEvent(eventName, data)
    local now = os.clock()
    State.LastServerActivityAt = now
    if eventName == "State" and type(data) == "table" then
        Monitor.syncRodState(data)
    elseif eventName == "ForceAuto" then
        if Remotes.SetAuto and Remotes.SetAuto.Parent then
            task.defer(function()
                pcall(Remotes.SetAuto.InvokeServer, Remotes.SetAuto, false)
            end)
        end
    elseif eventName == "CastOk" then
        State.WaitingForBite, State.WaitingSince = true, now
        State.CastPendingUntil, State.CastBusyUntil, State.ConsecutiveBusyFails = 0, 0, 0
    elseif eventName == "Bite" and type(data) == "table" then
        State.WaitingForBite, State.BiteActive, State.BiteAt = false, true, now
        State.BiteTaps, State.BiteIsAuto, State.BiteHasReeled = tonumber(data.taps) or 13, (data.auto == true), false
        State.LastReelAttemptAt, State.CastPendingUntil, State.ConsecutiveBusyFails = 0, 0, 0
        Reel.recalcSafeTime()
    elseif eventName == "CrystalCaught" then
        Reel.onCleanCatch(now)
    elseif eventName == "Caught" then
        Reel.onCleanCatch(now)
        local m = State.Monitor
        m.TotalCaught += 1
        table.insert(m.RecentCatches, now)
        local rarity = (type(data) == "table" and data.rarity) or "Common"
        local fishName = (type(data) == "table" and data.name) or "Fish"
        local weightKg = (type(data) == "table" and (tonumber(data.kg) or tonumber(data.weight))) or nil
        local rawChance = (type(data) == "table" and (tonumber(data.oneIn) or tonumber(data.chance))) or nil
        if rarity == "Mythic" or rarity == "Secret" or rarity == "Supremacy" or rarity == "Primordial" then
            State.BagFishCounts = nil
            if State.AutoFavoriteRarity ~= "Off" and State.SyncedAutoFav[rarity] ~= true then
                State.NeedFavoritePass = true
            end
        end
        m.RarityCounts[rarity] = (m.RarityCounts[rarity] or 0) + 1
        local lvlCfg = Cfg.get("LevelConfig")
        local xpTbl = (lvlCfg and lvlCfg.FishXp) or CONST.DEFAULT_FISH_XP
        local vipMult = (Monitor.detectVip() and (1 + ((lvlCfg and tonumber(lvlCfg.VipBonus)) or 0.25))) or 1
        m.SessionFishXp += ((tonumber(xpTbl[rarity]) or 5) * vipMult)
        Webhook.rareCatch(fishName, rarity, weightKg, rawChance)
        if rarity == "Primordial" and State.Progression.AutoForgePrimordial then
            State.Progression.LastForgeCheckAt = 0
        end
        if State.EnabledSell and now >= State.ProactiveSellCooldownUntil then
            local bagCnt, bagLim = Monitor.getBagCounts()
            if bagCnt ~= nil and bagLim > 0 and bagCnt >= (bagLim - 4) then
                Reel.invokeSellAll(true, true)
            end
        end
    elseif eventName == "Failed" then
        State.WaitingForBite, State.BiteActive, State.BiteHasReeled = false, false, true
        State.CastPendingUntil, State.ConsecutiveBusyFails = 0, 0
        State.Monitor.TotalFailed += 1
        local reason = type(data) == "table" and data.reason or "Other"
        if State.Monitor.FailReasons[reason] ~= nil then
            State.Monitor.FailReasons[reason] += 1
        else
            State.Monitor.FailReasons.Other += 1
        end
        if reason == "Invalid" then
            State.Monitor.InvalidFails += 1
            State.ConsecutiveCatches = 0
            State.ConsecutiveInvalidFails += 1
            State.LastBufferAdjustAt = now
            local stepped = false
            if State.ReelTimingMode == "Fastest Zero-Fail (Auto)" and State.AutoTuneTier < 3 then
                State.AutoTuneTier += 1
                State.AutoTuneLockedTier = math.max(State.AutoTuneLockedTier, State.AutoTuneTier)
                stepped = true
            end
            if State.AutoTunePingBuffer and not stepped then
                local newBuf = math.min(0.35, math.floor((State.PingBuffer + 0.02) * 100 + 0.5) / 100)
                if newBuf > State.PingBuffer then
                    State.PingBuffer = newBuf
                    State.AutoTuneFloorBuffer = math.max(State.AutoTuneFloorBuffer, newBuf)
                    Reel.updatePingSlider()
                end
            end
            if State.ConsecutiveInvalidFails >= 5 then
                Webhook.alert("Repeated 'Invalid' Fails Detected", string.format("%d consecutive Invalid fails. Tier %d | Buffer: %.2fs.", State.ConsecutiveInvalidFails, State.AutoTuneTier, State.PingBuffer), CONST.RARITY_COLORS.Alert)
            end
        elseif reason == "Full" and State.EnabledSell and not State.IsSelling then
            Reel.invokeSellAll(true, true)
        end
    elseif eventName == "CastFail" and type(data) == "table" then
        State.CastPendingUntil = 0
        if data.reason == "Busy" then
            State.CastBusyUntil = now + 0.03
            if not State.BiteActive and not State.WaitingForBite then
                State.ConsecutiveBusyFails += 1
                if State.ConsecutiveBusyFails >= 12 then
                    State.ConsecutiveBusyFails = 0
                    if Remotes.Cancel and Remotes.Cancel.Parent then
                        pcall(Remotes.Cancel.FireServer, Remotes.Cancel)
                    end
                end
            end
        else
            State.ConsecutiveBusyFails, State.WaitingForBite = 0, false
            if not State.BiteActive then
                State.BiteHasReeled = false
            end
            if data.reason == "NotWater" and State.EnabledPauseNoWater then
                State.LastWaterCheckAt = now
                Water.refresh(true, true)
            elseif data.reason == "Full" and State.EnabledSell and not State.IsSelling then
                Reel.invokeSellAll(true, true)
            end
        end
    end
end

function Coffee.utcDay()
    local cc = Cfg.syncCoffeeCache()
    local nowEp = Util.serverNow()
    if cc and type(cc.dayNumber) == "function" then
        local okD, d = pcall(cc.dayNumber, nowEp)
        if okD and type(d) == "number" then
            return d
        end
    end
    return math.floor(nowEp / 86400)
end

function Coffee.isCoffeeTool(tool)
    if not tool or not tool:IsA("Tool") then
        return false
    end
    if tool:GetAttribute("CoffeeId") ~= nil then
        return true
    end
    Cfg.syncCoffeeCache()
    return (Cache.CoffeeNames or CONST.COFFEE_NAMES)[tool.Name] == true
end

function Coffee.syncHeldFlag()
    local char = LocalPlayer.Character
    local holding = false
    if char then
        for _, c in ipairs(char:GetChildren()) do
            if Coffee.isCoffeeTool(c) then
                holding = true
                break
            end
        end
    end
    State.Coffee.HoldingTool = holding
    return holding
end

function Coffee.cacheFellicia()
    local cf = Util.findNpcCFrame("Fellicia", "Fellicia")
    if cf then
        State.Coffee.FelliciaCFrame, envGlobal._SaujanaFelliciaCF = cf, cf
    elseif not State.Coffee.FelliciaCFrame and typeof(envGlobal._SaujanaFelliciaCF) == "CFrame" then
        State.Coffee.FelliciaCFrame = envGlobal._SaujanaFelliciaCF
    end
end

function Coffee.getActiveInfo()
    local cc = Cfg.syncCoffeeCache()
    local activeId = LocalPlayer:GetAttribute("CoffeeActive")
    local endEpoch = tonumber(LocalPlayer:GetAttribute("CoffeeEnd")) or 0
    local nowEp = Util.serverNow()
    if type(activeId) == "string" and activeId ~= "" and endEpoch > nowEp then
        local info = (cc and cc.ById) and cc.ById[activeId] or nil
        return activeId, (info and info.Name) or activeId, (endEpoch - nowEp)
    end
    return nil, nil, 0
end

function Coffee.getItemsFrame()
    if Cache.ItemsFrame and Cache.ItemsFrame.Parent then
        return Cache.ItemsFrame
    end
    local bp = PlayerGui and PlayerGui:FindFirstChild("Backpack")
    local inv = bp and bp:FindFirstChild("Inventory")
    Cache.ItemsFrame = inv and inv:FindFirstChild("Frame")
    return Cache.ItemsFrame
end

function Coffee.isHotbarFull()
    local bp = PlayerGui and PlayerGui:FindFirstChild("Backpack")
    local hotBar = bp and bp:FindFirstChild("hotBar")
    if not hotBar then
        return false
    end
    local filled = 0
    for i = 1, 6 do
        local slot = hotBar:FindFirstChild(tostring(i))
        local tn = slot and slot:FindFirstChild("toolName")
        if tn and (tn:IsA("TextLabel") or tn:IsA("TextButton")) and tn.Text ~= "" then
            filled += 1
        end
    end
    return filled >= 6
end

function Coffee.getInvCount(coffeeId)
    local attrCount = tonumber(LocalPlayer:GetAttribute("CoffeeInv_" .. coffeeId)) or 0
    if attrCount > 0 then
        return attrCount
    end
    local frame = Coffee.getItemsFrame()
    local tile = frame and frame:FindFirstChild("Coffee_" .. coffeeId)
    local amtLbl = tile and tile:FindFirstChild("Amount")
    local matchStr = amtLbl and amtLbl:IsA("TextLabel") and string.match(amtLbl.Text or "", "(%d+)") or nil
    local parsed = matchStr and tonumber(matchStr) or nil
    return parsed or (tile and 1 or 0)
end

function Coffee.hasTicket(coffeeId)
    local attrCount = tonumber(LocalPlayer:GetAttribute("CoffeeTicket_" .. coffeeId)) or 0
    if attrCount > 0 then
        return true, attrCount
    end
    local frame = Coffee.getItemsFrame()
    local tile = frame and frame:FindFirstChild("CoffeeTicket_" .. coffeeId)
    if tile then
        local amtLbl = tile:FindFirstChild("Amount")
        local matchStr = amtLbl and amtLbl:IsA("TextLabel") and string.match(amtLbl.Text or "", "(%d+)") or nil
        return true, (matchStr and tonumber(matchStr)) or 1
    end
    return false, 0
end

function Coffee.getCandidateOrder()
    if State.Coffee.Preference ~= "Best Available" and type(State.Coffee.Preference) == "string" then
        return { State.Coffee.Preference }
    end
    Cfg.syncCoffeeCache()
    return Cache.CoffeeOrder or CONST.COFFEE_ORDER
end

function Coffee.tradesRemaining()
    local cc = Cfg.syncCoffeeCache()
    local dayNum = Coffee.utcDay()
    if State.Coffee.DailyLimitDay == dayNum then
        return 0
    end
    local used = (tonumber(LocalPlayer:GetAttribute("CoffeeDay")) == dayNum) and (tonumber(LocalPlayer:GetAttribute("CoffeeN")) or 0) or 0
    local attrLimit = tonumber(LocalPlayer:GetAttribute("CoffeeLimit"))
    local cfgLimit = (cc and type(cc.limitFor) == "function") and tonumber(cc.limitFor(LocalPlayer)) or nil
    local limit = (attrLimit and attrLimit > 0) and attrLimit or (cfgLimit or (LocalPlayer:GetAttribute("CoffeeMember") == true and CONST.COFFEE_MEMBER_LIMIT or CONST.COFFEE_DEFAULT_LIMIT))
    return math.max(0, limit - used)
end

function Coffee.getBagFishCounts(forceRefresh)
    local now = os.clock()
    if not forceRefresh and State.BagFishCounts and (now - State.BagFishCountsAt) < 15 then
        return State.BagFishCounts
    end
    local gf = Remotes.GetFish
    if not gf or not gf.Parent then
        return nil
    end
    local okF, list = pcall(gf.InvokeServer, gf)
    if not okF or type(list) ~= "table" then
        return nil
    end
    local fc = Cfg.get("FishConfig")
    local byName = fc and fc.ByName
    local counts = { Mythic = 0, Secret = 0, Supremacy = 0 }
    for _, item in ipairs(list) do
        if type(item) == "table" and not item.f then
            local info = byName and byName[item.n]
            if info and counts[info.Rarity] ~= nil then
                counts[info.Rarity] += 1
            end
        end
    end
    State.BagFishCounts, State.BagFishCountsAt = counts, now
    return counts
end

function Coffee.canAffordFishRecipe(cid, counts)
    if not counts then
        return false
    end
    local cc = Cfg.syncCoffeeCache()
    local entry = (cc and cc.ById and cc.ById[cid]) or CONST.COFFEE_DEFAULT_COSTS[cid]
    local costTbl = entry and ((LocalPlayer:GetAttribute("CoffeeMember") == true and entry.MemberCost) or entry.Cost)
    if type(costTbl) ~= "table" then
        return false
    end
    for rar, need in pairs(costTbl) do
        if (counts[rar] or 0) < (tonumber(need) or 999) then
            return false
        end
    end
    return true
end

function Coffee.getStatusSummary()
    local id, display, left = Coffee.getActiveInfo()
    if id then
        return string.format("%s (%s left)", tostring(display), Util.formatDur(left))
    end
    local cc, parts = Cfg.syncCoffeeCache(), {}
    for _, cid in ipairs(Cache.CoffeeOrder or CONST.COFFEE_ORDER) do
        local inv = Coffee.getInvCount(cid)
        local _, tix = Coffee.hasTicket(cid)
        if inv > 0 or tix > 0 then
            table.insert(parts, string.format("%s (%d bag, %d tix)", (cc and cc.ById and cc.ById[cid] and cc.ById[cid].Name) or cid, inv, tix))
        end
    end
    if #parts > 0 then
        return "Ready: " .. table.concat(parts, " | ")
    end
    return Coffee.tradesRemaining() <= 0 and "Daily limit reached (0 left)" or "None active"
end

function Coffee.shouldTriggerNow()
    local mode = State.Coffee.TriggerMode
    if mode == "Always (24/7)" then
        return true
    elseif mode == "Events + Meteor/Winter" then
        local w = tostring(workspace:GetAttribute("Weather") or "")
        return State.Primordial.CurrentEvent ~= nil or State.Galatama.InEvent or w == "Meteor" or w == "Winter"
    elseif mode == "Events (Galatama + Primordial)" then
        return State.Primordial.CurrentEvent ~= nil or State.Galatama.InEvent
    end
    return State.Primordial.CurrentEvent ~= nil
end

function Coffee.findHeldOrBackpackTool(targetId)
    local cc = Cfg.syncCoffeeCache()
    local targetName = (targetId and cc and cc.ById and cc.ById[targetId] and cc.ById[targetId].Name) or nil
    for _, container in ipairs({ LocalPlayer.Character, LocalPlayer:FindFirstChild("Backpack") }) do
        if container then
            for _, child in ipairs(container:GetChildren()) do
                if child:IsA("Tool") then
                    local cid = child:GetAttribute("CoffeeId")
                    if targetId then
                        if cid == targetId or (targetName and child.Name == targetName) then
                            return child, cid or targetId
                        end
                    elseif Coffee.isCoffeeTool(child) then
                        return child, cid or child.Name
                    end
                end
            end
        end
    end
    return nil, nil
end

function Coffee.drinkExistingTool(tool, labelId)
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not tool or not tool.Parent or not char or not hum or hum.Health <= 0 then
        return false
    end
    if tool.Parent ~= char then
        hum:EquipTool(tool)
        local eqAt = os.clock()
        while tool.Parent ~= char and (os.clock() - eqAt) < 1.0 do
            task.wait(0.05)
        end
    end
    if tool.Parent ~= char then
        return false
    end
    State.Coffee.HoldingTool = true
    local enAt = os.clock()
    while not tool.Enabled and (os.clock() - enAt) < 0.8 do
        task.wait(0.05)
    end
    for _ = 1, 3 do
        if tool.Parent ~= char then
            break
        end
        if tool.Enabled then
            tool:Activate()
        end
        local actWait = os.clock()
        while (os.clock() - actWait) < 0.8 do
            if Coffee.getActiveInfo() or not tool.Parent then
                if UI.Window then
                    UI.Window:Notify({ title = "Coffee Boost Active!", content = "Drank " .. tostring(labelId or tool.Name), duration = 3 })
                end
                return true
            end
            task.wait(0.1)
        end
    end
    return false
end

function Coffee.pullAndDrink(cid)
    State.Coffee.IsDrinking, State.Coffee.DrinkStartedAt, State.Coffee.LastAttemptAt = true, os.clock(), os.clock() + 8
    local drank = Util.withReturnHop(function()
        local existingTool, existingId = Coffee.findHeldOrBackpackTool(nil)
        if existingTool then
            return Coffee.drinkExistingTool(existingTool, existingId)
        end
        if Coffee.isHotbarFull() then
            if not State.Coffee.WarnedHotbar and UI.Window then
                State.Coffee.WarnedHotbar = true
                UI.Window:Notify({ title = "Coffee Blocked", content = "Hotbar full - free 1 slot for Coffee", duration = 4 })
            end
            return false
        end
        local holdRem = Remotes.CoffeeHold
        if holdRem and holdRem.Parent then
            local okH, holdRes, holdReason = pcall(holdRem.InvokeServer, holdRem, cid)
            if okH and holdRes == false then
                if holdReason == "HotbarFull" and not State.Coffee.WarnedHotbar and UI.Window then
                    State.Coffee.WarnedHotbar = true
                    UI.Window:Notify({ title = "Coffee Blocked", content = "Hotbar full - free 1 tool slot for Coffee", duration = 4 })
                end
                return false
            end
        else
            local tile = Coffee.getItemsFrame() and Coffee.getItemsFrame():FindFirstChild("Coffee_" .. cid)
            if tile then
                Util.triggerBtn(tile)
            end
        end
        local tool, waitAt = nil, os.clock()
        while not tool and (os.clock() - waitAt) < 1.5 do
            tool = Coffee.findHeldOrBackpackTool(cid) or Coffee.findHeldOrBackpackTool(nil)
            if tool then
                break
            end
            task.wait(0.1)
        end
        return tool and Coffee.drinkExistingTool(tool, cid) or false
    end)
    State.Coffee.IsDrinking = false
    Coffee.syncHeldFlag()
    return drank == true
end

function Coffee.buildBrewTasks()
    local tasksToTry, candidates = {}, Coffee.getCandidateOrder()
    for _, cid in ipairs(candidates) do
        if Coffee.hasTicket(cid) then
            table.insert(tasksToTry, { cid, true })
        end
    end
    if State.Coffee.AllowFishTrade and Coffee.tradesRemaining() > 0 then
        local counts = Coffee.getBagFishCounts(false)
        if counts then
            for _, cid in ipairs(candidates) do
                if Coffee.canAffordFishRecipe(cid, counts) then
                    table.insert(tasksToTry, { cid, false })
                end
            end
        end
    end
    return tasksToTry
end

function Coffee.brewBatchAndDrink(tasksToTry)
    local brewRem = Remotes.CoffeeBrew
    if not brewRem or not brewRem.Parent or #tasksToTry == 0 then
        return false
    end
    if Coffee.isHotbarFull() then
        if not State.Coffee.WarnedHotbar and UI.Window then
            State.Coffee.WarnedHotbar = true
            UI.Window:Notify({ title = "Coffee Skipped", content = "Hotbar full - free 1 tool slot before brewing", duration = 4 })
        end
        State.Coffee.BrewCooldownUntil = os.clock() + 30
        return false
    end
    State.Coffee.IsDrinking, State.Coffee.DrinkStartedAt, State.Coffee.LastAttemptAt = true, os.clock(), os.clock() + 12
    local brewedId = nil
    Util.withReturnHop(function(_, _, _, hopTo)
        local function tryBrew(cid, useTicket)
            local okB, res = pcall(brewRem.InvokeServer, brewRem, cid, useTicket and "ticket" or nil)
            return (okB and type(res) == "table") and res or { ok = false, reason = "Error" }
        end
        local needVisit, sawLimit, sawLevel = false, false, false
        for _, item in ipairs(tasksToTry) do
            if item[2] or (not sawLimit and Coffee.tradesRemaining() > 0) then
                local res = tryBrew(item[1], item[2])
                if res.ok then
                    brewedId, State.BagFishCounts = item[1], nil
                    break
                elseif res.reason == "Far" then
                    needVisit = true
                    break
                elseif res.reason == "DailyLimit" and not item[2] then
                    sawLimit = true
                elseif res.reason == "Level" then
                    sawLevel = true
                    break
                end
            end
        end
        if not brewedId and needVisit and State.Coffee.AutoVisitFellicia then
            Coffee.cacheFellicia()
            local fCF = State.Coffee.FelliciaCFrame
            if not fCF then
                State.Coffee.NoFelliciaUntil = os.clock() + 120
            elseif hopTo(fCF * CFrame.new(0, 0, -4), fCF.Position, false) then
                if (tonumber(LocalPlayer:GetAttribute("CoffeeQuestStep")) or 0) < 1 and Remotes.CoffeeMeet and Remotes.CoffeeMeet.Parent then
                    pcall(Remotes.CoffeeMeet.InvokeServer, Remotes.CoffeeMeet)
                    task.wait(0.2)
                end
                sawLimit, sawLevel = false, false
                for _, item in ipairs(tasksToTry) do
                    if item[2] or (not sawLimit and Coffee.tradesRemaining() > 0) then
                        local res2 = nil
                        for retry = 1, 3 do
                            res2 = tryBrew(item[1], item[2])
                            if res2.reason == "Busy" and retry < 3 then
                                task.wait(0.5)
                            elseif res2.reason == "Far" and retry < 3 then
                                hopTo(fCF * CFrame.new(0, 0, -3.5), fCF.Position, true)
                            else
                                break
                            end
                        end
                        if res2 and res2.ok then
                            brewedId, State.BagFishCounts = item[1], nil
                            break
                        elseif res2 and res2.reason == "DailyLimit" and not item[2] then
                            sawLimit = true
                        elseif res2 and res2.reason == "Level" then
                            sawLevel = true
                            break
                        elseif res2 and res2.reason == "NotEnough" and not item[2] then
                            State.BagFishCounts = nil
                        end
                    end
                end
            end
        end
        if sawLimit then
            State.Coffee.DailyLimitDay = Coffee.utcDay()
        end
        if sawLevel then
            State.Coffee.LevelLockedUntil = os.clock() + 120
        end
        if brewedId then
            if UI.Window then
                UI.Window:Notify({ title = "Coffee Brewed", content = "Crafted " .. brewedId, duration = 3 })
            end
            local waitStart = os.clock()
            while Coffee.getInvCount(brewedId) <= 0 and not Coffee.findHeldOrBackpackTool(brewedId) and (os.clock() - waitStart) < 4.5 do
                task.wait(0.2)
            end
        else
            State.Coffee.BrewCooldownUntil = os.clock() + 45
        end
    end)
    State.Coffee.IsDrinking = false
    if brewedId then
        return Coffee.pullAndDrink(brewedId)
    end
    return false
end

function Coffee.prepareOrEvaluate(syncNow)
    local c = State.Coffee
    if not c.Enabled or c.IsDrinking or State.InAfkServer or Coffee.getActiveInfo() then
        return
    end
    local now = os.clock()
    if not syncNow and (Util.isActionLocked() or (now - c.LastAttemptAt) < 4) then
        return
    end
    if not Coffee.shouldTriggerNow() then
        return
    end
    c.LastAttemptAt = now
    local existingTool, existingId = Coffee.findHeldOrBackpackTool(nil)
    if existingTool then
        if syncNow then
            Coffee.pullAndDrink(existingId)
        else
            task.spawn(Coffee.pullAndDrink, existingId)
        end
        return
    end
    for _, cid in ipairs(Coffee.getCandidateOrder()) do
        if Coffee.getInvCount(cid) > 0 then
            if syncNow then
                Coffee.pullAndDrink(cid)
            else
                task.spawn(Coffee.pullAndDrink, cid)
            end
            return
        end
    end
    if now < c.BrewCooldownUntil or now < c.LevelLockedUntil or now < c.NoFelliciaUntil then
        return
    end
    local cc = Cfg.syncCoffeeCache()
    local curLvl = Monitor.readLevelXp()
    if cc and cc.RequireLevel and curLvl and curLvl < cc.RequireLevel then
        return
    end
    local tasksToTry = Coffee.buildBrewTasks()
    if #tasksToTry > 0 then
        c.BrewCooldownUntil = now + (syncNow and 20 or 15)
        if syncNow then
            Coffee.brewBatchAndDrink(tasksToTry)
        else
            task.spawn(Coffee.brewBatchAndDrink, tasksToTry)
        end
    end
end

function Quests.notify(title, text, color)
    if UI.Window then
        task.defer(function()
            UI.Window:Notify({ title = title, content = text, duration = 4 })
        end)
    end
    if State.Quests.NotifyWebhook then
        Webhook.enqueue({ title = title, description = text, color = color or CONST.RARITY_COLORS.Quest })
    end
end

function Quests.collectWorldNodes(opts)
    local folder = opts.getFolder()
    if not folder then
        return 0
    end
    local picked = 0
    Util.withReturnHop(function(char, hrp, hum, hopTo)
        if opts.beforeStart then
            opts.beforeStart(hopTo)
        end
        local takenSet = {}
        for v in string.gmatch(tostring(LocalPlayer:GetAttribute(opts.takenAttr) or ""), "[^,]+") do
            takenSet[tonumber(v) or v] = true
        end
        local targets, seen = {}, {}
        for _, ch in ipairs(folder:GetChildren()) do
            local id = ch:GetAttribute(opts.idAttr)
            if opts.matchChild(ch) and id and not takenSet[id] and not seen[id] then
                seen[id] = true
                local pos = opts.posOfChild(ch)
                if pos then
                    table.insert(targets, { id = id, pos = pos, inst = ch })
                end
            end
        end
        for k, v in pairs(folder:GetAttributes()) do
            local idNum = tonumber(string.match(k, opts.posAttrPattern))
            if idNum and typeof(v) == "Vector3" and not takenSet[idNum] and not seen[idNum] then
                seen[idNum] = true
                table.insert(targets, { id = idNum, pos = v, inst = nil })
            end
        end
        local firePromptFn = Util.getExecutorFunc("fireproximityprompt")
        for _, item in ipairs(targets) do
            if not State.Monitor.Active or State.InAfkServer or not char.Parent or not hrp.Parent or hum.Health <= 0 then
                break
            end
            if opts.abortIf and opts.abortIf() then
                break
            end
            if not string.find("," .. tostring(LocalPlayer:GetAttribute(opts.takenAttr) or "") .. ",", "," .. tostring(item.id) .. ",", 1, true) then
                if hopTo(CFrame.new(item.pos + Vector3.new(0, 3, 0)), item.pos, true) then
                    local inst = item.inst
                    if not inst or not inst.Parent then
                        for _, ch in ipairs(folder:GetChildren()) do
                            if opts.matchChild(ch) and ch:GetAttribute(opts.idAttr) == item.id then
                                inst = ch
                                break
                            end
                        end
                    end
                    local prompt = inst and (inst:FindFirstChild(opts.promptName or "") or inst:FindFirstChildWhichIsA("ProximityPrompt", true))
                    if prompt and prompt:IsA("ProximityPrompt") then
                        prompt.Enabled = true
                        local gotIt = false
                        if firePromptFn then
                            pcall(firePromptFn, prompt)
                            task.wait(0.22)
                            gotIt = string.find("," .. tostring(LocalPlayer:GetAttribute(opts.takenAttr) or "") .. ",", "," .. tostring(item.id) .. ",", 1, true) ~= nil
                        end
                        if not gotIt then
                            pcall(prompt.InputHoldBegin, prompt)
                            task.wait((tonumber(prompt.HoldDuration) or 0.5) + 0.14)
                            pcall(prompt.InputHoldEnd, prompt)
                            local t0 = os.clock()
                            while (os.clock() - t0) < 0.9 do
                                if string.find("," .. tostring(LocalPlayer:GetAttribute(opts.takenAttr) or "") .. ",", "," .. tostring(item.id) .. ",", 1, true) then
                                    gotIt = true
                                    break
                                end
                                task.wait(0.08)
                            end
                        end
                        if gotIt then
                            picked += 1
                        end
                    end
                end
            end
        end
        if opts.afterCollect then
            opts.afterCollect(hopTo)
        end
    end)
    return picked
end

function Quests.checkPlaytime()
    local q = State.Quests
    if q.Mode == "Disabled" or q.IsClaiming then
        return
    end
    local claimable = tonumber(LocalPlayer:GetAttribute("QuestClaimable")) or 0
    if claimable <= 0 then
        q.LastPlaytimeAlert = ""
        return
    end
    if q.Mode == "Notify Only" then
        local key = tostring(claimable)
        if q.LastPlaytimeAlert ~= key then
            q.LastPlaytimeAlert = key
            Quests.notify("Playtime Quest Ready", string.format("%d Playtime milestone(s) ready to claim.", claimable))
        end
        return
    end
    local getRem, claimRem = Remotes.QuestGetState, Remotes.QuestClaim
    if not getRem or not getRem.Parent or not claimRem or not claimRem.Parent then
        return
    end
    q.IsClaiming = true
    pcall(function()
        local okS, st = pcall(getRem.InvokeServer, getRem)
        if not okS or type(st) ~= "table" or not st.loaded then
            return
        end
        local dqCfg = Cfg.get("DailyQuestConfig")
        local list = (dqCfg and type(dqCfg.Quests) == "table" and dqCfg.Quests) or CONST.DEFAULT_PLAYTIME_QUESTS
        local secs, claimedTbl = tonumber(st.seconds) or 0, type(st.claimed) == "table" and st.claimed or {}
        local claimedCount, totalCoins = 0, 0
        for idx, milestone in ipairs(list) do
            if not claimedTbl[idx] and secs >= (tonumber(milestone.Minutes) or 99999) * 60 then
                local okC, okRes, newSt = pcall(claimRem.InvokeServer, claimRem, idx)
                if okC and okRes then
                    claimedCount += 1
                    totalCoins += (tonumber(milestone.Coin) or 0)
                    if type(newSt) == "table" and type(newSt.claimed) == "table" then
                        claimedTbl, secs = newSt.claimed, tonumber(newSt.seconds) or secs
                    else
                        claimedTbl[idx] = true
                    end
                    task.wait(0.1)
                end
            end
        end
        if claimedCount > 0 then
            Quests.notify("Playtime Quests Claimed", string.format("Claimed %d Playtime Quest(s) (+%s coins)", claimedCount, Util.formatShort(totalCoins)))
        end
    end)
    q.IsClaiming = false
end

function Quests.checkWeekly()
    local q = State.Quests
    if q.Mode == "Disabled" or q.IsClaiming then
        return
    end
    local claimable = tonumber(LocalPlayer:GetAttribute("QuestWeeklyClaimable")) or 0
    if claimable <= 0 then
        q.LastWeeklyAlert = ""
        return
    end
    if q.Mode == "Notify Only" then
        local key = tostring(claimable)
        if q.LastWeeklyAlert ~= key then
            q.LastWeeklyAlert = key
            Quests.notify("Weekly Quest Ready", string.format("%d Weekly reward(s) ready to claim.", claimable))
        end
        return
    end
    local wGet, wClaim, wBonus = Remotes.QuestWeeklyGet, Remotes.QuestWeeklyClaim, Remotes.QuestWeeklyBonus
    if not wGet or not wGet.Parent or not wClaim or not wClaim.Parent then
        return
    end
    q.IsClaiming = true
    pcall(function()
        local okS, st = pcall(wGet.InvokeServer, wGet)
        if not okS or type(st) ~= "table" or not st.loaded or type(st.quests) ~= "table" then
            return
        end
        local claimedCount, totalCoins, bonusTickets = 0, 0, 0
        for idx, mission in ipairs(st.quests) do
            if not mission.claimed and (tonumber(mission.progress) or 0) >= math.max(1, tonumber(mission.goal) or 1) then
                local okC, okRes, newSt = pcall(wClaim.InvokeServer, wClaim, idx)
                if okC and okRes then
                    claimedCount += 1
                    totalCoins += (tonumber(mission.coins) or 0)
                    if type(newSt) == "table" and newSt.loaded then
                        st = newSt
                    end
                    task.wait(0.1)
                end
            end
        end
        if wBonus and wBonus.Parent and type(st.bonus) == "table" and st.bonus.ready == true and not st.bonus.claimed then
            local okB, okBRes = pcall(wBonus.InvokeServer, wBonus)
            if okB and okBRes then
                claimedCount += 1
                totalCoins += (tonumber(st.bonus.coins) or 0)
                bonusTickets += (tonumber(st.bonus.tickets) or 0)
            end
        end
        if claimedCount > 0 then
            Quests.notify("Weekly Quests Claimed", string.format("Claimed %d Weekly reward(s) (+%s coins%s)", claimedCount, Util.formatShort(totalCoins), bonusTickets > 0 and (" + " .. tostring(bonusTickets) .. " Enh Tix") or ""))
        end
    end)
    q.IsClaiming = false
end

function Quests.checkAdventure()
    local q = State.Quests
    if not q.AutoAdventure or q.Mode ~= "Auto-Claim & Notify" or q.IsClaiming then
        return
    end
    local advClaimable = tonumber(LocalPlayer:GetAttribute("QuestAdvClaimable")) or 0
    local goalClaimable = tonumber(LocalPlayer:GetAttribute("BeginnerGoalClaimable")) or 0
    if advClaimable <= 0 and goalClaimable <= 0 then
        return
    end
    q.IsClaiming = true
    pcall(function()
        local claimRem = Remotes.QuestClaimAdventure
        if claimRem and claimRem.Parent and advClaimable > 0 then
            local claimedCount, totalCoins = 0, 0
            for qId, checkFn in pairs(CONST.ADVENTURE_QUEST_CHECKS) do
                if LocalPlayer:GetAttribute("QuestAdvClaimed_" .. qId) ~= true and checkFn() then
                    local okC, okRes, rewardTbl = pcall(claimRem.InvokeServer, claimRem, qId)
                    if okC and okRes then
                        claimedCount += 1
                        if type(rewardTbl) == "table" then
                            totalCoins += (tonumber(rewardTbl.Coins) or 0)
                        end
                        task.wait(0.1)
                    end
                end
            end
            if claimedCount > 0 then
                Quests.notify("Adventure Quests Claimed", string.format("Claimed %d Adventure reward(s) (+%s coins)", claimedCount, Util.formatShort(totalCoins)))
            end
        end
        if goalClaimable > 0 then
            pcall(function()
                local ps = LocalPlayer:FindFirstChild("PlayerScripts")
                local obUI = ps and require(ps.Client.Modules.Onboarding.OnboardingUI)
                if type(obUI) == "table" and type(obUI.goalList) == "function" and type(obUI.claimGoal) == "function" then
                    local gCount, gCoins = 0, 0
                    for idx, g in ipairs(obUI.goalList() or {}) do
                        if type(g) == "table" and g.done and not g.claimed then
                            local okG, rew = obUI.claimGoal(idx)
                            if okG then
                                gCount += 1
                                gCoins += (tonumber(rew) or 0)
                                task.wait(0.1)
                            end
                        end
                    end
                    if gCount > 0 then
                        Quests.notify("Beginner Goals Claimed", string.format("Claimed %d goal(s) (+%s coins)", gCount, Util.formatShort(gCoins)))
                    end
                end
            end)
        end
    end)
    q.IsClaiming = false
end

function Quests.checkSakuraExchange(st)
    local q = State.Quests
    if q.AutoSakuraExchange == "Off" or q.Mode ~= "Auto-Claim & Notify" then
        return
    end
    local exRem = Remotes.EventExchange
    if not exRem or not exRem.Parent or os.clock() < q.ExchangeCooldownUntil then
        return
    end
    local evCfg = Cfg.get("EventConfig")
    local curEv = evCfg and type(evCfg.current) == "function" and evCfg.current() or nil
    if not curEv or type(curEv.ShopById) ~= "table" then
        return
    end
    if type(st) ~= "table" then
        local eGet = Remotes.EventGet
        if not eGet or not eGet.Parent then
            return
        end
        local okG, resG = pcall(eGet.InvokeServer, eGet)
        if not okG or type(resG) ~= "table" or not resG.ok then
            return
        end
        st = resG
    end
    if st.phase ~= "live" and st.phase ~= "exchange" then
        return
    end
    local pts, shopState = tonumber(st.pts) or 0, type(st.shop) == "table" and st.shop or {}
    local order = (q.AutoSakuraExchange == "Limited First -> Tix")
        and { "rod", "border", "theme", "t_enhance", "t_signature", "t_lucky", "t_fortune" }
        or { "t_enhance", "t_signature", "t_lucky", "t_fortune" }
    q.ExchangeCooldownUntil = os.clock() + 20
    local boughtNames = {}
    for _, itemId in ipairs(order) do
        local def, sEntry = curEv.ShopById[itemId], shopState[itemId]
        if def and sEntry and sEntry.ready and not sEntry.owned then
            local limit, bought, cost = tonumber(def.Limit) or 1, tonumber(sEntry.bought) or 0, tonumber(def.Cost) or 999999
            if bought < limit and pts >= cost then
                local okEx, exRes, _, newSt = pcall(exRem.InvokeServer, exRem, itemId)
                if okEx and exRes then
                    table.insert(boughtNames, type(def.Name) == "table" and (def.Name[2] or def.Name[1]) or itemId)
                    if type(newSt) == "table" and newSt.ok then
                        st, pts, shopState = newSt, tonumber(newSt.pts) or (pts - cost), type(newSt.shop) == "table" and newSt.shop or shopState
                    else
                        pts -= cost
                    end
                    task.wait(0.12)
                else
                    break
                end
            elseif q.AutoSakuraExchange == "Limited First -> Tix" and (itemId == "rod" or itemId == "border" or itemId == "theme") then
                break
            end
        end
    end
    if #boughtNames > 0 then
        Quests.notify("Sakura Shop Exchanged", "Obtained: " .. table.concat(boughtNames, ", "), CONST.RARITY_COLORS.Event)
    end
end

function Quests.checkSakuraEvent()
    local q = State.Quests
    if not q.AutoSakuraEvent or q.Mode == "Disabled" or q.IsClaimingEvent then
        return
    end
    local claimable = tonumber(LocalPlayer:GetAttribute("EventClaimable")) or 0
    if claimable <= 0 then
        q.LastEventAlert = ""
        if q.AutoSakuraExchange ~= "Off" and os.clock() >= q.ExchangeCooldownUntil then
            task.spawn(Quests.checkSakuraExchange, nil)
        end
        return
    end
    if q.Mode == "Notify Only" then
        local key = tostring(claimable)
        if q.LastEventAlert ~= key then
            q.LastEventAlert = key
            Quests.notify("Sakura Event Ready", string.format("%d Sakura Event mission(s) ready to claim.", claimable), CONST.RARITY_COLORS.Event)
        end
        return
    end
    local eGet, eClaim = Remotes.EventGet, Remotes.EventClaim
    if not eGet or not eGet.Parent or not eClaim or not eClaim.Parent then
        return
    end
    q.IsClaimingEvent = true
    pcall(function()
        local okS, st = pcall(eGet.InvokeServer, eGet)
        if not okS or type(st) ~= "table" or not st.ok or type(st.daily) ~= "table" or (st.phase ~= "live" and st.phase ~= "exchange") then
            return
        end
        local evCfg = Cfg.get("EventConfig")
        local curEv = evCfg and type(evCfg.current) == "function" and evCfg.current() or nil
        local byId = nil
        if curEv and type(evCfg.dailyFor) == "function" and type(evCfg.forTier) == "function" then
            _, byId = evCfg.forTier(evCfg.dailyFor(curEv, st.day), st.tier)
        end
        local claimedCount, totalPts = 0, 0
        for _, mission in ipairs(st.daily) do
            if not mission.claimed and (tonumber(mission.progress) or 0) >= math.max(1, tonumber(mission.goal) or 1) then
                local okC, okRes, gainPts, newSt = pcall(eClaim.InvokeServer, eClaim, "d", mission.id)
                if okC and okRes then
                    claimedCount += 1
                    totalPts += (tonumber(gainPts) or 20)
                    mission.claimed = true
                    if type(newSt) == "table" and newSt.ok then
                        st = newSt
                    end
                    task.wait(0.1)
                end
            end
        end
        local reqTotal, reqDone = 0, 0
        for _, mission in ipairs(st.daily or {}) do
            local def = byId and byId[mission.id]
            if not def or not def.Optional then
                reqTotal += 1
                if mission.claimed then
                    reqDone += 1
                end
            end
        end
        if reqTotal > 0 and reqDone >= reqTotal and type(st.bonus) == "table" and not st.bonus.claimed then
            local okB, okBRes, bPts, newStB = pcall(eClaim.InvokeServer, eClaim, "bonus")
            if okB and okBRes then
                claimedCount += 1
                totalPts += (tonumber(bPts) or 60)
                if type(newStB) == "table" and newStB.ok then
                    st = newStB
                end
            end
        end
        if claimedCount > 0 then
            Quests.notify("Sakura Event Claimed", string.format("Claimed %d Event reward(s) (+%d | Total: %s)", claimedCount, totalPts, Util.formatNum(tonumber(st.pts) or 0)), CONST.RARITY_COLORS.Event)
        end
        if q.AutoSakuraExchange ~= "Off" then
            Quests.checkSakuraExchange(st)
        end
    end)
    q.IsClaimingEvent = false
end

function Quests.collectSakuraBlooms()
    local q = State.Quests
    if not q.AutoSakuraBlooms or q.Mode ~= "Auto-Claim & Notify" or q.IsCollectingBlooms or LocalPlayer:GetAttribute("EventBloomOn") ~= true then
        return
    end
    if State.InAfkServer or Util.isActionLocked() or State.Galatama.InEvent or State.Primordial.CurrentEvent ~= nil or State.BiteActive then
        return
    end
    local now = os.clock()
    if now < q.BloomCooldownUntil then
        return
    end
    local evCfg = Cfg.get("EventConfig")
    local curEv = evCfg and type(evCfg.current) == "function" and evCfg.current() or nil
    local bloomDef = curEv and curEv.Bloom or nil
    local folderName, dailyGoal = (bloomDef and bloomDef.Folder) or "SakuraBloom", (bloomDef and tonumber(bloomDef.Goal)) or 12
    local collectedCount = 0
    for _ in string.gmatch(tostring(LocalPlayer:GetAttribute("EventBlooms") or ""), "%d+") do
        collectedCount += 1
    end
    if collectedCount >= dailyGoal then
        q.BloomCooldownUntil = now + 300
        return
    end
    local folder = workspace:FindFirstChild(folderName)
    if not folder then
        q.BloomCooldownUntil = now + 60
        return
    end
    q.IsCollectingBlooms = true
    local picked = Quests.collectWorldNodes({
        getFolder = function() return folder end,
        takenAttr = "EventBlooms",
        idAttr = "BloomId",
        posAttrPattern = "^Bloom(%d+)$",
        promptName = "BloomPrompt",
        matchChild = function(ch) return ch:IsA("BasePart") end,
        posOfChild = function(ch) return ch.Position end,
        abortIf = Galatama.isReadyToJoin,
    })
    q.IsCollectingBlooms, q.BloomCooldownUntil = false, os.clock() + (picked > 0 and 45 or 90)
    if picked > 0 then
        Quests.notify("Sakura Blooms Collected", string.format("Collected %d Sakura Bloom(s)!", picked), CONST.RARITY_COLORS.Event)
        task.defer(Quests.checkSakuraEvent)
    end
end

function Quests.checkDailyLogin(forceCheck)
    local q = State.Quests
    if not q.AutoDailyLogin or q.Mode == "Disabled" or q.IsCheckingDaily then
        return
    end
    local dlGet, dlClaim = Remotes.DailyLoginGetState, Remotes.DailyLoginClaim
    if not dlGet or not dlGet.Parent or not dlClaim or not dlClaim.Parent then
        return
    end
    local dlCfg = Cfg.get("DailyLoginConfig")
    local nowEp = Util.serverNow()
    local curDay = math.floor((nowEp + ((dlCfg and tonumber(dlCfg.TimezoneOffsetHours)) or 7) * 3600) / 86400)
    if not forceCheck and q.LastDailyLoginDay == curDay and (q.DailyLoginNextCheckAt <= 0 or nowEp < q.DailyLoginNextCheckAt) then
        return
    end
    q.IsCheckingDaily = true
    pcall(function()
        local okS, st = pcall(dlGet.InvokeServer, dlGet)
        if not okS or type(st) ~= "table" or not st.ready then
            return
        end
        q.LastDailyLoginDay = curDay
        if st.canClaim == true then
            if q.Mode == "Notify Only" then
                Quests.notify("Daily Login Ready", string.format("Day %d Daily Reward is ready to claim!", tonumber(st.cycle) or 1))
            else
                local okC, okRes, payload = pcall(dlClaim.InvokeServer, dlClaim)
                if okC and okRes and type(payload) == "table" then
                    local rwd = type(payload.reward) == "table" and payload.reward or {}
                    local dayNum, bonusCoins = tonumber(payload.index) or tonumber(st.cycle) or 1, tonumber(payload.bonus) or 0
                    local desc = (rwd.Type == "Egg")
                        and string.format("Day %d: %dx %s Egg", dayNum, tonumber(rwd.Count) or 1, tostring(rwd.Egg or "Daily"))
                        or string.format("Day %d: +%s coins", dayNum, Util.formatShort(tonumber(rwd.Amount) or 0))
                    if bonusCoins > 0 then
                        desc = desc .. string.format(" (+%s streak)", Util.formatShort(bonusCoins))
                    end
                    Quests.notify("Daily Login Claimed", desc)
                end
            end
        end
        local left = tonumber(st.secondsLeft)
        q.DailyLoginNextCheckAt = (left and left > 0) and (nowEp + math.floor(left) + 3) or 0
    end)
    q.IsCheckingDaily = false
end

function Quests.evaluateAll(forceDaily)
    if State.Quests.Mode == "Disabled" then
        return
    end
    task.spawn(Quests.checkPlaytime)
    task.spawn(Quests.checkWeekly)
    task.spawn(Quests.checkAdventure)
    task.spawn(Quests.checkSakuraEvent)
    task.spawn(Quests.checkDailyLogin, forceDaily == true)
end

function Maze.cacheHoneymoon()
    local cf = Util.findNpcCFrame("Honeymoon Eternal", "Honeymoon")
    if cf then
        State.Maze.HoneymoonCFrame, envGlobal._SaujanaHoneymoonCF = cf, cf
    elseif not State.Maze.HoneymoonCFrame and typeof(envGlobal._SaujanaHoneymoonCF) == "CFrame" then
        State.Maze.HoneymoonCFrame = envGlobal._SaujanaHoneymoonCF
    end
end

function Maze.getMinSeconds(startRes)
    local diff = tostring(startRes.diff or "Easy")
    local mc = type(startRes.mc) == "table" and startRes.mc or nil
    local minSec = mc and tonumber(mc.MinSeconds) or nil
    if not minSec then
        local skCfg = Cfg.get("SoreKrakenConfig")
        local mazeTbl = skCfg and type(skCfg.Maze) == "table" and skCfg.Maze[diff] or nil
        minSec = mazeTbl and tonumber(mazeTbl.MinSeconds) or CONST.DEFAULT_MAZE_MIN_SECONDS[diff] or 6
    end
    return minSec + (CONST.MAZE_TIMING_EXTRA[State.Maze.TimingMode] or 0.35)
end

function Maze.waitExact(waitSec, char, hrp, hum)
    local waitEnd = os.clock() + waitSec
    while State.Monitor.Active and char.Parent and hrp.Parent and hum.Health > 0 do
        local rem = waitEnd - os.clock()
        if rem <= 0 then
            break
        end
        task.wait(math.min(rem, 0.25))
    end
end

function Maze.solve(mode, isManual)
    local mz = State.Maze
    if mz.IsRunning then
        if isManual and UI.Window then
            UI.Window:Notify({ title = "AutoMaze Busy", content = "Already running a maze solve.", duration = 2 })
        end
        return false
    end
    if State.InAfkServer then
        mz.LastStatus = "Blocked (AFK Server)"
        return false
    end
    local questRem = Remotes.SoreKrakenQuest
    if not questRem or not questRem.Parent then
        mz.LastStatus = "Remote Missing"
        if isManual and UI.Window then
            UI.Window:Notify({ title = "AutoMaze Error", content = "SoreKrakenRemotes.Quest not found yet.", duration = 3 })
        end
        return false
    end
    if PlayerGui and PlayerGui:FindFirstChild("SoreMazeUI") then
        if isManual and UI.Window then
            UI.Window:Notify({ title = "AutoMaze Skipped", content = "Close or finish the open Maze UI first.", duration = 3 })
        end
        return false
    end
    if (tonumber(LocalPlayer:GetAttribute("Level")) or 0) < 70 then
        if isManual and UI.Window then
            UI.Window:Notify({ title = "AutoMaze Locked", content = "Honeymoon Eternal unlocks at Level 70.", duration = 3 })
        end
        return false
    end
    if mode == "Daily" and (LocalPlayer:GetAttribute("HoneymoonDailyDone") == true or LocalPlayer:GetAttribute("HoneymoonDailyFailed") == true) then
        if isManual and UI.Window then
            UI.Window:Notify({ title = "Daily Maze", content = "Today's daily maze is already finished/used.", duration = 3 })
        end
        return false
    elseif mode == "Quest" then
        local skStep = tonumber(LocalPlayer:GetAttribute("SoreKrakenStep")) or 0
        if skStep >= 3 then
            if isManual and UI.Window then
                UI.Window:Notify({ title = "Quest Mazes", content = "All 4 Sore Kraken mazes already cleared!", duration = 3 })
            end
            return false
        elseif skStep < 2 then
            if isManual and UI.Window then
                UI.Window:Notify({ title = "Quest Mazes Locked", content = "Clear 1 Daily Maze, then talk to Luna & Ryota first (Step: " .. tostring(skStep) .. ").", duration = 4 })
            end
            return false
        end
    end
    mz.IsRunning, mz.StartedAt, mz.LastStatus = true, os.clock(), "Preparing..."
    Util.withReturnHop(function(char, hrp, hum, hopTo)
        local hopped = false
        local function ensureNearHoneymoon()
            if hopped or not mz.VisitHoneymoon then
                return hopped
            end
            Maze.cacheHoneymoon()
            if not mz.HoneymoonCFrame and State.Coordinator.HomeCFrame then
                pcall(LocalPlayer.RequestStreamAroundAsync, LocalPlayer, State.Coordinator.HomeCFrame.Position)
                task.wait(0.2)
                Maze.cacheHoneymoon()
            end
            local hCF = mz.HoneymoonCFrame
            if not hCF then
                if UI.Window then
                    UI.Window:Notify({ title = "AutoMaze", content = "Honeymoon Eternal not streamed - walk near her once.", duration = 4 })
                end
                return false
            end
            hopped = hopTo(hCF * CFrame.new(0, 0, -4), hCF.Position, true)
            return hopped
        end
        if LocalPlayer:GetAttribute("HoneymoonMet") ~= true then
            local okM, metRes = pcall(questRem.InvokeServer, questRem, "MeetHoneymoon")
            if okM and type(metRes) == "table" and not metRes.ok and metRes.reason == "Far" and ensureNearHoneymoon() then
                pcall(questRem.InvokeServer, questRem, "MeetHoneymoon")
            end
        end
        local maxIter, clearedCount = (mode == "Quest") and 4 or 1, 0
        for _ = 1, maxIter do
            if not State.Monitor.Active or not char.Parent or not hrp.Parent or hum.Health <= 0 then
                break
            end
            local okS, resS = pcall(questRem.InvokeServer, questRem, "MazeStart", mode)
            local startRes = okS and type(resS) == "table" and resS or nil
            if startRes and not startRes.ok and startRes.reason == "Far" and ensureNearHoneymoon() then
                for retry = 1, 3 do
                    local okR, resR = pcall(questRem.InvokeServer, questRem, "MazeStart", mode)
                    startRes = okR and type(resR) == "table" and resR or nil
                    if startRes and (startRes.ok or startRes.reason ~= "Far") then
                        break
                    end
                    if retry < 3 and mz.HoneymoonCFrame then
                        hopTo(mz.HoneymoonCFrame * CFrame.new(0, 0, -3.5), mz.HoneymoonCFrame.Position, true)
                    end
                end
            end
            if not startRes or not startRes.ok or startRes.token == nil then
                local rsn = (startRes and tostring(startRes.reason)) or "Failed"
                mz.LastStatus, mz.CooldownUntil = "Start: " .. rsn, os.clock() + ((rsn == "DoneToday" or rsn == "Level") and 300 or 120)
                if UI.Window and clearedCount == 0 then
                    UI.Window:Notify({ title = "AutoMaze Start Failed", content = "Server rejected MazeStart: " .. rsn, duration = 4 })
                end
                break
            end
            local waitSec, diffLabel = Maze.getMinSeconds(startRes), tostring(startRes.diff or "Maze")
            mz.LastStatus = string.format("Solving %s (%.2fs)", diffLabel, waitSec)
            if UI.Window then
                UI.Window:Notify({ title = "AutoMaze Started", content = string.format("%s (%s) - %.2fs...", mode, diffLabel, waitSec), duration = 2.5 })
            end
            Maze.waitExact(waitSec, char, hrp, hum)
            if not State.Monitor.Active or not char.Parent or not hrp.Parent or hum.Health <= 0 then
                break
            end
            local okF, finRes = pcall(questRem.InvokeServer, questRem, "MazeFinish", startRes.token)
            if okF and type(finRes) == "table" and finRes.ok then
                clearedCount += 1
                local rewardStr = "+" .. Util.formatShort(tonumber(finRes.reward) or 0) .. " coins" .. ((tonumber(finRes.tickets) or 0) > 0 and (" + " .. tostring(finRes.tickets) .. " Tix") or "")
                mz.LastStatus = string.format("Cleared %s (%s)", diffLabel, rewardStr)
                Quests.notify(string.format("Maze Cleared (%s - %s)", mode, diffLabel), rewardStr)
                if mode ~= "Quest" or finRes.next == nil then
                    break
                end
            else
                local errReason = (okF and type(finRes) == "table" and tostring(finRes.reason)) or "Rejected"
                mz.LastStatus, mz.CooldownUntil = "Finish Failed: " .. errReason, os.clock() + 300
                Webhook.alert("AutoMaze Finish Rejected", string.format("Mode: %s (%s) | Reason: %s", mode, diffLabel, errReason), CONST.RARITY_COLORS.Alert)
                break
            end
        end
    end)
    mz.IsRunning = false
    return true
end

function Maze.onChallengeEvent(evName, data)
    if type(data) ~= "table" then
        return
    end
    local mc = State.MazeChal
    if evName == "Paid" then
        local rew = tonumber(data.reward) or 0
        mc.ChallengesWon += 1
        mc.CoinsEarned += rew
        Quests.notify("Maze Challenge Paid!", "+" .. Util.formatShort(rew) .. " coins received!", CONST.RARITY_COLORS.Resume)
        return
    elseif evName == "Fled" then
        Webhook.alert("Maze Challenge Fled", "Challenger fled without paying the maze reward.", CONST.RARITY_COLORS.Alert)
        return
    end
    if evName ~= "Offer" or not mc.AutoAccept then
        return
    end
    local cid = data.id
    if not cid or mc.HandledIds[cid] then
        return
    end
    mc.HandledIds[cid] = true
    local reqRem = Remotes.MazeChalRequest
    if not reqRem or not reqRem.Parent then
        return
    end
    local rew = tonumber(data.reward) or 0
    local minRew = (tonumber(mc.MinRewardM) or 0) * 1000000
    local blocked = mc.SkipDuringEvents and (State.Galatama.InEvent or State.Primordial.CurrentEvent ~= nil)
    if blocked or State.InAfkServer or Util.isActionLocked() or State.Maze.IsRunning or rew < minRew then
        if mc.AutoDeclineLow then
            task.spawn(function()
                pcall(reqRem.InvokeServer, reqRem, "Respond", cid, false)
                local ask = PlayerGui and PlayerGui:FindFirstChild("MazeChallengeGui") and PlayerGui.MazeChallengeGui:FindFirstChild("Ask")
                if ask then
                    ask:Destroy()
                end
            end)
        end
        return
    end
    task.spawn(function()
        local ask = PlayerGui and PlayerGui:FindFirstChild("MazeChallengeGui") and PlayerGui.MazeChallengeGui:FindFirstChild("Ask")
        if ask then
            ask:Destroy()
        end
        local okR, acc, chalData = pcall(reqRem.InvokeServer, reqRem, "Respond", cid, true)
        if not okR or not acc or type(chalData) ~= "table" then
            return
        end
        State.Maze.IsRunning, State.Maze.StartedAt = true, os.clock()
        pcall(function()
            local sm = PlayerGui and PlayerGui:FindFirstChild("SoreMazeUI")
            if sm then
                sm:Destroy()
            end
            local diff = tostring(chalData.diff or "Easy")
            local mcCfg = Cfg.get("MazeChallengeConfig")
            local diffMin = (type(chalData.mc) == "table" and tonumber(chalData.mc.MinSeconds))
                or (mcCfg and mcCfg.Diffs and mcCfg.Diffs[diff] and tonumber(mcCfg.Diffs[diff].MinSeconds))
                or CONST.DEFAULT_CHALLENGE_MIN[diff]
                or 5
            local waitSec = math.min(math.max(1.5, (tonumber(chalData.timeLimit) or tonumber(data.seconds) or 90) - 1.5), diffMin + (CONST.MAZE_TIMING_EXTRA[State.Maze.TimingMode] or 0.35))
            if UI.Window then
                UI.Window:Notify({ title = "Maze Challenge Accepted!", content = string.format("%s (%s coins) - %.2fs...", diff, Util.formatShort(rew), waitSec), duration = 2.5 })
            end
            local char = LocalPlayer.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if char and hrp and hum then
                Maze.waitExact(waitSec, char, hrp, hum)
            else
                task.wait(waitSec)
            end
            local okFin, resFin, stFin = pcall(reqRem.InvokeServer, reqRem, "Finish", cid)
            if okFin and resFin then
                Quests.notify("Maze Challenge Cleared!", (stFin == "Fled") and "Solved, but challenger fled without paying!" or string.format("Solved %s Challenge (%s coins)!", diff, Util.formatShort(rew)))
            end
        end)
        State.Maze.IsRunning = false
    end)
end

function Extras.getPyroInfo()
    local sgCfg = Cfg.get("SnowGateConfig")
    return {
        owned = LocalPlayer:GetAttribute((sgCfg and sgCfg.PyroOwnedAttr) or "PyroOwned") == true,
        secs = math.max(0, math.floor(tonumber(LocalPlayer:GetAttribute((sgCfg and sgCfg.PyroAttr) or "PyroSeconds")) or 0)),
        step = tonumber(LocalPlayer:GetAttribute((sgCfg and sgCfg.StepAttr) or "SnowStep")) or 0,
        warmed = LocalPlayer:GetAttribute((sgCfg and sgCfg.UnlockAttr) or "SnowWarmed") == true,
        azure = math.max(0, math.floor(tonumber(LocalPlayer:GetAttribute("AzureCrystals")) or 0)),
        maxHours = (sgCfg and tonumber(sgCfg.PyroMaxHours)) or 30,
        azurePerHour = (sgCfg and tonumber(sgCfg.PyroAzurePerHour)) or 1,
    }
end

function Extras.isInsideColdZone(pos)
    local sgCfg = Cfg.get("SnowGateConfig")
    if sgCfg and type(sgCfg.inside) == "function" then
        local okI, resI = pcall(sgCfg.inside, pos)
        if okI then
            return resI == true
        end
    end
    local locName = tostring(LocalPlayer:GetAttribute("LocationName") or "")
    return locName == "Frosthaven" or locName == "Everwinter"
end

function Extras.refillPyrostone(hoursRequested, isManual)
    local sgRem = Remotes.SnowGateAction
    if not sgRem or not sgRem.Parent then
        if isManual and UI.Window then
            UI.Window:Notify({ title = "Pyrostone", content = "SnowGate remote not ready yet.", duration = 3 })
        end
        return false
    end
    local info = Extras.getPyroInfo()
    if not info.owned then
        if isManual and UI.Window then
            UI.Window:Notify({ title = "Pyrostone Locked", content = "Complete SnowGate Quest first.", duration = 3 })
        end
        return false
    end
    local room = math.max(0, math.floor((info.maxHours * 3600 - info.secs) / 3600))
    local hrs = math.min(room, math.floor(info.azure / math.max(1, info.azurePerHour)), math.max(1, math.floor(tonumber(hoursRequested) or State.SnowGate.RefillHours or 2)))
    if room < 1 or hrs < 1 then
        if isManual and UI.Window then
            UI.Window:Notify({ title = "Pyrostone", content = room < 1 and string.format("Already at max (%dh).", info.maxHours) or "Need Azure Crystals (1 Azure = 1h).", duration = 3 })
        end
        return false
    end
    local okR, resR = pcall(sgRem.InvokeServer, sgRem, "Extend", hrs)
    if okR and type(resR) == "table" and resR.ok then
        State.SnowGate.LastRefillAt, State.SnowGate.WarnedNoPyro = os.clock(), false
        Quests.notify("Pyrostone Refilled!", string.format("+%dh (-%d Azure) | Ember: %s", hrs, hrs * info.azurePerHour, Util.formatDur(tonumber(resR.pyro) or (info.secs + hrs * 3600))), CONST.RARITY_COLORS.Crystal)
        return true
    end
    State.SnowGate.CooldownUntil = os.clock() + 20
    return false
end

function Extras.checkPyroAutoRefill()
    local sg = State.SnowGate
    if State.InAfkServer or os.clock() < sg.CooldownUntil then
        return
    end
    local info = Extras.getPyroInfo()
    if not info.owned then
        return
    end
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local inCold = hrp and Extras.isInsideColdZone(hrp.Position)
    local goingCold = (State.Primordial.CurrentEvent == "Frosthydra") or (State.Standby.ActiveArea == "Frosthaven") or (State.Standby.ActiveArea == "Everwinter")
    if info.azure < info.azurePerHour then
        if (inCold or goingCold) and info.secs <= 300 and (os.clock() - sg.WarnedLowPyroAt) >= 180 then
            sg.WarnedLowPyroAt = os.clock()
            Webhook.alert("Low Pyrostone Warning!", string.format("Ember left: **%s** and 0 Azure Crystals to refill!", Util.formatDur(info.secs)), CONST.RARITY_COLORS.Alert, true)
            if UI.Window then
                UI.Window:Notify({ title = "Low Pyrostone!", content = string.format("%s left & 0 Azure to refill!", Util.formatDur(info.secs)), duration = 5 })
            end
        end
        return
    end
    if not sg.AutoRefillPyro or (os.clock() - sg.LastRefillAt) < 8 then
        return
    end
    if info.step == 4 then
        Extras.refillPyrostone(1, false)
    elseif (inCold or goingCold) and info.secs <= 300 then
        Extras.refillPyrostone(sg.RefillHours, false)
    end
end

function Extras.runSnowGateStep()
    if State.InAfkServer or Util.isActionLocked() or State.Extras.IsBusy then
        return
    end
    local sgRem, sgCfg = Remotes.SnowGateAction, Cfg.get("SnowGateConfig")
    if not sgRem or not sgRem.Parent then
        return
    end
    local info, reqLvl = Extras.getPyroInfo(), (sgCfg and tonumber(sgCfg.RequireLevel)) or 165
    if (tonumber(LocalPlayer:GetAttribute("Level")) or 0) < reqLvl then
        if UI.Window then
            UI.Window:Notify({ title = "SnowGate Locked", content = "Requires Level " .. reqLvl .. "+", duration = 3 })
        end
        return
    end
    if info.warmed or info.step >= 5 then
        if UI.Window then
            UI.Window:Notify({ title = "SnowGate Complete", content = "Frosthaven & Pyrostone already unlocked!", duration = 3 })
        end
        return
    end
    if info.step == 4 then
        Extras.refillPyrostone(1, true)
        return
    end
    State.Extras.IsBusy, State.Extras.BusyStartedAt = true, os.clock()
    Util.withReturnHop(function(_, _, _, hopTo)
        local yubaeName, audyName = (sgCfg and sgCfg.YubaeNpc) or "Yubae", (sgCfg and sgCfg.AudyNpc) or "Audy Valtheris"
        if info.step == 0 then
            local yCF = Util.findNpcCFrame(yubaeName, "Yubae")
            if yCF and hopTo(yCF * CFrame.new(0, 0, -4), yCF.Position, true) then
                local okA, resA = pcall(sgRem.InvokeServer, sgRem, "AskYubae")
                if UI.Window then
                    UI.Window:Notify({ title = "SnowGate Step 1", content = (okA and type(resA) == "table" and resA.ok) and "Talked to Yubae! Next: Audy Valtheris." or tostring(type(resA) == "table" and resA.reason or "Failed"), duration = 4 })
                end
            end
        elseif info.step == 1 then
            local aCF = Util.findNpcCFrame(audyName, "Audy")
            if aCF and hopTo(aCF * CFrame.new(0, 0, -4), aCF.Position, true) then
                local okA, resA = pcall(sgRem.InvokeServer, sgRem, "AskAudy")
                if UI.Window then
                    UI.Window:Notify({ title = "SnowGate Step 2", content = (okA and type(resA) == "table" and resA.ok) and "Audy requested 30 Az + 1 Ver + 5 Sec + 2 Sup!" or tostring(type(resA) == "table" and resA.reason or "Failed"), duration = 4 })
                end
            end
        elseif info.step == 2 then
            local azNeed = (sgCfg and sgCfg.Crystals and sgCfg.Crystals.Azure) or 30
            local verNeed = (sgCfg and sgCfg.Crystals and sgCfg.Crystals.Verdant) or 1
            local azHave = math.floor(tonumber(LocalPlayer:GetAttribute("AzureCrystals")) or 0)
            local verHave = math.floor(tonumber(LocalPlayer:GetAttribute("VerdantCrystals")) or 0)
            local okFish, uids = Util.findNonFavFish((sgCfg and sgCfg.Fish) or { Secret = 5, Supremacy = 2 }, true)
            if azHave < azNeed or verHave < verNeed or not okFish then
                if UI.Window then
                    UI.Window:Notify({ title = "SnowGate Ransom Missing", content = string.format("Need %d/%d Az, %d/%d Ver, 5 Sec + 2 Sup (unfav)", azHave, azNeed, verHave, verNeed), duration = 4 })
                end
                return
            end
            local aCF = Util.findNpcCFrame(audyName, "Audy")
            if aCF and hopTo(aCF * CFrame.new(0, 0, -4), aCF.Position, true) then
                local okO, resO = pcall(sgRem.InvokeServer, sgRem, "Offer", uids)
                if okO and type(resO) == "table" and resO.ok then
                    State.BagFishCounts = nil
                    Quests.notify("SnowGate Ransom Paid!", "Got 1 Pyrostone - deliver to Yubae!")
                elseif UI.Window then
                    UI.Window:Notify({ title = "SnowGate Offer Failed", content = tostring(type(resO) == "table" and resO.reason or "Error"), duration = 4 })
                end
            end
        elseif info.step == 3 then
            local yCF = Util.findNpcCFrame(yubaeName, "Yubae")
            if yCF and hopTo(yCF * CFrame.new(0, 0, -4), yCF.Position, true) then
                local okG, resG = pcall(sgRem.InvokeServer, sgRem, "GiveYubae")
                if okG and type(resG) == "table" and resG.ok then
                    Quests.notify("Pyrostone Modified!", "Refill 1h (1 Azure) to finish SnowGate Quest!")
                end
            end
        end
    end)
    State.Extras.IsBusy = false
end

function Extras.feedPenguinsWork(char, hrp, hum, hopTo)
    local fhRem = Remotes.FrosthydraAction
    local fhFolder = Svc.ReplicatedStorage:FindFirstChild("FrosthydraRemotes")
    local fhCfg = Cfg.get("FrosthydraConfig")
    if not fhRem or not fhRem.Parent then
        return 0
    end
    local stepVal = tonumber(LocalPlayer:GetAttribute((fhCfg and fhCfg.StepAttr) or "FrostStep")) or 0
    local feedMode = LocalPlayer:GetAttribute((fhCfg and fhCfg.FeedModeAttr) or "FrostFeedMode")
    if feedMode ~= "Quest" and feedMode ~= "Daily" then
        local cmd = (stepVal == 1) and "AskFloryn" or "StartDaily"
        local okS, resS = pcall(fhRem.InvokeServer, fhRem, cmd)
        if okS and type(resS) == "table" and not resS.ok and resS.reason == "Far" then
            local fCF = Util.findNpcCFrame((fhCfg and fhCfg.FlorynNpc) or "Floryn", "Floryn")
            if fCF and hopTo(fCF * CFrame.new(0, 0, -4), fCF.Position, true) then
                okS, resS = pcall(fhRem.InvokeServer, fhRem, cmd)
            end
        end
        if not (okS and type(resS) == "table" and resS.ok) then
            return 0
        end
        task.wait(0.25)
    end
    local pengMap, pengInsts = {}, {}
    local function scanPenguins()
        local rawPeng = fhFolder and fhFolder:GetAttribute("Penguins")
        if type(rawPeng) == "string" then
            local okD, dec = pcall(Svc.Http.JSONDecode, Svc.Http, rawPeng)
            if okD and type(dec) == "table" then
                for k, v in pairs(dec) do
                    local pid = tonumber(k)
                    if pid and type(v) == "table" then
                        pengMap[pid] = Vector3.new(v[1], v[2], v[3])
                    end
                end
            end
        end
        if fhCfg and type(fhCfg.penguins) == "function" then
            for _, p in ipairs(fhCfg.penguins()) do
                local pid = tonumber(p:GetAttribute("PenguinId"))
                if pid then
                    pengMap[pid] = pengMap[pid] or p.Position
                    pengInsts[pid] = p
                end
            end
        end
    end
    scanPenguins()
    if not next(pengMap) then
        pcall(LocalPlayer.RequestStreamAroundAsync, LocalPlayer, CONST.FROSTHAVEN_SHORE_CF.Position)
        task.wait(0.35)
        scanPenguins()
    end
    local firePromptFn = Util.getExecutorFunc("fireproximityprompt")
    local fedCount = 0
    for pid = 1, 10 do
        if not State.Monitor.Active or State.InAfkServer or not char.Parent or not hrp.Parent or hum.Health <= 0 then
            break
        end
        local fedSet = (fhCfg and fhCfg.parseList and fhCfg.parseList(LocalPlayer:GetAttribute((fhCfg and fhCfg.FedAttr) or "FrostFed"))) or {}
        if not fedSet[pid] and pengMap[pid] then
            local pos = pengMap[pid]
            if hopTo(CFrame.new(pos + Vector3.new(0, 3, 0)), pos, true) then
                local pPart = pengInsts[pid]
                if not pPart and fhCfg and type(fhCfg.penguins) == "function" then
                    for _, p in ipairs(fhCfg.penguins()) do
                        if tonumber(p:GetAttribute("PenguinId")) == pid then
                            pPart = p
                            break
                        end
                    end
                end
                local prompt = pPart and (pPart:FindFirstChild("FrostFeedPrompt") or pPart:FindFirstChildWhichIsA("ProximityPrompt", true))
                local tries = 0
                while tries < 10 and State.Monitor.Active and char.Parent and hrp.Parent do
                    local curFedSet = (fhCfg and fhCfg.parseList and fhCfg.parseList(LocalPlayer:GetAttribute((fhCfg and fhCfg.FedAttr) or "FrostFed"))) or {}
                    if curFedSet[pid] then
                        fedCount += 1
                        break
                    end
                    if prompt and prompt.Parent and prompt:IsA("ProximityPrompt") and firePromptFn then
                        prompt.Enabled = true
                        pcall(firePromptFn, prompt)
                        task.wait(0.3)
                        local afterPromptSet = (fhCfg and fhCfg.parseList and fhCfg.parseList(LocalPlayer:GetAttribute((fhCfg and fhCfg.FedAttr) or "FrostFed"))) or {}
                        if afterPromptSet[pid] then
                            fedCount += 1
                            break
                        end
                    end
                    local okF, resF = pcall(fhRem.InvokeServer, fhRem, "Feed", pid)
                    if okF and type(resF) == "table" then
                        if resF.ok then
                            if resF.result ~= "Refused" then
                                fedCount += 1
                                break
                            end
                            tries += 1
                            task.wait(0.6)
                        elseif resF.reason == "AlreadyFed" then
                            break
                        elseif resF.reason == "TooFast" then
                            task.wait(1.35)
                        elseif resF.reason == "NoMission" then
                            break
                        else
                            tries += 1
                            task.wait(0.5)
                        end
                    else
                        tries += 1
                        task.wait(0.5)
                    end
                end
            end
        end
    end
    return fedCount
end

function Extras.feedPenguins()
    if State.InAfkServer or Util.isActionLocked() or State.Extras.IsBusy then
        return
    end
    local fhCfg = Cfg.get("FrosthydraConfig")
    local stepVal = tonumber(LocalPlayer:GetAttribute((fhCfg and fhCfg.StepAttr) or "FrostStep")) or 0
    local feedMode = LocalPlayer:GetAttribute((fhCfg and fhCfg.FeedModeAttr) or "FrostFeedMode")
    local dailyDone = LocalPlayer:GetAttribute((fhCfg and fhCfg.DailyDoneAttr) or "FrostDailyDone") == true
    local warmed = LocalPlayer:GetAttribute("SnowWarmed") == true
    if feedMode ~= "Quest" and feedMode ~= "Daily" and stepVal ~= 1 and (not warmed or dailyDone) then
        if UI.Window then
            UI.Window:Notify({ title = "Penguins Unavailable", content = dailyDone and "Daily penguins already fed today!" or "Need FrostStep 1 or SnowWarmed.", duration = 4 })
        end
        return
    end
    State.Extras.IsBusy, State.Extras.BusyStartedAt = true, os.clock()
    local fedCount = 0
    Util.withReturnHop(function(char, hrp, hum, hopTo)
        fedCount = Extras.feedPenguinsWork(char, hrp, hum, hopTo)
        if (tonumber(LocalPlayer:GetAttribute((fhCfg and fhCfg.StepAttr) or "FrostStep")) or 0) == 3 and Remotes.FrosthydraAction then
            local fCF = Util.findNpcCFrame((fhCfg and fhCfg.FlorynNpc) or "Floryn", "Floryn")
            if fCF and hopTo(fCF * CFrame.new(0, 0, -4), fCF.Position, true) then
                pcall(Remotes.FrosthydraAction.InvokeServer, Remotes.FrosthydraAction, "FlorynDone")
            end
        end
    end)
    State.Extras.IsBusy = false
    if fedCount > 0 then
        Quests.notify("Penguins Fed!", string.format("Fed %d penguin(s)!", fedCount), CONST.RARITY_COLORS.Crystal)
    end
end

function Extras.solveFrosthydraQuiz(storyId, questions)
    local storiesCfg = Cfg.get("FrosthydraStories")
    local pages = storiesCfg and storiesCfg.Stories and storiesCfg.Stories[tonumber(storyId) or 1]
    local entries = {}
    local function norm(s)
        return string.lower(Util.trim(tostring(s or "")))
    end
    local function stripArticle(s)
        return (s:gsub("^the%s+", ""):gsub("^sang%s+", ""):gsub("^si%s+", ""))
    end
    local function wordsOf(s)
        local w = {}
        for tok in string.gmatch(norm(s), "[%a%d]+") do
            if #tok >= 4 then
                w[tok] = true
            end
        end
        return w
    end
    if type(pages) == "table" then
        for _, p in ipairs(pages) do
            local idTxt, enTxt = tostring(p.id or ""), tostring(p.en or "")
            local idKws, enKws = {}, {}
            for kw in string.gmatch(idTxt, "%[%[(.-)%]%]") do
                table.insert(idKws, kw)
            end
            for kw in string.gmatch(enTxt, "%[%[(.-)%]%]") do
                table.insert(enKws, kw)
            end
            local ctxId, ctxEn = wordsOf(idTxt), wordsOf(enTxt)
            for i = 1, math.max(#idKws, #enKws) do
                local kId, kEn = norm(idKws[i] or ""), norm(enKws[i] or "")
                table.insert(entries, {
                    kId = kId,
                    kEn = kEn,
                    sId = stripArticle(kId),
                    sEn = stripArticle(kEn),
                    ctxId = ctxId,
                    ctxEn = ctxEn,
                })
            end
        end
    end
    local answers = {}
    for qIdx, qObj in ipairs(questions or {}) do
        local qWordsId = wordsOf(type(qObj.q) == "table" and qObj.q.id or "")
        local qWordsEn = wordsOf(type(qObj.q) == "table" and qObj.q.en or "")
        local bestIdx, bestScore = 1, -1
        for optIdx, opt in ipairs(qObj.options or {}) do
            local oId = norm(type(opt) == "table" and opt[1] or opt)
            local oEn = norm(type(opt) == "table" and opt[2] or opt)
            local soId, soEn = stripArticle(oId), stripArticle(oEn)
            local score = 0
            for _, e in ipairs(entries) do
                local kwMatch = 0
                if (oId ~= "" and (oId == e.kId or oId == e.kEn)) or (oEn ~= "" and (oEn == e.kEn or oEn == e.kId)) then
                    kwMatch = 100
                elseif (soId ~= "" and (soId == e.sId or soId == e.sEn)) or (soEn ~= "" and (soEn == e.sEn or soEn == e.sId)) then
                    kwMatch = 85
                elseif (e.kId ~= "" and oId ~= "" and (string.find(oId, e.kId, 1, true) or string.find(e.kId, oId, 1, true)))
                    or (e.kEn ~= "" and oEn ~= "" and (string.find(oEn, e.kEn, 1, true) or string.find(e.kEn, oEn, 1, true)))
                then
                    kwMatch = 40
                end
                if kwMatch > 0 then
                    local ctxScore = 0
                    for tok in pairs(qWordsEn) do
                        if e.ctxEn[tok] then
                            ctxScore += 2
                        end
                    end
                    for tok in pairs(qWordsId) do
                        if e.ctxId[tok] then
                            ctxScore += 2
                        end
                    end
                    score = math.max(score, kwMatch + ctxScore)
                end
            end
            if score > bestScore then
                bestScore, bestIdx = score, optIdx
            end
        end
        answers[qIdx] = bestIdx
    end
    return answers
end

function Extras.runFrosthydraQuest(runChain)
    if State.InAfkServer or Util.isActionLocked() or State.Extras.IsBusy then
        return
    end
    local fhRem, fhCfg = Remotes.FrosthydraAction, Cfg.get("FrosthydraConfig")
    if not fhRem or not fhRem.Parent or not fhCfg then
        return
    end
    local stepAttr = fhCfg.StepAttr or "FrostStep"
    local curStep = tonumber(LocalPlayer:GetAttribute(stepAttr)) or 0
    local curLvl = tonumber(LocalPlayer:GetAttribute("Level")) or 0
    if curStep >= 9 or LocalPlayer:GetAttribute(fhCfg.UnlockAttr or "FrosthydraUnlocked") == true then
        if UI.Window then
            UI.Window:Notify({ title = "Frosthydra Unlocked", content = "Everwinter is already unlocked!", duration = 3 })
        end
        return
    end
    if curStep == 0 and (curLvl < (tonumber(fhCfg.RequireLevel) or 450) or LocalPlayer:GetAttribute(fhCfg.RodAttr or "FrostRodOk") ~= true) then
        if UI.Window then
            UI.Window:Notify({ title = "Frosthydra Quest Locked", content = "Requires Lv.450 + Primordial Rod (1550kg+).", duration = 4 })
        end
        return
    end
    State.Extras.IsBusy, State.Extras.BusyStartedAt = true, os.clock()
    local statusMsg = ""
    Util.withReturnHop(function(char, hrp, hum, hopTo)
        local crysCfg = Cfg.get("CrystalConfig")
        local function hopNpc(name, key)
            local cf = Util.findNpcCFrame(name, key)
            if not cf then
                statusMsg = name .. " not found in workspace"
                return false
            end
            return hopTo(cf * CFrame.new(0, 0, -4), cf.Position, true)
        end
        local maxSteps = runChain and 12 or 1
        for _ = 1, maxSteps do
            if not State.Monitor.Active or State.InAfkServer or not char.Parent or not hrp.Parent or hum.Health <= 0 then
                break
            end
            curStep = tonumber(LocalPlayer:GetAttribute(stepAttr)) or 0
            if curStep >= 9 then
                statusMsg = "Everwinter Unlocked!"
                break
            elseif curStep == 0 then
                if not hopNpc(fhCfg.BelleNpc or "Belle Yaw", "Belle") then break end
                local ok, r = pcall(fhRem.InvokeServer, fhRem, "StartBelle")
                if not (ok and type(r) == "table" and r.ok) then statusMsg = "StartBelle failed"; break end
                statusMsg = "Started Quest at Belle Yaw"
            elseif curStep == 1 then
                if not hopNpc(fhCfg.FlorynNpc or "Floryn", "Floryn") then break end
                local ok, r = pcall(fhRem.InvokeServer, fhRem, "AskFloryn")
                if not (ok and type(r) == "table" and r.ok) then statusMsg = "AskFloryn failed"; break end
                statusMsg = "Started Penguin Feeding"
            elseif curStep == 2 then
                local fed = Extras.feedPenguinsWork(char, hrp, hum, hopTo)
                statusMsg = string.format("Fed %d penguin(s)", fed)
                if (tonumber(LocalPlayer:GetAttribute(stepAttr)) or 0) < 3 then
                    break
                end
            elseif curStep == 3 then
                if not hopNpc(fhCfg.FlorynNpc or "Floryn", "Floryn") then break end
                local ok, r = pcall(fhRem.InvokeServer, fhRem, "FlorynDone")
                if not (ok and type(r) == "table" and r.ok) then statusMsg = "FlorynDone failed"; break end
                statusMsg = "Completed Floryn Step"
            elseif curStep == 4 then
                if not hopNpc(fhCfg.RenjanaNpc or "Renjana", "Renjana") then break end
                local ok, r = pcall(fhRem.InvokeServer, fhRem, "AskRenjana")
                if not (ok and type(r) == "table" and r.ok) then statusMsg = "AskRenjana failed"; break end
                statusMsg = "Assigned Renjana Story"
            elseif curStep == 5 then
                if LocalPlayer:GetAttribute(fhCfg.HeardAttr or "FrostHeard") ~= true then
                    if not hopNpc(fhCfg.BelleNpc or "Belle Yaw", "Belle") then break end
                    pcall(fhRem.InvokeServer, fhRem, "HeardStory")
                    task.wait(0.2)
                end
                if not hopNpc(fhCfg.RenjanaNpc or "Renjana", "Renjana") then break end
                local passed = false
                for _ = 1, 2 do
                    local okQ, qRes = pcall(fhRem.InvokeServer, fhRem, "Quiz")
                    if not (okQ and type(qRes) == "table" and qRes.ok and type(qRes.questions) == "table") then
                        statusMsg = "Quiz fetch failed"
                        break
                    end
                    local sId = tonumber(LocalPlayer:GetAttribute(fhCfg.StoryAttr or "FrostStory")) or 1
                    local ans = Extras.solveFrosthydraQuiz(sId, qRes.questions)
                    local okA, aRes = pcall(fhRem.InvokeServer, fhRem, "Answer", ans)
                    if okA and type(aRes) == "table" and aRes.ok and aRes.passed then
                        passed, statusMsg = true, "Passed Renjana 7/7 Quiz!"
                        break
                    else
                        local newStory = (okA and type(aRes) == "table" and aRes.story) or nil
                        if newStory and hopNpc(fhCfg.BelleNpc or "Belle Yaw", "Belle") then
                            pcall(fhRem.InvokeServer, fhRem, "HeardStory")
                            hopNpc(fhCfg.RenjanaNpc or "Renjana", "Renjana")
                        else
                            statusMsg = string.format("Quiz %d/7", okA and type(aRes) == "table" and tonumber(aRes.correct) or 0)
                            break
                        end
                    end
                end
                if not passed then break end
            elseif curStep == 6 then
                if not hopNpc(fhCfg.QueenNpc or "Astri Nova", "AstriNova") then break end
                local ok, r = pcall(fhRem.InvokeServer, fhRem, "QueenStart")
                if not (ok and type(r) == "table" and r.ok) then statusMsg = "QueenStart failed"; break end
                statusMsg = "Accepted 5 Frostpire Towers"
            elseif curStep == 7 then
                local spDone = (fhCfg.parseList and fhCfg.parseList(LocalPlayer:GetAttribute(fhCfg.SpireAttr or "FrostSpires"))) or {}
                local nextIdx = nil
                for i = 1, 5 do
                    if not spDone[i] then
                        nextIdx = i
                        break
                    end
                end
                if not nextIdx then break end
                local spireDef = fhCfg.Spires and fhCfg.Spires[nextIdx]
                if not spireDef then break end
                for cid, needAmt in pairs(spireDef.Crystals or {}) do
                    local attr = (crysCfg and crysCfg.Crystals and crysCfg.Crystals[cid] and crysCfg.Crystals[cid].Attr) or (cid .. "Crystals")
                    local have = math.floor(tonumber(LocalPlayer:GetAttribute(attr)) or 0)
                    if have < (tonumber(needAmt) or 0) then
                        statusMsg = string.format("Spire %d: Need %d/%d %s", nextIdx, have, needAmt, cid)
                        nextIdx = nil
                        break
                    end
                end
                if not nextIdx then break end
                local okFish, uids = Util.findNonFavFish(spireDef.Fish or {}, true)
                if not okFish then
                    local parts = {}
                    for r, n in pairs(spireDef.Fish or {}) do
                        table.insert(parts, tostring(n) .. " " .. r)
                    end
                    statusMsg = string.format("Spire %d: Need %s (unfav)", nextIdx, table.concat(parts, " + "))
                    break
                end
                local spName = (fhCfg.SpirePrefix or "FROSTSPIRE") .. tostring(nextIdx)
                local spObj = (fhCfg.find and fhCfg.find(spName)) or workspace:FindFirstChild(spName, true)
                local spPart = spObj and (spObj:IsA("BasePart") and spObj or spObj:FindFirstChildWhichIsA("BasePart", true)) or nil
                if not spPart then
                    statusMsg = spName .. " not found"
                    break
                end
                local basePos = spPart.Position - Vector3.new(0, spPart.Size.Y / 2 - 6, 0)
                if not hopTo(CFrame.new(basePos + Vector3.new(0, 2, -6)), basePos, true) then break end
                local okO, resO = pcall(fhRem.InvokeServer, fhRem, "Offer", nextIdx, uids)
                if okO and type(resO) == "table" and resO.ok then
                    State.BagFishCounts = nil
                    statusMsg = string.format("Offered to Frostpire %d/5!", nextIdx)
                else
                    statusMsg = string.format("Spire %d Offer: %s", nextIdx, tostring(okO and type(resO) == "table" and resO.reason or "Err"))
                    break
                end
            elseif curStep == 8 then
                if not hopNpc(fhCfg.QueenNpc or "Astri Nova", "AstriNova") then break end
                local ok, r = pcall(fhRem.InvokeServer, fhRem, "QueenFinish")
                if ok and type(r) == "table" and r.ok then
                    statusMsg = "Everwinter Unlocked!"
                    Quests.notify("Frosthydra Unlocked!", "Queen Astri Nova granted access to Everwinter!", CONST.RARITY_COLORS.Primordial)
                else
                    statusMsg = "QueenFinish failed"
                end
                break
            end
            task.wait(0.25)
        end
    end)
    State.Extras.IsBusy = false
    if statusMsg ~= "" and UI.Window then
        UI.Window:Notify({ title = "Frosthydra Quest", content = statusMsg, duration = 4 })
    end
end

function Extras.getForgeStatus()
    local pfCfg = Cfg.get("PrimordialForgeConfig")
    local fc = Cfg.get("FishConfig")
    local gf = Remotes.GetFish
    if not pfCfg or not gf or not gf.Parent then
        return nil
    end
    local okF, fList = pcall(gf.InvokeServer, gf)
    if not okF or type(fList) ~= "table" then
        return nil
    end
    local ownRods = {}
    for _, rn in ipairs(State.RodData.rods or {}) do
        ownRods[rn] = true
    end
    local selfPrim = {}
    local byName = fc and fc.ByName
    for _, item in ipairs(fList) do
        if type(item) == "table" and not item.f and item.own ~= false and item.mk ~= true and item.u ~= nil and byName and byName[item.n] then
            if byName[item.n].Rarity == "Primordial" then
                selfPrim[item.n] = selfPrim[item.n] or {}
                table.insert(selfPrim[item.n], item)
            end
        end
    end
    for _, pool in pairs(selfPrim) do
        table.sort(pool, function(a, b)
            return (tonumber(a.w) or 0) < (tonumber(b.w) or 0)
        end)
    end
    local coins = tonumber(LocalPlayer:GetAttribute("Coins")) or 0
    local verd = math.max(0, math.floor(tonumber(LocalPlayer:GetAttribute("VerdantCrystals")) or 0))
    local amer = math.max(0, math.floor(tonumber(LocalPlayer:GetAttribute("AmethystCrystals")) or 0))
    local curLvl = tonumber(LocalPlayer:GetAttribute("Level")) or 0
    local readyForge, readyEvo = nil, nil
    local evoSt = nil
    if Remotes.GetEvolutionState and Remotes.GetEvolutionState.Parent then
        local okE, resE = pcall(Remotes.GetEvolutionState.InvokeServer, Remotes.GetEvolutionState)
        if okE and type(resE) == "table" then
            evoSt = resE
        end
    end
    for _, rec in ipairs(pfCfg.Recipes or {}) do
        if not rec.ComingSoon then
            local pool = selfPrim[rec.Fish] or {}
            if not ownRods[rec.Rod] then
                local needVerd = tonumber(rec.ForgeCrystals) or 0
                local needCoin = tonumber(pfCfg.CoinCost) or 850000000
                if curLvl >= (tonumber(pfCfg.RequireLevel) or 220) and #pool >= 1 and verd >= needVerd and coins >= needCoin then
                    readyForge = readyForge or { recipe = rec, fish = pool[1], needVerd = needVerd, needCoin = needCoin }
                end
            elseif evoSt and type(evoSt.rods) == "table" and evoSt.rods[rec.Rod] and evoSt.rods[rec.Rod].owned and not evoSt.rods[rec.Rod].evolved then
                local evoEntry = evoSt.rods[rec.Rod]
                local needVerd = tonumber(rec.EvoCrystals) or 0
                local needAm = tonumber(rec.EvoAmethyst) or 0
                local needFish = tonumber(evoSt.fishCount) or (pfCfg.Evolution and tonumber(pfCfg.Evolution.FishCount)) or 2
                local coinPerFish = tonumber(evoEntry.coinPerFish) or tonumber(rec.EvoCoinPerFish) or 0
                local baseCoin = tonumber(evoSt.coinCost) or (pfCfg.Evolution and tonumber(pfCfg.Evolution.CoinCost)) or 0
                local fishSlotsUsed = math.min(#pool, needFish)
                local coinSubs = needFish - fishSlotsUsed
                local totalEvoCoins = baseCoin + (coinSubs > 0 and (coinSubs * coinPerFish) or 0)
                if curLvl >= (tonumber(pfCfg.RequireLevel) or 220) and verd >= needVerd and amer >= needAm and (coinSubs == 0 or coinPerFish > 0) and coins >= totalEvoCoins then
                    local uids = {}
                    for i = 1, fishSlotsUsed do
                        table.insert(uids, pool[i].u)
                    end
                    readyEvo = readyEvo or { recipe = rec, uids = uids, coinSubs = coinSubs, totalCoins = totalEvoCoins }
                end
            end
        end
    end
    return { readyForge = readyForge, readyEvo = readyEvo, selfPrim = selfPrim, ownRods = ownRods, coins = coins, verd = verd, amer = amer, curLvl = curLvl }
end

function Extras.checkForgeReadiness(isManual)
    local st = Extras.getForgeStatus()
    if not st then
        return
    end
    if st.readyForge then
        local rf = st.readyForge
        local key = "F:" .. rf.recipe.Rod
        if State.Progression.NotifiedForgeKey ~= key or isManual then
            State.Progression.NotifiedForgeKey = key
            Quests.notify("Primordial Rod Ready to Forge!", string.format("%s ready at Voidwalker (1 %s + %d Verdant + %s coins)!", rf.recipe.Rod, rf.recipe.Fish, rf.needVerd, Util.formatShort(rf.needCoin)), CONST.RARITY_COLORS.Primordial)
        end
        if State.Progression.AutoForgePrimordial and not isManual then
            Extras.forgePrimordialRod(false, st)
            return
        end
    elseif st.readyEvo then
        local re = st.readyEvo
        local key = "E:" .. re.recipe.Rod .. ":" .. tostring(#re.uids) .. ":" .. tostring(re.coinSubs)
        if State.Progression.NotifiedForgeKey ~= key or isManual then
            State.Progression.NotifiedForgeKey = key
            local costStr = (#re.uids > 0 and (tostring(#re.uids) .. " fish") or "") .. (re.coinSubs > 0 and ((#re.uids > 0 and " + " or "") .. Util.formatShort(re.totalCoins) .. " coins") or "")
            Quests.notify("Primordial Evolution Ready!", string.format("%s ready to Evolve at Voidwalker (%s)!", re.recipe.Rod, costStr), CONST.RARITY_COLORS.Primordial)
        end
    elseif isManual and UI.Window then
        local haveList = {}
        for fName, pool in pairs(st.selfPrim) do
            table.insert(haveList, fName .. " x" .. #pool)
        end
        UI.Window:Notify({
            title = "Voidwalker Forge Status",
            content = string.format("Lv.%d | Ver:%d | Am:%d | %s\nSelf-caught Primordial: %s", st.curLvl, st.verd, st.amer, Util.formatShort(st.coins), #haveList > 0 and table.concat(haveList, ", ") or "None"),
            duration = 5,
        })
    end
end

function Extras.forgePrimordialRod(isManual, preloadedSt)
    if State.InAfkServer or Util.isActionLocked() or State.Extras.IsBusy then
        return false
    end
    local forgeRem = Remotes.ForgePrimordial
    if not forgeRem or not forgeRem.Parent then
        return false
    end
    local st = preloadedSt or Extras.getForgeStatus()
    if not st or not st.readyForge then
        if isManual then
            Extras.checkForgeReadiness(true)
        end
        return false
    end
    local rf = st.readyForge
    local pfCfg = Cfg.get("PrimordialForgeConfig")
    State.Extras.IsBusy, State.Extras.BusyStartedAt = true, os.clock()
    local forged = false
    Util.withReturnHop(function(_, _, _, hopTo)
        local okF, resF, reasonF = pcall(forgeRem.InvokeServer, forgeRem, rf.fish.u)
        if okF and resF == false and reasonF == "TooFar" then
            local vCF = Util.findNpcCFrame((pfCfg and pfCfg.NpcModel) or "Voidwalker", "Voidwalker")
            if vCF and hopTo(vCF * CFrame.new(0, 0, -4), vCF.Position, false) then
                okF, resF, reasonF = pcall(forgeRem.InvokeServer, forgeRem, rf.fish.u)
            end
        end
        if okF and resF then
            forged = true
            State.BagFishCounts = nil
            Monitor.refreshState()
            Quests.notify("Primordial Rod Forged!", string.format("Crafted %s (sacrificed %.1fkg %s)!", rf.recipe.Rod, tonumber(rf.fish.w) or 0, rf.recipe.Fish), CONST.RARITY_COLORS.Primordial)
        elseif isManual and UI.Window then
            UI.Window:Notify({ title = "Forge Failed", content = tostring(okF and reasonF or "Error"), duration = 4 })
        end
    end)
    State.Extras.IsBusy = false
    if forged then
        task.delay(0.4, function()
            RodSys.recheckBestRod()
            Coordinator.evaluate()
        end)
    end
    return forged
end

function Extras.checkAqualith()
    local ex = State.Extras
    if not ex.AutoAqualith or ex.IsBusy or Util.isActionLocked() or State.InAfkServer or State.Galatama.InEvent or State.Primordial.CurrentEvent ~= nil or State.BiteActive then
        return
    end
    local now = os.clock()
    if now < ex.AqualithCooldownUntil then
        return
    end
    local stRem, wishRem = Remotes.AqualithState, Remotes.AqualithWish
    if not stRem or not stRem.Parent or not wishRem or not wishRem.Parent then
        return
    end
    local okS, st = pcall(stRem.InvokeServer, stRem)
    if not okS or type(st) ~= "table" then
        ex.AqualithCooldownUntil = now + 60
        return
    end
    local aqCfg = Cfg.get("AqualithConfig")
    local remWishes = math.max(0, (tonumber(st.limit) or (aqCfg and tonumber(aqCfg.DailyLimit)) or 20) - (tonumber(st.used) or 0))
    local avail = math.max(0, (tonumber(st.secretCount) or 0) - math.max(0, tonumber(ex.AqualithReserveSecret) or 0))
    local wishOpts = (aqCfg and type(aqCfg.WishCounts) == "table" and aqCfg.WishCounts) or { 1, 5, 10 }
    local function pickBatch(av, rw)
        local best = 0
        for _, c in ipairs(wishOpts) do
            local n = tonumber(c) or 0
            if n > best and n <= av and n <= rw then
                best = n
            end
        end
        return best
    end
    if remWishes <= 0 or avail <= 0 or pickBatch(avail, remWishes) <= 0 then
        ex.AqualithCooldownUntil = now + 180
        return
    end
    ex.IsBusy, ex.BusyStartedAt = true, now
    local totalWished, totalCoins, totalTix, totalCoffeeTix = 0, 0, 0, 0
    Util.withReturnHop(function(_, _, _, hopTo)
        local hopped = false
        while avail > 0 and remWishes > 0 and State.Monitor.Active and not State.InAfkServer do
            local batch = pickBatch(avail, remWishes)
            if batch <= 0 then break end
            local okW, resW, payloadW = pcall(wishRem.InvokeServer, wishRem, batch)
            if okW and resW == false and payloadW == "TooFar" and not hopped then
                local aCF = Util.findNpcCFrame((aqCfg and aqCfg.NpcModel) or "Aqualith", "Aqualith")
                if not aCF or not hopTo(aCF * CFrame.new(0, 0, -5), aCF.Position, false) then
                    ex.AqualithCooldownUntil = os.clock() + 180
                    break
                end
                hopped = true
                okW, resW, payloadW = pcall(wishRem.InvokeServer, wishRem, batch)
            end
            if okW and resW and type(payloadW) == "table" then
                totalWished += batch
                avail -= batch
                remWishes -= batch
                for _, rw in ipairs(payloadW.results or {}) do
                    totalCoins += (tonumber(rw.coins) or 0)
                    if rw.kind == "Ticket" then totalTix += (tonumber(rw.count) or 1)
                    elseif rw.kind == "CoffeeTicket" then totalCoffeeTix += (tonumber(rw.count) or 1) end
                end
                task.wait(0.25)
            else
                ex.AqualithCooldownUntil = os.clock() + 120
                break
            end
        end
    end)
    ex.IsBusy = false
    if totalWished > 0 then
        ex.AqualithCooldownUntil, State.BagFishCounts = os.clock() + 120, nil
        local summary = string.format("Wished x%d Secret -> +%s coins", totalWished, Util.formatShort(totalCoins))
        if totalTix > 0 then summary = summary .. " + " .. tostring(totalTix) .. " Enh Tix" end
        if totalCoffeeTix > 0 then summary = summary .. " + " .. tostring(totalCoffeeTix) .. " Coffee Tix" end
        Quests.notify("Aqualith Wishes Complete", summary, CONST.RARITY_COLORS.Crystal)
    elseif ex.AqualithCooldownUntil <= now then
        ex.AqualithCooldownUntil = os.clock() + 90
    end
end

function Extras.checkDexter()
    local ex = State.Extras
    if not ex.AutoDexter or ex.IsBusy or Util.isActionLocked() or State.InAfkServer or State.Galatama.InEvent or State.Primordial.CurrentEvent ~= nil or State.BiteActive then
        return
    end
    local now = os.clock()
    if now < ex.DexterCooldownUntil then
        return
    end
    local stRem, buyRem = Remotes.DexterState, Remotes.DexterBuy
    local dxCfg, crysCfg = Cfg.get("DexterConfig"), Cfg.get("CrystalConfig")
    if not buyRem or not buyRem.Parent or not dxCfg or type(dxCfg.ById) ~= "table" then
        ex.DexterCooldownUntil = now + 90
        return
    end
    if stRem and stRem.Parent and (now - ex.DexterStateAt) >= 30 then
        ex.DexterStateAt = now
        pcall(stRem.InvokeServer, stRem)
    end
    local targetIds = CONST.DEXTER_PRESETS[ex.DexterPreset] or CONST.DEXTER_PRESETS["Crystals (Am -> Ver -> Az)"]
    local spendable = (tonumber(LocalPlayer:GetAttribute("Coins")) or 0) - (tonumber(State.Progression.ReserveCoins) or 0)
    local cachedPools = nil
    local chosenItem, chosenUids = nil, nil
    for _, itemId in ipairs(targetIds) do
        local item = dxCfg.ById[itemId]
        if item then
            local sAttr = type(dxCfg.stockAttr) == "function" and dxCfg.stockAttr(item.Id) or ("DexterStock_" .. item.Id)
            local rawStock = Svc.ReplicatedStorage:GetAttribute(sAttr)
            local left = rawStock == nil and (tonumber(item.Stock) or 0) or math.max(0, math.floor(tonumber(rawStock) or 0))
            local price = (type(dxCfg.coinPrice) == "function" and dxCfg.coinPrice(item)) or tonumber(item.Coin) or 0
            if left > 0 and spendable >= price then
                local crysOk = true
                for cid, need in pairs(item.Crystals or {}) do
                    local attr = (crysCfg and crysCfg.Crystals and crysCfg.Crystals[cid] and crysCfg.Crystals[cid].Attr) or (cid .. "Crystals")
                    if math.floor(tonumber(LocalPlayer:GetAttribute(attr)) or 0) < (tonumber(need) or 0) then
                        crysOk = false
                        break
                    end
                end
                if crysOk then
                    local needFish = (type(dxCfg.needsFish) == "function" and dxCfg.needsFish(item)) or (type(item.Fish) == "table" and next(item.Fish) ~= nil)
                    if not needFish then
                        chosenItem, chosenUids = item, {}
                        break
                    else
                        if not cachedPools then
                            local _, _, pools = Util.findNonFavFish({ Secret = 1, Supremacy = 1 }, true)
                            cachedPools = pools or {}
                        end
                        local order = type(dxCfg.fishOrder) == "function" and dxCfg.fishOrder(item) or {}
                        local uids, idxByRar, fishOk = {}, { Secret = 1, Supremacy = 1 }, true
                        for _, rar in ipairs(order) do
                            local pool = cachedPools[rar]
                            local idx = idxByRar[rar] or 1
                            if pool and pool[idx] then
                                table.insert(uids, pool[idx].u)
                                idxByRar[rar] = idx + 1
                            else
                                fishOk = false
                                break
                            end
                        end
                        if fishOk then
                            chosenItem, chosenUids = item, uids
                            break
                        end
                    end
                end
            end
        end
    end
    if not chosenItem then
        ex.DexterCooldownUntil = now + 90
        return
    end
    ex.IsBusy, ex.BusyStartedAt = true, now
    local boughtOk, failReason, stockLeft = false, "", nil
    Util.withReturnHop(function(_, _, _, hopTo)
        local hopped = false
        for retry = 1, 3 do
            local okB, rawRes = pcall(buyRem.InvokeServer, buyRem, chosenItem.Id, chosenUids)
            local resB = okB and type(rawRes) == "table" and rawRes or nil
            if resB and not resB.ok and resB.reason == "Far" and not hopped then
                local dCF = Util.findNpcCFrame((dxCfg and dxCfg.NpcModel) or "Dexter", "Dexter") or Util.findNpcCFrame("Minez Dexter", "Dexter")
                if not dCF or not hopTo(dCF * CFrame.new(0, 0, -4), dCF.Position, false) then
                    failReason = "DexterNotFound"
                    break
                end
                hopped = true
            elseif resB and not resB.ok and (resB.reason == "Busy" or resB.reason == "TryAgain") and retry < 3 then
                task.wait(0.6)
            else
                if resB and resB.ok then
                    boughtOk, stockLeft = true, resB.left
                elseif resB and resB.reason then
                    failReason = tostring(resB.reason)
                end
                break
            end
        end
    end)
    ex.IsBusy = false
    if boughtOk then
        State.BagFishCounts, ex.DexterCooldownUntil = nil, os.clock() + 12
        local lbl = (chosenItem.Give and chosenItem.Give.Count and chosenItem.Give.Count > 1)
            and string.format("%dx %s", chosenItem.Give.Count, chosenItem.Name or chosenItem.Id)
            or (chosenItem.Name or chosenItem.Id)
        Quests.notify("Dexter Black Market", string.format("Bought %s (Global Left: %s)", lbl, tostring(stockLeft or "?")), CONST.RARITY_COLORS.Crystal)
        task.delay(0.5, Quests.checkWeekly)
    else
        ex.DexterCooldownUntil = os.clock() + (failReason == "SoldOut" and 180 or 60)
    end
end

function Extras.checkWeatherBuy()
    local ex, sel = State.Extras, State.Extras.AutoBuyWeather
    if sel == "Off" or State.InAfkServer then
        return
    end
    local now = os.clock()
    if now < ex.WeatherCooldownUntil then
        return
    end
    local wRem = Remotes.WeatherBuy
    if not wRem or not wRem.Parent then
        return
    end
    local wKey = string.match(sel, "^(%a+)")
    if not wKey or not CONST.DEFAULT_WEATHER_PRICES[wKey] then
        return
    end
    local curWeather, qAttr = tostring(workspace:GetAttribute("Weather") or "Clear"), tostring(workspace:GetAttribute("WeatherQueue") or "[]")
    if (curWeather ~= "Clear" and curWeather ~= "") or (qAttr ~= "[]" and qAttr ~= "") then
        ex.WeatherCooldownUntil = now + 20
        return
    end
    local wCfg = Cfg.get("WeatherConfig")
    local price = (wCfg and wCfg.Price and wCfg.Price[wKey] and tonumber(wCfg.Price[wKey].Coins)) or CONST.DEFAULT_WEATHER_PRICES[wKey]
    if ((tonumber(LocalPlayer:GetAttribute("Coins")) or 0) - State.Progression.ReserveCoins) < price then
        ex.WeatherCooldownUntil = now + 30
        return
    end
    ex.WeatherCooldownUntil = now + 35
    task.spawn(function()
        local okW, resW = pcall(wRem.InvokeServer, wRem, wKey)
        if okW and resW then
            Quests.notify("Weather Purchased", string.format("Bought %s (-%s coins)", wKey, Util.formatShort(price)), CONST.RARITY_COLORS.Report)
        end
    end)
end

function Extras.checkProfileLikes()
    local soc = State.Social
    if not soc.AutoLikeProfiles or soc.IsLiking or State.InAfkServer then
        return
    end
    local getLikeRem, likeRem = Remotes.ProfileGetLikeStatus, Remotes.ProfileLike
    if not getLikeRem or not getLikeRem.Parent or not likeRem or not likeRem.Parent then
        return
    end
    local now = os.clock()
    soc.IsLiking = true
    task.spawn(function()
        local sentCount, checked = 0, 0
        for _, plr in ipairs(Svc.Players:GetPlayers()) do
            if not State.Monitor.Active or not soc.AutoLikeProfiles then
                break
            end
            if plr ~= LocalPlayer and plr.Parent then
                local uid = plr.UserId
                if now >= (soc.LikeCooldowns[uid] or 0) then
                    checked += 1
                    local okS, resS = pcall(getLikeRem.InvokeServer, getLikeRem, uid)
                    if okS and type(resS) == "table" then
                        if resS.canLike == true then
                            local okL, resL = pcall(likeRem.InvokeServer, likeRem, uid)
                            if okL and type(resL) == "table" then
                                soc.LikeCooldowns[uid] = os.clock() + math.max(60, tonumber(resL.secondsLeft) or 3600)
                                if resL.ok then
                                    sentCount += 1
                                    soc.SessionLikesSent += 1
                                end
                            else
                                soc.LikeCooldowns[uid] = os.clock() + 180
                            end
                        else
                            soc.LikeCooldowns[uid] = os.clock() + math.max(60, tonumber(resS.secondsLeft) or 300)
                        end
                    else
                        soc.LikeCooldowns[uid] = os.clock() + 120
                    end
                    task.wait(0.3)
                    if checked >= 4 then
                        break
                    end
                end
            end
        end
        if sentCount > 0 then
            if UI.Window then
                UI.Window:Notify({ title = "Profile Likes Sent", content = string.format("Liked %d player(s) (Total: %d)", sentCount, soc.SessionLikesSent), duration = 3 })
            end
            task.delay(0.8, function()
                if State.Quests.Mode ~= "Disabled" then
                    Quests.checkWeekly()
                    Quests.checkSakuraEvent()
                end
            end)
        end
        soc.IsLiking = false
    end)
end

function Extras.buyBestShopGear(cfgName, tableKey, ownedList, buyRem, spendable, labelPrefix, onBought)
    if not buyRem or not buyRem.Parent then
        return spendable
    end
    local cfg = Cfg.get(cfgName)
    local items = cfg and cfg[tableKey]
    if type(items) ~= "table" then
        return spendable
    end
    local ownedMap, bestOwnedLuck = {}, 0
    for _, nm in ipairs(ownedList or {}) do
        ownedMap[nm] = true
        local info = cfg.get and cfg.get(nm)
        if info and tonumber(info.Luck) and tonumber(info.Luck) > bestOwnedLuck then
            bestOwnedLuck = tonumber(info.Luck)
        end
    end
    local pickName, pickInfo = nil, nil
    for nm, info in pairs(items) do
        if type(info) == "table" and info.Access == "Shop" and not ownedMap[nm] then
            local price, luck = tonumber(info.Price) or math.huge, tonumber(info.Luck) or 0
            if spendable >= price and luck > bestOwnedLuck and (not pickInfo or luck > (tonumber(pickInfo.Luck) or 0)) then
                pickName, pickInfo = nm, info
            end
        end
    end
    if pickName and pickInfo then
        local okB, resB = pcall(buyRem.InvokeServer, buyRem, pickName)
        if okB and resB then
            local price = tonumber(pickInfo.Price) or 0
            spendable -= price
            Monitor.refreshState()
            Quests.notify(labelPrefix .. " Purchased!", string.format("Bought %s (Luck %g) for %s coins!", pickName, pickInfo.Luck, Util.formatShort(price)), CONST.RARITY_COLORS.Resume)
            if onBought then
                task.delay(0.45, onBought)
            end
        end
    end
    return spendable
end

function Extras.checkProgression()
    local pr = State.Progression
    if State.InAfkServer or not (pr.AutoBuySellEverywhere or pr.AutoUpgradeBag or pr.AutoBuyBetterRod or pr.AutoBuyBetterBait) then
        return
    end
    local spendable = (tonumber(LocalPlayer:GetAttribute("Coins")) or 0) - (tonumber(pr.ReserveCoins) or 0)
    if spendable <= 0 then
        return
    end
    if pr.AutoBuySellEverywhere and State.RodData.sellEverywhere ~= true and Remotes.BuySellEverywhere and Remotes.BuySellEverywhere.Parent then
        local fc = Cfg.get("FishConfig")
        local price = (fc and tonumber(fc.SellEverywherePrice)) or 800000
        if spendable >= price then
            local okB, resB = pcall(Remotes.BuySellEverywhere.InvokeServer, Remotes.BuySellEverywhere)
            if okB and resB then
                State.RodData.sellEverywhere = true
                spendable -= price
                Quests.notify("Progression Bought", "Unlocked Sell Everywhere (-" .. Util.formatShort(price) .. ")", CONST.RARITY_COLORS.Resume)
            end
        end
    end
    if pr.AutoUpgradeBag and Remotes.BuyInventoryUpgrade and Remotes.BuyInventoryUpgrade.Parent then
        local fc = Cfg.get("FishConfig")
        local upgs, curLv = fc and fc.InventoryUpgrades, tonumber(State.RodData.invLevel) or 0
        if type(upgs) == "table" and upgs[curLv + 1] then
            local nextUpg = upgs[curLv + 1]
            local price = tonumber(nextUpg.Price) or math.huge
            if spendable >= price then
                local okU, resU, newSize = pcall(Remotes.BuyInventoryUpgrade.InvokeServer, Remotes.BuyInventoryUpgrade)
                if okU and resU then
                    State.RodData.invLevel = curLv + 1
                    spendable -= price
                    Quests.notify("Bag Upgraded", string.format("Bag capacity -> %s (-%s)", Util.formatNum(newSize or nextUpg.Size), Util.formatShort(price)), CONST.RARITY_COLORS.Resume)
                end
            end
        end
    end
    if pr.AutoBuyBetterRod then
        spendable = Extras.buyBestShopGear("RodConfig", "Rods", State.RodData.rods, Remotes.BuyRod, spendable, "Rod", RodSys.recheckBestRod)
    end
    if pr.AutoBuyBetterBait then
        spendable = Extras.buyBestShopGear("BaitConfig", "Baits", State.RodData.baits, Remotes.BuyBait, spendable, "Bait", RodSys.checkBestBait)
    end
end

function Extras.checkAscend(isManual)
    local pr = State.Progression
    if State.InAfkServer then
        return false
    end
    local ascCfg, getEnhRem, ascRem = Cfg.get("RodAscensionConfig"), Remotes.GetEnhanceState, Remotes.AscendRod
    if not ascCfg or not getEnhRem or not getEnhRem.Parent or not ascRem or not ascRem.Parent then
        return false
    end
    local rodName = RodSys.bestOwnedRodName()
    local rc = Cfg.get("RodConfig")
    local rInfo = rodName and rc and rc.get and rc.get(rodName) or nil
    if not rodName or (rInfo and rInfo.Access == "Staff") then
        return false
    end
    local okS, enhSt = pcall(getEnhRem.InvokeServer, getEnhRem)
    if not okS or type(enhSt) ~= "table" then
        return false
    end
    local curAsc = ascCfg.clamp(type(enhSt.rods) == "table" and enhSt.rods[rodName] and enhSt.rods[rodName].asc or 0)
    if curAsc >= (tonumber(ascCfg.MaxLevel) or 30) then
        if isManual and UI.Window then
            UI.Window:Notify({ title = "Ascension", content = rodName .. " is already MAX level!", duration = 3 })
        end
        return false
    end
    local nextLv = curAsc + 1
    local baseCost = ascCfg.costFor(nextLv, rodName)
    if not baseCost then
        return false
    end
    local vUse = math.clamp(math.max(0, math.floor(tonumber(LocalPlayer:GetAttribute("VerdantCrystals")) or 0)), 0, tonumber(ascCfg.MaxCrystals) or 10)
    local coinCost = ascCfg.discounted(baseCost, vUse)
    local needTix = (ascCfg.ticketsFor and ascCfg.ticketsFor(nextLv)) or 1
    local needAz = (ascCfg.azureFor and ascCfg.azureFor(nextLv)) or 0
    local needAm = (ascCfg.amethystFor and ascCfg.amethystFor(nextLv)) or 0
    local tixHave = math.floor(tonumber(enhSt.tickets) or tonumber(LocalPlayer:GetAttribute("EnhanceTickets")) or 0)
    local azHave = math.max(0, math.floor(tonumber(LocalPlayer:GetAttribute("AzureCrystals")) or 0))
    local amHave = math.max(0, math.floor(tonumber(LocalPlayer:GetAttribute("AmethystCrystals")) or 0))
    local coins = tonumber(LocalPlayer:GetAttribute("Coins")) or 0
    if tixHave < needTix or azHave < needAz or amHave < needAm or (isManual and coins or (coins - pr.ReserveCoins)) < coinCost then
        if isManual and UI.Window then
            UI.Window:Notify({ title = string.format("Ascend %s Lv.%d", rodName, nextLv), content = string.format("Need %s coin, %d/%d Tix, %d/%d Az, %d/%d Am", Util.formatShort(coinCost), tixHave, needTix, azHave, needAz, amHave, needAm), duration = 4 })
        end
        return false
    end
    local readyKey = rodName .. ":" .. tostring(nextLv)
    if pr.NotifyAscendReady and not pr.AutoAscendRod and not isManual then
        if pr.NotifiedAscendKey ~= readyKey then
            pr.NotifiedAscendKey = readyKey
            Quests.notify("Rod Ascend Ready!", string.format("%s is ready for Ascension Lv.%d (%s coins, %d Verdant discount)!", rodName, nextLv, Util.formatShort(coinCost), vUse), CONST.RARITY_COLORS.Magnet)
        end
        return false
    end
    if (not pr.AutoAscendRod and not isManual) or Util.isActionLocked() or State.Galatama.InEvent or State.Primordial.CurrentEvent ~= nil or State.BiteActive then
        return false
    end
    pr.IsRollingEnhance = true
    local ascended = Util.withReturnHop(function(_, _, _, hopTo)
        local okA, resA, payloadA = pcall(ascRem.InvokeServer, ascRem, rodName, curAsc, vUse)
        if okA and resA == false and payloadA == "TooFar" then
            local kCF = Util.findNpcCFrame("Kapten Saujana", "Kapten")
            if kCF and hopTo(kCF * CFrame.new(0, 0, -4), kCF.Position, false) then
                okA, resA, payloadA = pcall(ascRem.InvokeServer, ascRem, rodName, curAsc, vUse)
            end
        end
        if okA and resA and type(payloadA) == "table" then
            State.RodData.rodAsc[rodName], Cache.GearSummary = tonumber(payloadA.level) or nextLv, nil
            Quests.notify("Rod Ascended!", string.format("%s reached Ascension Lv.%d!", rodName, tonumber(payloadA.level) or nextLv), CONST.RARITY_COLORS.Magnet)
            return true
        elseif isManual and UI.Window then
            UI.Window:Notify({ title = "Ascend Failed", content = tostring(okA and payloadA or "Error"), duration = 3 })
        end
        return false
    end)
    pr.IsRollingEnhance = false
    return ascended == true
end

function Extras.rollEnhanceToTarget()
    local pr = State.Progression
    if pr.IsRollingEnhance or State.InAfkServer then
        return
    end
    local enhCfg = Cfg.get("RodEnhanceConfig")
    local getEnhRem, enhRem, rerollRem, resolveRem = Remotes.GetEnhanceState, Remotes.EnhanceRod, Remotes.RerollEnhance, Remotes.ResolveEnhance
    local rodName = RodSys.bestOwnedRodName()
    if not enhCfg or not getEnhRem or not rerollRem or not resolveRem or not rodName then
        return
    end
    local slotIdx = math.clamp(tonumber(pr.EnhanceSlot) or 1, 1, 3)
    local targetRank = CONST.ENHANCE_TARGETS[pr.EnhanceTarget] or 7
    local blessCode = CONST.BLESS_CODES[pr.EnhanceBlessing] or 0
    local function rankOf(eid)
        return (eid and CONST.ENHANCE_RANK[eid]) or 0
    end
    pr.IsRollingEnhance = true
    local stopReason = ""
    Util.withReturnHop(function(_, _, _, hopTo)
        local hopped = false
        local function callAtKapten(fn)
            local ok, r1, r2 = pcall(fn)
            if ok and r1 == false and r2 == "TooFar" and not hopped then
                local kCF = Util.findNpcCFrame("Kapten Saujana", "Kapten")
                if not kCF or not hopTo(kCF * CFrame.new(0, 0, -4), kCF.Position, false) then
                    stopReason = "Kapten Saujana not found"
                    return ok, r1, r2
                end
                hopped = true
                ok, r1, r2 = pcall(fn)
            end
            return ok, r1, r2
        end
        local okS, st = pcall(getEnhRem.InvokeServer, getEnhRem)
        if not okS or type(st) ~= "table" then
            stopReason = "Failed to load enhance state"
            return
        end
        if type(st.pending) == "table" then
            local p = st.pending
            callAtKapten(function()
                return resolveRem:InvokeServer(rankOf(p.id) >= rankOf(p.prev) and "replace" or "keep")
            end)
            okS, st = pcall(getEnhRem.InvokeServer, getEnhRem)
            if not okS or type(st) ~= "table" then return end
        end
        local rInfo = type(st.rods) == "table" and st.rods[rodName] or nil
        if slotIdx > (rInfo and tonumber(rInfo.slots) or 1) then
            stopReason = string.format("Slot %d locked on %s", slotIdx, rodName)
            return
        end
        local curId = ((rInfo and type(rInfo.ids) == "table" and rInfo.ids) or {})[slotIdx]
        if rankOf(curId) >= targetRank then
            stopReason = string.format("Slot %d already has %s!", slotIdx, tostring(curId))
            return
        end
        local rollsDone = 0
        if not curId and enhRem and enhRem.Parent then
            local fishUid, useTix = nil, false
            if (tonumber(st.tickets) or 0) > 0 then
                fishUid, useTix = -1, true
            elseif pr.AllowFishForEnhance then
                local okF, uids = Util.findNonFavFish({ Supremacy = 1 }, true)
                if okF and uids and uids[1] then
                    fishUid = uids[1]
                end
            end
            if fishUid ~= nil then
                local okE, resE, payE = callAtKapten(function()
                    return enhRem:InvokeServer(fishUid, rodName, slotIdx, blessCode, useTix, nil)
                end)
                if okE and resE and type(payE) == "table" then
                    rollsDone, curId = rollsDone + 1, payE.id
                    if payE.applied == false then
                        pcall(resolveRem.InvokeServer, resolveRem, "replace")
                    end
                else
                    stopReason = tostring(okE and payE or "Enhance failed")
                end
            else
                stopReason = "Slot empty & no Enhance Tickets"
            end
        end
        local rerollCount = (rInfo and tonumber(rInfo.rerolls)) or 0
        for _ = 1, 25 do
            if rankOf(curId) >= targetRank or not State.Monitor.Active or State.InAfkServer then break end
            local price = enhCfg.rerollPrice(rerollCount)
            if ((tonumber(LocalPlayer:GetAttribute("Coins")) or 0) - pr.ReserveCoins) < price then
                stopReason = string.format("Reached reserve / need %s coin", Util.formatShort(price))
                break
            end
            local okR, resR, payR = callAtKapten(function()
                return rerollRem:InvokeServer(rodName, slotIdx, price)
            end)
            if okR and resR and type(payR) == "table" then
                rollsDone += 1
                rerollCount += 1
                local keepNew = rankOf(payR.id) > rankOf(curId) or rankOf(payR.id) >= targetRank
                if payR.applied == false then
                    local okD, resD = pcall(resolveRem.InvokeServer, resolveRem, keepNew and "replace" or "keep")
                    if okD and resD and keepNew then curId = payR.id end
                elseif keepNew then
                    curId = payR.id
                end
                task.wait(0.18)
            else
                local err = tostring(okR and payR or "Reroll error")
                if err == "PriceChanged" then
                    local _, st2 = pcall(getEnhRem.InvokeServer, getEnhRem)
                    rerollCount = (type(st2) == "table" and type(st2.rods) == "table" and st2.rods[rodName] and tonumber(st2.rods[rodName].rerolls)) or (rerollCount + 1)
                else
                    stopReason = err
                    break
                end
            end
        end
        if rankOf(curId) >= targetRank then
            stopReason = string.format("Hit %s on %s Slot %d!", tostring(curId), rodName, slotIdx)
        elseif stopReason == "" then
            stopReason = string.format("Stopped at %s after %d roll(s)", tostring(curId or "N/A"), rollsDone)
        end
    end)
    pr.IsRollingEnhance = false
    Monitor.refreshState()
    if stopReason ~= "" then
        Quests.notify("Enhance Roller", stopReason, CONST.RARITY_COLORS.Magnet)
    end
end

function Extras.collectPyrostones()
    if State.InAfkServer or Util.isActionLocked() or State.Extras.IsBusy or (tonumber(LocalPlayer:GetAttribute("Level")) or 0) < 150 then
        return
    end
    if LocalPlayer:GetAttribute("CrimsonUnlocked") == true or LocalPlayer:GetAttribute("CrimsonStonesGiven") == true then
        if UI.Window then UI.Window:Notify({ title = "Pyrostones", content = "Already collected & delivered!", duration = 3 }) end
        return
    end
    State.Extras.IsBusy, State.Extras.BusyStartedAt = true, os.clock()
    local collected = Quests.collectWorldNodes({
        getFolder = function()
            local t = workspace:FindFirstChild("THALVYRA")
            return t and t:FindFirstChild("Pyrostones")
        end,
        takenAttr = "CrimsonTaken",
        idAttr = "PyroId",
        posAttrPattern = "^Pos(%d+)$",
        matchChild = function(ch) return ch:IsA("BasePart") end,
        posOfChild = function(ch) return ch.Position end,
        beforeStart = function(hopTo)
            if LocalPlayer:GetAttribute("CrimsonStarted") ~= true and Remotes.CrimsonAction then
                local aCF = Util.findNpcCFrame("Audy Valtheris", "Audy")
                if aCF and hopTo(aCF * CFrame.new(0, 0, -4), aCF.Position, true) then
                    pcall(Remotes.CrimsonAction.InvokeServer, Remotes.CrimsonAction, "Start", nil)
                    task.wait(0.25)
                end
            end
        end,
        afterCollect = function(hopTo)
            if (tonumber(LocalPlayer:GetAttribute("CrimsonStones")) or 0) >= 10 and Remotes.CrimsonAction then
                local aCF = Util.findNpcCFrame("Audy Valtheris", "Audy")
                if aCF and hopTo(aCF * CFrame.new(0, 0, -4), aCF.Position, true) then
                    pcall(Remotes.CrimsonAction.InvokeServer, Remotes.CrimsonAction, "Deliver", nil)
                end
            end
        end,
    })
    State.Extras.IsBusy = false
    if UI.Window then
        UI.Window:Notify({ title = "Pyrostones Helper", content = string.format("Collected %d Pyrostone(s)! Total: %d/10", collected, tonumber(LocalPlayer:GetAttribute("CrimsonStones")) or 0), duration = 4 })
    end
end

function Extras.collectSoreJewels()
    if State.InAfkServer or Util.isActionLocked() or State.Extras.IsBusy or (tonumber(LocalPlayer:GetAttribute("SoreKrakenStep")) or 0) ~= 3 or LocalPlayer:GetAttribute("SoreJewelDelivered") == true then
        return
    end
    State.Extras.IsBusy, State.Extras.BusyStartedAt = true, os.clock()
    local collected = Quests.collectWorldNodes({
        getFolder = function()
            local sk = workspace:FindFirstChild("SORE KRAKEN")
            return sk and sk:FindFirstChild("SoreJewellery")
        end,
        takenAttr = "SoreJewelTaken",
        idAttr = "JewelId",
        posAttrPattern = "^Pos(%d+)$",
        matchChild = function(ch) return ch:IsA("Model") end,
        posOfChild = function(ch)
            local hp = ch:FindFirstChild("JewelHit")
            return (hp and hp:IsA("BasePart")) and hp.Position or ch:GetPivot().Position
        end,
        beforeStart = function(hopTo)
            if LocalPlayer:GetAttribute("SoreJewelStarted") ~= true and Remotes.SoreKrakenQuest then
                local rCF = Util.findNpcCFrame("Sorealist Ryota", "Ryota")
                if rCF and hopTo(rCF * CFrame.new(0, 0, -4), rCF.Position, true) then
                    pcall(Remotes.SoreKrakenQuest.InvokeServer, Remotes.SoreKrakenQuest, "StartJewels", nil)
                    task.wait(0.25)
                end
            end
        end,
        afterCollect = function(hopTo)
            if (tonumber(LocalPlayer:GetAttribute("SoreJewels")) or 0) >= 12 and Remotes.SoreKrakenQuest then
                local rCF = Util.findNpcCFrame("Sorealist Ryota", "Ryota")
                if rCF and hopTo(rCF * CFrame.new(0, 0, -4), rCF.Position, true) then
                    pcall(Remotes.SoreKrakenQuest.InvokeServer, Remotes.SoreKrakenQuest, "DeliverJewels", nil)
                end
            end
        end,
    })
    State.Extras.IsBusy = false
    if UI.Window then
        UI.Window:Notify({ title = "Sore Jewellery Helper", content = string.format("Collected %d Jewel(s)! Total: %d/12", collected, tonumber(LocalPlayer:GetAttribute("SoreJewels")) or 0), duration = 4 })
    end
end

function Primordial.isSpotActive(spot)
    local nowEp, active = Util.serverNow(), false
    local cfg = Cfg.get(spot.CfgName)
    if cfg and type(cfg.isActive) == "function" then
        local okA, res = pcall(cfg.isActive, nowEp)
        active = okA and res == true
    end
    if not active then
        local stMod = Cfg.sharedMod(spot.StateName)
        if stMod and type(stMod.isActive) == "function" then
            local okS, resS = pcall(stMod.isActive)
            active = okS and resS == true
        end
    end
    if not active and State.Primordial.NotifUntil[spot.Key] and os.clock() < State.Primordial.NotifUntil[spot.Key] then
        active = true
    end
    if active then
        State.Primordial.ActivatedAt[spot.Key] = State.Primordial.ActivatedAt[spot.Key] or os.clock()
    else
        State.Primordial.ActivatedAt[spot.Key], State.Primordial.NotifUntil[spot.Key] = nil, nil
    end
    return active
end

function Primordial.getSpotCFrame(spot)
    if not spot then
        return nil
    end
    if spot.CFrame then
        return spot.CFrame
    elseif spot.CachedCFrame then
        return spot.CachedCFrame
    end
    local areaName = spot.AreaPart or (Cfg.get(spot.CfgName) and Cfg.get(spot.CfgName).AreaPart)
    local box = areaName and Galatama.getBox(areaName) or nil
    if not box then
        local probePos = nil
        local signObj = (spot.SignPart or (Cfg.get(spot.CfgName) and Cfg.get(spot.CfgName).SignPart))
        signObj = signObj and workspace:FindFirstChild(signObj, true)
        if signObj then
            probePos = signObj:IsA("BasePart") and signObj.Position or signObj:GetPivot().Position
        elseif spot.PreviewFolder and spot.PreviewModel then
            local pf = Svc.ReplicatedStorage:FindFirstChild(spot.PreviewFolder)
            local pm = pf and pf:FindFirstChild(spot.PreviewModel)
            local hc = pm and (pm:GetAttribute("HomeCenter") or pm:GetAttribute("HomePivot"))
            probePos = typeof(hc) == "Vector3" and hc or (typeof(hc) == "CFrame" and hc.Position or nil)
        end
        if probePos then
            pcall(LocalPlayer.RequestStreamAroundAsync, LocalPlayer, probePos)
            task.wait(0.25)
            box = areaName and Galatama.getBox(areaName) or nil
        end
    end
    if box then
        spot.CachedCFrame = Galatama.findSafeFishingSpot(areaName, box)
        return spot.CachedCFrame
    end
    return nil
end

function Primordial.isRodValidForSpot(rodName, cfg, spot)
    local rc = Cfg.get("RodConfig")
    local rInfo = rc and type(rc.get) == "function" and rc.get(rodName) or nil
    if rInfo and rInfo.Access == "Staff" then
        return true
    end
    if spot.RequiresPrimordialRod then
        if not rInfo or rInfo.Access ~= "Primordial" then
            return false
        end
    elseif type(cfg.rodAllowed) == "function" then
        local okR, allowed = pcall(cfg.rodAllowed, rodName)
        if okR and not allowed then
            return false
        end
    elseif rInfo and (rInfo.MaxRarity ~= "Supremacy" or (tonumber(rInfo.Luck) or 0) < 8) then
        return false
    end
    return not (rInfo and spot.MinKg and (tonumber(rInfo.MaxKg) or 0) < spot.MinKg)
end

function Primordial.hasEligibleRod(cfg, spot)
    for _, rn in ipairs(State.RodData.rods or {}) do
        if Primordial.isRodValidForSpot(rn, cfg, spot) then
            return true
        end
    end
    local bp = LocalPlayer:FindFirstChild("Backpack")
    if bp then
        for _, item in ipairs(bp:GetChildren()) do
            if RodSys.isRod(item) and Primordial.isRodValidForSpot(item:GetAttribute("RodName") or item.Name, cfg, spot) then
                return true
            end
        end
    end
    return false
end

function Primordial.isSpotEligible(spot, curLvl, gear)
    if State.Primordial.BlockedUntil[spot.Key] and os.clock() < State.Primordial.BlockedUntil[spot.Key] then
        return false, "Snapback cooldown"
    end
    local cfg = Cfg.get(spot.CfgName)
    if not cfg then
        return false, "Config loading"
    end
    if State.Primordial.CheckUnlocks and spot.UnlockAttr and LocalPlayer:GetAttribute(spot.UnlockAttr) ~= true then
        return false, "Not Unlocked"
    end
    local reqLvl = tonumber(cfg.RequireLevel) or 0
    if curLvl and curLvl < reqLvl then
        return false, "Need Lv." .. reqLvl
    end
    if spot.RequiresPyrostone then
        local pyro = Extras.getPyroInfo()
        if not pyro.owned then
            return false, "Need Pyrostone"
        elseif pyro.secs <= 15 and (not State.SnowGate.AutoRefillPyro or pyro.azure < pyro.azurePerHour) then
            return false, "Pyrostone empty"
        end
    end
    if not Primordial.isRodValidForSpot(gear.RodName, cfg, spot) and not Primordial.hasEligibleRod(cfg, spot) then
        return false, "Need Stronger Rod"
    end
    return true, "Eligible"
end

function Primordial.pickBestEvent()
    local curLvl, gear, candidates = Monitor.readLevelXp(), Monitor.getGearSummary(), {}
    for _, key in ipairs(CONST.PRIMORDIAL_ORDER) do
        local spot = CONST.PRIMORDIAL_SPOTS[key]
        if Primordial.isSpotActive(spot) and Primordial.isSpotEligible(spot, curLvl, gear) then
            table.insert(candidates, spot)
        end
    end
    if #candidates == 0 then
        return nil
    end
    table.sort(candidates, function(a, b)
        local tA, tB = State.Primordial.ActivatedAt[a.Key] or 0, State.Primordial.ActivatedAt[b.Key] or 0
        if State.Primordial.PriorityMode == "Newest First" and tA ~= tB then
            return tA > tB
        elseif a.Priority ~= b.Priority then
            return a.Priority > b.Priority
        end
        return tA > tB
    end)
    return candidates[1]
end

function Primordial.bindNotifUI(gui)
    local matchedKey = nil
    for _, key in ipairs(CONST.PRIMORDIAL_ORDER) do
        if gui.Name == CONST.PRIMORDIAL_SPOTS[key].NotifUI then
            matchedKey = key
            break
        end
    end
    if not matchedKey or not gui:IsA("LayerCollector") then
        return
    end
    local function onEnabled()
        if gui.Enabled then
            State.Primordial.NotifUntil[matchedKey] = os.clock() + 60
            State.Primordial.ActivatedAt[matchedKey] = State.Primordial.ActivatedAt[matchedKey] or os.clock()
            if State.Primordial.Enabled then
                task.defer(Coordinator.evaluate)
            end
        end
    end
    table.insert(Conns.PrimNotif, gui:GetPropertyChangedSignal("Enabled"):Connect(onEnabled))
    if gui.Enabled then
        onEnabled()
    end
end

function Galatama.getLiveInfo()
    local gState, gArea, gEndsAt, nowEp = tostring(Svc.ReplicatedStorage:GetAttribute("GalaState") or "Idle"), tostring(Svc.ReplicatedStorage:GetAttribute("GalaArea") or ""), tonumber(Svc.ReplicatedStorage:GetAttribute("GalaEndsAt")) or 0, Util.serverNow()
    return {
        State = gState,
        Area = gArea,
        Mode = tostring(Svc.ReplicatedStorage:GetAttribute("GalaMode") or ""),
        EndsAt = gEndsAt,
        LeftSec = math.max(0, gEndsAt - nowEp),
        PrizeScale = tonumber(Svc.ReplicatedStorage:GetAttribute("GalaPrizeScale")) or 1,
        IsLive = (gState == "Live" and gArea ~= "" and (gEndsAt <= 0 or nowEp < gEndsAt)),
    }
end

function Galatama.getBox(areaName)
    if type(areaName) ~= "string" or areaName == "" then
        return nil
    end
    local locCfg = Cfg.get("LocationConfig")
    if locCfg and type(locCfg.box) == "function" then
        local okB, box = pcall(locCfg.box, areaName)
        if okB and typeof(box) == "Instance" and box:IsA("BasePart") then
            return box
        end
    end
    local repBox = Svc.ReplicatedStorage:FindFirstChild("LocationAreas") and Svc.ReplicatedStorage.LocationAreas:FindFirstChild(areaName)
    if repBox and repBox:IsA("BasePart") then
        return repBox
    end
    local locFolder = workspace:FindFirstChild("Location")
    local wsBox = (locFolder and locFolder:FindFirstChild(areaName)) or workspace:FindFirstChild(areaName, true)
    return (wsBox and wsBox:IsA("BasePart")) and wsBox or nil
end

function Galatama.isInsideBox(box, pos)
    if not box or not pos then
        return false
    end
    local locCfg = Cfg.get("LocationConfig")
    if locCfg and type(locCfg.inside) == "function" then
        local okI, res = pcall(locCfg.inside, box, pos)
        if okI then
            return res == true
        end
    end
    local rel, half = box.CFrame:PointToObjectSpace(pos), box.Size / 2
    return math.abs(rel.X) <= half.X and math.abs(rel.Z) <= half.Z and math.abs(rel.Y) <= (half.Y + ((locCfg and tonumber(locCfg.MarginY)) or 30))
end

function Galatama.getPlayerCount(areaName, box)
    local cfg = Cfg.get("GalatamaConfig")
    local minLvl, boardCount, boxCount = (cfg and tonumber(cfg.MinLevel)) or 50, tonumber(State.Galatama.Players) or 0, 0
    if box then
        for _, plr in ipairs(Svc.Players:GetPlayers()) do
            if (tonumber(plr:GetAttribute("Level")) or 0) >= minLvl then
                local pHrp = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
                if pHrp and Galatama.isInsideBox(box, pHrp.Position) then
                    boxCount += 1
                end
            end
        end
    end
    return math.max(boardCount, boxCount)
end

function Galatama.hasEnoughPlayers(areaName)
    if not State.Galatama.RequireMinPlayers then
        return true
    end
    local cfg = Cfg.get("GalatamaConfig")
    local minPlayers, box = (cfg and tonumber(cfg.MinPlayers)) or 10, Galatama.getBox(areaName)
    local count = Galatama.getPlayerCount(areaName, box)
    local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if hrp and box and Galatama.isInsideBox(box, hrp.Position) then
        return (State.Galatama.InEvent and (os.clock() - State.Galatama.JoinedAt) < 8) or count >= minPlayers
    end
    return count >= math.max(1, minPlayers - 1)
end

function Galatama.isEligible(areaName)
    if os.clock() < State.Galatama.BlockedUntil then
        return false
    end
    local cfg = Cfg.get("GalatamaConfig")
    local curLvl = Monitor.readLevelXp() or tonumber(LocalPlayer:GetAttribute("Level")) or 0
    if curLvl < ((cfg and tonumber(cfg.MinLevel)) or 50) then
        return false
    end
    return not areaName or Galatama.hasEnoughPlayers(areaName)
end

function Galatama.isReadyToJoin()
    if not State.Galatama.Enabled or State.Galatama.Priority == "Primordial Only" then
        return false
    end
    local info = Galatama.getLiveInfo()
    return info.IsLive and Galatama.isEligible(info.Area)
end

function Galatama.findSafeFishingSpot(areaName, box)
    if not box then
        return nil
    end
    if areaName == "Frosthaven" then
        return CONST.FROSTHAVEN_SHORE_CF
    elseif areaName == "Frosthydra Area" or areaName == "Everwinter" then
        return CONST.PRIMORDIAL_SPOTS.Frosthydra.CFrame
    end
    local guideCF = box.CFrame * CFrame.new(0, -box.Size.Y * 0.3, 0)
    pcall(LocalPlayer.RequestStreamAroundAsync, LocalPlayer, guideCF.Position)
    task.wait(0.25)
    local exclude = Util.buildSolidExclude(box)
    local topY, rayLen = box.Position.Y + (box.Size.Y * 0.5) + 18, box.Size.Y + 220
    local maxX, maxZ = box.Size.X * 0.44, box.Size.Z * 0.44
    local function probe(worldXZ)
        local params = RaycastParams.new()
        params.FilterType, params.FilterDescendantsInstances, params.IgnoreWater = Enum.RaycastFilterType.Exclude, exclude, false
        for _ = 1, 5 do
            local hit = workspace:Raycast(Vector3.new(worldXZ.X, topY, worldXZ.Z), Vector3.new(0, -rayLen, 0), params)
            if not hit then
                return nil, nil
            elseif Util.isZonePart(hit.Instance) then
                table.insert(exclude, hit.Instance)
                params.FilterDescendantsInstances = exclude
            elseif hit.Instance and hit.Instance.CanCollide and not Water.isHit(hit) then
                local standPos = hit.Position + Vector3.new(0, 3, 0)
                if Galatama.isInsideBox(box, standPos) then
                    local wHit = Water.findNearestHit(standPos, 32)
                    if wHit then
                        local lookFlat = Vector3.new(wHit.Position.X, standPos.Y, wHit.Position.Z)
                        return (lookFlat - standPos).Magnitude > 0.2 and CFrame.lookAt(standPos, lookFlat) or CFrame.new(standPos), nil
                    end
                    return nil, CFrame.new(standPos)
                end
                return nil, nil
            elseif Water.isHit(hit) then
                local waterStand = hit.Position + Vector3.new(0, 3, 0)
                if Galatama.isInsideBox(box, waterStand) then
                    return nil, CFrame.new(waterStand)
                end
                return nil, nil
            else
                return nil, nil
            end
        end
        return nil, nil
    end
    local bestWaterCF, bestFallbackCF = probe(guideCF.Position)
    if bestWaterCF then
        return bestWaterCF
    end
    local stepR = math.max(18, math.floor(math.max(maxX, maxZ) / 6))
    for r = stepR, math.max(maxX, maxZ), stepR do
        for angIdx = 0, 11 do
            local ang = (angIdx / 12) * math.pi * 2
            local worldPt = (box.CFrame * CFrame.new(math.clamp(math.cos(ang) * r, -maxX, maxX), 0, math.clamp(math.sin(ang) * r, -maxZ, maxZ))).Position
            local wCF, fCF = probe(worldPt)
            if wCF then
                return wCF
            end
            bestFallbackCF = bestFallbackCF or fCF
        end
    end
    return bestFallbackCF or guideCF
end

function Galatama.needsTeleport(areaName, hrp)
    local box = Galatama.getBox(areaName)
    if not box or not hrp then
        return false, box
    end
    if not Galatama.isInsideBox(box, hrp.Position) then
        return true, box
    end
    return (not State.IsNearWater and (os.clock() - State.Galatama.LastAreaAdjustAt) >= 10), box
end

function Galatama.getReportLine()
    local info, g = Galatama.getLiveInfo(), State.Galatama
    local rankStr = g.MyRank and string.format("#%d/%d", g.MyRank, g.Players) or string.format("Unranked (%d plr)", g.Players)
    return string.format("Galatama: %s (%s)\n%s | %d caught (%s left)", g.JoinedArea or (info.Area ~= "" and info.Area or "Galatama"), info.Mode ~= "" and info.Mode or "Live", rankStr, g.MyCatches or 0, Util.formatDur(info.LeftSec))
end

function Galatama.onBoard(payload)
    if type(payload) ~= "table" then
        return
    end
    local g = State.Galatama
    local prevRank, prevPlayers = g.MyRank, g.Players
    g.BoardMode, g.Players, g.LastBoardAt = payload.mode, tonumber(payload.n) or 0, os.clock()
    if type(payload.me) == "table" then
        g.MyRank, g.MyScore, g.MyCatches = tonumber(payload.me.r), payload.me.s, tonumber(payload.me.c) or 0
    else
        g.MyRank, g.MyScore, g.MyCatches = nil, nil, 0
    end
    if prevRank == nil and g.MyRank ~= nil and g.InEvent and UI.Window then
        UI.Window:Notify({ title = "Galatama Qualified!", content = string.format("Rank #%d / %d (%s)", g.MyRank, g.Players, tostring(g.BoardMode or "Live")), duration = 3 })
    end
    if g.Enabled and g.Players ~= prevPlayers then
        task.defer(Coordinator.evaluate)
    end
end

function Galatama.onNotify(payload)
    if type(payload) ~= "table" then
        return
    end
    if payload.kind == "start" and State.Galatama.Enabled then
        task.defer(Coordinator.evaluate)
    elseif payload.kind == "fail" or payload.kind == "cancel" then
        State.Galatama.Players = 0
        if State.Galatama.InEvent then
            State.Galatama.InEvent = false
            Util.updateStatusTag()
            task.defer(Coordinator.evaluate)
        end
    end
end

function Galatama.onResult(payload)
    if type(payload) ~= "table" then
        return
    end
    local g = State.Galatama
    if (type(payload.me) == "table" and payload.me.r ~= nil) or g.InEvent or g.JoinedArea ~= nil then
        local total, minPlr, myRank, myPrize = tonumber(payload.total) or 0, tonumber(payload.minPlayers) or 10, (type(payload.me) == "table" and tonumber(payload.me.r)) or nil, tonumber(payload.myPrize) or 0
        local areaStr, modeStr = tostring(payload.area or g.JoinedArea or "Galatama"), tostring(payload.mode or g.BoardMode or "")
        local summary = total < minPlr and string.format("Cancelled (%d/%d players)", total, minPlr)
            or (myRank and string.format("Rank **#%d / %d** | %s", myRank, total, myPrize > 0 and ("+" .. Util.formatShort(myPrize) .. " coins") or "No prize") or string.format("Unplaced (%d participants)", total))
        if UI.Window then
            UI.Window:Notify({ title = "Galatama Finished (" .. areaStr .. ")", content = summary:gsub("%*%*", ""), duration = 5 })
        end
        Webhook.notifyEvent("NotifyGalatamaMagnet", string.format("Galatama Result: %s (%s)", areaStr, modeStr), summary, CONST.RARITY_COLORS.Galatama)
    end
    g.InEvent, g.JoinedArea, g.JoinedAt, g.MyRank, g.MyScore, g.MyCatches, g.Players = false, nil, 0, nil, nil, 0, 0
    Util.updateStatusTag()
    task.delay(0.5, Coordinator.evaluate)
end

function Magnet.getStatusSummary()
    local cfg = Cfg.get("CrystalConfig")
    local lv = math.floor(tonumber(LocalPlayer:GetAttribute("MagnetLevel")) or 0)
    local vCnt, aCnt, amCnt = math.floor(tonumber(LocalPlayer:GetAttribute("VerdantCrystals")) or 0), math.floor(tonumber(LocalPlayer:GetAttribute("AzureCrystals")) or 0), math.floor(tonumber(LocalPlayer:GetAttribute("AmethystCrystals")) or 0)
    if lv <= 0 then
        return string.format("Locked (Tono Lv.90) | Crystals V:%d A:%d Am:%d", vCnt, aCnt, amCnt)
    end
    local mult = (cfg and type(cfg.magnetMult) == "function" and tonumber(cfg.magnetMult(lv))) or 1
    return string.format("Lv.%d/%d (%.2fx) | Crystals V:%d A:%d Am:%d", lv, (cfg and tonumber(cfg.MagnetMax)) or 50, mult, vCnt, aCnt, amCnt)
end

function Magnet.isRodValidForCrystal(rodName)
    local rc = Cfg.get("RodConfig")
    local rInfo = rc and type(rc.get) == "function" and rc.get(rodName) or nil
    if rInfo and rInfo.Access == "Staff" then
        return true
    end
    local celCfg = Cfg.get("CelestraConfig")
    if celCfg and type(celCfg.rodAllowed) == "function" then
        local okR, allowed = pcall(celCfg.rodAllowed, rodName)
        if okR then
            return allowed == true
        end
    end
    return rInfo and (rInfo.MaxRarity == "Supremacy" and (tonumber(rInfo.Luck) or 0) >= 8) or (rodName == "Wings Everlove")
end

function Magnet.hasCrystalRod()
    for _, rn in ipairs(State.RodData.rods or {}) do
        if Magnet.isRodValidForCrystal(rn) then
            return true
        end
    end
    if Magnet.isRodValidForCrystal(Monitor.getGearSummary().RodName) then
        return true
    end
    local bp = LocalPlayer:FindFirstChild("Backpack")
    if bp then
        for _, item in ipairs(bp:GetChildren()) do
            if RodSys.isRod(item) and Magnet.isRodValidForCrystal(item:GetAttribute("RodName") or item.Name) then
                return true
            end
        end
    end
    return false
end

function Magnet.isStandbyEligible()
    local m = State.Magnet
    if not m.CrystalHollowStandby or State.InAfkServer or os.clock() < m.StandbyBlockedUntil then
        return false
    end
    local cfg = Cfg.get("CrystalConfig")
    if (Monitor.readLevelXp() or tonumber(LocalPlayer:GetAttribute("Level")) or 0) < ((cfg and tonumber(cfg.UnlockLevel)) or 90) then
        return false
    end
    if LocalPlayer:GetAttribute((cfg and cfg.TalkAttr) or "NpcTalkedTono") ~= true or math.floor(tonumber(LocalPlayer:GetAttribute("MagnetLevel")) or 0) < 1 then
        if not m.WarnedTono and UI.Window then
            m.WarnedTono = true
            UI.Window:Notify({ title = "Crystal Hollow Locked", content = "Talk to Tono first (Lv.90 + Wings Everlove) to unlock Magnet!", duration = 4 })
        end
        return false
    end
    return Magnet.hasCrystalRod()
end

function Magnet.canAffordUpgrade(curLv)
    local cfg = Cfg.get("CrystalConfig")
    local maxLv = (cfg and tonumber(cfg.MagnetMax)) or 50
    if curLv < 1 or curLv >= maxLv or not cfg or type(cfg.magnetCost) ~= "function" then
        return false, "MaxOrLocked", nil
    end
    local cost = cfg.magnetCost(curLv + 1)
    if type(cost) ~= "table" then
        return false, "NoCost", nil
    end
    local needCoins = tonumber(cost.coin) or 0
    if (tonumber(LocalPlayer:GetAttribute("Coins")) or 0) < needCoins then
        return false, "Need " .. Util.formatShort(needCoins) .. " coins", cost
    end
    for cid, needAmt in pairs(cost.crystals or {}) do
        local cInfo = cfg.Crystals and cfg.Crystals[cid]
        local haveAmt = tonumber(LocalPlayer:GetAttribute((cInfo and cInfo.Attr) or (cid .. "Crystals"))) or 0
        if haveAmt < (tonumber(needAmt) or 0) then
            return false, string.format("Need %d/%d %s", haveAmt, tonumber(needAmt) or 0, cid), cost
        end
    end
    return true, "Ready", cost
end

function Magnet.tryUpgrade(isManual)
    local m, upgRem = State.Magnet, Remotes.MagnetUpgrade
    if m.IsUpgrading or not upgRem or not upgRem.Parent then
        return false
    end
    local curLv = math.floor(tonumber(LocalPlayer:GetAttribute("MagnetLevel")) or 0)
    local okAfford, reasonMsg, cost = Magnet.canAffordUpgrade(curLv)
    if not okAfford then
        m.UpgradeCooldownUntil = os.clock() + 10
        if isManual and UI.Window then
            UI.Window:Notify({ title = "Magnet Lv." .. tostring(curLv), content = tostring(reasonMsg), duration = 3 })
        end
        return false
    end
    m.IsUpgrading = true
    task.spawn(function()
        local okCall, okRes, resOrReason, missingCrystal = pcall(upgRem.InvokeServer, upgRem, curLv)
        m.IsUpgrading = false
        if okCall and okRes then
            local newLv = (type(resOrReason) == "table" and tonumber(resOrReason.level)) or (curLv + 1)
            local cfg = Cfg.get("CrystalConfig")
            local mult = (cfg and type(cfg.magnetMult) == "function" and tonumber(cfg.magnetMult(newLv))) or 1
            m.UpgradeCooldownUntil = os.clock() + 0.8
            if UI.Window then
                UI.Window:Notify({ title = "Magnet Upgraded!", content = string.format("Lv.%d -> Lv.%d (%.3fx)", curLv, newLv, mult), duration = 4 })
            end
            Webhook.notifyEvent("NotifyGalatamaMagnet", string.format("Magnet Upgraded: Lv.%d -> Lv.%d", curLv, newLv), string.format("Multiplier: **%.3fx** | Cost: %s coins\n%s", mult, cost and Util.formatShort(cost.coin or 0) or "N/A", Magnet.getStatusSummary()), CONST.RARITY_COLORS.Magnet)
            task.delay(0.9, function()
                if State.Magnet.AutoUpgrade then
                    Magnet.evaluateUpgrade()
                end
            end)
        else
            local failReason = okCall and tostring(resOrReason or "Failed") or "InvokeError"
            m.UpgradeCooldownUntil = os.clock() + (failReason == "Busy" and 2 or failReason == "LevelChanged" and 1 or 20)
            if isManual and UI.Window then
                UI.Window:Notify({ title = "Magnet Upgrade Failed", content = failReason .. (missingCrystal and (" (" .. tostring(missingCrystal) .. ")") or ""), duration = 3 })
            end
        end
    end)
    return true
end

function Magnet.evaluateUpgrade()
    local m = State.Magnet
    if not m.AutoUpgrade or m.IsUpgrading or os.clock() < m.UpgradeCooldownUntil or not Remotes.MagnetUpgrade or not Remotes.MagnetUpgrade.Parent then
        return
    end
    local curLv = math.floor(tonumber(LocalPlayer:GetAttribute("MagnetLevel")) or 0)
    if curLv >= 1 and Magnet.canAffordUpgrade(curLv) then
        Magnet.tryUpgrade(false)
    elseif curLv >= 1 then
        m.UpgradeCooldownUntil = os.clock() + 8
    end
end

function Magnet.onCrystalGained(payload)
    if type(payload) ~= "table" or payload.u ~= LocalPlayer.UserId then
        return
    end
    local cid, now = tostring(payload.c or "Crystal"), os.clock()
    if State.Magnet.LastCrystalFxId == cid and (now - State.Magnet.LastCrystalFxAt) < 1.5 then
        return
    end
    State.Magnet.LastCrystalFxId, State.Magnet.LastCrystalFxAt = cid, now
    if State.Magnet.SessionCrystals[cid] ~= nil then
        State.Magnet.SessionCrystals[cid] += 1
    end
    local cfg = Cfg.get("CrystalConfig")
    local cInfo = cfg and cfg.Crystals and cfg.Crystals[cid]
    local totalOwned = tonumber(payload.total) or math.floor(tonumber(LocalPlayer:GetAttribute((cInfo and cInfo.Attr) or (cid .. "Crystals"))) or 0)
    Webhook.notifyEvent("NotifyGalatamaMagnet", string.format("[Crystal] %s Obtained!", (cInfo and cInfo.Name) or (cid .. " Crystal")), string.format("Owned: **%d** | %s", totalOwned, Magnet.getStatusSummary()), CONST.RARITY_COLORS.Crystal)
    if State.Magnet.AutoUpgrade then
        State.Magnet.UpgradeCooldownUntil = 0
        task.delay(0.4, Magnet.evaluateUpgrade)
    end
end

function Coordinator.isStandbyAreaEligible(areaName)
    if type(areaName) ~= "string" or areaName == "" or areaName == "Crystal Hollow (Default)" or areaName == "Current Spot (No TP)" then
        return false
    end
    if os.clock() < (State.Standby.BlockedUntil[areaName] or 0) then
        return false
    end
    local curLvl = Monitor.readLevelXp() or tonumber(LocalPlayer:GetAttribute("Level")) or 0
    if areaName == "Frosthaven" or areaName == "Everwinter" then
        if areaName == "Everwinter" then
            local spot = CONST.PRIMORDIAL_SPOTS.Frosthydra
            local okS = Primordial.isSpotEligible(spot, curLvl, Monitor.getGearSummary())
            return okS
        end
        local sgCfg = Cfg.get("SnowGateConfig")
        if curLvl < ((sgCfg and tonumber(sgCfg.RequireLevel)) or 165) then
            return false
        end
        local pyro = Extras.getPyroInfo()
        return (pyro.warmed or pyro.step >= 5) and pyro.owned and (pyro.secs > 15 or (State.SnowGate.AutoRefillPyro and pyro.azure >= pyro.azurePerHour))
    elseif areaName == "Nocturne Cave Celestra" then
        return curLvl >= 80 and (not State.Primordial.CheckUnlocks or LocalPlayer:GetAttribute("NpcTalkedRevano") == true)
    elseif areaName == "Crimson Volcano Thalvyra" then
        return curLvl >= 150 and (not State.Primordial.CheckUnlocks or LocalPlayer:GetAttribute("CrimsonUnlocked") == true)
    elseif areaName == "Sore Kraken Island" then
        return curLvl >= 300 and (not State.Primordial.CheckUnlocks or LocalPlayer:GetAttribute("SoreKrakenUnlocked") == true)
    end
    return Galatama.getBox(areaName) ~= nil
end

function Coordinator.getResumeCFrame(fallbackCF)
    if State.Galatama.InEvent then
        local info = Galatama.getLiveInfo()
        local box = info.IsLive and Galatama.getBox(info.Area) or nil
        local spotCF = box and Galatama.findSafeFishingSpot(info.Area, box)
        if spotCF then return spotCF end
    end
    if State.Primordial.CurrentEvent and CONST.PRIMORDIAL_SPOTS[State.Primordial.CurrentEvent] then
        local spCF = Primordial.getSpotCFrame(CONST.PRIMORDIAL_SPOTS[State.Primordial.CurrentEvent])
        if spCF then return spCF end
    end
    if State.Magnet.InCrystalHollow then
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        return (hrp and (hrp.Position - CONST.CRYSTAL_HOLLOW_POS).Magnitude <= 45) and hrp.CFrame or CFrame.new(CONST.CRYSTAL_HOLLOW_POS)
    end
    if State.Standby.ActiveArea and State.Standby.CachedSpots[State.Standby.ActiveArea] then
        return State.Standby.CachedSpots[State.Standby.ActiveArea]
    end
    return fallbackCF
end

function Coordinator.resolveDesired()
    local galaInfo, prio = Galatama.getLiveInfo(), State.Galatama.Priority
    local galaReady = State.Galatama.Enabled and prio ~= "Primordial Only" and galaInfo.IsLive and Galatama.isEligible(galaInfo.Area)
    local bestPrim = (State.Primordial.Enabled and prio ~= "Galatama Only") and Primordial.pickBestEvent() or nil
    if prio == "Primordial First" or prio == "Primordial Only" then
        if bestPrim then return "Primordial", bestPrim
        elseif galaReady then return "Galatama", galaInfo end
    else
        if galaReady then return "Galatama", galaInfo
        elseif bestPrim then return "Primordial", bestPrim end
    end
    if Magnet.isStandbyEligible() then
        return "CrystalHollow", nil
    end
    if Coordinator.isStandbyAreaEligible(State.Standby.Area) then
        return "StandbyArea", State.Standby.Area
    end
    if (State.Galatama.InEvent or State.Primordial.CurrentEvent ~= nil or State.Magnet.InCrystalHollow or State.Standby.ActiveArea ~= nil)
        and State.Primordial.ReturnHome
        and State.Coordinator.HomeCFrame
    then
        return "ReturnHome", State.Coordinator.HomeCFrame
    end
    return "None", nil
end

function Coordinator.transition(kind, data)
    local co = State.Coordinator
    if co.IsTeleporting then
        return
    end
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hrp or not hum or hum.Health <= 0 then
        return
    end
    co.IsTeleporting, co.TeleportStartedAt, co.LastTeleportAt = true, os.clock(), os.clock()
    task.spawn(function()
        pcall(function()
            local leavingNormal = (not State.Galatama.InEvent and not State.Primordial.CurrentEvent and not State.Magnet.InCrystalHollow and not State.Standby.ActiveArea)
                and (kind == "Galatama" or kind == "Primordial" or kind == "CrystalHollow" or kind == "StandbyArea")
            Util.waitIdleCast()
            local curChar = LocalPlayer.Character
            local curHrp = curChar and curChar:FindFirstChild("HumanoidRootPart")
            local curHum = curChar and curChar:FindFirstChildOfClass("Humanoid")
            if not curChar or not curHrp or not curHrp.Parent or not curHum or curHum.Health <= 0 then
                return
            end
            if leavingNormal and not co.HomeCFrame then
                co.HomeCFrame = curHrp.CFrame
            end
            local function finishArrival(modeName, primKey, crysFlag, standbyName)
                task.wait(0.6)
                State.Galatama.InEvent = (modeName == "Galatama")
                State.Primordial.CurrentEvent = primKey
                State.Magnet.InCrystalHollow = crysFlag
                State.Standby.ActiveArea = standbyName
                co.ActiveMode, co.JustTeleportedUntil = modeName, os.clock() + 3.5
                State.IsNearWater, State.IsFarmPausedNoWater = true, false
                State.LastWaterScanPos, State.LastWaterHitPos, State.LastCastSentAt = nil, nil, 0
                Util.updateStatusTag()
                Water.refresh(false, true)
                if State.Primordial.SwapEventRod then
                    RodSys.recheckBestRod()
                elseif RodSys.canAutoEquip() then
                    RodSys.equip()
                end
                if State.Coffee.Enabled and Coffee.shouldTriggerNow() then
                    task.delay(0.7, Coffee.prepareOrEvaluate, false)
                end
            end
            local function ensurePyroBeforeCold(blockFn)
                local pyro = Extras.getPyroInfo()
                if pyro.secs <= 120 and State.SnowGate.AutoRefillPyro and pyro.azure >= pyro.azurePerHour then
                    Extras.refillPyrostone(State.SnowGate.RefillHours, false)
                    pyro = Extras.getPyroInfo()
                end
                if pyro.secs <= 15 then
                    blockFn()
                    if not State.SnowGate.WarnedNoPyro and UI.Window then
                        State.SnowGate.WarnedNoPyro = true
                        UI.Window:Notify({ title = "Cold Zone Skipped", content = "Pyrostone empty & no Azure to refill!", duration = 4 })
                    end
                    return false
                end
                return true
            end
            if kind == "Primordial" and data then
                if data.RequiresPyrostone and not ensurePyroBeforeCold(function() State.Primordial.BlockedUntil[data.Key] = os.clock() + 120 end) then
                    return
                end
                local targetCF = Primordial.getSpotCFrame(data)
                if not targetCF then
                    State.Primordial.BlockedUntil[data.Key] = os.clock() + 30
                    return
                end
                if State.Primordial.CurrentEvent ~= data.Key and State.Coffee.Enabled and Coffee.shouldTriggerNow() then
                    Coffee.prepareOrEvaluate(true)
                    curChar = LocalPlayer.Character
                    curHrp = curChar and curChar:FindFirstChild("HumanoidRootPart")
                    curHum = curChar and curChar:FindFirstChildOfClass("Humanoid")
                    if not (curChar and curChar.Parent and curHrp and curHrp.Parent and curHum and curHum.Health > 0) then
                        return
                    end
                end
                if not Util.stealthTeleport(targetCF, nil, 0.4, { forceMorph = true }) then
                    return
                end
                finishArrival("Primordial", data.Key, false, nil)
                local cfg = Cfg.get(data.CfgName)
                local leftSec = (cfg and type(cfg.secondsLeft) == "function") and (tonumber(cfg.secondsLeft(Util.serverNow())) or 0) or 0
                local gear = Monitor.getGearSummary(true)
                local chStr = "N/A"
                if cfg and type(cfg.chance) == "function" then
                    local okC, bProb = pcall(cfg.chance, gear.TotalLuck)
                    if okC and type(bProb) == "number" and bProb > 0 then
                        local rb = (gear.RodInfo and gear.RodInfo.PrimordialBonus and gear.RodInfo.PrimordialBonus[data.Name]) or 0
                        chStr = Util.formatOneIn(bProb * (1 + rb) * (gear.PrimordialMult or 1))
                    end
                end
                if UI.Window then
                    UI.Window:Notify({ title = "Primordial Event!", content = string.format("Teleported to %s (%s left)", data.Name, Util.formatDur(leftSec)), duration = 4 })
                end
                Webhook.notifyEvent("NotifyPrimordial", "Primordial Event Joined: " .. data.Name, string.format("Teleported to **%s** (%s remaining)\nRod: %s | Luck: %.1fx (%s)\nCoffee: %s", data.Name, Util.formatDur(leftSec), gear.RodName, gear.TotalLuck, chStr, Coffee.getStatusSummary()), CONST.RARITY_COLORS.Primordial)
                task.delay(1.8, function()
                    if curHrp and curHrp.Parent and State.Primordial.CurrentEvent == data.Key and (curHrp.Position - targetCF.Position).Magnitude > 60 then
                        State.Primordial.BlockedUntil[data.Key], State.Primordial.CurrentEvent = os.clock() + 120, nil
                        Util.updateStatusTag()
                        Webhook.alert("Primordial Snapback", string.format("Server moved player away from %s. Skipping 2m.", data.Name), CONST.RARITY_COLORS.Alert)
                    end
                end)
            elseif kind == "Galatama" and data then
                local box = Galatama.getBox(data.Area)
                if not box then return end
                local tpSuccess = false
                if not Galatama.isInsideBox(box, curHrp.Position) then
                    local tpMethod, coins = State.Galatama.TpMethod, tonumber(LocalPlayer:GetAttribute("Coins")) or 0
                    local cfg, paidRem = Cfg.get("GalatamaConfig"), Remotes.GalatamaTeleport
                    local tpCost = (cfg and tonumber(cfg.TeleportCost)) or 5000000
                    if tpMethod ~= "Free Area TP (LocationConfig)" and paidRem and paidRem.Parent and coins >= tpCost then
                        RodSys.unequip()
                        task.wait(0.08)
                        local okT, resT = pcall(paidRem.InvokeServer, paidRem)
                        if okT and type(resT) == "table" and (resT.ok == true or resT.msg == "inside") then
                            tpSuccess = true
                            task.wait(0.4)
                        elseif tpMethod == "Paid Server TP (5M) Only" then
                            State.Galatama.BlockedUntil = os.clock() + 45
                            return
                        end
                    elseif tpMethod == "Paid Server TP (5M) Only" then
                        State.Galatama.BlockedUntil = os.clock() + 60
                        return
                    end
                    if not tpSuccess then
                        local spotCF = Galatama.findSafeFishingSpot(data.Area, box)
                        if spotCF then
                            tpSuccess = Util.stealthTeleport(spotCF, nil, 0.35, { forceMorph = true })
                        end
                    end
                else
                    State.Galatama.LastAreaAdjustAt = os.clock()
                    Water.refresh(false, true)
                    if State.IsNearWater then
                        tpSuccess = true
                    else
                        local spotCF = Galatama.findSafeFishingSpot(data.Area, box)
                        if spotCF then
                            tpSuccess = Util.stealthTeleport(spotCF, nil, 0.35, { forceMorph = true })
                        end
                    end
                end
                if not tpSuccess then return end
                State.Galatama.JoinedArea, State.Galatama.JoinedAt, State.Galatama.LastAreaAdjustAt = data.Area, os.clock(), os.clock()
                finishArrival("Galatama", nil, false, nil)
                local gear, pCnt = Monitor.getGearSummary(true), Galatama.getPlayerCount(data.Area, box)
                if UI.Window then
                    UI.Window:Notify({ title = "Galatama Joined!", content = string.format("%s | %s (%d plr, %s left)", data.Area, data.Mode ~= "" and data.Mode or "Tourney", pCnt, Util.formatDur(data.LeftSec)), duration = 4 })
                end
                Webhook.notifyEvent("NotifyGalatamaMagnet", "Galatama Joined: " .. tostring(data.Area), string.format("Mode: **%s** (%d plr | %s left | Prize x%.2f)\nRod: %s (%.1fx)", tostring(data.Mode), pCnt, Util.formatDur(data.LeftSec), data.PrizeScale, gear.RodName, gear.TotalLuck), CONST.RARITY_COLORS.Galatama)
                task.delay(1.8, function()
                    if curHrp and curHrp.Parent and State.Galatama.InEvent then
                        local chkBox = Galatama.getBox(data.Area)
                        if chkBox and not Galatama.isInsideBox(chkBox, curHrp.Position) then
                            State.Galatama.BlockedUntil, State.Galatama.InEvent = os.clock() + 90, false
                            Util.updateStatusTag()
                            Webhook.alert("Galatama Snapback", string.format("Moved outside %s - cooling down 90s.", data.Area), CONST.RARITY_COLORS.Alert)
                        end
                    end
                end)
            elseif kind == "CrystalHollow" then
                local cfg = Cfg.get("CrystalConfig")
                local areaName = (cfg and cfg.AreaPart) or "Saujana Crystal Hollow"
                local box = Galatama.getBox(areaName)
                local destCF = (box and not Galatama.isInsideBox(box, CONST.CRYSTAL_HOLLOW_POS)) and Galatama.findSafeFishingSpot(areaName, box) or nil
                if not destCF then
                    pcall(LocalPlayer.RequestStreamAroundAsync, LocalPlayer, CONST.CRYSTAL_HOLLOW_POS)
                    task.wait(0.2)
                    local wHit = Water.findNearestHit(CONST.CRYSTAL_HOLLOW_POS, 36)
                    destCF = wHit and CFrame.lookAt(CONST.CRYSTAL_HOLLOW_POS, Vector3.new(wHit.Position.X, CONST.CRYSTAL_HOLLOW_POS.Y, wHit.Position.Z)) or CFrame.new(CONST.CRYSTAL_HOLLOW_POS)
                end
                if not Util.stealthTeleport(destCF, nil, 0.35, { forceMorph = true }) then return end
                finishArrival("CrystalHollow", nil, true, nil)
                if UI.Window then
                    UI.Window:Notify({ title = "Crystal Hollow Standby", content = "Farming crystals until an event starts.", duration = 4 })
                end
                local targetPos = destCF.Position
                task.delay(1.8, function()
                    if curHrp and curHrp.Parent and State.Magnet.InCrystalHollow and (curHrp.Position - targetPos).Magnitude > 60 then
                        State.Magnet.StandbyBlockedUntil, State.Magnet.InCrystalHollow = os.clock() + 120, false
                        Util.updateStatusTag()
                    end
                end)
            elseif kind == "StandbyArea" and data then
                if (data == "Frosthaven" or data == "Everwinter") and not ensurePyroBeforeCold(function() State.Standby.BlockedUntil[data] = os.clock() + 120 end) then
                    return
                end
                local destCF = State.Standby.CachedSpots[data]
                if not destCF then
                    if data == "Everwinter" then
                        destCF = Primordial.getSpotCFrame(CONST.PRIMORDIAL_SPOTS.Frosthydra)
                    elseif data == "Frosthaven" then
                        destCF = CONST.FROSTHAVEN_SHORE_CF
                    else
                        local box = Galatama.getBox(data)
                        destCF = box and Galatama.findSafeFishingSpot(data, box) or nil
                    end
                end
                if not destCF then
                    State.Standby.BlockedUntil[data] = os.clock() + 30
                    return
                end
                State.Standby.CachedSpots[data] = destCF
                if not Util.stealthTeleport(destCF, nil, 0.35, { forceMorph = true }) then return end
                finishArrival("StandbyArea", nil, false, data)
                if UI.Window then
                    UI.Window:Notify({ title = "Standby Area", content = "Fishing in " .. data .. " until an event starts.", duration = 4 })
                end
                task.delay(1.8, function()
                    if curHrp and curHrp.Parent and State.Standby.ActiveArea == data then
                        local boxName = (data == "Everwinter") and "Frosthydra Area" or data
                        local chkBox = Galatama.getBox(boxName)
                        if chkBox and not Galatama.isInsideBox(chkBox, curHrp.Position) then
                            State.Standby.BlockedUntil[data], State.Standby.ActiveArea = os.clock() + 120, nil
                            Util.updateStatusTag()
                        end
                    end
                end)
            elseif kind == "ReturnHome" and data then
                if not Util.stealthTeleport(data, nil, 0.35, { forceMorph = true }) then return end
                co.HomeCFrame = nil
                finishArrival("Normal", nil, false, nil)
                if UI.Window then
                    UI.Window:Notify({ title = "Returned Home", content = "Event ended - returned to normal spot", duration = 3 })
                end
            end
        end)
        co.IsTeleporting = false
    end)
end

function Coordinator.evaluate()
    local co = State.Coordinator
    if Util.isActionLocked() or State.InAfkServer or (os.clock() - co.LastTeleportAt) < 3 then
        return
    end
    local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not hrp then
        return
    end
    local desiredKind, desiredData = Coordinator.resolveDesired()
    if desiredKind == "Galatama" then
        if (not State.Galatama.InEvent) or (State.Galatama.JoinedArea ~= desiredData.Area) or Galatama.needsTeleport(desiredData.Area, hrp) then
            Coordinator.transition("Galatama", desiredData)
        end
    elseif desiredKind == "Primordial" then
        local needTp = (State.Primordial.CurrentEvent ~= desiredData.Key)
        if not needTp then
            local box = desiredData.AreaPart and Galatama.getBox(desiredData.AreaPart) or nil
            if box then
                needTp = not Galatama.isInsideBox(box, hrp.Position)
            else
                local spCF = Primordial.getSpotCFrame(desiredData)
                needTp = spCF and ((hrp.Position - spCF.Position).Magnitude > 60) or false
            end
        end
        if needTp then
            Coordinator.transition("Primordial", desiredData)
        end
    elseif desiredKind == "CrystalHollow" then
        if (not State.Magnet.InCrystalHollow) or ((hrp.Position - CONST.CRYSTAL_HOLLOW_POS).Magnitude > 75) then
            Coordinator.transition("CrystalHollow", nil)
        end
    elseif desiredKind == "StandbyArea" then
        local boxName = (desiredData == "Everwinter") and "Frosthydra Area" or desiredData
        local box = Galatama.getBox(boxName)
        if (State.Standby.ActiveArea ~= desiredData) or (box and not Galatama.isInsideBox(box, hrp.Position)) then
            Coordinator.transition("StandbyArea", desiredData)
        end
    elseif desiredKind == "ReturnHome" then
        Coordinator.transition("ReturnHome", desiredData)
    elseif State.Galatama.InEvent or State.Primordial.CurrentEvent ~= nil or State.Magnet.InCrystalHollow or State.Standby.ActiveArea ~= nil then
        State.Galatama.InEvent, State.Primordial.CurrentEvent, State.Magnet.InCrystalHollow, State.Standby.ActiveArea = false, nil, false, nil
        co.ActiveMode = "Normal"
        Util.updateStatusTag()
        if State.Primordial.SwapEventRod then
            RodSys.recheckBestRod()
        end
    end
end

function Perf.stripCharAnimations(char, hum)
    if not char then
        return
    end
    pcall(function()
        local animateScript = char:FindFirstChild("Animate")
        if animateScript and animateScript:IsA("LocalScript") then
            animateScript.Disabled = true
        end
        local animator = hum and hum:FindFirstChildOfClass("Animator")
        local src = animator or hum
        if src then
            for _, track in ipairs(src:GetPlayingAnimationTracks()) do
                pcall(track.Stop, track, 0)
            end
        end
        if hum and hum.Health > 0 then
            local st = hum:GetState()
            if st == Enum.HumanoidStateType.Freefall or st == Enum.HumanoidStateType.Jumping then
                hum:ChangeState(Enum.HumanoidStateType.Landed)
            end
        end
    end)
end

function Perf.restoreCharAnimate(char, hum)
    local c = char or LocalPlayer.Character
    if not c or not c.Parent then
        return
    end
    local animateScript = c:FindFirstChild("Animate")
    if animateScript and animateScript:IsA("LocalScript") and animateScript.Disabled then
        pcall(function()
            animateScript.Disabled = false
        end)
    end
    local h = hum or c:FindFirstChildOfClass("Humanoid")
    if h and h.Parent and h.Health > 0 then
        pcall(function()
            local st = h:GetState()
            if st == Enum.HumanoidStateType.Freefall or st == Enum.HumanoidStateType.Jumping then
                h:ChangeState(Enum.HumanoidStateType.Landed)
            end
        end)
    end
end

function Perf.applyCatchToastVisibility()
    local fnGui = PlayerGui and PlayerGui:FindFirstChild("FishingNotifications")
    if fnGui and fnGui:IsA("LayerCollector") then
        pcall(function()
            fnGui.Enabled = not State.Perf.HideCatchToast
        end)
    end
end

function Perf.applySoundMute()
    pcall(function()
        LocalPlayer:SetAttribute("MuteFishSounds", State.Perf.MuteFishSounds == true)
    end)
end

function Perf.applyLowestGraphics()
    local low = State.Perf.LowestGraphics
    pcall(function()
        if low then
            LocalPlayer:SetAttribute("GraphicsDetail", "Low")
        end
        for _, attr in ipairs(CONST.FPS_ATTRS) do
            LocalPlayer:SetAttribute(attr, low)
        end
        LocalPlayer:SetAttribute("LowEndMode", nil)
    end)
    if not low then
        return
    end
    pcall(function()
        settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
        Svc.Lighting.GlobalShadows, Svc.Lighting.EnvironmentDiffuseScale, Svc.Lighting.EnvironmentSpecularScale = false, 0, 0
        for _, child in ipairs(Svc.Lighting:GetChildren()) do
            if child:IsA("BlurEffect") or child:IsA("BloomEffect") or child:IsA("SunRaysEffect") or child:IsA("DepthOfFieldEffect") then
                child.Enabled = false
            elseif child:IsA("Atmosphere") then
                child.Haze, child.Glare = 0, 0
            end
        end
        local terrain = workspace:FindFirstChildOfClass("Terrain")
        if terrain then
            terrain.WaterWaveSize, terrain.WaterWaveSpeed, terrain.WaterReflectance = 0, 0, 0
            pcall(function()
                terrain.Decoration = false
            end)
            local clouds = terrain:FindFirstChildOfClass("Clouds")
            if clouds then clouds.Enabled = false end
        end
        local cam = workspace.CurrentCamera
        if cam then
            for _, ch in ipairs(cam:GetChildren()) do
                if CONST.CAMERA_FX_NAMES[ch.Name] then
                    for _, desc in ipairs(ch:GetDescendants()) do
                        if desc:IsA("ParticleEmitter") or desc:IsA("Trail") then
                            desc.Enabled = false
                        end
                    end
                end
            end
        end
    end)
end

function Perf.setMusicGenre(genre, switchLive)
    local clean = Util.normalizeGenre(genre)
    State.Perf.MusicGenre = clean
    pcall(function()
        LocalPlayer:SetAttribute("MusicGenre", clean)
    end)
    if switchLive and PlayerGui then
        local g = PlayerGui:FindFirstChild("GameUI")
        local music = g and g:FindFirstChild("Menus") and g.Menus:FindFirstChild("Music")
        local genreBtn = music and music:FindFirstChild("Genre_" .. clean, true)
        if genreBtn and genreBtn:IsA("GuiButton") then
            Util.triggerBtn(genreBtn)
            local nextBtn = music:FindFirstChild("Next", true)
            if nextBtn and nextBtn:IsA("GuiButton") then
                task.delay(0.1, Util.triggerBtn, nextBtn)
            end
        end
    end
end

function Perf.handleLoadingScreen(gui)
    if not gui or not gui.Parent or State.Perf.LoadingHandled then
        return
    end
    State.Perf.LoadingHandled = true
    Perf.setMusicGenre(State.Perf.MusicGenre, false)
    if State.Perf.LowestGraphics then
        Perf.applyLowestGraphics()
    end
    if not State.Perf.AutoDismissLoading then
        return
    end
    task.spawn(function()
        local waitLang = os.clock()
        while LocalPlayer:GetAttribute("LanguageLoaded") ~= true and (os.clock() - waitLang) < 3.0 do
            task.wait(0.1)
        end
        pcall(function()
            local langMod = Cfg.sharedMod("Lang")
            if langMod and type(langMod.chosen) == "function" and not langMod.chosen() and type(langMod.set) == "function" then
                langMod.set("en")
            end
        end)
        Perf.setMusicGenre(State.Perf.MusicGenre, false)
        if State.Perf.LowestGraphics then Perf.applyLowestGraphics() end
        local skipFired, langSent, genreSent, gfxSent = false, false, false, false
        local endWait = os.clock() + 25
        while gui.Parent and os.clock() < endWait do
            if not skipFired then
                local skipNow = gui:FindFirstChild("SkipNow", true)
                if skipNow and skipNow:IsA("BindableEvent") then
                    skipFired = true
                    pcall(skipNow.Fire, skipNow)
                else
                    local skipBtn = gui:FindFirstChild("Skip", true)
                    if skipBtn and skipBtn:IsA("GuiButton") then Util.triggerBtn(skipBtn) end
                end
            end
            local langGrp = gui:FindFirstChild("LanguageGroup")
            if langGrp and langGrp:IsA("GuiObject") and langGrp.Visible and not langSent then
                local enBtn = langGrp:FindFirstChild("en", true)
                if enBtn then langSent = true; Util.triggerBtn(enBtn) end
            end
            local genGrp = gui:FindFirstChild("GenreGroup")
            if genGrp and genGrp:IsA("GuiObject") and genGrp.Visible and not genreSent then
                local gBtn = genGrp:FindFirstChild(State.Perf.MusicGenre, true) or genGrp:FindFirstChild("All Mix", true)
                if gBtn then genreSent = true; Util.triggerBtn(gBtn) end
            end
            local selGrp = gui:FindFirstChild("SelectGroup")
            if selGrp and selGrp:IsA("GuiObject") and selGrp.Visible and not gfxSent then
                local cards, recReady = selGrp:FindFirstChild("Cards"), false
                if cards then
                    for _, card in ipairs(cards:GetChildren()) do
                        if card:IsA("GuiButton") and card:GetAttribute("Recommended") == true then
                            recReady = true
                            break
                        end
                    end
                end
                if recReady then
                    local gfxBtn = selGrp:FindFirstChild(State.Perf.LowestGraphics and "Low" or "Medium", true)
                    if gfxBtn then gfxSent = true; Util.triggerBtn(gfxBtn) end
                end
            end
            local warnModal = gui:FindFirstChild("WarningModal")
            local yesBtn = warnModal and warnModal:FindFirstChild("Yes", true)
            if yesBtn then Util.triggerBtn(yesBtn) end
            task.wait(0.2)
        end
        task.wait(0.25)
        Perf.setMusicGenre(State.Perf.MusicGenre, false)
        if State.Perf.LowestGraphics then Perf.applyLowestGraphics() end
    end)
end

function Perf.hideOverlayGui(gui)
    if gui and (CONST.BLOCKED_FX_GUIS[gui.Name] or gui.Name == "AfkServerBanner") and gui:IsA("LayerCollector") then
        pcall(function()
            gui.Enabled = false
        end)
    end
end

function Perf.unbindCinemaSteps()
    for _, stepName in ipairs(CONST.RENDER_STEPS_FX) do
        pcall(Svc.RunService.UnbindFromRenderStep, Svc.RunService, stepName)
    end
    if LocalPlayer:GetAttribute("MusicHold") ~= nil then
        pcall(function()
            LocalPlayer:SetAttribute("MusicHold", nil)
        end)
    end
end

function Perf.suppressFxConnections(fxRemote)
    if not State.Perf.DisableCutscenes or not fxRemote or not fxRemote.Parent then
        return
    end
    local getConnsFn = Util.getExecutorFunc("getconnections")
    if not getConnsFn then
        return
    end
    local okC, conns = pcall(getConnsFn, fxRemote.OnClientEvent)
    if not okC or type(conns) ~= "table" then
        return
    end
    for _, conn in ipairs(conns) do
        if conn.Function and not table.find(Conns.DisabledFxConns, conn) then
            local okI, src = pcall(function()
                return debug.info(conn.Function, "s")
            end)
            if okI and type(src) == "string" and string.find(src, "FishEffects", 1, true) then
                if pcall(conn.Disable, conn) then
                    table.insert(Conns.DisabledFxConns, conn)
                end
            end
        end
    end
end

function Perf.applyCutsceneBlocker(enabled)
    State.Perf.DisableCutscenes = enabled
    for _, k in ipairs({ "WorkspaceFx", "LightingFx", "CameraFx", "CameraType" }) do
        if Conns[k] then
            Conns[k]:Disconnect()
            Conns[k] = nil
        end
    end
    if not enabled then
        for _, conn in ipairs(Conns.DisabledFxConns) do
            pcall(conn.Enable, conn)
        end
        table.clear(Conns.DisabledFxConns)
        if PlayerGui then
            for _, name in ipairs({ "FishFxGui", "CoinGainFxUI" }) do
                local g = PlayerGui:FindFirstChild(name)
                if g and g:IsA("LayerCollector") then
                    pcall(function() g.Enabled = true end)
                end
            end
        end
        return
    end
    if Remotes.Fx then Perf.suppressFxConnections(Remotes.Fx) end
    Perf.unbindCinemaSteps()
    if PlayerGui then
        for name, _ in pairs(CONST.BLOCKED_FX_GUIS) do
            local g = PlayerGui:FindFirstChild(name)
            if g then Perf.hideOverlayGui(g) end
        end
        local afkBan, eggGui = PlayerGui:FindFirstChild("AfkServerBanner"), PlayerGui:FindFirstChild("PetEggGui")
        if afkBan then Perf.hideOverlayGui(afkBan) end
        if eggGui then Reel.bindPetEggGui(eggGui) end
    end
    for _, child in ipairs(workspace:GetChildren()) do
        if child:GetAttribute("FishFx") == true or CONST.WORKSPACE_FX_NAMES[child.Name] then
            pcall(child.Destroy, child)
        end
    end
    Conns.WorkspaceFx = workspace.ChildAdded:Connect(function(child)
        if State.Perf.DisableCutscenes and (child:GetAttribute("FishFx") == true or CONST.WORKSPACE_FX_NAMES[child.Name]) then
            task.defer(function()
                if child.Parent then pcall(child.Destroy, child) end
            end)
        end
    end)
    for _, child in ipairs(Svc.Lighting:GetChildren()) do
        if CONST.BLUR_FX_NAMES[child.Name] then pcall(child.Destroy, child) end
    end
    Conns.LightingFx = Svc.Lighting.ChildAdded:Connect(function(child)
        if State.Perf.DisableCutscenes and CONST.BLUR_FX_NAMES[child.Name] then
            task.defer(function()
                if child.Parent then pcall(child.Destroy, child) end
            end)
        end
    end)
    local cam = workspace.CurrentCamera
    if cam then
        local function scrubCamChild(child)
            pcall(function()
                if CONST.WORKSPACE_FX_NAMES[child.Name] then
                    child:Destroy()
                elseif CONST.CAMERA_FX_NAMES[child.Name] then
                    for _, desc in ipairs(child:GetDescendants()) do
                        if desc:IsA("ParticleEmitter") or desc:IsA("Trail") then desc.Enabled = false end
                    end
                end
            end)
        end
        for _, child in ipairs(cam:GetChildren()) do scrubCamChild(child) end
        Conns.CameraFx = cam.ChildAdded:Connect(function(child)
            if State.Perf.DisableCutscenes then
                task.defer(scrubCamChild, child)
            end
        end)
        pcall(function()
            if cam.CameraType == Enum.CameraType.Scriptable then cam.CameraType = Enum.CameraType.Custom end
        end)
        Conns.CameraType = cam:GetPropertyChangedSignal("CameraType"):Connect(function()
            if State.Perf.DisableCutscenes then
                pcall(function()
                    if cam.CameraType == Enum.CameraType.Scriptable then cam.CameraType = Enum.CameraType.Custom end
                end)
            end
        end)
    end
end

function RodSys.isRod(tool)
    if not tool or not tool:IsA("Tool") or Coffee.isCoffeeTool(tool) then
        return false
    end
    if tool:GetAttribute("FishRod") or tool:GetAttribute("RodName") ~= nil or tool:GetAttribute("SkinName") ~= nil then
        return true
    end
    local rc = Cfg.get("RodConfig")
    if rc and type(rc.Rods) == "table" and rc.Rods[tool.Name] ~= nil then
        return true
    end
    Cfg.rodSkin()
    if Cache.SkinDisplays and Cache.SkinDisplays[tool.Name] then
        return true
    end
    local ln = string.lower(tool.Name)
    return string.find(ln, "rod", 1, true) ~= nil or string.find(ln, "katana", 1, true) ~= nil
end

function RodSys.score(rodName, obj)
    local score, rc = 1, Cfg.get("RodConfig")
    if rc and type(rc.get) == "function" and type(rodName) == "string" then
        local info = rc.get(rodName)
        if info and type(info.Luck) == "number" then
            score = info.Luck
        end
    end
    local mods = Monitor.extractRodMods(rodName, obj)
    score += mods.AscLuck + mods.EnhanceLuck
    if obj and mods.AscLuck == 0 and mods.EnhanceLuck == 0 then
        score += (tonumber(obj:GetAttribute("Luck")) or 0)
    end
    if State.Primordial.Enabled and State.Primordial.CurrentEvent then
        local spot = CONST.PRIMORDIAL_SPOTS[State.Primordial.CurrentEvent]
        local cfg = spot and Cfg.get(spot.CfgName)
        if spot and cfg then
            if Primordial.isRodValidForSpot(rodName, cfg, spot) then
                score += 10000 + ((mods.PrimordialMult - 1) * 5000) + ((State.Primordial.SwapEventRod and rodName == spot.PreferRod) and 1000 or 0)
            else
                score -= 10000
            end
        end
    elseif State.Magnet.InCrystalHollow then
        score += Magnet.isRodValidForCrystal(rodName) and 10000 or -10000
    end
    return score
end

function RodSys.findEquipped(char)
    if not char then return nil end
    for _, c in ipairs(char:GetChildren()) do
        if RodSys.isRod(c) then return c end
    end
    return nil
end

function RodSys.unequip()
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not char or not hum or hum.Health <= 0 or not RodSys.findEquipped(char) then
        return false
    end
    pcall(hum.UnequipTools, hum)
    return true
end

function RodSys.findBestBackpack(bp, targetName)
    if not bp then return nil end
    local best, bestScore = nil, -999999
    for _, c in ipairs(bp:GetChildren()) do
        if RodSys.isRod(c) then
            local rName = c:GetAttribute("RodName") or c.Name
            if targetName and rName == targetName then return c end
            local sc = RodSys.score(rName, c)
            if not best or sc > bestScore then best, bestScore = c, sc end
        end
    end
    return best
end

function RodSys.bestOwnedRodName()
    local bestName, bestScore = nil, -999999
    for _, rName in ipairs(State.RodData.rods or {}) do
        local sc = RodSys.score(rName, nil)
        if not bestName or sc > bestScore then bestName, bestScore = rName, sc end
    end
    for _, cont in ipairs({ LocalPlayer.Character, LocalPlayer:FindFirstChild("Backpack") }) do
        if cont then
            for _, item in ipairs(cont:GetChildren()) do
                if RodSys.isRod(item) then
                    local rName = item:GetAttribute("RodName") or item.Name
                    local sc = RodSys.score(rName, item)
                    if not bestName or sc > bestScore then bestName, bestScore = rName, sc end
                end
            end
        end
    end
    return bestName, bestScore
end

function RodSys.checkBestBait()
    if not State.EnabledAutoEquipBait or State.InAfkServer then return end
    local eqBaitRem, baits = Remotes.EquipBait, State.RodData.baits
    if not eqBaitRem or not eqBaitRem.Parent or type(baits) ~= "table" or #baits == 0 or (os.clock() - State.LastBaitSwapAt) < 5 then
        return
    end
    local bc = Cfg.get("BaitConfig")
    if not bc or type(bc.get) ~= "function" then return end
    local bestBait, bestLuck = nil, -1
    for _, bName in ipairs(baits) do
        local info = bc.get(bName)
        local lk = info and tonumber(info.Luck) or 0
        if not bestBait or lk > bestLuck then bestBait, bestLuck = bName, lk end
    end
    if bestBait and bestBait ~= Monitor.getBaitName() then
        State.LastBaitSwapAt = os.clock()
        task.spawn(function()
            local okB, resB, _, newSt = pcall(eqBaitRem.InvokeServer, eqBaitRem, bestBait)
            if okB and resB then
                State.DetectedBait = bestBait
                if type(newSt) == "table" then Monitor.syncRodState(newSt) end
                Cache.GearSummary = nil
            end
        end)
    end
end

function RodSys.canAutoEquip()
    return State.EnabledAutoEquip and not State.Coffee.HoldingTool and not Util.isActionLocked() and not State.InAfkServer and not (State.EnabledPauseNoWater and State.IsFarmPausedNoWater)
end

function RodSys.invokeEquipRemote(rodName)
    local eqRem = Remotes.EquipRod
    if not eqRem or not eqRem.Parent or type(rodName) ~= "string" or (os.clock() - State.LastUiRodClickAt) < 1.0 then
        return false
    end
    State.LastUiRodClickAt = os.clock()
    task.spawn(function()
        local okE, resE, _, newSt = pcall(eqRem.InvokeServer, eqRem, rodName)
        if okE and resE then
            if type(newSt) == "table" then Monitor.syncRodState(newSt) end
            Cache.GearSummary = nil
            task.wait(0.12)
            local char = LocalPlayer.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if RodSys.canAutoEquip() and char and hum and hum.Health > 0 and not RodSys.findEquipped(char) then
                local tool = RodSys.findBestBackpack(LocalPlayer:FindFirstChild("Backpack"), rodName)
                if tool then
                    pcall(hum.EquipTool, hum, tool)
                    State.WaitingForBite = false
                end
            end
        end
    end)
    return true
end

function RodSys.equip()
    if not RodSys.canAutoEquip() then return end
    local char = LocalPlayer.Character
    if not char or RodSys.findEquipped(char) then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then return end
    local bestName = RodSys.bestOwnedRodName()
    local bpTool = RodSys.findBestBackpack(LocalPlayer:FindFirstChild("Backpack"), bestName)
    if bpTool and (not bestName or (bpTool:GetAttribute("RodName") or bpTool.Name) == bestName) then
        pcall(hum.EquipTool, hum, bpTool)
        State.WaitingForBite, Cache.GearSummary = false, nil
        return
    end
    if bestName and RodSys.invokeEquipRemote(bestName) then
        return
    end
    if bpTool then
        pcall(hum.EquipTool, hum, bpTool)
        State.WaitingForBite, Cache.GearSummary = false, nil
    end
end

function RodSys.recheckBestRod()
    if not RodSys.canAutoEquip() then return end
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not char or not hum or hum.Health <= 0 then return end
    local held = RodSys.findEquipped(char)
    if not held then RodSys.equip(); return end
    local heldName = held:GetAttribute("RodName") or held.Name
    local heldScore = RodSys.score(heldName, held)
    local bestName, bestScore = RodSys.bestOwnedRodName()
    if bestName and bestName ~= heldName and bestScore > heldScore + 0.01 then
        local bpMatch = RodSys.findBestBackpack(LocalPlayer:FindFirstChild("Backpack"), bestName)
        if bpMatch and (bpMatch:GetAttribute("RodName") or bpMatch.Name) == bestName then
            pcall(hum.EquipTool, hum, bpMatch)
            State.WaitingForBite, Cache.GearSummary = false, nil
            return
        end
        RodSys.invokeEquipRemote(bestName)
    end
end

function Binder.onAfkServerChanged()
    local inAfk, prev = (LocalPlayer:GetAttribute("InAfkServer") == true), State.InAfkServer
    State.InAfkServer = inAfk
    Util.updateStatusTag()
    if inAfk and not prev then
        State.AfkEnteredAt, State.AfkNudged, State.WaitingForBite, State.BiteActive = os.clock(), false, false, false
        sendAntiAFKPulse()
        if UI.Window then
            task.defer(function() pcall(UI.Window.Notify, UI.Window, { title = "AFK Server Detected", content = "Returning to main server...", duration = 4 }) end)
        end
        Webhook.alert("Moved to AFK Server", "Game moved player into an AFK Server (InAfkServer = true).", CONST.RARITY_COLORS.Afk, true)
    elseif not inAfk and prev then
        State.AfkEnteredAt, State.AfkNudged = 0, false
        Webhook.alert("Returned to Main Server", "Left AFK Server (InAfkServer = false).", CONST.RARITY_COLORS.Resume, true)
        task.delay(1, function()
            Water.refresh(false, true)
            Coordinator.evaluate()
        end)
    end
end

function Binder.onZoneKicked(reasons)
    if State.Primordial.CurrentEvent then
        State.Primordial.BlockedUntil[State.Primordial.CurrentEvent], State.Primordial.CurrentEvent = os.clock() + 300, nil
        Util.updateStatusTag()
    end
    local rsnText = type(reasons) == "table" and table.concat(reasons, ", ") or tostring(reasons or "Restricted")
    if UI.Window then UI.Window:Notify({ title = "Zone Guard Kicked", content = "Cooling down 5m (" .. rsnText .. ")", duration = 4 }) end
    Webhook.alert("Zone Guard Kicked", "Blocked from zone: " .. rsnText, CONST.RARITY_COLORS.Alert)
    task.delay(0.8, Coordinator.evaluate)
end

function Binder.onZoneNotice(msg)
    if State.Primordial.CurrentEvent then
        State.Primordial.BlockedUntil[State.Primordial.CurrentEvent], State.Primordial.CurrentEvent = os.clock() + 300, nil
    end
    if State.Magnet.InCrystalHollow then
        State.Magnet.StandbyBlockedUntil, State.Magnet.InCrystalHollow = os.clock() + 300, false
    end
    if State.Standby.ActiveArea then
        State.Standby.BlockedUntil[State.Standby.ActiveArea], State.Standby.ActiveArea = os.clock() + 300, nil
    end
    Util.updateStatusTag()
    if UI.Window then UI.Window:Notify({ title = "Zone Guard Notice", content = tostring(msg), duration = 4 }) end
    task.delay(0.8, Coordinator.evaluate)
end

function Binder.onMarketNotice(kind, data)
    if type(data) ~= "table" or not State.Webhook.Enabled then
        return
    end
    local nameStr = (data.k == "fish") and tostring(data.n or "Fish") or (tostring(data.n or "Item") .. (tonumber(data.q) and tonumber(data.q) > 1 and (" x" .. tostring(data.q)) or ""))
    if kind == "Sold" then
        Webhook.enqueue({
            title = "Marketplace Stall Sold!",
            description = string.format("**%s** sold to **%s** for **+%s coins**!", nameStr, tostring(data.buyer or "?"), Util.formatShort(tonumber(data.p) or 0)),
            color = CONST.RARITY_COLORS.Market,
        })
    elseif kind == "Expired" or kind == "PolicyReturn" or kind == "RemovedReturn" then
        Webhook.enqueue({
            title = "Marketplace Update (" .. tostring(kind) .. ")",
            description = string.format("Item: **%s** returned to bag.", nameStr),
            color = CONST.RARITY_COLORS.Report,
        })
    end
end

function Binder.bindRemoteOnce(connKey, remote, fn)
    if remote and remote.Parent and not Conns[connKey] then
        Conns[connKey] = remote.OnClientEvent:Connect(fn)
    end
end

function Binder.cacheUI()
    if not PlayerGui then
        return
    end
    local loadingGui = PlayerGui:FindFirstChild("LemonadeLoadingScreen")
    if loadingGui then Perf.handleLoadingScreen(loadingGui) end
    clearConnList(Conns.ModalConns)
    for modalName, _ in pairs(CONST.MODAL_POPUP_GUIS) do
        local mGui = PlayerGui:FindFirstChild(modalName)
        if mGui then Reel.bindModalPopup(mGui) end
    end
    local eggGui = PlayerGui:FindFirstChild("PetEggGui")
    if eggGui then Reel.bindPetEggGui(eggGui) end
    Perf.applyCatchToastVisibility()
    clearConnList(Conns.PrimNotif)
    for _, key in ipairs(CONST.PRIMORDIAL_ORDER) do
        local nGui = PlayerGui:FindFirstChild(CONST.PRIMORDIAL_SPOTS[key].NotifUI)
        if nGui then Primordial.bindNotifUI(nGui) end
    end
    if State.Perf.DisableCutscenes then
        for name, _ in pairs(CONST.BLOCKED_FX_GUIS) do
            local fxGui = PlayerGui:FindFirstChild(name)
            if fxGui then Perf.hideOverlayGui(fxGui) end
        end
        local afkBan = PlayerGui:FindFirstChild("AfkServerBanner")
        if afkBan then Perf.hideOverlayGui(afkBan) end
    end
    Cache.FishingGui = PlayerGui:FindFirstChild("FishingGui")
end

function Binder.isRemoteValid(r)
    return r ~= nil and r.Parent ~= nil
end

function Binder.resolveAllConfigs()
    for _, name in ipairs(CONST.CONFIG_LIST) do
        Cfg.get(name)
    end
    Cfg.rodSkin()
    Cfg.syncCoffeeCache()
    for _, s in ipairs({ "CelestraState", "ThalvyraState", "SoreKrakenState", "FrosthydraState" }) do
        Cfg.sharedMod(s)
    end
end

function Binder.resolveRemotes()
    local map = {
        FishRemotes = {
            { "Cast", "Cast" },
            { "Reel", "Reel" },
            { "Cancel", "Cancel" },
            { "SellFish", "SellFish" },
            { "SellAll", "SellAll" },
            { "SetAuto", "SetAuto" },
            { "GetState", "GetState" },
            { "GetStats", "GetStats" },
            { "GetFish", "GetFish" },
            { "ToggleFavorite", "ToggleFavorite" },
            { "SetAutoFavorite", "SetAutoFavorite" },
            { "ToggleAutoSell", "ToggleAutoSell" },
            { "SetAutoSellRarity", "SetAutoSellRarity" },
            { "EquipRod", "EquipRod" },
            { "EquipBait", "EquipBait" },
            { "BuyRod", "BuyRod" },
            { "BuyBait", "BuyBait" },
            { "BuyInventoryUpgrade", "BuyInventoryUpgrade" },
            { "BuySellEverywhere", "BuySellEverywhere" },
            { "CrystalDrop", "CrystalDrop" },
            { "CrystalFx", "CrystalFx" },
            { "MagnetUpgrade", "MagnetUpgrade" },
            { "AqualithState", "AqualithState" },
            { "AqualithWish", "AqualithWish" },
            { "GetEnhanceState", "GetEnhanceState" },
            { "EnhanceRod", "EnhanceRod" },
            { "RerollEnhance", "RerollEnhance" },
            { "ResolveEnhance", "ResolveEnhance" },
            { "AscendRod", "AscendRod" },
            { "ForgePrimordial", "ForgePrimordial" },
            { "GetEvolutionState", "GetEvolutionState" },
            { "EvolvePrimordial", "EvolvePrimordial" },
        },
        ProfileRemotes = { { "ProfileGetLikeStatus", "GetLikeStatus" }, { "ProfileLike", "LikeProfile" } },
        MazeChallengeRemotes = { { "MazeChalRequest", "Request" }, { "MazeChalEvent", "Event" } },
        CrimsonRemotes = { { "CrimsonAction", "Action" } },
        DexterRemotes = { { "DexterState", "State" }, { "DexterBuy", "Buy" } },
        FrosthydraRemotes = { { "FrosthydraAction", "Action" }, { "FrosthydraAttack", "Attack" }, { "FrosthydraFx", "Fx" } },
        SnowGateRemotes = { { "SnowGateAction", "Action" }, { "SnowGateCold", "Cold" } },
        AfkRemotes = { { "AfkGoBack", "GoBack" } },
        CoffeeRemotes = { { "CoffeeBrew", "Brew" }, { "CoffeeHold", "Hold" }, { "CoffeeMeet", "Meet" } },
        QuestRemotes = {
            { "QuestGetState", "GetState" },
            { "QuestClaim", "Claim" },
            { "QuestWeeklyGet", "WeeklyGet" },
            { "QuestWeeklyClaim", "WeeklyClaim" },
            { "QuestWeeklyBonus", "WeeklyBonus" },
            { "QuestClaimAdventure", "ClaimAdventure" },
        },
        DailyLoginRemotes = { { "DailyLoginGetState", "GetState" }, { "DailyLoginClaim", "Claim" } },
        SoreKrakenRemotes = { { "SoreKrakenQuest", "Quest" }, { "SoreKrakenKicked", "Kicked" }, { "SoreKrakenHit", "KrakenHit" } },
        EventRemotes = { { "EventGet", "Get" }, { "EventClaim", "Claim" }, { "EventExchange", "Exchange" } },
        GalatamaRemotes = { { "GalatamaTeleport", "Teleport" }, { "GalatamaBoard", "Board" }, { "GalatamaNotify", "Notify" }, { "GalatamaResult", "Result" } },
        WeatherRemotes = { { "WeatherBuy", "Buy" } },
        MarketRemotes = { { "MarketNotice", "Notice" } },
    }
    for folderName, pairsList in pairs(map) do
        local folder = Svc.ReplicatedStorage:FindFirstChild(folderName)
        if folder then
            for _, entry in ipairs(pairsList) do
                if not Binder.isRemoteValid(Remotes[entry[1]]) then
                    Remotes[entry[1]] = folder:FindFirstChild(entry[2])
                end
            end
        end
    end
    if not Binder.isRemoteValid(Remotes.ChangeAvatar) then
        local sh = Svc.ReplicatedStorage:FindFirstChild("Shared")
        local knitPkg = sh and sh:FindFirstChild("Packages") and sh.Packages:FindFirstChild("_Index") and sh.Packages._Index:FindFirstChild("sleitnick_knit@1.7.0")
        local avRf = knitPkg and knitPkg:FindFirstChild("knit") and knitPkg.knit:FindFirstChild("Services") and knitPkg.knit.Services:FindFirstChild("AvatarService") and knitPkg.knit.Services.AvatarService:FindFirstChild("RF")
        Remotes.ChangeAvatar = avRf and avRf:FindFirstChild("ChangeAvatar")
    end
    if not Binder.isRemoteValid(Remotes.ZoneGuardNotice) then
        Remotes.ZoneGuardNotice = Svc.ReplicatedStorage:FindFirstChild("ZoneGuardNotice")
    end
    local fr = Svc.ReplicatedStorage:FindFirstChild("FishRemotes")
    if fr then
        if not Binder.isRemoteValid(Remotes.Server) then
            local srv = fr:FindFirstChild("Server")
            if srv then
                Remotes.Server = srv
                if Conns.Server then Conns.Server:Disconnect() end
                Conns.Server = srv.OnClientEvent:Connect(Reel.onServerEvent)
            end
        end
        if not Binder.isRemoteValid(Remotes.Fx) then
            Remotes.Fx = fr:FindFirstChild("Fx")
            if Remotes.Fx and State.Perf.DisableCutscenes then
                task.delay(0.3, Perf.suppressFxConnections, Remotes.Fx)
            end
        end
    end
    Binder.bindRemoteOnce("CrystalFx", Remotes.CrystalFx, Magnet.onCrystalGained)
    Binder.bindRemoteOnce("CrystalDrop", Remotes.CrystalDrop, Magnet.onCrystalGained)
    Binder.bindRemoteOnce("GalatamaBoard", Remotes.GalatamaBoard, Galatama.onBoard)
    Binder.bindRemoteOnce("GalatamaNotify", Remotes.GalatamaNotify, Galatama.onNotify)
    Binder.bindRemoteOnce("GalatamaResult", Remotes.GalatamaResult, Galatama.onResult)
    Binder.bindRemoteOnce("SoreKrakenKicked", Remotes.SoreKrakenKicked, Binder.onZoneKicked)
    Binder.bindRemoteOnce("SoreKrakenHit", Remotes.SoreKrakenHit, function()
        if State.Perf.DisableCutscenes then
            local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            if hrp then task.defer(function() if hrp.Parent then hrp.AssemblyLinearVelocity = Vector3.zero end end) end
        end
    end)
    Binder.bindRemoteOnce("FrosthydraAttack", Remotes.FrosthydraAttack, function(kind)
        if not State.Perf.DisableCutscenes then return end
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        if kind == "Hit" then
            task.defer(function() if hrp.Parent then hrp.AssemblyLinearVelocity = Vector3.zero end end)
        elseif kind == "Frozen" then
            task.delay(0.05, function()
                if hrp.Parent then
                    pcall(function()
                        if not Cache.AnchorLock then
                            local ps = LocalPlayer:FindFirstChild("PlayerScripts")
                            local mod = ps and ps:FindFirstChild("Client") and ps.Client:FindFirstChild("Modules") and ps.Client.Modules:FindFirstChild("AnchorLock")
                            if mod then Cache.AnchorLock = require(mod) end
                        end
                        if Cache.AnchorLock and type(Cache.AnchorLock.set) == "function" then
                            Cache.AnchorLock.set(hrp, "FrosthydraFreeze", false)
                        else
                            hrp:SetAttribute("AnchorLock_FrosthydraFreeze", nil)
                            if not State.Coordinator.IsTeleporting and not State.IsSellingTp then hrp.Anchored = false end
                        end
                        LocalPlayer:SetAttribute("FrosthydraFrozen", nil)
                    end)
                end
            end)
        end
    end)
    Binder.bindRemoteOnce("FrosthydraFx", Remotes.FrosthydraFx, function()
        if State.Perf.DisableCutscenes then Perf.unbindCinemaSteps() end
    end)
    Binder.bindRemoteOnce("SnowGateCold", Remotes.SnowGateCold, function()
        if not State.Perf.DisableCutscenes then return end
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then
            task.delay(0.06, function()
                if hum.Parent and hum.Health > 0 then
                    local b = tonumber(hum:GetAttribute("SnowBaseSpeed"))
                    if b and b >= 16 and hum.WalkSpeed < b then hum.WalkSpeed = b end
                end
            end)
        end
    end)
    Binder.bindRemoteOnce("ZoneGuardNotice", Remotes.ZoneGuardNotice, Binder.onZoneNotice)
    Binder.bindRemoteOnce("MazeChalEvent", Remotes.MazeChalEvent, Maze.onChallengeEvent)
    Binder.bindRemoteOnce("MarketNotice", Remotes.MarketNotice, Binder.onMarketNotice)
    return Binder.isRemoteValid(Remotes.Cast)
end

function Binder.allRemotesReady()
    for _, key in ipairs({
        "Reel", "Cancel", "SellFish", "SellAll", "SetAuto", "Server", "Fx",
        "CrystalFx", "CrystalDrop", "MagnetUpgrade", "GetState", "GetStats", "GetFish",
        "ToggleFavorite", "SetAutoFavorite", "ToggleAutoSell", "SetAutoSellRarity",
        "EquipRod", "EquipBait", "ForgePrimordial",
        "GetEnhanceState", "EnhanceRod", "RerollEnhance", "ResolveEnhance", "AscendRod",
        "ProfileGetLikeStatus", "ProfileLike", "MazeChalRequest", "MazeChalEvent",
        "AqualithState", "AqualithWish", "DexterState", "DexterBuy",
        "FrosthydraAction", "FrosthydraAttack", "SnowGateAction", "SnowGateCold",
        "AfkGoBack", "CoffeeBrew", "CoffeeHold", "QuestGetState", "QuestWeeklyGet",
        "QuestClaimAdventure", "DailyLoginGetState", "SoreKrakenQuest", "EventGet",
        "GalatamaTeleport", "GalatamaBoard", "WeatherBuy", "MarketNotice", "ChangeAvatar",
    }) do
        if not Binder.isRemoteValid(Remotes[key]) then
            return false
        end
    end
    return true
end

function Binder.bindCharacter(char)
    if not char then return end
    clearConnList(Conns.Char)
    State.WaitingForBite, State.BiteActive, State.BiteHasReeled = false, false, false
    State.CastPendingUntil, State.CastBusyUntil = 0, 0
    State.Coffee.IsDrinking, State.Coffee.HoldingTool, Cache.GearSummary = false, false, nil
    task.wait(1)
    if LocalPlayer.Character ~= char then return end
    Coffee.cacheFellicia()
    Maze.cacheHoneymoon()
    Coffee.syncHeldFlag()
    Water.refresh(false, true)
    if RodSys.canAutoEquip() then RodSys.equip() end
    task.defer(Coordinator.evaluate)
    if State.Coffee.Enabled then task.defer(Coffee.prepareOrEvaluate, false) end
    table.insert(Conns.Char, char.ChildAdded:Connect(function(c)
        if Coffee.isCoffeeTool(c) then State.Coffee.HoldingTool = true
        elseif RodSys.isRod(c) then Cache.GearSummary = nil end
    end))
    table.insert(Conns.Char, char.ChildRemoved:Connect(function(c)
        if Coffee.isCoffeeTool(c) then
            Coffee.syncHeldFlag()
            if RodSys.canAutoEquip() then task.delay(0.15, RodSys.equip) end
        elseif RodSys.isRod(c) then
            Cache.GearSummary = nil
            if RodSys.canAutoEquip() then task.delay(0.2, RodSys.equip) end
        end
    end))
    local bp = LocalPlayer:FindFirstChild("Backpack") or LocalPlayer:WaitForChild("Backpack", 5)
    if bp and LocalPlayer.Character == char then
        table.insert(Conns.Char, bp.ChildAdded:Connect(function(c)
            if RodSys.isRod(c) then
                Cache.GearSummary = nil
                if RodSys.canAutoEquip() then task.delay(0.2, RodSys.equip) end
            end
        end))
    end
end

function Engine.slowTick(now)
    if (now - State.LastRemoteResolveTime) >= 2 then
        if not Binder.isRemoteValid(Remotes.Cast) or not Binder.allRemotesReady() then
            State.LastRemoteResolveTime = now
            Binder.resolveRemotes()
        elseif State.Perf.DisableCutscenes then
            Perf.suppressFxConnections(Remotes.Fx)
        end
    end
    if (LocalPlayer:GetAttribute("InAfkServer") == true) ~= State.InAfkServer then
        Binder.onAfkServerChanged()
    end
    if State.InAfkServer and State.Perf.EscapeAfkServer and State.EnabledCast and not State.Perf.IsRejoining then
        local elapsedAfk = State.AfkEnteredAt > 0 and (now - State.AfkEnteredAt) or 0
        local afkCfg = Cfg.get("AfkConfig")
        local grace = (afkCfg and tonumber(afkCfg.ReturnGraceSeconds)) or 6
        if not State.AfkNudged and elapsedAfk >= (grace + 1) then
            State.AfkNudged = true
            pcall(function()
                Svc.VirtualUser:CaptureController()
                Svc.VirtualUser:SetKeyDown(" ")
                task.delay(0.1, Svc.VirtualUser.SetKeyUp, Svc.VirtualUser, " ")
                local char = LocalPlayer.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                local hum = char and char:FindFirstChildOfClass("Humanoid")
                if hum then hum.Jump = true end
                if Remotes.AfkGoBack and Remotes.AfkGoBack.Parent then
                    local snap = { power = State.CastPower }
                    if hrp then
                        local pos, look = hrp.Position, hrp.CFrame.LookVector
                        snap.cf = { pos.X, pos.Y, pos.Z, look.X, look.Z }
                    end
                    Remotes.AfkGoBack:FireServer(snap)
                end
            end)
        elseif elapsedAfk >= 24 then
            Webhook.alert("Escaping AFK Server", "Teleporting back to main game server.", CONST.RARITY_COLORS.Afk, true)
            task.delay(1.5, Util.triggerRejoin)
            return
        end
    end
    if (now - State.LastBaitRefreshAt) >= 60 then
        State.LastBaitRefreshAt = now
        Monitor.refreshState()
        Coffee.cacheFellicia()
        Maze.cacheHoneymoon()
        if State.Perf.LowestGraphics then Perf.applyLowestGraphics() end
    end
    if State.WaitingForBite and (now - State.WaitingSince) >= 8 then State.WaitingForBite = false end
    if State.BiteActive and (now - State.BiteAt) >= 26 then State.BiteActive, State.BiteHasReeled = false, false end
    if State.Coffee.IsDrinking and (now - State.Coffee.DrinkStartedAt) >= 18 then State.Coffee.IsDrinking = false; Coffee.syncHeldFlag() end
    if State.Coordinator.IsTeleporting and (now - State.Coordinator.TeleportStartedAt) >= 20 then State.Coordinator.IsTeleporting = false end
    if State.Maze.IsRunning and (now - State.Maze.StartedAt) >= 160 then State.Maze.IsRunning = false end
    if State.Extras.IsBusy and (now - State.Extras.BusyStartedAt) >= 35 then State.Extras.IsBusy = false end
    if State.IsSellingTp and (now - State.SellingTpStartedAt) >= 18 then State.IsSellingTp, State.IsSelling = false, false end

    if State.EnabledCast and not State.IsFarmPausedNoWater and not State.InAfkServer and not Util.isActionLocked() and (now - State.LastServerActivityAt) >= 45 then
        State.LastServerActivityAt = now
        State.WaitingForBite, State.BiteActive, State.BiteHasReeled = false, false, false
        State.CastPendingUntil, State.CastBusyUntil, State.ConsecutiveBusyFails = 0, 0, 0
        if Remotes.Cancel and Remotes.Cancel.Parent then pcall(Remotes.Cancel.FireServer, Remotes.Cancel) end
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum and hum.Sit then hum.Sit = false end
        Water.refresh(false, true)
        Coordinator.evaluate()
        if RodSys.canAutoEquip() then RodSys.equip() end
    end

    if (now - State.Coordinator.LastCheckAt) >= 2 then
        State.Coordinator.LastCheckAt = now
        Coordinator.evaluate()
    end
    if not State.BiteActive then
        Extras.checkPyroAutoRefill()
    end
    if State.Magnet.AutoUpgrade and (now - State.Magnet.LastUpgradeCheckAt) >= 6 then
        State.Magnet.LastUpgradeCheckAt = now
        Magnet.evaluateUpgrade()
    end
    if State.AutoFavoriteRarity ~= "Off" and State.NeedFavoritePass and not State.BiteActive and (now - State.LastFavoritePassAt) >= 10 then
        State.LastFavoritePassAt, State.NeedFavoritePass = now, false
        task.spawn(Reel.favoriteEligibleFish)
    end
    if State.Coffee.Enabled and not State.BiteActive then
        Coffee.prepareOrEvaluate(false)
    end
    if State.Quests.Mode ~= "Disabled" and (now - State.Quests.LastQuestCheckAt) >= 15 then
        State.Quests.LastQuestCheckAt = now
        Quests.evaluateAll(false)
    end
    if State.Social.AutoLikeProfiles and not State.Social.IsLiking and (now - State.Social.LastLikeScanAt) >= 12 then
        State.Social.LastLikeScanAt = now
        Extras.checkProfileLikes()
    end
    if (now - State.Progression.LastProgressionAt) >= 15 then
        State.Progression.LastProgressionAt = now
        task.spawn(Extras.checkProgression)
    end
    if (State.Progression.AutoAscendRod or State.Progression.NotifyAscendReady) and (now - State.Progression.LastAscendAt) >= 25 then
        State.Progression.LastAscendAt = now
        task.spawn(Extras.checkAscend, false)
    end
    if (now - State.Progression.LastForgeCheckAt) >= 30 and not State.BiteActive and not Util.isActionLocked() then
        State.Progression.LastForgeCheckAt = now
        task.spawn(Extras.checkForgeReadiness, false)
    end
    if State.Quests.AutoSakuraBlooms and (now - State.Quests.LastBloomCheckAt) >= 20 and now >= State.Quests.BloomCooldownUntil then
        State.Quests.LastBloomCheckAt = now
        task.spawn(Quests.collectSakuraBlooms)
    end
    if State.Extras.AutoAqualith and (now - State.Extras.LastAqualithCheckAt) >= 25 and now >= State.Extras.AqualithCooldownUntil then
        State.Extras.LastAqualithCheckAt = now
        task.spawn(Extras.checkAqualith)
    end
    if State.Extras.AutoDexter and (now - State.Extras.LastDexterCheckAt) >= 25 and now >= State.Extras.DexterCooldownUntil then
        State.Extras.LastDexterCheckAt = now
        task.spawn(Extras.checkDexter)
    end
    if State.Extras.AutoBuyWeather ~= "Off" and (now - State.Extras.LastWeatherCheckAt) >= 15 and now >= State.Extras.WeatherCooldownUntil then
        State.Extras.LastWeatherCheckAt = now
        Extras.checkWeatherBuy()
    end
    if State.Maze.AutoDaily and not State.InAfkServer and not Util.isActionLocked() and not State.Galatama.InEvent and not State.Primordial.CurrentEvent and not State.BiteActive and (now - State.Maze.LastAutoCheckAt) >= 30 and now >= State.Maze.CooldownUntil then
        State.Maze.LastAutoCheckAt = now
        if (tonumber(LocalPlayer:GetAttribute("Level")) or 0) >= 70 and LocalPlayer:GetAttribute("HoneymoonDailyDone") ~= true and LocalPlayer:GetAttribute("HoneymoonDailyFailed") ~= true then
            task.spawn(Maze.solve, "Daily", false)
        end
    end
    if (State.EnabledPauseNoWater or State.EnabledSmartWaterAim) and not State.BiteActive and not Util.isActionLocked() and not State.InAfkServer and (now - State.LastWaterCheckAt) >= 1.5 then
        State.LastWaterCheckAt = now
        Water.refresh(true, false)
    end
    if (now - State.LastRodCheckAt) >= 3 then
        State.LastRodCheckAt = now
        if State.EnabledPauseNoWater and State.IsFarmPausedNoWater and not State.BiteActive and not State.WaitingForBite then
            RodSys.unequip()
        elseif RodSys.canAutoEquip() and LocalPlayer.Character then
            if not RodSys.findEquipped(LocalPlayer.Character) then RodSys.equip() else RodSys.recheckBestRod() end
        end
    end
    local sellReady = (Reel.isSellAllSafe() and Binder.isRemoteValid(Remotes.SellAll)) or Binder.isRemoteValid(Remotes.SellFish) or Binder.isRemoteValid(Remotes.SellAll)
    if State.EnabledSell and not State.IsSelling and not State.BiteActive and sellReady then
        local bagCnt, bagLim = Monitor.getBagCounts()
        if bagCnt ~= nil and bagCnt == 0 then
            State.LastSellTime = now
        elseif bagCnt ~= nil and bagLim > 0 and bagCnt >= (bagLim - 5) and now >= State.ProactiveSellCooldownUntil then
            Reel.invokeSellAll(true, true)
        elseif (now - State.LastSellTime) >= State.SellInterval then
            if bagCnt == nil or bagCnt > 0 then Reel.invokeSellAll(false, false) else State.LastSellTime = now end
        end
    end
    if State.Webhook.Enabled and State.Webhook.PeriodicReport and (now - State.Webhook.LastReportAt) >= (State.Webhook.IntervalMinutes * 60) then
        State.Webhook.LastReportAt = now
        Webhook.enqueue(Webhook.buildReport())
    end
end

function Engine.getCastTargetVector()
    if State.EnabledSmartWaterAim then
        if State.CachedWaterDir then
            return State.CachedWaterDir
        end
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            local flat = Vector3.new(hrp.CFrame.LookVector.X, 0, hrp.CFrame.LookVector.Z)
            if flat.Magnitude > 0.05 then return flat.Unit end
        end
    end
    return State.CastPos
end

function Engine.mainLoop()
    local now = os.clock()
    local castRem = Remotes.Cast
    if State.EnabledCast and Binder.isRemoteValid(castRem) and not Util.isActionLocked() and not State.InAfkServer then
        if not State.IsFarmPausedNoWater and not State.Coffee.HoldingTool and now >= State.CastBusyUntil then
            local targetVec = Engine.getCastTargetVector()
            if State.CastMode == "Heartbeat Cast" then
                pcall(castRem.FireServer, castRem, targetVec, State.CastPower)
            elseif not State.BiteActive and not State.WaitingForBite and now >= State.CastPendingUntil and (now - State.LastCastSentAt) >= 0.03 then
                State.LastCastSentAt, State.CastPendingUntil = now, now + 0.35
                pcall(castRem.FireServer, castRem, targetVec, State.CastPower)
            end
        end
    end
    if State.EnabledFastSafeReel and State.BiteActive and Binder.isRemoteValid(Remotes.Reel) then
        if now >= State.SafeReelAt and (not State.BiteHasReeled or (now - State.LastReelAttemptAt) >= 1.2) then
            Reel.fire()
        end
    end
    if (now - State.LastSlowTickAt) >= 0.5 then
        State.LastSlowTickAt = now
        Engine.slowTick(now)
    end
end

function Engine.updateLoop()
    local shouldRun = (
        State.EnabledCast or State.EnabledFastSafeReel or State.EnabledSell or State.EnabledAutoEquip
        or State.Primordial.Enabled or State.Galatama.Enabled or State.Magnet.AutoUpgrade
        or State.Magnet.CrystalHollowStandby
        or (State.Standby.Area ~= "Crystal Hollow (Default)" and State.Standby.Area ~= "Current Spot (No TP)")
        or State.SnowGate.AutoRefillPyro or State.Coffee.Enabled or (State.Quests.Mode ~= "Disabled")
        or State.Maze.AutoDaily or State.Social.AutoLikeProfiles or State.Progression.AutoAscendRod
        or State.Progression.AutoForgePrimordial or State.Progression.AutoBuyBetterRod
        or State.Progression.AutoBuyBetterBait or State.Progression.AutoUpgradeBag
        or State.Progression.AutoBuySellEverywhere or State.Extras.AutoAqualith or State.Extras.AutoDexter
        or (State.Extras.AutoBuyWeather ~= "Off") or (State.Webhook.Enabled and State.Webhook.PeriodicReport)
    )
    if shouldRun and not Conns.Heartbeat then
        State.LastSellTime, State.LastAutoCheckTime, State.LastSlowTickAt = 0, 0, 0
        Conns.Heartbeat = Svc.RunService.Heartbeat:Connect(Engine.mainLoop)
    elseif not shouldRun and Conns.Heartbeat then
        Conns.Heartbeat:Disconnect()
        Conns.Heartbeat = nil
    end
end

Perf.setMusicGenre(State.Perf.MusicGenre, false)
Perf.applySoundMute()
if State.Perf.LowestGraphics then Perf.applyLowestGraphics() end
if State.Perf.DisableCutscenes then Perf.applyCutsceneBlocker(true) end

local okRf, Rayfield = false, nil
do
    local _, forcePlayerGui = Util.getSafeUiContainer(true)
    local function loadRayfield(usePlayerGuiProxy)
        local chunk, loadErr = loadstring(game:HttpGet("https://sirius.menu/gen2"))
        if type(chunk) ~= "function" then error(tostring(loadErr)) end
        if usePlayerGuiProxy and type(setfenv) == "function" and type(getfenv) == "function" then
            local baseEnv: { [string]: any } = getfenv(chunk)
            local proxyEnv: any = setmetatable({
                gethui = function() return PlayerGui end,
                getgenv = function()
                    local gProxy: any = setmetatable({ gethui = function() return PlayerGui end }, { __index = envGlobal })
                    return gProxy
                end,
            }, { __index = baseEnv })
            pcall(setfenv, chunk, proxyEnv)
        end
        return chunk()
    end
    for _ = 1, 3 do
        local okTry, resTry = pcall(loadRayfield, forcePlayerGui)
        if okTry and resTry then
            local okWin, winObj = pcall(resTry.CreateWindow, resTry, {
                name = "Saujana Hub",
                subtitle = "v" .. SCRIPT_VERSION,
                sidebarLayout = true,
                theme = THEME,
                configuration = { autoSave = true, autoLoad = false, fileName = "SaujanaFishGen2" },
            })
            if okWin and winObj then
                okRf, Rayfield, UI.Window = true, resTry, winObj
                break
            elseif not forcePlayerGui then
                forcePlayerGui = true
            end
        end
        task.wait(2)
    end
end

if not okRf or not Rayfield or not UI.Window then
    AntiAFKState.Active = false
    return
end

if type(UI.Window.CreateTag) == "function" then
    local okTag, tagHandle = pcall(UI.Window.CreateTag, UI.Window, { text = "ACTIVE", color = Color3.fromRGB(235, 235, 235) })
    if okTag and tagHandle then UI.StatusTag = tagHandle end
end

local function div(tab)
    if type(tab.CreateDivider) == "function" then pcall(tab.CreateDivider, tab) end
end

do
    local FarmTab = UI.Window:CreateTab({ name = "Farming" })
    FarmTab:CreateSection({ name = "Core Automation" })
    UI.AutoCastToggle = FarmTab:CreateToggle({
        name = "Auto Cast",
        flag = "AutoCast",
        value = true,
        callback = function(v)
            State.EnabledCast = v
            Util.updateStatusTag()
            Engine.updateLoop()
        end,
    })
    UI.FastSafeReelToggle = FarmTab:CreateToggle({
        name = "Fast Safe Reel",
        flag = "FastSafeReel",
        value = true,
        callback = function(v)
            State.EnabledFastSafeReel = v
            Engine.updateLoop()
        end,
    })
    FarmTab:CreateToggle({
        name = "Auto Equip Best Rod",
        flag = "AutoEquipRod",
        value = true,
        callback = function(v)
            State.EnabledAutoEquip = v
            if v then RodSys.recheckBestRod() end
        end,
    })
    UI.AutoEquipBaitToggle = FarmTab:CreateToggle({
        name = "Auto Equip Best Bait",
        flag = "AutoEquipBait",
        value = true,
        callback = function(v)
            State.EnabledAutoEquipBait = v
            if v then State.LastBaitSwapAt = 0; task.defer(RodSys.checkBestBait) end
        end,
    })
    FarmTab:CreateToggle({
        name = "Pause Away From Water",
        flag = "PauseAwayFromWater",
        value = true,
        callback = function(v)
            State.EnabledPauseNoWater = v
            Water.refresh(false, true)
        end,
    })
    FarmTab:CreateToggle({
        name = "Auto Sell",
        flag = "AutoSell",
        value = false,
        callback = function(v)
            State.EnabledSell = v
            if v then
                State.LastSellTime, State.ProactiveSellCooldownUntil, State.SyncedAutoSell = 0, 0, nil
                Reel.syncServerAutoSell()
            end
            Engine.updateLoop()
        end,
    })
    FarmTab:CreateDropdown({
        name = "Auto Sell Filter",
        options = { "Keep Mythic+", "Keep Secret+", "Keep Supremacy+", "Keep Epic+", "Keep Rare+", "Common Only", "Sell All (Unfav)" },
        value = "Keep Mythic+",
        flag = "AutoSellFilter",
        callback = function(sel)
            if type(sel) == "table" then sel = sel[1] end
            State.AutoSellFilter = (sel == "Sell All (Unfav)" or CONST.AUTO_SELL_MAX_RANK[sel]) and sel or "Keep Mythic+"
            State.ProactiveSellCooldownUntil, State.SyncedAutoSell = 0, nil
            if State.EnabledSell then Reel.syncServerAutoSell() end
        end,
    })
    FarmTab:CreateDropdown({
        name = "Auto Favorite Rare (Server Sync)",
        options = { "Off", "Primordial Only", "Supremacy+", "Secret+", "Mythic+" },
        value = "Off",
        flag = "AutoFavoriteRarity",
        callback = function(sel)
            if type(sel) == "table" then sel = sel[1] end
            State.AutoFavoriteRarity = CONST.AUTO_FAV_MIN_RANK[sel] and sel or "Off"
            State.NeedFavoritePass = (State.AutoFavoriteRarity ~= "Off")
            Reel.syncServerAutoFav()
        end,
    })
    div(FarmTab)
    FarmTab:CreateSection({ name = "Magnet, Crystal Hollow & Standby" })
    UI.AutoUpgradeMagnetToggle = FarmTab:CreateToggle({
        name = "Auto Upgrade Magnet",
        flag = "AutoUpgradeMagnet",
        value = true,
        callback = function(v)
            State.Magnet.AutoUpgrade, State.Magnet.UpgradeCooldownUntil = v, 0
            Engine.updateLoop()
            if v then task.defer(Magnet.evaluateUpgrade) end
        end,
    })
    UI.CrystalStandbyToggle = FarmTab:CreateToggle({
        name = "Crystal Hollow Standby",
        flag = "CrystalHollowStandby",
        value = State.Magnet.CrystalHollowStandby,
        callback = function(v)
            State.Magnet.CrystalHollowStandby, State.Magnet.StandbyBlockedUntil, State.Magnet.WarnedTono = v, 0, false
            Engine.updateLoop()
            task.defer(Coordinator.evaluate)
        end,
    })
    FarmTab:CreateDropdown({
        name = "Standby Area (If Not Crystal)",
        options = CONST.STANDBY_AREAS,
        value = "Crystal Hollow (Default)",
        flag = "StandbyFishingArea",
        callback = function(sel)
            if type(sel) == "table" then sel = sel[1] end
            State.Standby.Area = table.find(CONST.STANDBY_AREAS, sel) and sel or "Crystal Hollow (Default)"
            Engine.updateLoop()
            task.defer(Coordinator.evaluate)
        end,
    })
    FarmTab:CreateButton({
        name = "Upgrade Magnet Now",
        callback = function()
            State.Magnet.UpgradeCooldownUntil = 0
            Magnet.tryUpgrade(true)
        end,
    })
    FarmTab:CreateButton({
        name = "Show Magnet, Pyro & Pity",
        callback = function()
            task.spawn(function()
                local st, pyro = Monitor.getServerStats(true), Extras.getPyroInfo()
                local msg = Magnet.getStatusSummary()
                if pyro.owned then
                    msg = msg .. string.format("\nPyrostone: %s", pyro.secs > 0 and Util.formatDur(pyro.secs) or "Empty")
                end
                if type(st) == "table" then
                    msg = string.format("%s\nPity M:%d/%d S:%d/%d Sup:%d/%d", msg, tonumber(st.mythicPity) or 0, tonumber(st.mythicGuarantee) or 350, tonumber(st.secretPity) or 0, tonumber(st.secretGuarantee) or 2600, tonumber(st.supremacyPity) or 0, tonumber(st.supremacyGuarantee) or 5000)
                end
                UI.Window:Notify({ title = "Magnet, Pyro & Pity", content = msg, duration = 5 })
            end)
        end,
    })
    div(FarmTab)
    FarmTab:CreateSection({ name = "Cast & Reel Timing" })
    FarmTab:CreateDropdown({
        name = "Cast Mode",
        options = { "Smart Cast", "Heartbeat Cast" },
        value = "Smart Cast",
        flag = "CastMode",
        callback = function(sel)
            if type(sel) == "table" then sel = sel[1] end
            State.CastMode = (sel == "Heartbeat Cast") and "Heartbeat Cast" or "Smart Cast"
            State.WaitingForBite, State.CastPendingUntil = false, 0
        end,
    })
    FarmTab:CreateToggle({
        name = "Smart Water Aim",
        flag = "SmartWaterAim",
        value = true,
        callback = function(v)
            State.EnabledSmartWaterAim = v
            if v then Water.refresh(false, true) end
        end,
    })
    FarmTab:CreateDropdown({
        name = "Fast Reel Mode",
        options = { "Fastest Zero-Fail (Auto)", "Safe (100%)", "Aggressive (60%)" },
        value = "Fastest Zero-Fail (Auto)",
        flag = "FastReelMode",
        callback = function(sel)
            if type(sel) == "table" then sel = sel[1] end
            State.ReelTimingMode = (sel == "Safe (100%)" or sel == "Aggressive (60%)") and sel or "Fastest Zero-Fail (Auto)"
            State.AutoTuneTier, State.AutoTuneLockedTier = 1, 1
            Reel.recalcSafeTime()
        end,
    })
    FarmTab:CreateToggle({
        name = "Auto-Tune Ping Buffer",
        flag = "AutoTunePingBuffer",
        value = true,
        callback = function(v)
            State.AutoTunePingBuffer = v
        end,
    })
    UI.PingSlider = FarmTab:CreateSlider({
        name = "Reel Ping Buffer",
        range = { 0.01, 0.35 },
        increment = 0.01,
        value = 0.01,
        suffix = "s",
        flag = "ReelPingBuffer",
        callback = function(v)
            State.PingBuffer = v
            if not State.IsUpdatingPingSlider then
                State.AutoTuneFloorBuffer, State.LastBufferAdjustAt, State.ConsecutiveCatches = math.max(0.01, v), os.clock(), 0
            end
            Reel.recalcSafeTime()
        end,
    })
    FarmTab:CreateSlider({
        name = "Sell Interval",
        range = { 1, 30 },
        increment = 1,
        value = 6,
        suffix = "s",
        flag = "SellInterval",
        callback = function(v)
            State.SellInterval = v
        end,
    })
end

do
    local EventTab = UI.Window:CreateTab({ name = "Events" })
    EventTab:CreateSection({ name = "Galatama & Primordial Events" })
    UI.GalatamaToggle = EventTab:CreateToggle({
        name = "Auto Join Galatama",
        flag = "AutoJoinGalatama",
        value = true,
        callback = function(v)
            State.Galatama.Enabled = v
            Engine.updateLoop()
            task.defer(Coordinator.evaluate)
        end,
    })
    EventTab:CreateToggle({
        name = "Require 9+ Players for Galatama",
        flag = "GalatamaRequireMinPlayers",
        value = true,
        callback = function(v)
            State.Galatama.RequireMinPlayers = v
            task.defer(Coordinator.evaluate)
        end,
    })
    UI.PrimordialToggle = EventTab:CreateToggle({
        name = "Auto TP Primordial Events",
        flag = "AutoTpPrimordial",
        value = true,
        callback = function(v)
            State.Primordial.Enabled = v
            Engine.updateLoop()
            task.defer(Coordinator.evaluate)
        end,
    })
    UI.CheckUnlocksToggle = EventTab:CreateToggle({
        name = "Check Unlock Attributes",
        flag = "PrimordialCheckUnlocks",
        value = true,
        callback = function(v)
            State.Primordial.CheckUnlocks = v
            task.defer(Coordinator.evaluate)
        end,
    })
    EventTab:CreateDropdown({
        name = "Event Mode / Priority",
        options = { "Primordial First", "Galatama First", "Galatama Only", "Primordial Only" },
        value = "Primordial First",
        flag = "GalatamaPriority",
        callback = function(sel)
            if type(sel) == "table" then sel = sel[1] end
            State.Galatama.Priority = (sel == "Galatama First" or sel == "Galatama Only" or sel == "Primordial Only") and sel or "Primordial First"
            task.defer(Coordinator.evaluate)
        end,
    })
    EventTab:CreateDropdown({
        name = "Galatama TP Method",
        options = { "Free Area TP (LocationConfig)", "Paid TP (5M) + Free Fallback", "Paid Server TP (5M) Only" },
        value = "Free Area TP (LocationConfig)",
        flag = "GalatamaTpMethod",
        callback = function(sel)
            if type(sel) == "table" then sel = sel[1] end
            if sel == "Paid TP (5M) + Free Fallback" then
                State.Galatama.TpMethod = "Paid Server TP (5M) + Free Fallback"
            elseif sel == "Paid Server TP (5M) Only" then
                State.Galatama.TpMethod = sel
            else
                State.Galatama.TpMethod = "Free Area TP (LocationConfig)"
            end
        end,
    })
    EventTab:CreateDropdown({
        name = "Primordial Priority",
        options = { "Rarest First", "Newest First" },
        value = "Rarest First",
        flag = "PrimordialPriority",
        callback = function(sel)
            if type(sel) == "table" then sel = sel[1] end
            State.Primordial.PriorityMode = (sel == "Newest First") and "Newest First" or "Rarest First"
            task.defer(Coordinator.evaluate)
        end,
    })
    EventTab:CreateToggle({
        name = "Swap Matching Event Rod",
        flag = "SwapEventRod",
        value = true,
        callback = function(v)
            State.Primordial.SwapEventRod = v
            RodSys.recheckBestRod()
        end,
    })
    UI.ReturnHomeToggle = EventTab:CreateToggle({
        name = "Return Home After Event",
        flag = "ReturnHomeAfterEvent",
        value = false,
        callback = function(v)
            State.Primordial.ReturnHome = v
        end,
    })
    div(EventTab)
    EventTab:CreateSection({ name = "Frosthaven, Pyrostone & Frosthydra Quest" })
    EventTab:CreateToggle({
        name = "Auto Refill Pyrostone (Azure)",
        flag = "AutoRefillPyrostone",
        value = true,
        callback = function(v)
            State.SnowGate.AutoRefillPyro = v
            Engine.updateLoop()
        end,
    })
    EventTab:CreateSlider({
        name = "Pyrostone Refill Amount",
        range = { 1, 10 },
        increment = 1,
        value = 2,
        suffix = "h",
        flag = "PyroRefillHours",
        callback = function(v)
            State.SnowGate.RefillHours = v
        end,
    })
    EventTab:CreateButton({ name = "Refill Pyrostone Now", callback = function() task.spawn(Extras.refillPyrostone, State.SnowGate.RefillHours, true) end })
    EventTab:CreateButton({ name = "Run Next SnowGate Quest Step", callback = function() task.spawn(Extras.runSnowGateStep) end })
    EventTab:CreateButton({ name = "Run Next Frosthydra Quest Step", callback = function() task.spawn(Extras.runFrosthydraQuest, false) end })
    EventTab:CreateButton({ name = "Auto-Run Frosthydra Quest Chain", callback = function() task.spawn(Extras.runFrosthydraQuest, true) end })
    EventTab:CreateButton({ name = "Feed 10 Penguins (Quest/Daily)", callback = function() task.spawn(Extras.feedPenguins) end })
    div(EventTab)
    EventTab:CreateSection({ name = "Coffee Boost" })
    UI.AutoCoffeeToggle = EventTab:CreateToggle({
        name = "Auto Coffee Boost",
        flag = "AutoCoffeeBoost",
        value = true,
        callback = function(v)
            State.Coffee.Enabled = v
            Engine.updateLoop()
            if v then task.defer(Coffee.prepareOrEvaluate, false) end
        end,
    })
    EventTab:CreateDropdown({
        name = "Coffee Trigger",
        options = { "Primordial Events Only", "Events (Galatama + Primordial)", "Events + Meteor/Winter", "Always (24/7)" },
        value = "Primordial Events Only",
        flag = "CoffeeTriggerMode",
        callback = function(sel)
            if type(sel) == "table" then sel = sel[1] end
            State.Coffee.TriggerMode = (sel == "Always (24/7)" or sel == "Events (Galatama + Primordial)" or sel == "Events + Meteor/Winter") and sel or "Primordial Events Only"
            if State.Coffee.Enabled then task.defer(Coffee.prepareOrEvaluate, false) end
        end,
    })
    EventTab:CreateDropdown({
        name = "Coffee Preference",
        options = { "Best Available", "SaujanaSignature", "LuckyShot", "FortuneBrew" },
        value = "Best Available",
        flag = "CoffeePreference",
        callback = function(sel)
            if type(sel) == "table" then sel = sel[1] end
            State.Coffee.Preference = (sel == "SaujanaSignature" or sel == "LuckyShot" or sel == "FortuneBrew") and sel or "Best Available"
        end,
    })
    EventTab:CreateToggle({ name = "Allow Fish Trade Brew", flag = "CoffeeAllowFishTrade", value = true, callback = function(v) State.Coffee.AllowFishTrade = v end })
    EventTab:CreateToggle({ name = "Visit Fellicia If Far", flag = "CoffeeVisitFellicia", value = true, callback = function(v) State.Coffee.AutoVisitFellicia = v end })
    div(EventTab)
    EventTab:CreateSection({ name = "Quests, Likes, Sakura & Mazes" })
    UI.AutoLikeToggle = EventTab:CreateToggle({
        name = "Auto Send Profile Likes",
        flag = "AutoSendProfileLikes",
        value = true,
        callback = function(v)
            State.Social.AutoLikeProfiles = v
            Engine.updateLoop()
            if v then State.Social.LastLikeScanAt = 0; task.defer(Extras.checkProfileLikes) end
        end,
    })
    EventTab:CreateDropdown({
        name = "Quest Claim Mode",
        options = { "Auto-Claim & Notify", "Notify Only", "Disabled" },
        value = "Auto-Claim & Notify",
        flag = "QuestClaimMode",
        callback = function(sel)
            if type(sel) == "table" then sel = sel[1] end
            State.Quests.Mode = (sel == "Notify Only" or sel == "Disabled") and sel or "Auto-Claim & Notify"
            Engine.updateLoop()
            if State.Quests.Mode ~= "Disabled" then Quests.evaluateAll(true) end
        end,
    })
    EventTab:CreateToggle({
        name = "Auto Claim Sakura Event",
        flag = "AutoSakuraEvent",
        value = true,
        callback = function(v)
            State.Quests.AutoSakuraEvent = v
            if v and State.Quests.Mode ~= "Disabled" then task.spawn(Quests.checkSakuraEvent) end
        end,
    })
    EventTab:CreateDropdown({
        name = "Auto Sakura Shop",
        options = { "Off", "Limited First -> Tix", "Tickets Only" },
        value = "Off",
        flag = "AutoSakuraExchange",
        callback = function(sel)
            if type(sel) == "table" then sel = sel[1] end
            State.Quests.AutoSakuraExchange = (sel == "Limited First -> Tix" or sel == "Tickets Only") and sel or "Off"
            State.Quests.ExchangeCooldownUntil = 0
            if State.Quests.AutoSakuraExchange ~= "Off" then task.spawn(Quests.checkSakuraExchange, nil) end
        end,
    })
    EventTab:CreateToggle({ name = "Auto Collect Sakura Blooms", flag = "AutoSakuraBlooms", value = true, callback = function(v) State.Quests.AutoSakuraBlooms = v; State.Quests.BloomCooldownUntil = 0 end })
    EventTab:CreateToggle({
        name = "Auto Claim Adventure Quests",
        flag = "AutoAdventureQuests",
        value = true,
        callback = function(v)
            State.Quests.AutoAdventure = v
            if v and State.Quests.Mode ~= "Disabled" then task.spawn(Quests.checkAdventure) end
        end,
    })
    EventTab:CreateToggle({
        name = "Auto Claim Daily Login",
        flag = "AutoDailyLogin",
        value = true,
        callback = function(v)
            State.Quests.AutoDailyLogin = v
            if v and State.Quests.Mode ~= "Disabled" then task.spawn(Quests.checkDailyLogin, true) end
        end,
    })
    UI.AutoDailyMazeToggle = EventTab:CreateToggle({
        name = "Auto-Solve Daily Maze",
        flag = "AutoDailyMaze",
        value = true,
        callback = function(v)
            State.Maze.AutoDaily, State.Maze.CooldownUntil = v, 0
            Engine.updateLoop()
        end,
    })
    EventTab:CreateDropdown({
        name = "Maze Finish Speed",
        options = { "Instant (+0.08s)", "Turbo (+0.35s)", "Safe (+0.9s)" },
        value = "Turbo (+0.35s)",
        flag = "MazeTimingMode",
        callback = function(sel)
            if type(sel) == "table" then sel = sel[1] end
            State.Maze.TimingMode = CONST.MAZE_TIMING_EXTRA[sel] and sel or "Turbo (+0.35s)"
        end,
    })
    EventTab:CreateToggle({ name = "Visit Honeymoon If Far", flag = "MazeVisitHoneymoon", value = true, callback = function(v) State.Maze.VisitHoneymoon = v end })
    EventTab:CreateButton({ name = "Solve Daily Maze Now", callback = function() task.spawn(Maze.solve, "Daily", true) end })
    EventTab:CreateButton({ name = "Solve 4 Quest Mazes", callback = function() task.spawn(Maze.solve, "Quest", true) end })
    EventTab:CreateButton({ name = "Collect 10 Pyrostones", callback = function() task.spawn(Extras.collectPyrostones) end })
    EventTab:CreateButton({ name = "Collect 12 Sore Jewellery", callback = function() task.spawn(Extras.collectSoreJewels) end })
    div(EventTab)
    EventTab:CreateSection({ name = "PvP Maze Challenges" })
    EventTab:CreateToggle({ name = "Auto-Solve Maze Challenges", flag = "AutoMazeChallenges", value = false, callback = function(v) State.MazeChal.AutoAccept = v end })
    EventTab:CreateSlider({ name = "Min Challenge Reward", range = { 0, 50 }, increment = 1, value = 1, suffix = "M", flag = "MinMazeChallengeRewardM", callback = function(v) State.MazeChal.MinRewardM = v end })
    EventTab:CreateToggle({ name = "Skip Challenges During Events", flag = "SkipMazeChalEvents", value = true, callback = function(v) State.MazeChal.SkipDuringEvents = v end })
    EventTab:CreateToggle({ name = "Auto-Decline Low Offers", flag = "DeclineLowMazeChal", value = false, callback = function(v) State.MazeChal.AutoDeclineLow = v end })
    div(EventTab)
    EventTab:CreateSection({ name = "Aqualith, Dexter Black Market & Weather" })
    UI.AutoAqualithToggle = EventTab:CreateToggle({
        name = "Auto Aqualith Wishes",
        flag = "AutoAqualithWishes",
        value = true,
        callback = function(v)
            State.Extras.AutoAqualith, State.Extras.AqualithCooldownUntil = v, 0
            Engine.updateLoop()
        end,
    })
    EventTab:CreateSlider({ name = "Aqualith Reserve Secret", range = { 0, 20 }, increment = 1, value = 0, suffix = " fish", flag = "AqualithReserveSecret", callback = function(v) State.Extras.AqualithReserveSecret = v end })
    EventTab:CreateToggle({
        name = "Auto Buy Dexter Black Market",
        flag = "AutoDexterBlackMarket",
        value = false,
        callback = function(v)
            State.Extras.AutoDexter, State.Extras.DexterCooldownUntil = v, 0
            Engine.updateLoop()
        end,
    })
    EventTab:CreateDropdown({
        name = "Dexter Target Item",
        options = {
            "Crystals (Am -> Ver -> Az)",
            "Azure Crystal (8 Secret)",
            "Verdant Crystal (3 Sup + 200M)",
            "Amethyst Crystal (8 Sup + 2 Ver + 335M)",
            "Enhance Tickets (Enh3 -> Enh1)",
            "Coffee Tickets (Sig -> Lucky -> Fort)",
            "Celestial Egg (2 Am + 300M)",
            "Best Crystals + Tickets",
        },
        value = "Crystals (Am -> Ver -> Az)",
        flag = "DexterBlackMarketPreset",
        callback = function(sel)
            if type(sel) == "table" then sel = sel[1] end
            State.Extras.DexterPreset = CONST.DEXTER_PRESETS[sel] and sel or "Crystals (Am -> Ver -> Az)"
            State.Extras.DexterCooldownUntil = 0
        end,
    })
    EventTab:CreateDropdown({
        name = "Auto Buy Weather",
        options = { "Off", "Winter (220M)", "Meteor (125M)", "Storm (75M)", "Rain (40M)" },
        value = "Off",
        flag = "AutoBuyWeather",
        callback = function(sel)
            if type(sel) == "table" then sel = sel[1] end
            State.Extras.AutoBuyWeather = (sel == "Winter (220M)" or sel == "Meteor (125M)" or sel == "Storm (75M)" or sel == "Rain (40M)") and sel or "Off"
            State.Extras.WeatherCooldownUntil = 0
            Engine.updateLoop()
        end,
    })
end

do
    local ProgTab = UI.Window:CreateTab({ name = "Gear & Shop" })
    ProgTab:CreateSection({ name = "Opt-In Progression (Default OFF)" })
    ProgTab:CreateDropdown({
        name = "Keep Coin Reserve",
        options = { "0 (Spend All)", "10M", "50M", "100M", "350M", "850M" },
        value = "50M",
        flag = "ProgressionCoinReserve",
        callback = function(sel)
            if type(sel) == "table" then sel = sel[1] end
            State.Progression.ReserveCoins = CONST.RESERVE_MAP[sel] or 50000000
        end,
    })
    ProgTab:CreateToggle({
        name = "Auto Buy Better Rods",
        flag = "AutoBuyBetterRod",
        value = false,
        callback = function(v)
            State.Progression.AutoBuyBetterRod = v
            Engine.updateLoop()
            if v then task.spawn(Extras.checkProgression) end
        end,
    })
    ProgTab:CreateToggle({
        name = "Auto Buy Better Baits",
        flag = "AutoBuyBetterBait",
        value = false,
        callback = function(v)
            State.Progression.AutoBuyBetterBait = v
            Engine.updateLoop()
            if v then task.spawn(Extras.checkProgression) end
        end,
    })
    ProgTab:CreateToggle({
        name = "Auto Buy Sell Everywhere",
        flag = "AutoBuySellEverywhere",
        value = false,
        callback = function(v)
            State.Progression.AutoBuySellEverywhere = v
            Engine.updateLoop()
            if v then task.spawn(Extras.checkProgression) end
        end,
    })
    ProgTab:CreateToggle({
        name = "Auto Upgrade Bag",
        flag = "AutoUpgradeBag",
        value = false,
        callback = function(v)
            State.Progression.AutoUpgradeBag = v
            Engine.updateLoop()
            if v then task.spawn(Extras.checkProgression) end
        end,
    })
    div(ProgTab)
    ProgTab:CreateSection({ name = "Voidwalker Primordial Forge" })
    ProgTab:CreateToggle({
        name = "Auto-Forge New Primordial Rod",
        flag = "AutoForgePrimordial",
        value = false,
        callback = function(v)
            State.Progression.AutoForgePrimordial = v
            State.Progression.LastForgeCheckAt = 0
            Engine.updateLoop()
            if v then task.spawn(Extras.checkForgeReadiness, false) end
        end,
    })
    ProgTab:CreateButton({ name = "Forge Ready Primordial Rod Now", callback = function() task.spawn(Extras.forgePrimordialRod, true, nil) end })
    ProgTab:CreateButton({ name = "Check Primordial Forge / Evo", callback = function() task.spawn(Extras.checkForgeReadiness, true) end })
    div(ProgTab)
    ProgTab:CreateSection({ name = "Rod Ascension & Enhance Roller" })
    ProgTab:CreateToggle({ name = "Notify When Ascend Ready", flag = "NotifyAscendReady", value = true, callback = function(v) State.Progression.NotifyAscendReady = v end })
    ProgTab:CreateToggle({
        name = "Auto-Ascend Best Rod",
        flag = "AutoAscendBestRod",
        value = false,
        callback = function(v)
            State.Progression.AutoAscendRod = v
            Engine.updateLoop()
            if v then task.spawn(Extras.checkAscend, false) end
        end,
    })
    ProgTab:CreateButton({ name = "Ascend Best Rod Now", callback = function() task.spawn(Extras.checkAscend, true) end })
    ProgTab:CreateDropdown({
        name = "Enhance Slot",
        options = { "Slot 1", "Slot 2", "Slot 3" },
        value = "Slot 1",
        flag = "EnhanceTargetSlot",
        callback = function(sel)
            if type(sel) == "table" then sel = sel[1] end
            State.Progression.EnhanceSlot = tonumber(string.match(tostring(sel), "(%d+)")) or 1
        end,
    })
    ProgTab:CreateDropdown({
        name = "Target Tier",
        options = { "SecretMaster I+", "SecretMaster III+", "SupremacyMaster I+", "SupremacyMaster III+", "PrimordialMaster I+", "PrimordialMaster III" },
        value = "SupremacyMaster I+",
        flag = "EnhanceTargetTier",
        callback = function(sel)
            if type(sel) == "table" then sel = sel[1] end
            State.Progression.EnhanceTarget = CONST.ENHANCE_TARGETS[sel] and sel or "SupremacyMaster I+"
        end,
    })
    ProgTab:CreateDropdown({
        name = "Empty Slot Blessing",
        options = { "None", "Blessing I (3 Az)", "Blessing II (6 Az)", "Blessing III (12 Az)" },
        value = "None",
        flag = "EnhanceBlessingAzure",
        callback = function(sel)
            if type(sel) == "table" then sel = sel[1] end
            State.Progression.EnhanceBlessing = CONST.BLESS_CODES[sel] and sel or "None"
        end,
    })
    ProgTab:CreateToggle({ name = "Allow Supremacy Fish (Empty)", flag = "AllowFishForEnhance", value = false, callback = function(v) State.Progression.AllowFishForEnhance = v end })
    ProgTab:CreateButton({ name = "Roll Slot Until Target", callback = function() task.spawn(Extras.rollEnhanceToTarget) end })
end

do
    local WebTab = UI.Window:CreateTab({ name = "Webhook" })
    WebTab:CreateSection({ name = "Discord Connection" })
    WebTab:CreateInput({
        name = "Discord Webhook URL",
        value = State.Webhook.Url,
        placeholder = "https://discord.com/api/webhooks/...",
        flag = "DiscordWebhookUrl",
        callback = function(txt) State.Webhook.Url = Util.trim(txt) end,
    })
    WebTab:CreateToggle({
        name = "Enable Discord Webhook",
        flag = "EnableDiscordWebhook",
        value = State.Webhook.Enabled,
        callback = function(v)
            State.Webhook.Enabled = v
            if v then State.Webhook.LastReportAt = os.clock() end
            Engine.updateLoop()
        end,
    })
    WebTab:CreateButton({
        name = "Send Report / Test Now",
        callback = function()
            if not Util.isValidWebhookUrl(State.Webhook.Url) then
                UI.Window:Notify({ title = "Invalid Webhook URL", content = "Paste a valid Discord webhook URL first.", duration = 3 })
                return
            end
            task.spawn(function()
                Monitor.getServerStats(true)
                local embed = Webhook.buildReport("Live Farm Report (v" .. SCRIPT_VERSION .. ")", CONST.RARITY_COLORS.Report)
                embed.timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ")
                embed.footer = { text = string.format("Saujana Hub v%s | %s", SCRIPT_VERSION, LocalPlayer.Name) }
                local okS, info = Webhook.sendNow({ embeds = { embed } })
                UI.Window:Notify({ title = okS and "Webhook Sent!" or "Webhook Failed", content = okS and "Check your Discord channel." or tostring(info), duration = 4 })
            end)
        end,
    })
    WebTab:CreateButton({
        name = "Reset Session Stats",
        callback = function()
            Monitor.reset()
            UI.Window:Notify({ title = "Stats Reset", content = "Session catch & XP counters cleared.", duration = 2 })
        end,
    })
    div(WebTab)
    WebTab:CreateSection({ name = "Notifications & Reports" })
    WebTab:CreateToggle({ name = "Notify Rare Catches", flag = "WebhookRareCatches", value = true, callback = function(v) State.Webhook.NotifyRareCatches = v end })
    WebTab:CreateToggle({ name = "Notify Primordial Teleports", flag = "WebhookPrimordial", value = true, callback = function(v) State.Webhook.NotifyPrimordial = v end })
    WebTab:CreateToggle({ name = "Notify Galatama & Crystals", flag = "WebhookGalatamaMagnet", value = true, callback = function(v) State.Webhook.NotifyGalatamaMagnet = v end })
    WebTab:CreateToggle({ name = "Notify Quests, Event & Maze", flag = "WebhookQuests", value = true, callback = function(v) State.Quests.NotifyWebhook = v end })
    WebTab:CreateToggle({ name = "Notify Connect / Disconnect", flag = "WebhookConnections", value = true, callback = function(v) State.Webhook.NotifyConnections = v end })
    WebTab:CreateToggle({ name = "Alert on Pause / Fails / Pyro / AFK", flag = "WebhookAlerts", value = true, callback = function(v) State.Webhook.AlertOnIssues = v end })
    WebTab:CreateToggle({
        name = "Periodic Stats Summary",
        flag = "WebhookPeriodicReport",
        value = true,
        callback = function(v)
            State.Webhook.PeriodicReport = v
            if v then State.Webhook.LastReportAt = os.clock() end
            Engine.updateLoop()
        end,
    })
    WebTab:CreateSlider({ name = "Summary Interval", range = { 5, 60 }, increment = 5, value = 15, suffix = "m", flag = "WebhookIntervalMinutes", callback = function(v) State.Webhook.IntervalMinutes = v end })
end

do
    local PerfTab = UI.Window:CreateTab({ name = "Performance" })
    PerfTab:CreateSection({ name = "Stealth Teleport & Disguise" })
    PerfTab:CreateToggle({
        name = "Strip Char Animations on TP",
        flag = "StripAnimOnTp",
        value = true,
        callback = function(v)
            State.Perf.StripAnimOnTp = v
            if not v then Perf.restoreCharAnimate() end
        end,
    })
    PerfTab:CreateToggle({ name = "Morph Random Server Avatar on TP", flag = "MorphAvatarOnTp", value = true, callback = function(v) State.Perf.MorphOnTp = v end })
    PerfTab:CreateButton({
        name = "Morph to Random Player Now",
        callback = function()
            task.spawn(function()
                Util.waitIdleCast()
                local hadRod = RodSys.unequip()
                if hadRod then task.wait(0.1) end
                if not Util.morphRandomServerAvatar(true) and UI.Window then
                    UI.Window:Notify({ title = "Avatar Disguise", content = "No other players or ChangeAvatar busy.", duration = 3 })
                end
                if hadRod and RodSys.canAutoEquip() then task.delay(0.25, RodSys.equip) end
            end)
        end,
    })
    div(PerfTab)
    PerfTab:CreateSection({ name = "Graphics & Audio" })
    PerfTab:CreateDropdown({
        name = "Startup Music Genre",
        options = CONST.MUSIC_GENRES,
        value = State.Perf.MusicGenre,
        flag = "StartupMusicGenre",
        callback = function(sel)
            if type(sel) == "table" then sel = sel[1] end
            Perf.setMusicGenre(sel, true)
        end,
    })
    PerfTab:CreateToggle({
        name = "Auto-Bypass Loading Screen",
        flag = "AutoDismissLoading",
        value = true,
        callback = function(v)
            State.Perf.AutoDismissLoading = v
            if v and PlayerGui then
                local lg = PlayerGui:FindFirstChild("LemonadeLoadingScreen")
                if lg then State.Perf.LoadingHandled = false; Perf.handleLoadingScreen(lg) end
            end
        end,
    })
    PerfTab:CreateToggle({
        name = "Max FPS Mode",
        flag = "LowestGraphicsMode",
        value = true,
        callback = function(v)
            State.Perf.LowestGraphics = v
            Perf.applyLowestGraphics()
        end,
    })
    PerfTab:CreateToggle({
        name = "Mute Game Fish Sounds",
        flag = "MuteFishSounds",
        value = true,
        callback = function(v)
            State.Perf.MuteFishSounds = v
            Perf.applySoundMute()
        end,
    })
    PerfTab:CreateToggle({ name = "Disable Cutscenes & FX", flag = "DisableCutscenesFX", value = true, callback = Perf.applyCutsceneBlocker })
    PerfTab:CreateToggle({
        name = "Hide Catch Toast UI (Max FPS)",
        flag = "HideCatchToastUI",
        value = false,
        callback = function(v)
            State.Perf.HideCatchToast = v
            Perf.applyCatchToastVisibility()
        end,
    })
    PerfTab:CreateToggle({
        name = "Auto Close Popups & Eggs",
        flag = "AutoCloseLevelUp",
        value = true,
        callback = function(v)
            State.EnabledAutoClosePopups = v
            if v and PlayerGui then
                for modalName, _ in pairs(CONST.MODAL_POPUP_GUIS) do
                    local mg = PlayerGui:FindFirstChild(modalName)
                    if mg then Reel.closeModalPopup(mg) end
                end
                local eggGui = PlayerGui:FindFirstChild("PetEggGui")
                if eggGui then Reel.bindPetEggGui(eggGui) end
            end
        end,
    })
    PerfTab:CreateToggle({
        name = "Battery Saver (No 3D Render)",
        flag = "BatterySaver",
        value = false,
        callback = function(v)
            State.LowPowerMode = v
            pcall(Svc.RunService.Set3dRenderingEnabled, Svc.RunService, not v)
        end,
    })
    div(PerfTab)
    PerfTab:CreateSection({ name = "Overnight Watchdog & Recovery" })
    PerfTab:CreateToggle({ name = "Escape AFK Server", flag = "EscapeAfkServer", value = true, callback = function(v) State.Perf.EscapeAfkServer = v end })
    PerfTab:CreateToggle({ name = "Standalone Auto-Rejoin", flag = "StandaloneAutoRejoin", value = true, callback = function(v) State.Perf.StandaloneAutoRejoin = v end })
end

if PlayerGui then
    Binder.cacheUI()
    table.insert(Conns.Global, PlayerGui.ChildAdded:Connect(function(c)
        local guiName: string = c.Name
        if guiName == "LemonadeLoadingScreen" then
            State.Perf.LoadingHandled = false
            Perf.handleLoadingScreen(c)
        elseif guiName == "FishingGui" then
            task.wait()
            Binder.cacheUI()
        elseif guiName == "FishingNotifications" then
            task.defer(Perf.applyCatchToastVisibility)
        elseif CONST.MODAL_POPUP_GUIS[guiName] then
            task.defer(Reel.bindModalPopup, c)
        elseif guiName == "PetEggGui" then
            task.defer(Reel.bindPetEggGui, c)
        elseif guiName == "CelestraNotifUI" or guiName == "ThalvyraNotifUI" or guiName == "SoreKrakenNotifUI" or guiName == "FrosthydraNotifUI" then
            task.defer(Primordial.bindNotifUI, c)
        elseif (CONST.BLOCKED_FX_GUIS[guiName] or guiName == "AfkServerBanner") and State.Perf.DisableCutscenes then
            task.defer(Perf.hideOverlayGui, c)
            if guiName == "PrimordialCinema" or guiName == "SupremacyCinema" then
                task.defer(Perf.unbindCinemaSteps)
            end
        elseif guiName == "Backpack" then
            Cache.RodContent, Cache.ItemsFrame = nil, nil
        end
    end))
    table.insert(Conns.Global, PlayerGui.ChildRemoved:Connect(function(c)
        if c.Name == "LemonadeLoadingScreen" then
            task.delay(0.3, function()
                Perf.setMusicGenre(State.Perf.MusicGenre, false)
                Perf.applySoundMute()
                if State.Perf.LowestGraphics then Perf.applyLowestGraphics() end
                Water.refresh(false, true)
                Coordinator.evaluate()
            end)
        elseif c.Name == "FishingGui" then
            Cache.FishingGui = nil
        elseif c.Name == "Backpack" then
            Cache.RodContent, Cache.ItemsFrame = nil, nil
        end
    end))
end

table.insert(Conns.Global, Svc.Players.PlayerRemoving:Connect(function(plr)
    State.Social.LikeCooldowns[plr.UserId] = nil
end))

Conns.QuestPlaytime = LocalPlayer:GetAttributeChangedSignal("QuestClaimable"):Connect(function()
    if State.Quests.Mode ~= "Disabled" and (tonumber(LocalPlayer:GetAttribute("QuestClaimable")) or 0) > 0 then
        task.spawn(Quests.checkPlaytime)
    end
end)
Conns.QuestWeekly = LocalPlayer:GetAttributeChangedSignal("QuestWeeklyClaimable"):Connect(function()
    if State.Quests.Mode ~= "Disabled" and (tonumber(LocalPlayer:GetAttribute("QuestWeeklyClaimable")) or 0) > 0 then
        task.spawn(Quests.checkWeekly)
    end
end)
Conns.QuestAdv = LocalPlayer:GetAttributeChangedSignal("QuestAdvClaimable"):Connect(function()
    if State.Quests.AutoAdventure and State.Quests.Mode == "Auto-Claim & Notify" and (tonumber(LocalPlayer:GetAttribute("QuestAdvClaimable")) or 0) > 0 then
        task.spawn(Quests.checkAdventure)
    end
end)
Conns.EventClaimable = LocalPlayer:GetAttributeChangedSignal("EventClaimable"):Connect(function()
    if State.Quests.AutoSakuraEvent and State.Quests.Mode ~= "Disabled" and (tonumber(LocalPlayer:GetAttribute("EventClaimable")) or 0) > 0 then
        task.spawn(Quests.checkSakuraEvent)
    end
end)
Conns.InAfkServer = LocalPlayer:GetAttributeChangedSignal("InAfkServer"):Connect(Binder.onAfkServerChanged)
Binder.onAfkServerChanged()

Conns.MagnetLevel = LocalPlayer:GetAttributeChangedSignal("MagnetLevel"):Connect(function()
    if State.Magnet.AutoUpgrade then
        State.Magnet.UpgradeCooldownUntil = 0
        task.delay(0.6, Magnet.evaluateUpgrade)
    end
end)
Conns.GalaState = Svc.ReplicatedStorage:GetAttributeChangedSignal("GalaState"):Connect(function()
    if Svc.ReplicatedStorage:GetAttribute("GalaState") ~= "Live" then
        State.Galatama.Players, State.Galatama.LastBoardAt, State.Galatama.MyRank, State.Galatama.MyScore, State.Galatama.MyCatches = 0, 0, nil, nil, 0
    end
    if State.Galatama.Enabled then
        task.defer(Coordinator.evaluate)
    end
end)

table.insert(Conns.Global, Svc.Gui.ErrorMessageChanged:Connect(function(errMsg)
    if errMsg and errMsg ~= "" then
        Webhook.alert("Disconnected from Server", tostring(errMsg), CONST.RARITY_COLORS.Alert, true)
        if State.Perf.StandaloneAutoRejoin and not envGlobal._SaujanaLoaderActive and not State.Perf.IsRejoining then
            task.delay(3.5, Util.triggerRejoin)
        end
    end
end))

if LocalPlayer.Character then
    task.spawn(Binder.bindCharacter, LocalPlayer.Character)
end
table.insert(Conns.Global, LocalPlayer.CharacterAdded:Connect(Binder.bindCharacter))

task.spawn(function()
    local attempts = 0
    while not Binder.resolveRemotes() do
        attempts += 1
        task.wait(attempts <= 25 and 0.25 or 1)
    end
    Binder.resolveAllConfigs()
    Monitor.refreshState()
    Coffee.cacheFellicia()
    Maze.cacheHoneymoon()
    if State.Perf.DisableCutscenes then Perf.suppressFxConnections(Remotes.Fx) end
    if Remotes.SetAuto and Remotes.SetAuto.Parent then
        pcall(Remotes.SetAuto.InvokeServer, Remotes.SetAuto, false)
    end
    if State.AutoFavoriteRarity ~= "Off" then
        Reel.syncServerAutoFav()
    end
    task.spawn(function()
        for _ = 1, 20 do
            Binder.resolveRemotes()
            Binder.resolveAllConfigs()
            if Binder.allRemotesReady() then break end
            task.wait(1)
        end
        Monitor.refreshState()
        Coffee.cacheFellicia()
        Maze.cacheHoneymoon()
        if State.Perf.DisableCutscenes then Perf.suppressFxConnections(Remotes.Fx) end
        Quests.evaluateAll(true)
        if State.Magnet.AutoUpgrade then Magnet.evaluateUpgrade() end
        if State.Social.AutoLikeProfiles then Extras.checkProfileLikes() end
        Extras.checkForgeReadiness(false)
        if State.Extras.AutoAqualith then Extras.checkAqualith() end
    end)
end)

Engine.updateLoop()

for _, pair in ipairs({
    { UI.AutoCastToggle, true },
    { UI.FastSafeReelToggle, true },
    { UI.AutoEquipBaitToggle, true },
    { UI.GalatamaToggle, true },
    { UI.CheckUnlocksToggle, true },
    { UI.AutoUpgradeMagnetToggle, true },
    { UI.CrystalStandbyToggle, State.Magnet.CrystalHollowStandby },
    { UI.AutoLikeToggle, true },
    { UI.ReturnHomeToggle, false },
    { UI.AutoDailyMazeToggle, true },
    { UI.AutoAqualithToggle, true },
}) do
    if pair[1] and pair[1].Set then pair[1]:Set(pair[2]) end
end

task.delay(1.35, function()
    if UI.Window and State.Monitor.Active then
        if type(UI.Window.ToggleMinimise) == "function" then pcall(UI.Window.ToggleMinimise, UI.Window)
        elseif type(UI.Window.Hide) == "function" then pcall(UI.Window.Hide, UI.Window) end
    end
end)

task.delay(2.5, function()
    if not State.Monitor.Active then return end
    local okInit, _, _, _, initXp = pcall(Monitor.readLevelXp)
    if okInit and initXp then State.Monitor.StartObservedXp = initXp end
    Binder.onAfkServerChanged()
    Util.updateStatusTag()
    Water.refresh(false, true)
    Perf.applySoundMute()
    if State.Perf.LowestGraphics then Perf.applyLowestGraphics() end
    if State.Perf.DisableCutscenes then Perf.applyCutsceneBlocker(true) end
    Perf.applyCatchToastVisibility()
    Coordinator.evaluate()
    if State.Magnet.AutoUpgrade then Magnet.evaluateUpgrade() end
    if State.Coffee.Enabled then Coffee.prepareOrEvaluate(false) end
    if State.Social.AutoLikeProfiles then Extras.checkProfileLikes() end
    Quests.evaluateAll(true)
    Webhook.connected()
end)

task.defer(function()
    pcall(UI.Window.Notify, UI.Window, {
        title = "Saujana Hub v" .. SCRIPT_VERSION,
        content = "Ready | Type-Safe + Instant Sell + Primordial First + AutoMaze/Aqualith ON",
        duration = 4,
    })
end)
