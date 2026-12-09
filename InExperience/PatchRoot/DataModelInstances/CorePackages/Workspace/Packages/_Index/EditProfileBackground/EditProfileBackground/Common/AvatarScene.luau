local Parent = script:FindFirstAncestor("EditProfileBackground").Parent
local FFlagProfilePlatformNewProfileHeader = require(Parent.SharedFlags).FFlagProfilePlatformNewProfileHeader
local FFlagProfilePlatformMeTabMobileProfileHero = require(Parent.SharedFlags).FFlagProfilePlatformMeTabMobileProfileHero

local function _(Object)
	local Humanoid = Object:FindFirstChild("Humanoid")
	local Animator = Humanoid and Humanoid:FindFirstChild("Animator")
	
	return if Animator and Animator:IsA("Animator") then Animator else nil
end

return {
	place = function(Model: Model, p1, p2)
		-- upvalues: FFlagProfilePlatformNewProfileHeader (copy), FFlagProfilePlatformMeTabMobileProfileHero (copy)
		local PrimaryPart = Model.PrimaryPart
		
		if not PrimaryPart then return end
		PrimaryPart.CFrame = CFrame.lookAt(vector.create(0, 0, 0), vector.create(0, 0, -10))
		local RightFoot = Model:FindFirstChild("RightFoot") or Model:FindFirstChild("Right Leg")
		
		if not RightFoot or not RightFoot:IsA("BasePart") then return end
		PrimaryPart.CFrame = CFrame.lookAt(Vector3.new(0, PrimaryPart.Position.Y + (-3 - (RightFoot.Position.Y - RightFoot.Size.Y / 2)), 0), vector.create(0, 0, -10))
		
		if FFlagProfilePlatformNewProfileHeader and p1 then
			local BoundingCFrame, BoundingSize = Model:GetBoundingBox()
			local NewY = BoundingSize.Y + 2
			local P3 = FFlagProfilePlatformMeTabMobileProfileHero and p2 or 1
			p1.CFrame = CFrame.lookAt(Vector3.new(0, 0, -math.clamp(NewY / 1.4004150764194194 * P3, 6.5 * P3, 8 * P3)), (Vector3.new(0, BoundingCFrame.Position.Y, 10)))
		end
	end,
	playIdle = function(Object)
		local Animate = Object:FindFirstChild("Animate")
		local Idle = Animate and Animate:FindFirstChild("idle")
		local Animation1 = Idle and Idle:FindFirstChild("Animation1")
		local Humanoid = Object:FindFirstChild("Humanoid")
		local Animator = Humanoid and Humanoid:FindFirstChild("Animator")
		local Animator1 = if Animator and Animator:IsA("Animator") then Animator else nil
		
		if Animation1 and Animation1:IsA("Animation") and Animator1 then
			local AnimationTrack = Animator1:LoadAnimation(Animation1)
			AnimationTrack:Play()
			
			return AnimationTrack
		else
			return nil
		end
	end,
	playEmote = function(Object, Animation, p1)
		local Humanoid = Object:FindFirstChild("Humanoid")
		local Animator = Humanoid and Humanoid:FindFirstChild("Animator")
		local Animator1 = if Animator and Animator:IsA("Animator") then Animator else nil
		
		if not Animator1 then return end
		local AnimationTrack = Animator1:LoadAnimation(Animation)
		AnimationTrack.Looped = false
		
		if p1 then
			p1:Stop(0.2)
			AnimationTrack.Stopped:Once(function()
				-- upvalues: Object (copy), p1 (copy)
				if Object.Parent ~= nil then
					p1:Play(0.2)
				end
			end)
		end
		AnimationTrack:Play(0.2)
	end,
	getEquippedEmoteAssetId = function(Object)
		local Humanoid = Object:FindFirstChildOfClass("Humanoid")
		
		if not Humanoid then
			return nil
		end
		local Success, Result = pcall(function()
			-- upvalues: Humanoid (copy)
			return Humanoid:GetAppliedDescription()
		end)
		
		if not Success or not Result then
			return nil
		end
		local v1 = nil
		
		for _, equippedEmote in Result:GetEquippedEmotes() do
			if v1 == nil or equippedEmote.Slot < v1.Slot then
				v1 = equippedEmote
			end
		end
		if v1 == nil then
			return nil
		else
			local Emote = Result:GetEmotes()[v1.Name]
			
			return if Emote then Emote[1] else nil
		end
	end
}