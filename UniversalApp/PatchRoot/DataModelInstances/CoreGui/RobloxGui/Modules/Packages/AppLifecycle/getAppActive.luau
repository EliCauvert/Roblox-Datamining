local AppLifecycleAppActive = require(script:FindFirstAncestor("AppLifecycle").Parent.Host.hostScoped)("AppLifecycle.appActive", (require(script.Parent.createAppPause)))

return function()
	-- upvalues: AppLifecycleAppActive (copy)
	return AppLifecycleAppActive.get().isActive
end