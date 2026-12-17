local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local FFlagAvatarWorkshopPreviewDynamicHeadMoodModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopPreviewDynamicHeadMood)
local _ = require(AvatarWorkshop.Stores.AvatarStateTypes)

local function getLayeredClothingKey(Character: Humanoid): string
	local List = {}
	
	for _, accessory in Character:GetAccessories(false) do
		table.insert(List, `{accessory.AssetId}:{accessory.Order or 0}:{accessory.Puffiness or 1}`)
	end
	for _, MakeupDescription in Character:GetChildren() do
		if MakeupDescription:IsA("MakeupDescription") then
			table.insert(List, `makeup:{MakeupDescription.MakeupType.Name}:{MakeupDescription.AssetId}:{MakeupDescription.Order}`)
		end
	end
	table.sort(List)
	
	return table.concat(List, ",")
end

local function _(Character): string
	return `{Character.Head},{Character.Torso},{Character.LeftArm},{Character.RightArm},{Character.LeftLeg},{Character.RightLeg}`
end

local _ = function(Character): string
	return `{Character.Head},{Character.Torso},{Character.LeftArm},{Character.RightArm},{Character.LeftLeg},{Character.RightLeg},` .. `{Character.BodyTypeScale},{Character.DepthScale},{Character.HeadScale},{Character.HeightScale},{Character.ProportionScale},{Character.WidthScale}`
end

local AvatarPreviewUtils = {
	needsClusterComposition = function(p1, Character): boolean
		-- upvalues: getLayeredClothingKey (copy)
		if p1.rigType == Enum.HumanoidRigType.R15 then
			local HumanoidDescription = p1.humanoidDescription
			local LayeredClothingKey = getLayeredClothingKey(HumanoidDescription)
			
			return LayeredClothingKey ~= "" and (Character == nil or (getLayeredClothingKey(Character) ~= LayeredClothingKey or `{Character.Head},{Character.Torso},{Character.LeftArm},{Character.RightArm},{Character.LeftLeg},{Character.RightLeg},` .. `{Character.BodyTypeScale},{Character.DepthScale},{Character.HeadScale},{Character.HeightScale},{Character.ProportionScale},{Character.WidthScale}` ~= `{HumanoidDescription.Head},{HumanoidDescription.Torso},{HumanoidDescription.LeftArm},{HumanoidDescription.RightArm},{HumanoidDescription.LeftLeg},{HumanoidDescription.RightLeg},` .. `{HumanoidDescription.BodyTypeScale},{HumanoidDescription.DepthScale},{HumanoidDescription.HeadScale},{HumanoidDescription.HeightScale},{HumanoidDescription.ProportionScale},{HumanoidDescription.WidthScale}`))
		else
			return false
		end
	end
}

function AvatarPreviewUtils.recomposesOnlyForScales(p1, Character): boolean
	-- upvalues: AvatarPreviewUtils (copy), getLayeredClothingKey (copy)
	if Character == nil or not AvatarPreviewUtils.needsClusterComposition(p1, Character) then
		return false
	else
		local HumanoidDescription = p1.humanoidDescription
		
		return getLayeredClothingKey(Character) == getLayeredClothingKey(HumanoidDescription) and `{Character.Head},{Character.Torso},{Character.LeftArm},{Character.RightArm},{Character.LeftLeg},{Character.RightLeg}` == `{HumanoidDescription.Head},{HumanoidDescription.Torso},{HumanoidDescription.LeftArm},{HumanoidDescription.RightArm},{HumanoidDescription.LeftLeg},{HumanoidDescription.RightLeg}`
	end
end

function AvatarPreviewUtils.hasSameAnimations(HumanoidDescription, HumanoidDescription1): boolean
	return HumanoidDescription.IdleAnimation == HumanoidDescription1.IdleAnimation and (HumanoidDescription.WalkAnimation == HumanoidDescription1.WalkAnimation and (HumanoidDescription.RunAnimation == HumanoidDescription1.RunAnimation and (HumanoidDescription.JumpAnimation == HumanoidDescription1.JumpAnimation and (HumanoidDescription.FallAnimation == HumanoidDescription1.FallAnimation and (HumanoidDescription.ClimbAnimation == HumanoidDescription1.ClimbAnimation and HumanoidDescription.SwimAnimation == HumanoidDescription1.SwimAnimation))))) and HumanoidDescription.MoodAnimation == HumanoidDescription1.MoodAnimation
end

function AvatarPreviewUtils.disableChromeWindowDrag(p1)
	local ScreenGui = p1:FindFirstAncestorOfClass("ScreenGui")
	local InputWrapper = ScreenGui and ScreenGui:FindFirstChild("InputWrapper", true)
	
	if InputWrapper and InputWrapper:IsA("Frame") and InputWrapper.Interactable then
		InputWrapper.Interactable = false
		
		return InputWrapper
	else
		return nil
	end
end

AvatarPreviewUtils.MOOD_TRACK_NAME = "AvatarPreviewMood"

function AvatarPreviewUtils.playIdleAnimation(Object, p1)
	-- upvalues: FFlagAvatarWorkshopPreviewDynamicHeadMoodModule (copy)
	local Humanoid = Object:FindFirstChildOfClass("Humanoid")
	local Animator = Humanoid and Humanoid:FindFirstChildOfClass("Animator")
	
	if not Animator then
		return nil
	end
	if p1 then
		local Animate = Object:FindFirstChild("Animate")
		local Idle = Animate and Animate:FindFirstChild("idle")
		local Animation = Idle and Idle:FindFirstChildOfClass("Animation")
		
		if Animation then
			for _, playingAnimationTrack in Animator:GetPlayingAnimationTracks() do
				if playingAnimationTrack.Name == "AvatarPreviewIdle" and playingAnimationTrack:GetAttribute("AvatarPreviewIdleAnimationId") == Animation.AnimationId then
					return playingAnimationTrack
				end
			end
		end
	end
	for _, playingAnimationTrack1 in Animator:GetPlayingAnimationTracks() do
		if not FFlagAvatarWorkshopPreviewDynamicHeadMoodModule or playingAnimationTrack1.Name ~= "AvatarPreviewMood" then
			playingAnimationTrack1:Stop(0)
			
			if playingAnimationTrack1.Name == "AvatarPreviewIdle" then
				playingAnimationTrack1:Destroy()
			end
		end
	end
	local Animate = Object:FindFirstChild("Animate")
	local Idle = Animate and Animate:FindFirstChild("idle")
	local Animation = Idle and Idle:FindFirstChildOfClass("Animation")
	
	if not Animation then
		return nil
	end
	local AvatarPreviewIdle = Animator:LoadAnimation(Animation)
	AvatarPreviewIdle.Name = "AvatarPreviewIdle"
	
	if p1 then
		AvatarPreviewIdle:SetAttribute("AvatarPreviewIdleAnimationId", Animation.AnimationId)
	end
	AvatarPreviewIdle.Looped = true
	AvatarPreviewIdle:Play()
	
	return AvatarPreviewIdle
end

function AvatarPreviewUtils.playMoodAnimation(Object, p2)
	local Humanoid = Object:FindFirstChildOfClass("Humanoid")
	local Animator = Humanoid and Humanoid:FindFirstChildOfClass("Animator")
	
	if not Humanoid or not Animator then
		return nil
	end
	if p2 and Humanoid.RigType == Enum.HumanoidRigType.R15 then
		local Head = Object:FindFirstChild("Head")
		local Animate = Object:FindFirstChild("Animate")
		local Mood = Animate and Animate:FindFirstChild("mood")
		local Animation = Mood and Mood:FindFirstChildOfClass("Animation")
		
		if Head and Head:FindFirstChildOfClass("FaceControls") and Animation then
			for _, playingAnimationTrack in Animator:GetPlayingAnimationTracks() do
				if playingAnimationTrack.Name == "AvatarPreviewMood" and playingAnimationTrack:GetAttribute("AvatarPreviewMoodAnimationId") == Animation.AnimationId then
					return playingAnimationTrack
				end
			end
		end
	end
	for _, playingAnimationTrack1 in Animator:GetPlayingAnimationTracks() do
		if playingAnimationTrack1.Name == "AvatarPreviewMood" then
			playingAnimationTrack1:Stop(0)
			playingAnimationTrack1:Destroy()
		end
	end
	if Humanoid.RigType ~= Enum.HumanoidRigType.R15 then
		return nil
	end
	local Head = Object:FindFirstChild("Head")
	
	if not Head or not Head:FindFirstChildOfClass("FaceControls") then
		return nil
	end
	local Animate = Object:FindFirstChild("Animate")
	local Mood = Animate and Animate:FindFirstChild("mood")
	local Animation = Mood and Mood:FindFirstChildOfClass("Animation")
	
	if not Animation then
		return nil
	end
	local AvatarPreviewMood = Animator:LoadAnimation(Animation)
	AvatarPreviewMood.Name = "AvatarPreviewMood"
	
	if p2 then
		AvatarPreviewMood:SetAttribute("AvatarPreviewMoodAnimationId", Animation.AnimationId)
	end
	AvatarPreviewMood.Priority = Enum.AnimationPriority.Idle
	AvatarPreviewMood.Looped = true
	AvatarPreviewMood:Play()
	
	return AvatarPreviewMood
end

return AvatarPreviewUtils