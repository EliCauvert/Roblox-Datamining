local PageResourcesModule = require(script.Parent.pageResources)

return function(p1)
	-- upvalues: PageResourcesModule (copy)
	local FindResult = PageResourcesModule.find(p1)
	
	return FindResult ~= nil and FindResult.resource.isInFlight()
end