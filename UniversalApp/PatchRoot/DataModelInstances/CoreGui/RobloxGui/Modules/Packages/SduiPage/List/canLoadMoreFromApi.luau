local PageResourcesModule = require(script.Parent.Parent.pageResources)

return function(p1)
	-- upvalues: PageResourcesModule (copy)
	local FindResult = PageResourcesModule.find(p1.configKey)
	
	return FindResult ~= nil and FindResult.resource.canLoadMore({ identifier = p1.identifier })
end