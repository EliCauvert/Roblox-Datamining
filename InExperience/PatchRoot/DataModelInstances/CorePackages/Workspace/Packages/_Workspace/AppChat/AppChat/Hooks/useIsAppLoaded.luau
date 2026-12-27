local AppChat = script:FindFirstAncestor("AppChat")
local UseSignalStateFunction = require(AppChat.Parent.SignalsReact).useSignalState
local GetAppLoadedStoreModule = require(AppChat.Stores.GetAppLoadedStore)

return function()
	-- upvalues: UseSignalStateFunction (copy), GetAppLoadedStoreModule (copy)
	return UseSignalStateFunction(GetAppLoadedStoreModule(false).getAppLoaded)
end