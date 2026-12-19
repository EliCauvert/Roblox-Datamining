local Parent = script:FindFirstAncestor("SduiPage").Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local GetSduiCapabilitiesModule = require(Parent.SduiBuilder.getSduiCapabilities)
local GetSduiTemplateStoreModule = require(Parent.SduiBuilder.getSduiTemplateStore)

return function(p1)
	-- upvalues: GetRuntimeHostFunction (copy), GetSduiTemplateStoreModule (copy), GetSduiCapabilitiesModule (copy)
	return {
		systemInfo = function()
			-- upvalues: GetRuntimeHostFunction (upval)
			return GetRuntimeHostFunction().device.systemInfo()
		end,
		cachedTemplateIds = function()
			-- upvalues: GetSduiTemplateStoreModule (upval), p1 (copy)
			return GetSduiTemplateStoreModule().getCachedRobloxComponentToTemplateId(p1)
		end,
		clientCapabilities = function()
			-- upvalues: GetSduiCapabilitiesModule (upval)
			return GetSduiCapabilitiesModule().buildClientCapabilities()
		end
	}
end