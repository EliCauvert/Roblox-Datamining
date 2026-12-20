local Parent = script:FindFirstAncestor("SduiBuilderDev").Parent.Parent
local GetContentSourcesFunction = require(Parent.SduiBuilder.getContentSources).getContentSources
local SetSduiAppFunctionsFunction = require(Parent.SduiBuilder.SduiEnvironment).setSduiAppFunctions
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost

return function(p1)
	-- upvalues: GetRuntimeHostFunction (copy), GetContentSourcesFunction (copy), SetSduiAppFunctionsFunction (copy)
	local List = {}
	local P0 = p1 or {}
	local Analytics = GetRuntimeHostFunction().analytics
	local ReportErrorFunction = Analytics.reportError
	Analytics.reportError = P0.reportError or function(Err, Context)
		-- upvalues: List (copy), ReportErrorFunction (copy)
		table.insert(List, { err = Err, context = Context })
		ReportErrorFunction(Err, Context)
	end
	local ContentSources = GetContentSourcesFunction()
	ContentSources.clear()
	local HydrationSources = P0.hydrationSources or {}
	for i, hydrationSource in HydrationSources do
		local Copy = table.clone(hydrationSource)
		Copy.kind = "hydration"
		ContentSources.register(i, Copy)
	end
	local ClientSources = P0.clientSources or {}
	for i1, clientSource in ClientSources do
		ContentSources.register(i1, { kind = "client", read = clientSource })
	end
	local config = {
		getDependencies = P0.getDependencies or function(_)
			return nil
		end,
		getImageData = P0.getImageData or function(_)
			return nil
		end,
		getVideoElectionPolicy = P0.getVideoElectionPolicy
	}
	SetSduiAppFunctionsFunction(config)
	
	return config, List
end