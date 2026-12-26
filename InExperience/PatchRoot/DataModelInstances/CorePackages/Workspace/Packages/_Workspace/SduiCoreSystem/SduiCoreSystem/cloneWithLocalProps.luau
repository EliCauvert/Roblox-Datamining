-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ReactModule = require(script:FindFirstAncestor("SduiCoreSystem").Parent.React)

return function(p1, List)
	-- upvalues: ReactModule (copy)
	local Props = p1.props
	local ComponentConfig = Props.componentConfig
	
	if not ComponentConfig or not ComponentConfig.__isClientBinding then
		return ReactModule.cloneElement(p1, List)
	end
	local Copy = table.clone(Props.extraLocalProps or {})
	
	for i, Value in List do
		Copy[i] = Value
	end
	return ReactModule.cloneElement(p1, { extraLocalProps = Copy })
end