local _ = script:FindFirstAncestor("AppChrome").Parent
local RouteChromeModule = require(script.Parent.routeChrome)

return table.freeze({
	resolvePlacement = function(p1, p2): string
		return if p1 and not p2 then "bottom" else "rail"
	end,
	resolveVisible = function(p1)
		-- upvalues: RouteChromeModule (copy)
		local config = {
			viewportSize = p1.viewportSize,
			isPortrait = not p1.isLandscape
		}
		local Transient = if p1.transient then p1.registry.getTransient(p1.transient.name, p1.transient.element) else nil
		local Chrome = if Transient then Transient.options.chrome else nil
		local NavBar = if Chrome then Chrome.navBar else nil
		
		if NavBar ~= nil then
			local NavBarResult = if type(NavBar) == "function" then NavBar(config) else NavBar
			
			return if NavBarResult == "policy" then p1.isUsuallyPresent else NavBarResult ~= "hidden"
		end
		local RouteChromeModuleResult = RouteChromeModule(p1.registry, p1.entries[#p1.entries])
		
		if RouteChromeModuleResult and RouteChromeModuleResult.doesOverrideAppRouterTabBarControl == true then
			return p1.isOwnVisible ~= false
		end
		local NavBar1 = nil
		for i = #p1.entries, 1, -1 do
			local RouteChromeModuleResult1 = RouteChromeModule(p1.registry, p1.entries[i])
			NavBar1 = if RouteChromeModuleResult1 then RouteChromeModuleResult1.navBar else nil
			
			if NavBar1 ~= nil then
				local NavBarResult = if type(NavBar1) == "function" then NavBar1(config) else NavBar1
				
				return if NavBarResult == "policy" then p1.isUsuallyPresent else NavBarResult ~= "hidden"
			end
		end
		return true
	end
})