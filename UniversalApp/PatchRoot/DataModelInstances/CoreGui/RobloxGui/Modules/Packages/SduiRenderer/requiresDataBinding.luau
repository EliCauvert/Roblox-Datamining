local _ = script:FindFirstAncestor("SduiRenderer").Parent

return function(p1): boolean
	return p1.hasBindings == true or (p1.propSignals ~= nil or p1.componentFilterSignal ~= nil or p1._requiresDataBinding == true)
end