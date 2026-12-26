-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local SignalsReactModule = require(AvatarWorkshop.Parent.SignalsReact)
local _ = require(AvatarWorkshop.Stores.Creators.createSaveAvatarFlowStore)
local GetSaveAvatarFlowStoreModule = require(AvatarWorkshop.Stores.Getters.getSaveAvatarFlowStore)
local UseSignalStateFunction = SignalsReactModule.useSignalState

return function()
	-- upvalues: UseSignalStateFunction (copy), GetSaveAvatarFlowStoreModule (copy)
	return UseSignalStateFunction(GetSaveAvatarFlowStoreModule).start
end