local _ = script:FindFirstAncestor("AppChrome").Parent
local BackVisibilityModule = require(script.Parent.backVisibility)

return function(p1, p2)
	-- upvalues: BackVisibilityModule (copy)
	local v1 = nil
	
	for _, entry in p1.entries do
		if entry.key == p1.active then
			v1 = entry
		end
	end
	if v1 == nil then
		return false
	end
	local GetResult = p1.registry.get(v1.name)
	
	if GetResult == nil or GetResult.kind ~= "page" then
		return false
	else
		local Chrome = GetResult.options.chrome
		
		return (not Chrome or Chrome.hasReturnAffordance ~= false) and ((GetResult.options.header == nil or Chrome ~= nil and Chrome.hasHeaderBar == false) and (p1.isWindow == true and v1.key == p1.entries[1].key or BackVisibilityModule.canGoBack(p1, v1, p2)))
	end
end