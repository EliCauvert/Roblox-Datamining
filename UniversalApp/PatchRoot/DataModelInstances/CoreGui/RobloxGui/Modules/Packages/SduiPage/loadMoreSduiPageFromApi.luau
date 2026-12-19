local Parent = script:FindFirstAncestor("SduiPage").Parent
local PromiseModule = require(Parent.Promise)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local GetSduiLoggerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLogger
local ResolveSduiCacheEntryModule = require(Parent.SduiBuilder.Response.resolveSduiCacheEntry)
local PageResourcesModule = require(script.Parent.pageResources)

return function(p1)
	-- upvalues: SduiErrorsModule (copy), PageResourcesModule (copy), GetSduiLoggerFunction (copy), PromiseModule (copy), ResolveSduiCacheEntryModule (copy)
	local FailedToPaginateRequest = SduiErrorsModule.SduiErrorType.FailedToPaginateRequest
	local FindResult = PageResourcesModule.find(p1.configKey)
	
	if FindResult == nil then
		GetSduiLoggerFunction().reportError(FailedToPaginateRequest, { message = `No requestData for {p1.configKey}` }, "unknown")
		
		return PromiseModule.resolve()
	end
	local DataResult = FindResult.resource.data(false)
	
	if ResolveSduiCacheEntryModule(if DataResult then DataResult.entries else nil, p1.configKey, p1.identifier) == nil then
		GetSduiLoggerFunction().reportError(FailedToPaginateRequest, {
			message = `No entry data for {p1.configKey}`,
			name = FindResult.surfaceKey
		}, FindResult.surfaceKey)
		
		return PromiseModule.resolve()
	else
		return FindResult.resource.loadMore({ identifier = p1.identifier, loadTimer = p1.loadTimer })
	end
end