-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local SignalsModule = require(AvatarWorkshop.Parent.Signals)
local CreateExperienceAvatarSupportStoreModule = require(AvatarWorkshop.Stores.Creators.createExperienceAvatarSupportStore)

return SignalsModule.createComputed(function()
	-- upvalues: CreateExperienceAvatarSupportStoreModule (copy)
	return CreateExperienceAvatarSupportStoreModule()
end)