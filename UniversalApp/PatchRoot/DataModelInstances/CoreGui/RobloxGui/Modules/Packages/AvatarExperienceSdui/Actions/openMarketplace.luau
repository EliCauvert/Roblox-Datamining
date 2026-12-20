local RuntimeHostModule = require(script:FindFirstAncestor("AvatarExperienceSdui").Parent.Host.RuntimeHost)

return {
	handle = function(_, _, _, _, _)
		-- upvalues: RuntimeHostModule (copy)
		RuntimeHostModule.getRuntimeHost().showDialog({
			route = "PortPlaceholder",
			routeParameters = { surface = "Catalog" }
		})
	end
}