local Parent = script:FindFirstAncestor("SduiPage").Parent
local PromiseModule = require(Parent.Promise)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local GetSduiLoggerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLogger
local PageResourcesModule = require(script.Parent.pageResources)

return function(p1)
	-- upvalues: PageResourcesModule (copy), GetSduiLoggerFunction (copy), SduiErrorsModule (copy), PromiseModule (copy)
	local FindResult = PageResourcesModule.find(p1.configKey)
	
	if FindResult == nil then
		GetSduiLoggerFunction().reportError(SduiErrorsModule.SduiErrorType.FailedToFetchPage, { message = `No requestData for refresh: {p1.configKey}` }, "unknown")
		
		return PromiseModule.resolve()
	else
		local Resource = FindResult.resource
		
		return Resource.refresh({
			cause = p1.cause or "store",
			timer = p1.loadTimer.timer,
			input = p1.input
		}):andThen(function()
			-- upvalues: Resource (copy)
			return { isOk = Resource.uiStatus(false) ~= "Error" }
		end)
	end
end