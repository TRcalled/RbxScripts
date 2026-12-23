--!strict
if not game:IsLoaded() then
	game.Loaded:Wait()
end

local G: { [string]: any } = _G

if type(G._FPSBoosterCleanup) == "function" then
	pcall(G._FPSBoosterCleanup, false)
end

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local StarterGui = game:GetService("StarterGui")
local MaterialService = game:GetService("MaterialService")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

-- Narrow external stubs for properties/methods omitted in strict definitions
local wsAny: any = Workspace
local matSvcAny: any = MaterialService
local rsAny: any = RunService

local ME = Players.LocalPlayer
while not ME do
	task.wait()
	ME = Players.LocalPlayer
end

type MaterialMapBackup = {
	ColorMap: string,
	NormalMap: string,
	MetalnessMap: string,
	RoughnessMap: string,
}

type OrigEnv = {
	lightingRef: Instance,
	placeId: number,
	jobId: string,
	fpsCap: number?,
	QualityLevel: Enum.QualityLevel?,
	EditQualityLevel: Enum.QualityLevel?,
	MeshPartDetailLevel: Enum.MeshPartDetailLevel?,
	EagerBulkExecution: boolean?,
	SavedQualityLevel: Enum.SavedQualitySetting?,
	GraphicsQualityLevel: number?,
	ReducedMotion: boolean?,
	GlobalShadows: boolean?,
	ShadowSoftness: number?,
	EnvironmentDiffuseScale: number?,
	EnvironmentSpecularScale: number?,
	FogStart: number?,
	FogEnd: number?,
	Technology: Enum.Technology?,
	WaterWaveSize: number?,
	WaterWaveSpeed: number?,
	WaterReflectance: number?,
	WaterTransparency: number?,
	Decoration: boolean?,
	WorkspaceLOD: Enum.ModelLevelOfDetail?,
	ClientAnimatorThrottling: Enum.ClientAnimatorThrottlingMode?,
	InterpolationThrottling: Enum.InterpolationThrottlingMode?,
	Use2022Materials: boolean?,
	fflags: { [string]: string },
	materialVariants: { [MaterialVariant]: MaterialMapBackup }?,
}

local hasSetHidden = type(sethiddenproperty) == "function"
local hasGetHidden = type(gethiddenproperty) == "function"
local hasSetFpsCap = type(setfpscap) == "function"
local hasGetFpsCap = type(getfpscap) == "function"
local hasSetFFlag = type(setfflag) == "function"
local hasGetFFlag = type(getfflag) == "function"
local hasGetNil = type(getnilinstances) == "function"

local function def(tbl: any, defaults: { [string]: any }): { [string]: any }
	local out: { [string]: any } = if type(tbl) == "table" then tbl else {}
	for k, v in pairs(defaults) do
		if out[k] == nil then
			out[k] = v
		end
	end
	return out
end

if type(G.Ignore) ~= "table" then
	G.Ignore = {}
end
if G.SendNotifications == nil then
	G.SendNotifications = true
end
if G.ConsoleLogs == nil then
	G.ConsoleLogs = false
end
if type(G.Settings) ~= "table" then
	G.Settings = {}
end

local Settings: { [string]: any } = G.Settings
local PlayersCfg = def(Settings.Players, {
	["Ignore Me"] = true,
	["Ignore Others"] = true, -- Keeps fighters/enemies visible in PvP games
	["Ignore Tools"] = true,
	["Hide Others"] = false, -- Opt-in only for non-PvP / AFK potato mode
})
local MeshesCfg = def(Settings.Meshes, {
	NoMesh = false, -- Safe default: strips textures without erasing geometry
	NoTexture = true,
	Destroy = false,
})
local MeshPartsCfg = def(Settings.MeshParts, {
	LowerQuality = true,
	Invisible = false,
	NoTexture = true,
	NoMesh = false,
	Destroy = false,
})
local ImagesCfg = def(Settings.Images, {
	Invisible = true,
	Destroy = false, -- Disable in-place; destroying breaks VFX scripts that reuse Decals
})
local TextLabelsCfg = def(Settings.TextLabels, {
	LowerQuality = true,
	Invisible = false, -- Keeps healthbars, combos, and world signs readable
	Destroy = false,
})
local ExplosionsCfg = def(Settings.Explosions, {
	Smaller = false,
	Invisible = true,
	Destroy = false,
})
local ParticlesCfg = def(Settings.Particles, {
	Invisible = true,
	Destroy = false, -- Disable in-place; destroying breaks :Emit() scripts & spikes CPU
})
local OtherCfg = def(Settings.Other, {
	["FPS Cap"] = true,
	["Target FPS"] = 240,
	["No Shadows"] = true,
	["No Lights"] = true,
	["No Clothes"] = false, -- Keeps readable character outfits by default
	["No PBR"] = true, -- Clears PBR maps in-place without destroying SurfaceAppearance
	["No Camera Effects"] = true, -- Disables PostEffects in-place so cutscenes don't error
	["Low Water Graphics"] = true,
	["Low Rendering"] = true,
	["Low Quality Parts"] = true,
	["Low Quality Models"] = true, -- Only applies StreamingMesh on StreamingEnabled maps
	["Throttle Animations"] = false, -- Opt-in for crowd/sim games; off keeps PvP crisp
	["Hide World Parts"] = false,
	["Disable World UI"] = false, -- Keeps overhead HP bars, gauges, prompts intact
	["Mute World Sounds"] = false,
	["No 3D Rendering"] = false,
	["Reset Materials"] = true,
	["Ignore Lighting Assets"] = true, -- Leaves Part/Accessory templates stored in Lighting alone
	["FFlag Boost"] = false, -- Opt-in for weak GPUs; off avoids runtime FFlag spikes across games
	["Skip Mips"] = 4, -- Used only when FFlag Boost = true (0 disables, 4 = balanced, 8 = ultra low-res)
	ClearNilInstances = false, -- Safe default: avoids destroying Lua-cached templates
	["Restore On Cleanup"] = true,
})

Settings.Players = PlayersCfg
Settings.Meshes = MeshesCfg
Settings.MeshParts = MeshPartsCfg
Settings.Images = ImagesCfg
Settings.TextLabels = TextLabelsCfg
Settings.Explosions = ExplosionsCfg
Settings.Particles = ParticlesCfg
Settings.Other = OtherCfg

-- Flat immutable config snapshot (eliminates hash lookups inside hot loops)
local CFG_IGNORE_ME: boolean = PlayersCfg["Ignore Me"] == true
local CFG_IGNORE_OTHERS: boolean = PlayersCfg["Ignore Others"] == true
local CFG_IGNORE_TOOLS: boolean = PlayersCfg["Ignore Tools"] == true
local CFG_HIDE_OTHERS: boolean = PlayersCfg["Hide Others"] == true
local CFG_NEED_PLAYER_CHECK: boolean = CFG_IGNORE_ME or CFG_IGNORE_OTHERS or CFG_HIDE_OTHERS

local CFG_MESH_NO_MESH: boolean = MeshesCfg.NoMesh == true
local CFG_MESH_NO_TEX: boolean = MeshesCfg.NoTexture == true
local CFG_MESH_DESTROY: boolean = MeshesCfg.Destroy == true

local CFG_MP_LOWER_Q: boolean = MeshPartsCfg.LowerQuality == true
local CFG_MP_INVIS: boolean = MeshPartsCfg.Invisible == true
local CFG_MP_NO_TEX: boolean = MeshPartsCfg.NoTexture == true
local CFG_MP_NO_MESH: boolean = MeshPartsCfg.NoMesh == true
local CFG_MP_DESTROY: boolean = MeshPartsCfg.Destroy == true

local CFG_IMG_INVIS: boolean = ImagesCfg.Invisible == true
local CFG_IMG_DESTROY: boolean = ImagesCfg.Destroy == true

local CFG_TXT_LOWER_Q: boolean = TextLabelsCfg.LowerQuality == true
local CFG_TXT_INVIS: boolean = TextLabelsCfg.Invisible == true
local CFG_TXT_DESTROY: boolean = TextLabelsCfg.Destroy == true

local CFG_EXP_SMALLER: boolean = ExplosionsCfg.Smaller == true
local CFG_EXP_INVIS: boolean = ExplosionsCfg.Invisible == true
local CFG_EXP_DESTROY: boolean = ExplosionsCfg.Destroy == true

local CFG_PART_INVIS: boolean = ParticlesCfg.Invisible == true
local CFG_PART_DESTROY: boolean = ParticlesCfg.Destroy == true

local CFG_FPS_CAP: boolean = OtherCfg["FPS Cap"] == true
local CFG_TARGET_FPS: number = math.clamp(math.floor(tonumber(OtherCfg["Target FPS"]) or 240), 30, 2000)
local CFG_NO_SHADOWS: boolean = OtherCfg["No Shadows"] == true
local CFG_NO_LIGHTS: boolean = OtherCfg["No Lights"] == true
local CFG_NO_CLOTHES: boolean = OtherCfg["No Clothes"] == true
local CFG_NO_PBR: boolean = OtherCfg["No PBR"] == true
local CFG_NO_CAM_FX: boolean = OtherCfg["No Camera Effects"] == true
local CFG_LOW_WATER: boolean = OtherCfg["Low Water Graphics"] == true
local CFG_LOW_RENDER: boolean = OtherCfg["Low Rendering"] == true
local CFG_LOW_PARTS: boolean = OtherCfg["Low Quality Parts"] == true
local CFG_LOW_MODELS: boolean = OtherCfg["Low Quality Models"] == true
local CFG_THROTTLE_ANIM: boolean = OtherCfg["Throttle Animations"] == true
local CFG_HIDE_WORLD: boolean = OtherCfg["Hide World Parts"] == true
local CFG_DISABLE_WORLD_UI: boolean = OtherCfg["Disable World UI"] == true
local CFG_MUTE_SOUNDS: boolean = OtherCfg["Mute World Sounds"] == true
local CFG_NO_3D: boolean = OtherCfg["No 3D Rendering"] == true
local CFG_RESET_MATS: boolean = OtherCfg["Reset Materials"] == true
local CFG_IGNORE_LIGHTING_ASSETS: boolean = OtherCfg["Ignore Lighting Assets"] == true
local CFG_FFLAG_BOOST: boolean = OtherCfg["FFlag Boost"] == true
local CFG_SKIP_MIPS: number = math.max(0, math.floor(tonumber(OtherCfg["Skip Mips"]) or 0))
local CFG_CLEAR_NIL: boolean = OtherCfg.ClearNilInstances == true
local CFG_RESTORE_ON_CLEANUP: boolean = OtherCfg["Restore On Cleanup"] == true

local IS_STREAMING: boolean = Workspace.StreamingEnabled == true

local ParticleClasses: { [string]: boolean } = {
	ParticleEmitter = true,
	Trail = true,
	Beam = true,
	Smoke = true,
	Fire = true,
	Sparkles = true,
	Highlight = true,
	SelectionBox = true,
	SelectionSphere = true,
}

local LightClasses: { [string]: boolean } = {
	PointLight = true,
	SpotLight = true,
	SurfaceLight = true,
}

local LightingOnlyClasses: { [string]: boolean } = {
	Atmosphere = true,
	Clouds = true,
	Sky = true,
	BloomEffect = true,
	BlurEffect = true,
	ColorCorrectionEffect = true,
	SunRaysEffect = true,
	DepthOfFieldEffect = true,
	PointLight = true,
	SpotLight = true,
	SurfaceLight = true,
}

local PostEffectClasses: { [string]: boolean } = {
	BloomEffect = true,
	BlurEffect = true,
	ColorCorrectionEffect = true,
	SunRaysEffect = true,
	DepthOfFieldEffect = true,
}

local BasePartClasses: { [string]: boolean } = {
	Part = true,
	WedgePart = true,
	CornerWedgePart = true,
	TrussPart = true,
	Seat = true,
	VehicleSeat = true,
	SpawnLocation = true,
	UnionOperation = true,
	IntersectOperation = true,
	NegateOperation = true,
	PartOperation = true,
}

local NilSafeDestroyClasses: { [string]: boolean } = {
	ParticleEmitter = true,
	Trail = true,
	Beam = true,
	Smoke = true,
	Fire = true,
	Sparkles = true,
	Explosion = true,
	Decal = true,
	Texture = true,
	ShirtGraphic = true,
	SurfaceAppearance = true,
	Highlight = true,
	PointLight = true,
	SpotLight = true,
	SurfaceLight = true,
	BloomEffect = true,
	BlurEffect = true,
	ColorCorrectionEffect = true,
	SunRaysEffect = true,
	DepthOfFieldEffect = true,
}

-- O(1) dynamic class allowlist: ignores Attachments, Values, Welds, Constraints, Animations, etc.
-- BEFORE doing ancestor walks, queueing, or pcall.
local ActiveClasses: { [string]: boolean } = {}

if CFG_NO_PBR or CFG_MP_NO_TEX then
	ActiveClasses.SurfaceAppearance = true
end
if CFG_MP_LOWER_Q or CFG_LOW_PARTS or CFG_MP_NO_TEX or CFG_MP_NO_MESH or CFG_MP_INVIS or CFG_HIDE_WORLD or CFG_MP_DESTROY or CFG_HIDE_OTHERS then
	ActiveClasses.MeshPart = true
end
if CFG_LOW_PARTS or CFG_HIDE_WORLD or CFG_HIDE_OTHERS then
	for cn in pairs(BasePartClasses) do
		ActiveClasses[cn] = true
	end
end
if CFG_MESH_NO_MESH or CFG_MESH_NO_TEX or CFG_MESH_DESTROY then
	ActiveClasses.SpecialMesh = true
	ActiveClasses.FileMesh = true
	if CFG_MESH_DESTROY then
		ActiveClasses.BlockMesh = true
		ActiveClasses.CylinderMesh = true
	end
end
if CFG_IMG_INVIS or CFG_IMG_DESTROY or CFG_HIDE_OTHERS then
	ActiveClasses.Decal = true
	ActiveClasses.Texture = true
	if CFG_IMG_INVIS or CFG_IMG_DESTROY then
		ActiveClasses.ShirtGraphic = true
	end
end
if CFG_PART_INVIS or CFG_PART_DESTROY or CFG_HIDE_OTHERS then
	for cn in pairs(ParticleClasses) do
		ActiveClasses[cn] = true
	end
	if CFG_PART_INVIS then
		ActiveClasses.ForceField = true
	end
end
if CFG_NO_LIGHTS or CFG_NO_SHADOWS then
	for cn in pairs(LightClasses) do
		ActiveClasses[cn] = true
	end
end
if CFG_NO_CAM_FX then
	for cn in pairs(PostEffectClasses) do
		ActiveClasses[cn] = true
	end
	ActiveClasses.Atmosphere = true
	ActiveClasses.Clouds = true
	ActiveClasses.Sky = true
end
if CFG_EXP_SMALLER or CFG_EXP_INVIS or CFG_EXP_DESTROY then
	ActiveClasses.Explosion = true
end
if CFG_NO_CLOTHES then
	ActiveClasses.Shirt = true
	ActiveClasses.Pants = true
	ActiveClasses.CharacterMesh = true
	ActiveClasses.WrapLayer = true
	ActiveClasses.WrapTarget = true
end
if CFG_DISABLE_WORLD_UI or CFG_HIDE_OTHERS then
	ActiveClasses.BillboardGui = true
	ActiveClasses.SurfaceGui = true
	ActiveClasses.AdGui = true
	if CFG_DISABLE_WORLD_UI then
		ActiveClasses.ViewportFrame = true
		ActiveClasses.VideoFrame = true
	end
end
if CFG_TXT_LOWER_Q or CFG_TXT_INVIS or CFG_TXT_DESTROY then
	ActiveClasses.TextLabel = true
end
if CFG_LOW_MODELS and IS_STREAMING then
	ActiveClasses.Model = true
end
if CFG_MUTE_SOUNDS then
	ActiveClasses.Sound = true
end

-- Opt-in FFlags (applied only when Other["FFlag Boost"] = true)
local ManagedFFlags: { string } = {
	"FIntDebugTextureManagerSkipMips",
	"DFIntCSGLevelOfDetailSwitchingDistance",
	"DFIntCSGLevelOfDetailSwitchingDistanceL12",
	"DFIntCSGLevelOfDetailSwitchingDistanceL23",
	"DFIntCSGLevelOfDetailSwitchingDistanceL34",
	"FIntRenderLocalLightUpdatesMax",
	"FIntRenderLocalLightUpdatesMin",
	"FIntFRMMaxGrassDistance",
	"FIntFRMMinGrassDistance",
	"FFlagDebugSkyGray",
}

-- Always healed back to safe engine defaults in case an older booster left them enabled
-- (process-global FFlags survive teleports/rejoins within the same Roblox window).
local SafeResetFFlags: { [string]: any } = {
	FIntDebugForceMSAASamples = 0,
	FFlagFastGPULightCulling3 = false,
	FFlagRenderGpuTextureCompressor = false,
	DFIntDebugFRMQualityLevelOverride = 0,
	FIntDebugFRMQualityLevelOverride = 0,
	DFIntDebugDynamicRenderKiloPixels = -1,
}

local IgnoreLookup: { [Instance]: boolean } = {}
local hasCustomIgnore = false
for _, v in ipairs(G.Ignore) do
	if typeof(v) == "Instance" then
		IgnoreLookup[v] = true
		hasCustomIgnore = true
	end
end

-- Hoisted zero-allocation helper functions with dirty-checks (avoids redundant property invalidations)
local function destroyInst(inst: Instance)
	inst:Destroy()
end

local function setHiddenProp(inst: Instance, prop: string, val: any)
	sethiddenproperty(inst, prop, val)
end

local function setTerrainDecoration(terrain: Terrain, val: boolean)
	if hasSetHidden then
		sethiddenproperty(terrain, "Decoration", val)
	else
		(terrain :: any).Decoration = val
	end
end

local function setLightingTechnology(tech: Enum.Technology)
	if hasSetHidden then
		sethiddenproperty(Lighting, "Technology", tech)
	end
end

local function setFileMeshProps(mesh: FileMesh)
	if CFG_MESH_NO_MESH and mesh.MeshId ~= "" then
		mesh.MeshId = ""
	end
	if CFG_MESH_NO_TEX and mesh.TextureId ~= "" then
		mesh.TextureId = ""
	end
end

local function clearSurfaceAppearance(sa: SurfaceAppearance)
	if sa.ColorMap ~= "" then sa.ColorMap = "" end
	if sa.NormalMap ~= "" then sa.NormalMap = "" end
	if sa.MetalnessMap ~= "" then sa.MetalnessMap = "" end
	if sa.RoughnessMap ~= "" then sa.RoughnessMap = "" end
end

local function setDecalHidden(decal: Decal)
	if decal.Transparency ~= 1 then
		decal.Transparency = 1
	end
end

local function clearShirtGraphic(sg: ShirtGraphic)
	if sg.Graphic ~= "" then
		sg.Graphic = ""
	end
end

local function disableParticle(inst: Instance, isEmitter: boolean, clearExisting: boolean)
	local a: any = inst
	if a.Enabled then
		a.Enabled = false
	end
	if isEmitter then
		local emitter = inst :: ParticleEmitter
		if emitter.Rate ~= 0 then
			emitter.Rate = 0
		end
		if clearExisting then
			emitter:Clear()
		end
	end
end

local function setForceFieldHidden(ff: ForceField)
	if ff.Visible then
		ff.Visible = false
	end
end

local function optimizeLight(light: Light)
	if light.Shadows then
		light.Shadows = false
	end
	if CFG_NO_LIGHTS then
		if light.Enabled then
			light.Enabled = false
		end
		if light:IsA("PointLight") then
			if light.Range ~= 0 then light.Range = 0 end
		elseif light:IsA("SpotLight") then
			if light.Range ~= 0 then light.Range = 0 end
		end
		if light.Brightness ~= 0 then
			light.Brightness = 0
		end
	end
end

local function disablePostEffect(pe: PostEffect)
	if pe.Enabled then
		pe.Enabled = false
	end
end

local function clearAtmosphere(atmo: Atmosphere)
	if atmo.Density ~= 0 then atmo.Density = 0 end
	if atmo.Offset ~= 0 then atmo.Offset = 0 end
	if atmo.Glare ~= 0 then atmo.Glare = 0 end
	if atmo.Haze ~= 0 then atmo.Haze = 0 end
end

local function clearClouds(clouds: Clouds)
	if clouds.Enabled then clouds.Enabled = false end
	if clouds.Cover ~= 0 then clouds.Cover = 0 end
	if clouds.Density ~= 0 then clouds.Density = 0 end
end

local function clearSky(sky: Sky)
	if sky.CelestialBodiesShown then sky.CelestialBodiesShown = false end
	if sky.StarCount ~= 0 then sky.StarCount = 0 end
	if sky.SkyboxBk ~= "" then sky.SkyboxBk = "" end
	if sky.SkyboxDn ~= "" then sky.SkyboxDn = "" end
	if sky.SkyboxFt ~= "" then sky.SkyboxFt = "" end
	if sky.SkyboxLf ~= "" then sky.SkyboxLf = "" end
	if sky.SkyboxRt ~= "" then sky.SkyboxRt = "" end
	if sky.SkyboxUp ~= "" then sky.SkyboxUp = "" end
	if sky.SunTextureId ~= "" then sky.SunTextureId = "" end
	if sky.MoonTextureId ~= "" then sky.MoonTextureId = "" end
end

local function optimizeExplosion(exp: Explosion)
	if CFG_EXP_SMALLER then
		exp.BlastPressure = 1
		exp.BlastRadius = 1
	end
	if CFG_EXP_INVIS and exp.Visible then
		exp.Visible = false
	end
end

local function applyMeshPartLowQ(mp: MeshPart, setPerfLOD: boolean)
	if mp.Material ~= Enum.Material.SmoothPlastic then
		mp.Material = Enum.Material.SmoothPlastic
	end
	if mp.MaterialVariant ~= "" then
		mp.MaterialVariant = ""
	end
	if mp.Reflectance ~= 0 then
		mp.Reflectance = 0
	end
	if mp.CastShadow then
		mp.CastShadow = false
	end
	if setPerfLOD and mp.RenderFidelity ~= Enum.RenderFidelity.Performance then
		mp.RenderFidelity = Enum.RenderFidelity.Performance
	end
end

local function clearMeshPartTex(mp: MeshPart)
	if mp.TextureID ~= "" then
		mp.TextureID = ""
	end
end

local function applyBasePartLowQ(bp: BasePart)
	if bp.Material ~= Enum.Material.SmoothPlastic then
		bp.Material = Enum.Material.SmoothPlastic
	end
	if bp.MaterialVariant ~= "" then
		bp.MaterialVariant = ""
	end
	if bp.Reflectance ~= 0 then
		bp.Reflectance = 0
	end
	if bp.CastShadow then
		bp.CastShadow = false
	end
end

local function hideBasePart(bp: BasePart)
	if bp.LocalTransparencyModifier ~= 1 then
		bp.LocalTransparencyModifier = 1
	end
end

local function hideOtherPart(bp: BasePart)
	if bp.LocalTransparencyModifier ~= 1 then
		bp.LocalTransparencyModifier = 1
	end
	if bp.CastShadow then
		bp.CastShadow = false
	end
end

local function setLayerEnabled(lc: LayerCollector, enabled: boolean)
	if lc.Enabled ~= enabled then
		lc.Enabled = enabled
	end
end

local function disableWorldFrame(gui: GuiObject, isVideo: boolean)
	if gui.Visible then
		gui.Visible = false
	end
	if isVideo then
		local vf = gui :: VideoFrame
		if vf.Playing then
			vf.Playing = false
		end
	end
end

local function optimizeTextLabel(lbl: TextLabel)
	if CFG_TXT_LOWER_Q then
		if lbl.TextScaled then lbl.TextScaled = false end
		if lbl.RichText then lbl.RichText = false end
	end
	if CFG_TXT_INVIS and lbl.Visible then
		lbl.Visible = false
	end
end

local function setModelLOD(mdl: Model, lod: Enum.ModelLevelOfDetail)
	if mdl.LevelOfDetail ~= lod then
		mdl.LevelOfDetail = lod
	end
end

local function muteSound(snd: Sound)
	if snd.Volume ~= 0 then snd.Volume = 0 end
	if snd.IsPlaying then snd:Stop() end
end

local function setMaterialVariantMaps(mv: MaterialVariant, maps: MaterialMapBackup)
	mv.ColorMap = maps.ColorMap
	mv.NormalMap = maps.NormalMap
	mv.MetalnessMap = maps.MetalnessMap
	mv.RoughnessMap = maps.RoughnessMap
end

local function set3dRendering(enabled: boolean)
	rsAny:Set3dRenderingEnabled(enabled)
end

local EMPTY_MAPS: MaterialMapBackup = {
	ColorMap = "",
	NormalMap = "",
	MetalnessMap = "",
	RoughnessMap = "",
}

local function getUserGameSettings(): UserGameSettings?
	local ok, gs = pcall(function()
		return UserSettings():GetService("UserGameSettings")
	end)
	if ok then
		return gs :: UserGameSettings
	end
	return nil
end

-- Capture true pre-boost originals once per DataModel
local existingOrig = G._FPSBoosterOrigEnv :: OrigEnv?
local OrigEnv: OrigEnv
if existingOrig and existingOrig.lightingRef == Lighting and existingOrig.placeId == game.PlaceId and existingOrig.jobId == game.JobId then
	OrigEnv = existingOrig
	if not OrigEnv.materialVariants then
		OrigEnv.materialVariants = setmetatable({}, { __mode = "k" }) :: any
	end
else
	local r = settings().Rendering
	local gs = getUserGameSettings()
	local terrain = Workspace:FindFirstChildOfClass("Terrain")
	local orig: OrigEnv = {
		lightingRef = Lighting,
		placeId = game.PlaceId,
		jobId = game.JobId,
		fflags = {},
		materialVariants = setmetatable({}, { __mode = "k" }) :: any,
	}

	if hasGetFpsCap then
		local okCap, cap = pcall(getfpscap)
		if okCap and type(cap) == "number" and cap > 0 and cap <= 2000 then
			orig.fpsCap = math.floor(cap + 0.5)
		else
			orig.fpsCap = 60
		end
	end

	orig.QualityLevel = r.QualityLevel
	orig.EditQualityLevel = r.EditQualityLevel
	orig.MeshPartDetailLevel = r.MeshPartDetailLevel
	orig.EagerBulkExecution = r.EagerBulkExecution

	if gs then
		pcall(function()
			orig.SavedQualityLevel = gs.SavedQualityLevel
			orig.GraphicsQualityLevel = (gs :: any).GraphicsQualityLevel
			orig.ReducedMotion = (gs :: any).ReducedMotion
		end)
	end

	orig.GlobalShadows = Lighting.GlobalShadows
	orig.ShadowSoftness = Lighting.ShadowSoftness
	orig.EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale
	orig.EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale
	orig.FogStart = Lighting.FogStart
	orig.FogEnd = Lighting.FogEnd
	if hasGetHidden then
		local okTech, tech = pcall(gethiddenproperty, Lighting, "Technology")
		if okTech and typeof(tech) == "EnumItem" then
			orig.Technology = tech :: Enum.Technology
		end
	end

	if terrain then
		orig.WaterWaveSize = terrain.WaterWaveSize
		orig.WaterWaveSpeed = terrain.WaterWaveSpeed
		orig.WaterReflectance = terrain.WaterReflectance
		orig.WaterTransparency = terrain.WaterTransparency
		if hasGetHidden then
			local okDec, dec = pcall(gethiddenproperty, terrain, "Decoration")
			if okDec and type(dec) == "boolean" then
				orig.Decoration = dec
			end
		end
	end

	orig.WorkspaceLOD = Workspace.LevelOfDetail
	pcall(function()
		orig.ClientAnimatorThrottling = Workspace.ClientAnimatorThrottling
		orig.InterpolationThrottling = wsAny.InterpolationThrottling
	end)
	orig.Use2022Materials = matSvcAny.Use2022Materials

	if hasGetFFlag then
		for _, flag in ipairs(ManagedFFlags) do
			local okF, val = pcall(getfflag, flag)
			if okF and type(val) == "string" then
				orig.fflags[flag] = val
			end
		end
	end

	OrigEnv = orig
	G._FPSBoosterOrigEnv = orig
end

local MaterialBackup = OrigEnv.materialVariants :: { [MaterialVariant]: MaterialMapBackup }

local function backupAndStripMaterialVariant(mv: MaterialVariant)
	if not MaterialBackup[mv] then
		local ok, backup = pcall(function(): MaterialMapBackup
			return {
				ColorMap = mv.ColorMap,
				NormalMap = mv.NormalMap,
				MetalnessMap = mv.MetalnessMap,
				RoughnessMap = mv.RoughnessMap,
			}
		end)
		if ok then
			MaterialBackup[mv] = backup
		end
	end
	pcall(setMaterialVariantMaps, mv, EMPTY_MAPS)
end

local function restoreMaterialVariants()
	for mv, maps in pairs(MaterialBackup) do
		if mv.Parent then
			pcall(setMaterialVariantMaps, mv, maps)
		end
	end
end

local function syncFFlags(desired: { [string]: any })
	if not hasSetFFlag then
		return
	end
	for flag, target in pairs(desired) do
		local targetStr = tostring(target)
		local current: string? = nil
		if hasGetFFlag then
			local okF, val = pcall(getfflag, flag)
			if okF and type(val) == "string" then
				current = val
			end
		end
		if current ~= targetStr then
			pcall(setfflag, flag, target)
		end
	end
end

local function restoreLighting()
	pcall(function()
		if OrigEnv.GlobalShadows ~= nil then Lighting.GlobalShadows = OrigEnv.GlobalShadows end
		if OrigEnv.ShadowSoftness ~= nil then Lighting.ShadowSoftness = OrigEnv.ShadowSoftness end
		if OrigEnv.EnvironmentDiffuseScale ~= nil then Lighting.EnvironmentDiffuseScale = OrigEnv.EnvironmentDiffuseScale end
		if OrigEnv.EnvironmentSpecularScale ~= nil then Lighting.EnvironmentSpecularScale = OrigEnv.EnvironmentSpecularScale end
		if OrigEnv.FogStart ~= nil then Lighting.FogStart = OrigEnv.FogStart end
		if OrigEnv.FogEnd ~= nil then Lighting.FogEnd = OrigEnv.FogEnd end
		if OrigEnv.Technology ~= nil then pcall(setLightingTechnology, OrigEnv.Technology) end
	end)
end

local function restoreTerrain()
	local terrain = Workspace:FindFirstChildOfClass("Terrain")
	if not terrain then
		return
	end
	pcall(function()
		if OrigEnv.WaterWaveSize ~= nil then terrain.WaterWaveSize = OrigEnv.WaterWaveSize end
		if OrigEnv.WaterWaveSpeed ~= nil then terrain.WaterWaveSpeed = OrigEnv.WaterWaveSpeed end
		if OrigEnv.WaterReflectance ~= nil then terrain.WaterReflectance = OrigEnv.WaterReflectance end
		if OrigEnv.WaterTransparency ~= nil then terrain.WaterTransparency = OrigEnv.WaterTransparency end
		if OrigEnv.Decoration ~= nil then pcall(setTerrainDecoration, terrain, OrigEnv.Decoration) end
	end)
end

local function restoreRendering()
	pcall(function()
		local r = settings().Rendering
		if OrigEnv.QualityLevel then r.QualityLevel = OrigEnv.QualityLevel end
		if OrigEnv.EditQualityLevel then r.EditQualityLevel = OrigEnv.EditQualityLevel end
		if OrigEnv.MeshPartDetailLevel then r.MeshPartDetailLevel = OrigEnv.MeshPartDetailLevel end
		if OrigEnv.EagerBulkExecution ~= nil then r.EagerBulkExecution = OrigEnv.EagerBulkExecution end
	end)
	local gs = getUserGameSettings()
	if gs then
		pcall(function()
			if OrigEnv.SavedQualityLevel then gs.SavedQualityLevel = OrigEnv.SavedQualityLevel end
			if OrigEnv.GraphicsQualityLevel ~= nil then (gs :: any).GraphicsQualityLevel = OrigEnv.GraphicsQualityLevel end
			if OrigEnv.ReducedMotion ~= nil then (gs :: any).ReducedMotion = OrigEnv.ReducedMotion end
		end)
	end
end

local function restoreOriginals()
	syncFFlags(OrigEnv.fflags)
	if hasSetFpsCap and OrigEnv.fpsCap then
		pcall(setfpscap, OrigEnv.fpsCap)
	end
	restoreRendering()
	restoreLighting()
	restoreTerrain()
	pcall(function()
		if OrigEnv.WorkspaceLOD then Workspace.LevelOfDetail = OrigEnv.WorkspaceLOD end
		if OrigEnv.ClientAnimatorThrottling then Workspace.ClientAnimatorThrottling = OrigEnv.ClientAnimatorThrottling end
		if OrigEnv.InterpolationThrottling then wsAny.InterpolationThrottling = OrigEnv.InterpolationThrottling end
		if OrigEnv.Use2022Materials ~= nil then matSvcAny.Use2022Materials = OrigEnv.Use2022Materials end
	end)
	restoreMaterialVariants()
end

local Conns: { RBXScriptConnection } = {}
local CamConn: RBXScriptConnection? = nil
local QueueConn: RBXScriptConnection? = nil
local PendingQueue: { Instance } = {}
local QueuedSet: { [Instance]: boolean } = setmetatable({}, { __mode = "k" }) :: any
local OtherCharSet: { [Instance]: boolean } = setmetatable({}, { __mode = "k" }) :: any
local NotCharModel: { [Instance]: boolean } = setmetatable({}, { __mode = "k" }) :: any
local MyChar: Model? = ME.Character
local Active = true
local lastInlineReset = os.clock()
local inlineCount = 0

G._FPSBoosterCleanup = function(shouldRestore: boolean?)
	Active = false
	if CamConn then
		if CamConn.Connected then
			CamConn:Disconnect()
			end
		CamConn = nil
	end
	if QueueConn then
		if QueueConn.Connected then
			QueueConn:Disconnect()
		end
		QueueConn = nil
	end
	for _, c in ipairs(Conns) do
		if c.Connected then
			c:Disconnect()
		end
	end
	table.clear(Conns)
	table.clear(PendingQueue)
	table.clear(QueuedSet)
	table.clear(NotCharModel)
	pcall(set3dRendering, true)
	local restoreFlag = if shouldRestore == nil then CFG_RESTORE_ON_CLEANUP else shouldRestore
	if restoreFlag then
		restoreOriginals()
	end
end

local function Notify(text: string)
	if G.SendNotifications then
		pcall(function()
			StarterGui:SetCore("SendNotification", {
				Title = "FPS Booster",
				Text = text,
				Duration = 5,
				Button1 = "Okay",
			})
		end)
	end
	if G.ConsoleLogs then
		warn("[FPS Booster] " .. text)
	end
end

local function TrackPlayer(plr: Player)
	if plr == ME then
		MyChar = plr.Character
		table.insert(Conns, plr.CharacterAdded:Connect(function(char)
			table.clear(NotCharModel)
			MyChar = char
		end))
		table.insert(Conns, plr.CharacterRemoving:Connect(function(char)
			if MyChar == char then
				MyChar = nil
			end
		end))
	else
		if plr.Character then
			OtherCharSet[plr.Character] = true
		end
		table.insert(Conns, plr.CharacterAdded:Connect(function(char)
			table.clear(NotCharModel)
			OtherCharSet[char] = true
		end))
		table.insert(Conns, plr.CharacterRemoving:Connect(function(char)
			OtherCharSet[char] = nil
		end))
	end
end

for _, plr in ipairs(Players:GetPlayers()) do
	TrackPlayer(plr)
end
table.insert(Conns, Players.PlayerAdded:Connect(function(plr)
	table.clear(NotCharModel)
	TrackPlayer(plr)
end))
table.insert(Conns, Players.PlayerRemoving:Connect(function(plr)
	if plr.Character then
		OtherCharSet[plr.Character] = nil
	end
end))

local function hideOtherCharacterInst(inst: Instance)
	if inst:IsA("BasePart") then
		pcall(hideOtherPart, inst)
	elseif inst:IsA("Decal") then
		pcall(setDecalHidden, inst)
	elseif ParticleClasses[inst.ClassName] then
		pcall(disableParticle, inst, inst.ClassName == "ParticleEmitter", false)
	elseif inst:IsA("BillboardGui") or inst:IsA("SurfaceGui") or inst:IsA("AdGui") then
		pcall(setLayerEnabled, inst :: LayerCollector, false)
	end
end

local function isIgnored(inst: Instance, isRuntime: boolean): boolean
	if not hasCustomIgnore and not CFG_IGNORE_TOOLS and not CFG_NEED_PLAYER_CHECK then
		return false
	end

	local cur: Instance? = inst
	while cur and cur ~= Workspace and cur ~= Lighting do
		if hasCustomIgnore and IgnoreLookup[cur] then
			return true
		end
		if CFG_IGNORE_TOOLS and cur:IsA("BackpackItem") then
			return true
		end
		if CFG_NEED_PLAYER_CHECK then
			if cur == MyChar then
				return CFG_IGNORE_ME
			end
			if OtherCharSet[cur] then
				if CFG_IGNORE_OTHERS then
					return true
				end
				if CFG_HIDE_OTHERS then
					hideOtherCharacterInst(inst)
				end
				return false
			end
			if not isRuntime and cur.ClassName == "Model" and not NotCharModel[cur] then
				local plr = Players:GetPlayerFromCharacter(cur :: Model)
				if plr then
					if plr == ME then
						MyChar = cur :: Model
						return CFG_IGNORE_ME
					end
					OtherCharSet[cur] = true
					if CFG_IGNORE_OTHERS then
						return true
					end
					if CFG_HIDE_OTHERS then
						hideOtherCharacterInst(inst)
					end
					return false
				end
				NotCharModel[cur] = true
			end
		end
		cur = cur.Parent
	end
	return false
end

local function optimizeInstance(inst: Instance, isRuntime: boolean)
	if not inst.Parent then
		return
	end
	local className = inst.ClassName
	if not ActiveClasses[className] then
		return
	end
	if isIgnored(inst, isRuntime) then
		return
	end

	if className == "SurfaceAppearance" then
		if CFG_NO_PBR or CFG_MP_NO_TEX then
			pcall(clearSurfaceAppearance, inst :: SurfaceAppearance)
		end
	elseif className == "MeshPart" then
		local mp = inst :: MeshPart
		if CFG_MP_LOWER_Q or CFG_LOW_PARTS then
			local setPerfLOD = (not isRuntime) or mp.Anchored
			pcall(applyMeshPartLowQ, mp, setPerfLOD)
		end
		if CFG_MP_NO_TEX then
			pcall(clearMeshPartTex, mp)
		end
		if CFG_MP_NO_MESH and hasSetHidden then
			pcall(setHiddenProp, mp, "MeshId", "")
		end
		if CFG_MP_INVIS or CFG_HIDE_WORLD then
			pcall(hideBasePart, mp)
		end
		if CFG_MP_DESTROY then
			pcall(destroyInst, mp)
		end
	elseif BasePartClasses[className] then
		local bp = inst :: BasePart
		if CFG_LOW_PARTS then
			pcall(applyBasePartLowQ, bp)
		end
		if CFG_HIDE_WORLD then
			pcall(hideBasePart, bp)
		end
	elseif ParticleClasses[className] then
		if CFG_PART_INVIS then
			-- Skip :Clear() on newly spawned runtime emitters to avoid extra C++ overhead
			pcall(disableParticle, inst, className == "ParticleEmitter", not isRuntime)
		end
		if CFG_PART_DESTROY then
			pcall(destroyInst, inst)
		end
	elseif className == "Decal" or className == "Texture" then
		if CFG_IMG_INVIS then
			pcall(setDecalHidden, inst :: Decal)
		end
		if CFG_IMG_DESTROY then
			pcall(destroyInst, inst)
		end
	elseif className == "SpecialMesh" or className == "FileMesh" then
		if CFG_MESH_NO_MESH or CFG_MESH_NO_TEX then
			pcall(setFileMeshProps, inst :: FileMesh)
		end
		if CFG_MESH_DESTROY then
			pcall(destroyInst, inst)
		end
	elseif className == "BlockMesh" or className == "CylinderMesh" then
		if CFG_MESH_DESTROY then
			pcall(destroyInst, inst)
		end
	elseif LightClasses[className] then
		if CFG_NO_LIGHTS or CFG_NO_SHADOWS then
			pcall(optimizeLight, inst :: Light)
		end
	elseif PostEffectClasses[className] then
		if CFG_NO_CAM_FX then
			pcall(disablePostEffect, inst :: PostEffect)
		end
	elseif className == "Atmosphere" then
		if CFG_NO_CAM_FX then
			pcall(clearAtmosphere, inst :: Atmosphere)
		end
	elseif className == "Clouds" then
		if CFG_NO_CAM_FX then
			pcall(clearClouds, inst :: Clouds)
		end
	elseif className == "Sky" then
		if CFG_NO_CAM_FX then
			pcall(clearSky, inst :: Sky)
		end
	elseif className == "BillboardGui" or className == "SurfaceGui" or className == "AdGui" then
		if CFG_DISABLE_WORLD_UI then
			pcall(setLayerEnabled, inst :: LayerCollector, false)
		end
	elseif className == "ViewportFrame" or className == "VideoFrame" then
		if CFG_DISABLE_WORLD_UI then
			pcall(disableWorldFrame, inst :: GuiObject, className == "VideoFrame")
		end
	elseif className == "TextLabel" then
		if CFG_TXT_LOWER_Q or CFG_TXT_INVIS then
			pcall(optimizeTextLabel, inst :: TextLabel)
		end
		if CFG_TXT_DESTROY then
			pcall(destroyInst, inst)
		end
	elseif className == "Model" then
		if CFG_LOW_MODELS and IS_STREAMING then
			pcall(setModelLOD, inst :: Model, Enum.ModelLevelOfDetail.StreamingMesh)
		end
	elseif className == "Sound" then
		if CFG_MUTE_SOUNDS then
			pcall(muteSound, inst :: Sound)
		end
	elseif className == "ShirtGraphic" then
		if CFG_IMG_INVIS then
			pcall(clearShirtGraphic, inst :: ShirtGraphic)
		end
		if CFG_IMG_DESTROY then
			pcall(destroyInst, inst)
		end
	elseif className == "ForceField" then
		if CFG_PART_INVIS then
			pcall(setForceFieldHidden, inst :: ForceField)
		end
	elseif className == "Explosion" then
		if CFG_EXP_SMALLER or CFG_EXP_INVIS then
			pcall(optimizeExplosion, inst :: Explosion)
		end
		if CFG_EXP_DESTROY then
			pcall(destroyInst, inst)
		end
	elseif className == "Shirt" or className == "Pants" or className == "CharacterMesh" or className == "WrapLayer" or className == "WrapTarget" then
		if CFG_NO_CLOTHES then
			pcall(destroyInst, inst)
		end
	end
end

local function applyEnvironmentTweaks()
	local terrain = Workspace:FindFirstChildOfClass("Terrain")
	if CFG_LOW_WATER and terrain then
		pcall(function()
			terrain.WaterWaveSize = 0
			terrain.WaterWaveSpeed = 0
			terrain.WaterReflectance = 0
			terrain.WaterTransparency = 0
			pcall(setTerrainDecoration, terrain, false)
		end)
	else
		restoreTerrain()
	end

	if CFG_NO_SHADOWS then
		pcall(function()
			Lighting.GlobalShadows = false
			Lighting.ShadowSoftness = 0
			Lighting.EnvironmentDiffuseScale = 0
			Lighting.EnvironmentSpecularScale = 0
			Lighting.FogStart = 9e9
			Lighting.FogEnd = 9e9
			pcall(setLightingTechnology, Enum.Technology.Voxel)
		end)
	else
		restoreLighting()
	end

	pcall(function()
		if CFG_LOW_MODELS and IS_STREAMING then
			Workspace.LevelOfDetail = Enum.ModelLevelOfDetail.StreamingMesh
		elseif OrigEnv.WorkspaceLOD then
			Workspace.LevelOfDetail = OrigEnv.WorkspaceLOD
		end
	end)

	pcall(function()
		if CFG_THROTTLE_ANIM then
			Workspace.ClientAnimatorThrottling = Enum.ClientAnimatorThrottlingMode.Enabled
			wsAny.InterpolationThrottling = Enum.InterpolationThrottlingMode.Enabled
		else
			if OrigEnv.ClientAnimatorThrottling then
				Workspace.ClientAnimatorThrottling = OrigEnv.ClientAnimatorThrottling
			end
			if OrigEnv.InterpolationThrottling then
				wsAny.InterpolationThrottling = OrigEnv.InterpolationThrottling
			end
		end
	end)

	if CFG_LOW_RENDER then
		pcall(function()
			local r = settings().Rendering
			r.QualityLevel = Enum.QualityLevel.Level01
			r.EditQualityLevel = Enum.QualityLevel.Level01
			r.MeshPartDetailLevel = Enum.MeshPartDetailLevel.DistanceBased
			r.EagerBulkExecution = false
		end)
		local gs = getUserGameSettings()
		if gs then
			pcall(function()
				gs.SavedQualityLevel = Enum.SavedQualitySetting.QualityLevel1
				;(gs :: any).GraphicsQualityLevel = 1
				;(gs :: any).ReducedMotion = true
			end)
		end
	else
		restoreRendering()
	end

	if CFG_RESET_MATS then
		pcall(function()
			matSvcAny.Use2022Materials = false
			for _, desc in ipairs(MaterialService:GetDescendants()) do
				if desc:IsA("MaterialVariant") then
					backupAndStripMaterialVariant(desc)
				end
			end
		end)
	else
		pcall(function()
			if OrigEnv.Use2022Materials ~= nil then
				matSvcAny.Use2022Materials = OrigEnv.Use2022Materials
			end
		end)
		restoreMaterialVariants()
	end

	if hasSetFpsCap then
		if CFG_FPS_CAP then
			pcall(setfpscap, CFG_TARGET_FPS)
		elseif OrigEnv.fpsCap then
			pcall(setfpscap, OrigEnv.fpsCap)
		end
	end

	if hasSetFFlag then
		local desired: { [string]: any } = {}
		for _, flag in ipairs(ManagedFFlags) do
			desired[flag] = OrigEnv.fflags[flag]
		end
		for flag, safeVal in pairs(SafeResetFFlags) do
			desired[flag] = safeVal
		end
		if CFG_FFLAG_BOOST then
			if CFG_LOW_RENDER then
				desired.DFIntCSGLevelOfDetailSwitchingDistance = 0
				desired.DFIntCSGLevelOfDetailSwitchingDistanceL12 = 0
				desired.DFIntCSGLevelOfDetailSwitchingDistanceL23 = 0
				desired.DFIntCSGLevelOfDetailSwitchingDistanceL34 = 0
				desired.FIntFRMMaxGrassDistance = 0
				desired.FIntFRMMinGrassDistance = 0
				if CFG_SKIP_MIPS > 0 then
					desired.FIntDebugTextureManagerSkipMips = CFG_SKIP_MIPS
				end
			end
			if CFG_NO_LIGHTS then
				desired.FIntRenderLocalLightUpdatesMax = 0
				desired.FIntRenderLocalLightUpdatesMin = 0
			end
			if CFG_NO_CAM_FX then
				desired.FFlagDebugSkyGray = true
			end
		end
		syncFFlags(desired)
	end

	pcall(set3dRendering, not CFG_NO_3D)

	if CFG_CLEAR_NIL and hasGetNil then
		pcall(function()
			for _, v in ipairs(getnilinstances()) do
				if typeof(v) == "Instance" and NilSafeDestroyClasses[v.ClassName] then
					pcall(destroyInst, v)
				end
			end
		end)
	end
end

local function disconnectQueue()
	if QueueConn then
		if QueueConn.Connected then
			QueueConn:Disconnect()
		end
		QueueConn = nil
	end
end

local function drainQueue()
	if not Active or #PendingQueue == 0 then
		disconnectQueue()
		return
	end
	local t0 = os.clock()
	local processed = 0
	while Active and #PendingQueue > 0 and processed < 200 do
		local inst = table.remove(PendingQueue)
		processed += 1
		if inst then
			QueuedSet[inst] = nil
			if inst.Parent then
				pcall(optimizeInstance, inst, true)
			end
		end
		if processed % 24 == 0 and (os.clock() - t0) >= 0.0008 then
			break
		end
	end
	if #PendingQueue == 0 or not Active then
		disconnectQueue()
	end
end

-- Hybrid fast-path: handle normal combat spawns inline (zero Heartbeat connect/disconnect churn);
-- only overflow into the time-budgeted queue during massive single-frame streaming bursts.
local function processRuntimeInstance(inst: Instance)
	local now = os.clock()
	if now - lastInlineReset >= 0.016 then
		lastInlineReset = now
		inlineCount = 0
	end
	if inlineCount < 40 and #PendingQueue == 0 then
		inlineCount += 1
		pcall(optimizeInstance, inst, true)
		return
	end
	if not QueuedSet[inst] then
		QueuedSet[inst] = true
		PendingQueue[#PendingQueue + 1] = inst
		if not QueueConn then
			QueueConn = RunService.Heartbeat:Connect(drainQueue)
		end
	end
end

local function onWorkspaceDescendantAdded(inst: Instance)
	if not Active or not ActiveClasses[inst.ClassName] then
		return
	end
	processRuntimeInstance(inst)
end

local function onLightingDescendantAdded(inst: Instance)
	if not Active then
		return
	end
	local cn = inst.ClassName
	if CFG_IGNORE_LIGHTING_ASSETS and not LightingOnlyClasses[cn] then
		return
	end
	if not ActiveClasses[cn] then
		return
	end
	processRuntimeInstance(inst)
end

local function hookCamera(cam: Camera?)
	if CamConn then
		if CamConn.Connected then
			CamConn:Disconnect()
		end
		CamConn = nil
	end
	if not cam then
		return
	end
	CamConn = cam.DescendantAdded:Connect(onWorkspaceDescendantAdded)
	for _, desc in ipairs(cam:GetDescendants()) do
		if not Active then
			break
		end
		if ActiveClasses[desc.ClassName] then
			pcall(optimizeInstance, desc, false)
		end
	end
end

local function keepNoShadows()
	if not Active or not CFG_NO_SHADOWS then
		return
	end
	pcall(function()
		if Lighting.GlobalShadows then
			Lighting.GlobalShadows = false
		end
		if Lighting.FogStart < 1e6 then
			Lighting.FogStart = 9e9
		end
		if Lighting.FogEnd < 1e6 then
			Lighting.FogEnd = 9e9
		end
		if Lighting.EnvironmentDiffuseScale ~= 0 then
			Lighting.EnvironmentDiffuseScale = 0
		end
		if Lighting.EnvironmentSpecularScale ~= 0 then
			Lighting.EnvironmentSpecularScale = 0
		end
	end)
end

local function enforceLowQuality()
	if not Active or not CFG_LOW_RENDER then
		return
	end
	local gs = getUserGameSettings()
	if not gs then
		return
	end
	pcall(function()
		if gs.SavedQualityLevel ~= Enum.SavedQualitySetting.QualityLevel1 then
			gs.SavedQualityLevel = Enum.SavedQualitySetting.QualityLevel1
			settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
		end
	end)
end

applyEnvironmentTweaks()

-- Connect listeners BEFORE the yielding startup scan so nothing spawned mid-scan is missed
table.insert(Conns, Workspace.DescendantAdded:Connect(onWorkspaceDescendantAdded))
table.insert(Conns, Lighting.DescendantAdded:Connect(onLightingDescendantAdded))
hookCamera(Workspace.CurrentCamera)
table.insert(Conns, Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
	if Active then
		hookCamera(Workspace.CurrentCamera)
	end
end))
table.insert(Conns, MaterialService.DescendantAdded:Connect(function(inst)
	if Active and CFG_RESET_MATS and inst:IsA("MaterialVariant") then
		backupAndStripMaterialVariant(inst)
	end
end))

table.insert(Conns, Lighting:GetPropertyChangedSignal("GlobalShadows"):Connect(keepNoShadows))
table.insert(Conns, Lighting:GetPropertyChangedSignal("FogStart"):Connect(keepNoShadows))
table.insert(Conns, Lighting:GetPropertyChangedSignal("FogEnd"):Connect(keepNoShadows))
table.insert(Conns, Lighting:GetPropertyChangedSignal("EnvironmentDiffuseScale"):Connect(keepNoShadows))
table.insert(Conns, Lighting:GetPropertyChangedSignal("EnvironmentSpecularScale"):Connect(keepNoShadows))

local gs = getUserGameSettings()
if gs then
	pcall(function()
		table.insert(Conns, gs:GetPropertyChangedSignal("SavedQualityLevel"):Connect(enforceLowQuality))
	end)
end

Notify("Optimizing world & lighting instances...")

local scanStart = os.clock()
local scanned = 0
local optimized = 0

for _, desc in ipairs(Workspace:GetDescendants()) do
	if not Active then
		return
	end
	scanned += 1
	if ActiveClasses[desc.ClassName] then
		pcall(optimizeInstance, desc, false)
		optimized += 1
	end
	if scanned % 600 == 0 and (os.clock() - scanStart) >= 0.003 then
		task.wait()
		scanStart = os.clock()
	end
end

for _, desc in ipairs(Lighting:GetDescendants()) do
	if not Active then
		return
	end
	scanned += 1
	local cn = desc.ClassName
	if (not CFG_IGNORE_LIGHTING_ASSETS or LightingOnlyClasses[cn]) and ActiveClasses[cn] then
		pcall(optimizeInstance, desc, false)
		optimized += 1
	end
end

if not Active then
	return
end

Notify("FPS Booster v4 Active! Optimized " .. tostring(optimized) .. "/" .. tostring(scanned) .. " instances.")
