local _ = script:FindFirstAncestor("AppChrome").Parent
local RouteChromeModule = require(script.Parent.routeChrome)

local function _(p1, p2): boolean
	local GetResult = p1.get(p2.name)
	
	return GetResult ~= nil and GetResult.kind == "page" and GetResult.options.presentation == "overlay"
end

local _ = function(p1)
	-- upvalues: RouteChromeModule (copy)
	local Entry = p1.entries[#p1.entries]
	local RouteChromeModuleResult = RouteChromeModule(p1.registry, Entry)
	
	return if RouteChromeModuleResult and RouteChromeModuleResult.isInnerBack == true then Entry else nil
end

return table.freeze({
	canGoBack = function(p1, p2, p3): boolean
		-- upvalues: RouteChromeModule (copy)
		local Entries = p1.entries
		local Entry = p1.entries[#p1.entries]
		local RouteChromeModuleResult = RouteChromeModule(p1.registry, Entry)
		local Entry1 = if RouteChromeModuleResult and RouteChromeModuleResult.isInnerBack == true then Entry else nil
		
		if Entry1 then
			local IsInnerNavigationAtRootFunction = p1.isInnerNavigationAtRoot
			
			return IsInnerNavigationAtRootFunction ~= nil and not IsInnerNavigationAtRootFunction(Entry1.key, p3)
		end
		local RouteChromeModuleResult1 = RouteChromeModule(p1.registry, p2)
		
		if RouteChromeModuleResult1 and RouteChromeModuleResult1.shouldAlwaysShowBackButton == true then
			return true
		end
		for i = #Entries, 1, -1 do
			local GetResult = p1.registry.get(Entries[i].name)
			
			if GetResult == nil or GetResult.kind ~= "page" or GetResult.options.presentation ~= "overlay" then
				local RouteChromeModuleResult2 = RouteChromeModule(p1.registry, Entries[i])
				
				return (not RouteChromeModuleResult2 or RouteChromeModuleResult2.isNativeWrapper ~= true or p1.shouldShowBackOverNativeWrapper == true) and i > 1
			end
		end
		return false
	end,
	backTarget = function(p4): string
		-- upvalues: RouteChromeModule (copy)
		local Entry = p4.entries[#p4.entries]
		local RouteChromeModuleResult = RouteChromeModule(p4.registry, Entry)
		local Entry1 = if RouteChromeModuleResult and RouteChromeModuleResult.isInnerBack == true then Entry else nil
		
		return if Entry1 then "inner" else "app"
	end
})