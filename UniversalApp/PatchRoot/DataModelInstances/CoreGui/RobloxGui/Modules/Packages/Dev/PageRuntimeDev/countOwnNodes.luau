local CountNodesModule = require(script.Parent.countNodes)

return function(Callback)
	-- upvalues: CountNodesModule (copy)
	local CountNodesModuleResult = CountNodesModule((Callback(true)))
	local CountNodesModuleResult1 = CountNodesModule((Callback(false)))
	
	return {
		signals = CountNodesModuleResult1.signals - CountNodesModuleResult.signals,
		computeds = CountNodesModuleResult1.computeds - CountNodesModuleResult.computeds,
		effects = CountNodesModuleResult1.effects - CountNodesModuleResult.effects
	}
end