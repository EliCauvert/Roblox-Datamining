-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ExpChatShared = script:FindFirstAncestor("ExpChatShared")
local Flags = ExpChatShared.Flags
local RoduxModule = require(ExpChatShared.Parent.Rodux)
local GetFFlagUseCharacterStoreModule = require(Flags.getFFlagUseCharacterStore)

return RoduxModule.combineReducers({
	byUserId = require(script.Parent.byUserId),
	byDisplayName = require(script.Parent.byDisplayName),
	byUsername = require(script.Parent.byUsername),
	charactersByUserId = if GetFFlagUseCharacterStoreModule() then nil else require(script.Parent.charactersByUserId)
})