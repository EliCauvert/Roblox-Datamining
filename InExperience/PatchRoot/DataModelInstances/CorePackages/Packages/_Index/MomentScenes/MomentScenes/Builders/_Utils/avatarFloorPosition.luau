-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local function heightForCharacter(Object)
	local Humanoid = Object:FindFirstChildOfClass("Humanoid")
	local HumanoidRootPart = Object:FindFirstChild("HumanoidRootPart")
	
	if Humanoid == nil or HumanoidRootPart == nil or not HumanoidRootPart:IsA("BasePart") then
		return nil
	end
	local NewHipHeight = Humanoid.HipHeight + 0.5 * HumanoidRootPart.Size.Y
	
	if Humanoid.RigType == Enum.HumanoidRigType.R6 then
		local LeftLeg = Object:FindFirstChild("Left Leg")
		
		if LeftLeg ~= nil and LeftLeg:IsA("BasePart") then
			NewHipHeight += LeftLeg.Size.Y
		end
	end
	return NewHipHeight
end

return {
	heightForCharacter = heightForCharacter,
	positionOnFloor = function(Object, X, p1)
		-- upvalues: heightForCharacter (copy)
		local p2 = p1 or CFrame.new()
		local HeightForCharacterResult = heightForCharacter(Object)
		
		if HeightForCharacterResult == nil then
			Object:PivotTo(p2 * CFrame.new(X, 0, 0) * CFrame.Angles(0, math.pi, 0))
		else
			local HumanoidRootPart = Object:FindFirstChild("HumanoidRootPart")
			HumanoidRootPart.Anchored = true
			Object.PrimaryPart = HumanoidRootPart
			Object:PivotTo(p2 * CFrame.new(X, HeightForCharacterResult, 0) * CFrame.Angles(0, math.pi, 0))
		end
	end
}