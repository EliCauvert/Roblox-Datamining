local SduiBuilderLocalTypes = require(script:FindFirstAncestor("SduiBuilder").Parent.Host.HostScope).declare("SduiBuilder.localTypes", function()
	return { components = {}, actions = {}, impressions = {} }
end)

return table.freeze({
	installLocalTypes = function(List)
		-- upvalues: SduiBuilderLocalTypes (copy)
		for i, value in List do
			local GetResultEntry = SduiBuilderLocalTypes.get()[i]
			
			if GetResultEntry ~= nil then
				for _, value1 in value do
					GetResultEntry[value1] = value1
				end
			end
		end
	end,
	getLocalType = function(p1, p2)
		-- upvalues: SduiBuilderLocalTypes (copy)
		return SduiBuilderLocalTypes.get()[p1][p2]
	end,
	lazyActionHandlerConfig = function(Callback)
		local t = {}
		
		function t.lazyHandler()
			-- upvalues: Callback (copy), t (copy)
			local CallbackResult = Callback()
			t.skipDefaultActionReport = CallbackResult.skipDefaultActionReport
			t.telemetryHandler = CallbackResult.telemetryHandler
			
			return CallbackResult.handler
		end
		
		return t
	end,
	lazyImpressionHandlerConfig = function(Callback)
		local t = {}
		
		function t.lazyHandler()
			-- upvalues: Callback (copy), t (copy)
			local CallbackResult = Callback()
			t.skipItemImpressionsLog = CallbackResult.skipItemImpressionsLog
			
			return CallbackResult.handler
		end
		
		return t
	end
})