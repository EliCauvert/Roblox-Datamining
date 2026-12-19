local _ = script:FindFirstAncestor("SduiPage").Parent
local GetSduiRouteInfoModule = require(script.Parent.getSduiRouteInfo)

return function(Callback)
	-- upvalues: GetSduiRouteInfoModule (copy)
	return function(p1)
		-- upvalues: GetSduiRouteInfoModule (upval), Callback (copy)
		local SduiRouteInfoModule = GetSduiRouteInfoModule(Callback(p1))
		
		return if SduiRouteInfoModule then SduiRouteInfoModule.pageData.dataVersion else nil
	end
end