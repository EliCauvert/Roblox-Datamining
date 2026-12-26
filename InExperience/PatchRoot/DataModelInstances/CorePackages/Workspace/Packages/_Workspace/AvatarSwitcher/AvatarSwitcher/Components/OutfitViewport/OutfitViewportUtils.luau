-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local Players = game:GetService("Players")
local AvatarEditorService = game:GetService("AvatarEditorService")
local Parent = script:FindFirstAncestor("AvatarSwitcher").Parent
local AvatarSwitcherEmoteIds = game:DefineFastString("AvatarSwitcherEmoteIds", "3344650532,3344585679,5911729486")
local FFlagAvatarSwitcherAccurateAvatarWarning = require(Parent.AvatarExperienceFlags).FFlagAvatarSwitcherAccurateAvatarWarning
local AvatarSwitcherMakeupSupport = game:DefineFastFlag("AvatarSwitcherMakeupSupport", false)
local Module = {
	buildOutfitModel = function(OutfitId, RigType)
		-- upvalues: Players (copy), AvatarEditorService (copy), FFlagAvatarSwitcherAccurateAvatarWarning (copy)
		local ConformToAvatarRulesAsyncResult = AvatarEditorService:ConformToAvatarRulesAsync((Players:GetHumanoidDescriptionFromOutfitIdAsync(OutfitId)))
		local HumanoidModelFromDescriptionAsync = Players:CreateHumanoidModelFromDescriptionAsync(ConformToAvatarRulesAsyncResult, RigType)
		
		if FFlagAvatarSwitcherAccurateAvatarWarning then
			return HumanoidModelFromDescriptionAsync, ConformToAvatarRulesAsyncResult
		else
			return HumanoidModelFromDescriptionAsync
		end
	end,
	getCameraDistance = function(Model: Model, A: number)
		local _, BoundingSize = Model:GetBoundingBox()
		
		return (BoundingSize / 2).Magnitude / math.sin((math.rad(A / 2)))
	end,
	loadIdleAnimationForAvatar = function(Object)
		local Humanoid = Object:FindFirstChildOfClass("Humanoid")
		local Animator = Humanoid and Humanoid:FindFirstChildOfClass("Animator")
		
		if not Animator then
			return nil
		end
		local Animate = Object:FindFirstChild("Animate")
		
		if not Animate then
			return nil
		end
		local Idle = Animate:FindFirstChild("idle")
		
		if not Idle then
			return nil
		end
		local Animation = Idle:FindFirstChildOfClass("Animation")
		
		if Animation then
			local AnimationTrack = Animator:LoadAnimation(Animation)
			AnimationTrack.Looped = true
			
			return AnimationTrack
		else
			return nil
		end
	end,
	loadAnimationTrackForAvatar = function(Text, Object)
		local Humanoid = Object:FindFirstChildOfClass("Humanoid")
		local Animator = Humanoid and Humanoid:FindFirstChildOfClass("Animator")
		
		if Animator then
			local Animation = Instance.new("Animation")
			Animation.AnimationId = "rbxassetid://" .. Text
			
			return (Animator:LoadAnimation(Animation))
		else
			return nil
		end
	end
}
local v1 = nil

function Module.playRandomEmote(Object)
	-- upvalues: AvatarSwitcherEmoteIds (copy), v1 (ref), Module (copy)
	local Humanoid = Object:FindFirstChildOfClass("Humanoid")
	local IsRigTypeMatch: boolean = Humanoid and Humanoid.RigType == Enum.HumanoidRigType.R15
	local AnimationTrackForAvatar = nil
	local Success, Result = pcall(function()
		-- upvalues: AvatarSwitcherEmoteIds (upval)
		return string.split(AvatarSwitcherEmoteIds)
	end)
	local Entry = nil
	
	if IsRigTypeMatch and Success and #Result > 0 then
		repeat
			Entry = Result[math.random(#Result)]
		until Entry ~= v1 or #Result == 1
		AnimationTrackForAvatar = Module.loadAnimationTrackForAvatar(Entry, Object)
		v1 = Entry
	end
	task.spawn(function()
		-- upvalues: AnimationTrackForAvatar (ref), Object (copy), Module (upval)
		if AnimationTrackForAvatar then
			AnimationTrackForAvatar.Looped = false
			AnimationTrackForAvatar:Play()
			AnimationTrackForAvatar.Stopped:Wait()
		end
		if Object.Parent == nil then return end
		local IdleAnimationForAvatar = Module.loadIdleAnimationForAvatar(Object)
		
		if IdleAnimationForAvatar then
			IdleAnimationForAvatar.Looped = true
			IdleAnimationForAvatar:Play()
		end
	end)
end

function Module.hasMissingAccessoriesInHumanoid(Humanoid: Humanoid, Humanoid1: Humanoid): boolean
	local Accessories = Humanoid1:GetAccessories(true)
	
	return #Humanoid:GetAccessories() < #Accessories
end

local function getAssetIdsInHumanoidDescription(Character)
	-- upvalues: AvatarSwitcherMakeupSupport (copy)
	local T = {}
	
	for _, Accessory in Character:GetAccessories(true) do
		T[Accessory.AssetId] = true
	end
	T[Character.Face] = true
	T[Character.Head] = true
	T[Character.Torso] = true
	T[Character.LeftArm] = true
	T[Character.RightArm] = true
	T[Character.LeftLeg] = true
	T[Character.RightLeg] = true
	T[Character.GraphicTShirt] = true
	T[Character.Pants] = true
	T[Character.Shirt] = true
	T[Character.ClimbAnimation] = true
	T[Character.FallAnimation] = true
	T[Character.IdleAnimation] = true
	T[Character.JumpAnimation] = true
	T[Character.MoodAnimation] = true
	T[Character.RunAnimation] = true
	T[Character.SwimAnimation] = true
	T[Character.WalkAnimation] = true
	
	if AvatarSwitcherMakeupSupport then
		for _, MakeupDescription in Character:GetChildren() do
			if MakeupDescription:IsA("MakeupDescription") then
				T[MakeupDescription.AssetId] = true
			end
		end
	end
	return T
end

function Module.hasMissingAssetsInDescription(Character, List): boolean
	-- upvalues: getAssetIdsInHumanoidDescription (copy)
	local AssetIdsInHumanoidDescription = getAssetIdsInHumanoidDescription(Character)
	
	for _, Value in List do
		if not AssetIdsInHumanoidDescription[Value] then
			return true
		end
	end
	return false
end

return Module