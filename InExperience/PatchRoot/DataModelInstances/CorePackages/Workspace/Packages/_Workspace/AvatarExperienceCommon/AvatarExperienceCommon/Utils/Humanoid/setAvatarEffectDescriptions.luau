-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local SpawnEffectAssetTypeIdString = require(script:FindFirstAncestor("AvatarExperienceCommon").Constants).SPAWN_EFFECT_ASSET_TYPE_ID_STRING

return function(Parent, p1)
	-- upvalues: SpawnEffectAssetTypeIdString (copy)
	for _, AvatarEffectDescription in Parent:GetChildren() do
		if AvatarEffectDescription:IsA("AvatarEffectDescription") then
			AvatarEffectDescription:Destroy()
		end
	end
	for i in p1[SpawnEffectAssetTypeIdString] or {} do
		local AvatarEffectDescription = Instance.new("AvatarEffectDescription")
		AvatarEffectDescription.AssetId = tonumber(i)
		AvatarEffectDescription.EffectType = Enum.AvatarEffectType.Spawn
		AvatarEffectDescription.Parent = Parent
	end
end