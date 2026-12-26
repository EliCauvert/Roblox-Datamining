-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local SignalsModule = require(MomentsCreation.Parent.Signals)
local CreateMusicStoreModule = require(MomentsCreation.Stores.createMusicStore)

return SignalsModule.createComputed(function()
	-- upvalues: CreateMusicStoreModule (copy)
	return CreateMusicStoreModule()
end)