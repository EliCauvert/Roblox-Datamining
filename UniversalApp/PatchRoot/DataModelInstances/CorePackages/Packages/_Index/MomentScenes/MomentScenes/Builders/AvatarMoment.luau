-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.1ms ]]

local _ = require(script.Parent.Parent.Types)
local AvatarFloorPositionModule = require(script.Parent._Utils.avatarFloorPosition)
local FrameCameraModule = require(script.Parent._Utils.frameCamera)
local CameraPathModule = require(script.Parent._Utils.cameraPath)
local AvatarBackgroundModule = require(script.Parent._Utils.avatarBackground)
local AvatarRigModule = require(script.Parent._Utils.avatarRig)
local ApplyDefaultClothingModule = require(script.Parent._Utils.applyDefaultClothing)
local CreatePlayheadModule = require(script.Parent._Utils.createPlayhead)
local AddKeyLightModule = require(script.addKeyLight)
local AddFallbackBackdropModule = require(script.addFallbackBackdrop)
local ResolveOutfitModule = require(script.resolveOutfit)
local EmotesModule = require(script.emotes)
local FlagsModule = require(script.Flags)

local function resolveBackgroundAssetId(BackgroundAssetId: number) --[[ Line: 66 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: AvatarBackgroundModule (copy)
	return if typeof(BackgroundAssetId) == "number" and BackgroundAssetId > 0 then BackgroundAssetId else AvatarBackgroundModule.DEFAULT_ASSET_ID
end

local function resolveEmoteId(p1, HumanoidRigType)
	-- upvalues: EmotesModule (copy)
	if EmotesModule.isName(p1.emote) then
		return EmotesModule.resolve(p1.emote, HumanoidRigType)
	end
	if p1.emote ~= nil then
		warn(`AvatarMoment: unknown emote {p1.emote}, falling through to emoteId or wave`)
	end
	if typeof(p1.emoteId) == "number" and p1.emoteId > 0 then
		if HumanoidRigType == Enum.HumanoidRigType.R6 then
			warn(`AvatarMoment: emoteId {p1.emoteId} plays as authored on an R6 rig, and an R15 clip will not move it. The emote arg resolves per rig.`)
		end
		return p1.emoteId
	else
		return EmotesModule.resolve("wave", HumanoidRigType)
	end
end

local function addBackdrop(p1, p2: number)
	-- upvalues: AddKeyLightModule (copy), AvatarBackgroundModule (copy), AddFallbackBackdropModule (copy), resolveBackgroundAssetId (copy)
	AddKeyLightModule(p1)
	local AttachResult = AvatarBackgroundModule.attach(p1, resolveBackgroundAssetId(p2))
	
	if AttachResult == nil then
		AddFallbackBackdropModule(p1)
	end
	return AttachResult
end

local function positiveId(OutfitId: number) --[[ Line: 115 | Recovered 2 calls inlined by the compiler ]]
	return if typeof(OutfitId) == "number" and OutfitId > 0 then OutfitId else nil
end

local function resolveSnapshot(p1)
	-- upvalues: ResolveOutfitModule (copy), positiveId (copy)
	local OutfitId: number = p1.outfitId
	local PositiveIdResult = positiveId(OutfitId)
	local UserId: number = p1.userId
	local PositiveIdResult1 = positiveId(UserId)
	
	if PositiveIdResult ~= nil and PositiveIdResult1 ~= nil then
		error("AvatarMoment: supply outfitId or userId, not both")
	end
	if PositiveIdResult ~= nil then
		return ResolveOutfitModule.resolve(PositiveIdResult)
	elseif PositiveIdResult1 == nil then
		error("AvatarMoment: outfitId or userId (positive number) is required")
	else
		return ResolveOutfitModule.resolveUser(PositiveIdResult1)
	end
end

return function(p1)
	-- upvalues: FlagsModule (copy), resolveSnapshot (copy), ResolveOutfitModule (copy), AddKeyLightModule (copy), AvatarBackgroundModule (copy), AddFallbackBackdropModule (copy), ApplyDefaultClothingModule (copy), AvatarRigModule (copy), AvatarFloorPositionModule (copy), CameraPathModule (copy), FrameCameraModule (copy), resolveEmoteId (copy), CreatePlayheadModule (copy), resolveBackgroundAssetId (copy)
	local p2 = p1 or {}
	local ResolveSnapshotResult = nil
	
	if FlagsModule.MomentScenesAvatarMomentUserId then
		ResolveSnapshotResult = resolveSnapshot(p2)
	else
		if typeof(p2.outfitId) ~= "number" or p2.outfitId <= 0 then
			error("AvatarMoment: outfitId (positive number) is required")
		end
		ResolveSnapshotResult = ResolveOutfitModule.resolve(p2.outfitId)
	end
	local Live3DScene = Instance.new("Model")
	Live3DScene.Name = "Live3DScene"
	local BackgroundAssetId: number = p2.backgroundAssetId
	AddKeyLightModule(Live3DScene)
	local AttachResult = AvatarBackgroundModule.attach(Live3DScene, resolveBackgroundAssetId(BackgroundAssetId))
	
	if AttachResult == nil then
		AddFallbackBackdropModule(Live3DScene)
	end
	Live3DScene.WorldPivot = CFrame.new()
	
	if AttachResult ~= nil then
		AvatarBackgroundModule.pinToParent(AttachResult, Live3DScene)
	end
	local HumanoidDescription = ResolveSnapshotResult.humanoidDescription
	
	if FlagsModule.MomentScenesAvatarMomentDefaultClothing then
		HumanoidDescription = ApplyDefaultClothingModule(HumanoidDescription)
	end
	local Avatar = AvatarRigModule.createAvatar(HumanoidDescription, ResolveSnapshotResult.rigType)
	Avatar.Name = "Avatar"
	local Humanoid = Avatar:FindFirstChildOfClass("Humanoid")
	
	if Humanoid ~= nil then
		Humanoid.NameOcclusion = Enum.NameOcclusion.OccludeAll
		Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
		Humanoid.NameDisplayDistance = 0
	end
	AvatarFloorPositionModule.positionOnFloor(Avatar, 0, CFrame.new())
	Avatar.Parent = Live3DScene
	local EquipGearResult = if ResolveSnapshotResult.gearAssetId == nil then nil else AvatarRigModule.equipGear(Avatar, ResolveSnapshotResult.gearAssetId, ResolveSnapshotResult.rigType)
	local SceneCamera = Instance.new("Camera")
	SceneCamera.Name = "SceneCamera"
	SceneCamera.CameraType = Enum.CameraType.Scriptable
	SceneCamera.FieldOfView = 56
	SceneCamera.Parent = Live3DScene
	local CameraPath = p2.cameraPath or "subtle"
	local ResolveResult = CameraPathModule.resolve(CameraPath)
	local _, X, v1 = (if CameraPathModule.framingFor(CameraPath) == "face" then FrameCameraModule.fitStandingFace else FrameCameraModule.fitStandingCharacters)({ Avatar }, SceneCamera.FieldOfView)
	SceneCamera.Focus = CFrame.new(X)
	local PlayEmoteResult = AvatarRigModule.playEmote(Avatar, (resolveEmoteId(p2, ResolveSnapshotResult.rigType)))
	local PlayheadModule = CreatePlayheadModule({
		root = Live3DScene,
		tracks = if PlayEmoteResult == nil then {} else { PlayEmoteResult },
		animator = if Humanoid == nil then nil else Humanoid:FindFirstChildOfClass("Animator"),
		getDuration = function()
			-- upvalues: PlayEmoteResult (copy)
			local Length = if PlayEmoteResult == nil then 0 else PlayEmoteResult.Length
			
			return if Length <= 0 then 0 else Length * 4
		end,
		syncVisuals = function(A: number)
			-- upvalues: PlayEmoteResult (copy), SceneCamera (copy), CameraPathModule (upval), X (copy), v1 (copy), ResolveResult (copy)
			local Length = if PlayEmoteResult == nil then 0 else PlayEmoteResult.Length
			local ScaledLength = if Length <= 0 then 0 else Length * 4
			SceneCamera.CFrame = CameraPathModule.eval(X, v1, ResolveResult, if ScaledLength > 0 then A % ScaledLength / ScaledLength else 0)
		end,
		play = function(Callback: () -> ())
			-- upvalues: Humanoid (copy)
			if Humanoid ~= nil then
				Humanoid.AutoRotate = false
			end
			Callback()
		end,
		dispose = function(Callback: () -> ())
			-- upvalues: EquipGearResult (ref)
			if EquipGearResult ~= nil then
				EquipGearResult:Stop(0)
				EquipGearResult = nil
			end
			Callback()
		end
	})
	local Length = if PlayEmoteResult == nil then 0 else PlayEmoteResult.Length
	local CanUserToggle = (if Length <= 0 then 0 else Length * 4) > 0
	
	return {
		root = Live3DScene,
		camera = SceneCamera,
		playhead = PlayheadModule,
		capabilities = {
			canUserToggle = CanUserToggle,
			hasDuration = CanUserToggle
		},
		dispose = PlayheadModule.dispose
	}
end