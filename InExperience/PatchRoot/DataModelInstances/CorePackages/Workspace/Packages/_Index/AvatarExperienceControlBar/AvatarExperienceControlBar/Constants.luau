-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local FFlagAXResetAvatarButton = require(script:FindFirstAncestor("AvatarExperienceControlBar").Parent.AvatarExperienceFlags).FFlagAXResetAvatarButton
local List = if FFlagAXResetAvatarButton then {
	Enum.AssetType.Head, Enum.AssetType.Face, Enum.AssetType.Torso,
	Enum.AssetType.RightArm, Enum.AssetType.LeftArm, Enum.AssetType.LeftLeg,
	Enum.AssetType.RightLeg, Enum.AssetType.HairAccessory,
	Enum.AssetType.ClimbAnimation, Enum.AssetType.FallAnimation,
	Enum.AssetType.IdleAnimation, Enum.AssetType.JumpAnimation,
	Enum.AssetType.RunAnimation, Enum.AssetType.SwimAnimation,
	Enum.AssetType.WalkAnimation, Enum.AssetType.EmoteAnimation,
	Enum.AssetType.EyebrowAccessory, Enum.AssetType.EyelashAccessory,
	Enum.AssetType.MoodAnimation, Enum.AssetType.DynamicHead
} else nil
local AssetTypeStringsToKeep = {}

if FFlagAXResetAvatarButton then
	for _, Value in List do
		table.insert(AssetTypeStringsToKeep, (tostring(Value.Value)))
	end
end
return {
	AssetTypesToKeep = List,
	AssetTypeStringsToKeep = AssetTypeStringsToKeep
}