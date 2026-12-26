-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local UseSignalStateFunction = require(AppChat.Parent.SignalsReact).useSignalState
local GetAppLoadedStoreModule = require(AppChat.Stores.GetAppLoadedStore)

return function()
	-- upvalues: UseSignalStateFunction (copy), GetAppLoadedStoreModule (copy)
	return UseSignalStateFunction(GetAppLoadedStoreModule(false).getAppLoaded)
end