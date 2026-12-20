local _ = script:FindFirstAncestor("PageRuntime").Parent
local RouteParameterKeySuffixModule = require(script.Parent.routeParameterKeySuffix)

return function(p1, p2)
	-- upvalues: RouteParameterKeySuffixModule (copy)
	local RouteParameterKeySuffixModuleResult = RouteParameterKeySuffixModule(p1.requestOptions, p2)
	
	return if RouteParameterKeySuffixModuleResult == nil then nil else ((if p1.data then p1.data.key else nil) or p1.name) .. RouteParameterKeySuffixModuleResult
end