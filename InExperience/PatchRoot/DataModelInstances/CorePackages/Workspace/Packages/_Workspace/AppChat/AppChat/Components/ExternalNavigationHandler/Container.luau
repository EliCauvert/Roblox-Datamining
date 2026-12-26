-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local ExternalNavigationHandlerModule = require(script.Parent.ExternalNavigationHandler)
local GetExternalNavigationRequestStoreModule = require(AppChat.Stores.GetExternalNavigationRequestStore)

return (ReactModule.memo(function(p1)
	-- upvalues: GetExternalNavigationRequestStoreModule (copy), UseSignalStateFunction (copy), ReactModule (copy), ExternalNavigationHandlerModule (copy), CryoModule (copy)
	local ExternalNavigationRequestStoreModule = GetExternalNavigationRequestStoreModule(false)
	
	return ReactModule.createElement(ExternalNavigationHandlerModule, CryoModule.Dictionary.join(p1, UseSignalStateFunction(ExternalNavigationRequestStoreModule.getRequest), {
		completeExternalNavigation = ExternalNavigationRequestStoreModule.completeExternalNavigation
	}))
end))