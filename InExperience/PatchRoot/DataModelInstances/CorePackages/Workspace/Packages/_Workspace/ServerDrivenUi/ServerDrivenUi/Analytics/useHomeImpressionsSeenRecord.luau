local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.SduiCoreSystem)
local AppPage = require(Parent.RobloxAppEnums).AppPage

return function(p1, p2, p3)
	-- upvalues: ReactModule (copy), AppPage (copy)
	local UseResult = ReactModule.useCallback(function(p4)
		-- upvalues: p3 (copy)
		local v1 = p3[p4]
		
		return if v1 == nil then nil else v1.id
	end, { p2, p3 })
	
	if (p1.routeName or p1.appPage) == AppPage.Home then
		return true, UseResult
	else
		return nil, nil
	end
end