local PromiseModule = require(script:FindFirstAncestor("SduiPage").Parent.Promise)
local PageResourcesModule = require(script.Parent.pageResources)

return function(p1)
	-- upvalues: PageResourcesModule (copy), PromiseModule (copy)
	local FindResult = PageResourcesModule.find(p1.configKey)
	
	return if FindResult == nil then PromiseModule.resolve(false) else FindResult.resource.refreshItem({
		key = p1.key,
		input = p1.input,
		timer = p1.loadTimer.timer,
		isOmissionExpected = p1.isOmissionExpected
	})
end