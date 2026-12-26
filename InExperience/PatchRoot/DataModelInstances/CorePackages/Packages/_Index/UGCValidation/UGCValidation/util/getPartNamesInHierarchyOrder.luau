-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return function(AssetType)
	if Enum.AssetType.LeftArm == AssetType then
		return { "LeftUpperArm", "LeftLowerArm", "LeftHand" }
	elseif Enum.AssetType.RightArm == AssetType then
		return { "RightUpperArm", "RightLowerArm", "RightHand" }
	elseif Enum.AssetType.LeftLeg == AssetType then
		return { "LeftUpperLeg", "LeftLowerLeg", "LeftFoot" }
	elseif Enum.AssetType.RightLeg == AssetType then
		return { "RightUpperLeg", "RightLowerLeg", "RightFoot" }
	elseif Enum.AssetType.DynamicHead == AssetType then
		return { "Head" }
	elseif Enum.AssetType.Torso == AssetType then
		return { "LowerTorso", "UpperTorso" }
	else
		assert(false, "Invalid asset type")
		
		return {}
	end
end