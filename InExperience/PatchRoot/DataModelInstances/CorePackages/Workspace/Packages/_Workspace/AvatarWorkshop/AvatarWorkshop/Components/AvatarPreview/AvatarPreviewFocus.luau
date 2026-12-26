-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local FocusType = require(script:FindFirstAncestor("AvatarWorkshop").Parent.AvatarExperienceModel).Enums.FocusType
local Map = {
	[FocusType.Legs] = {
		"RightUpperLeg", "LeftUpperLeg", "RightLowerLeg", "LeftLowerLeg", "RightFoot",
		"LeftFoot"
	},
	[FocusType.Face] = { "Head" },
	[FocusType.Arms] = {
		"UpperTorso", "RightUpperArm", "LeftUpperArm", "RightLowerArm", "LeftLowerArm",
		"RightHand", "LeftHand"
	},
	[FocusType.Head] = { "Head" },
	[FocusType.Neck] = { "Head", "UpperTorso" },
	[FocusType.Waist] = { "LowerTorso", "RightUpperLeg", "LeftUpperLeg" },
	[FocusType.Shoulders] = { "Head", "RightUpperArm", "LeftUpperArm" }
}
local Map1 = {
	[FocusType.Legs] = { "Right Leg", "Left Leg" },
	[FocusType.Face] = { "Head" },
	[FocusType.Arms] = { "Torso", "Right Arm", "Left Arm" },
	[FocusType.Head] = { "Head" },
	[FocusType.Neck] = { "Head", "Torso" },
	[FocusType.Waist] = { "Torso", "Right Leg", "Left Leg" },
	[FocusType.Shoulders] = { "Head", "Right Arm", "Left Arm" }
}

return {
	getFocusParts = function(Object, HumanoidRigType, p1)
		-- upvalues: Map1 (copy), Map (copy)
		local Children = {}
		
		for _, ChildName in (if HumanoidRigType == Enum.HumanoidRigType.R6 then Map1 else Map)[p1] or {} do
			local Child = Object:FindFirstChild(ChildName)
			
			if Child and Child:IsA("BasePart") then
				table.insert(Children, Child)
			end
		end
		return Children
	end
}