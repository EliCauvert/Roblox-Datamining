local Parent = script.Parent.Parent
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local MessageBusModule = require(Parent.MessageBus.messageBus)

return table.freeze({
	getDeviceMemoryTier = function(): string?
		-- upvalues: MessageBusModule (copy), HostFlagsModule (copy)
		local Success, Result = pcall(function()
			-- upvalues: MessageBusModule (upval)
			return MessageBusModule.call(MessageBusModule.getMessageId("SystemInfo", "getSystemInfo"), { "maxMemory" })
		end)
		
		if not Success or typeof(Result) ~= "table" then
			return nil
		end
		local Number: number? = tonumber(Result.maxMemory)
		
		if Number then
			local HostFlagsModuleResult = HostFlagsModule()
			
			return if Number <= HostFlagsModuleResult.FIntReactLowEndMemoryCutoff then "LowEnd" elseif HostFlagsModuleResult.FIntReactHighEndMemoryCutoff <= Number then "HighEnd" else "MidTier"
		else
			return nil
		end
	end
})