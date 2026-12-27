local ReactModule = require(script:FindFirstAncestor("SduiCoreSystem").Parent.React)

return function(p1, List)
	-- upvalues: ReactModule (copy)
	local Props = p1.props
	local ComponentConfig = Props.componentConfig
	
	if not ComponentConfig or not ComponentConfig.__isClientBinding then
		return ReactModule.cloneElement(p1, List)
	end
	local Copy = table.clone(Props.extraLocalProps or {})
	
	for i, value in List do
		Copy[i] = value
	end
	return ReactModule.cloneElement(p1, { extraLocalProps = Copy })
end