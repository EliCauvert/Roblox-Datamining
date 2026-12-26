-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local FFlagAXSpawnEffectSaveRoundTrip = require(game:GetService("CorePackages").Workspace.Packages.AvatarExperienceFlags).FFlagAXSpawnEffectSaveRoundTrip
local List = {
	"ClimbAnimation", "Face", "FallAnimation", "GraphicTShirt", "Head",
	"IdleAnimation", "JumpAnimation", "LeftArm", "LeftLeg", "Pants", "RightArm",
	"RightLeg", "RunAnimation", "Shirt", "SwimAnimation", "Torso", "WalkAnimation"
}

return function(Humanoid: Humanoid)
	-- upvalues: List (copy), FFlagAXSpawnEffectSaveRoundTrip (copy)
	local List1 = {}
	
	for _, Value in ipairs(List) do
		local HumanoidEntry = Humanoid[Value]
		
		if typeof(HumanoidEntry) == "number" and HumanoidEntry > 0 then
			table.insert(List1, HumanoidEntry)
		elseif typeof(HumanoidEntry) == "string" and HumanoidEntry ~= "" then
			for i in HumanoidEntry:gmatch("([%d]+),?") do
				table.insert(List1, (tonumber(i)))
			end
		end
	end
	for _, Accessory in ipairs((Humanoid:GetAccessories(true))) do
		table.insert(List1, Accessory.AssetId)
	end
	for _, Child in Humanoid:GetChildren() do
		if (Child:IsA("MakeupDescription") or FFlagAXSpawnEffectSaveRoundTrip and Child:IsA("AvatarEffectDescription")) and Child.AssetId > 0 then
			table.insert(List1, Child.AssetId)
		end
	end
	local Emotes = Humanoid:GetEmotes()
	
	for _, EquippedEmote in ipairs((Humanoid:GetEquippedEmotes())) do
		local Emote = Emotes[EquippedEmote.Name]
		
		if Emote then
			for _, Value1 in ipairs(Emote) do
				table.insert(List1, Value1)
			end
		end
	end
	return List1
end