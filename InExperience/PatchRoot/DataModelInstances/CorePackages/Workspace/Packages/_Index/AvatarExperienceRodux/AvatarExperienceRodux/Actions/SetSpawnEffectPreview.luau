-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceRodux").Parent
local ArgCheckModule = require(Parent.ArgCheck)

return require(Parent.Rodux).makeActionCreator(script.Name, function(AssetId)
	-- upvalues: ArgCheckModule (copy)
	if AssetId ~= nil then
		ArgCheckModule.isType(AssetId, "string", "SetSpawnEffectPreview: assetId")
	end
	return { assetId = AssetId }
end)