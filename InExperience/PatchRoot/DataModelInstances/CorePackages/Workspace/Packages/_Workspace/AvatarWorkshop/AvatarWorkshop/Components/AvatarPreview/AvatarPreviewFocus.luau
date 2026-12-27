local FocusType = require(script:FindFirstAncestor("AvatarWorkshop").Parent.AvatarExperienceModel).Enums.FocusType
local config = {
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
local config1 = {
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
		-- upvalues: config1 (copy), config (copy)
		local List = {}
		
		for _, ChildName in (if HumanoidRigType == Enum.HumanoidRigType.R6 then config1 else config)[p1] or {} do
			local Child = Object:FindFirstChild(ChildName)
			
			if Child and Child:IsA("BasePart") then
				table.insert(List, Child)
			end
		end
		return List
	end
}