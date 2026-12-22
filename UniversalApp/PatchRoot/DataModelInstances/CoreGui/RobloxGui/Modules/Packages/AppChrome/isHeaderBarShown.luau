local _ = script:FindFirstAncestor("AppChrome").Parent
local RouteChromeModule = require(script.Parent.routeChrome)

local function _(p1, p2): boolean
	local GetResult = if p2 then p1.get(p2.name) else nil
	
	return GetResult ~= nil and GetResult.options.header ~= nil
end

return function(p1, p2, p3): boolean
	-- upvalues: RouteChromeModule (copy)
	local GetResult = if p2 then p1.get(p2.name) else nil
	
	if GetResult == nil or GetResult.options.header == nil then
		local GetResult1 = if p3 then p1.get(p3.name) else nil
		
		if GetResult1 == nil or GetResult1.options.header == nil then
			return false
		end
	end
	local RouteChromeModuleResult = RouteChromeModule(p1, p2)
	
	return RouteChromeModuleResult == nil or RouteChromeModuleResult.hasHeaderBar ~= false
end