local RuntimeHostModule = require(script:FindFirstAncestor("PersonalizationSettingsItem").Parent.Host.RuntimeHost)

return function(_)
	-- upvalues: RuntimeHostModule (copy)
	RuntimeHostModule.getRuntimeHost().showDialog({
		route = "PortPlaceholder",
		routeParameters = { surface = "AccountSettings" }
	})
end