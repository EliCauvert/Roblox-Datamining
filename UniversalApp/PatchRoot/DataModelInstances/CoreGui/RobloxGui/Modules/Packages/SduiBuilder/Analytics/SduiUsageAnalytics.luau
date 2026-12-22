local SduiUsageTelemetryModule = require(script.Parent.Parent.Generated.SduiUsageTelemetry)
local SendSduiTypeUsageFunction = SduiUsageTelemetryModule.sendSdui_type_usage

local function joinSet(ActionParameters): string
	local List = {}
	
	for i, _ in ActionParameters do
		table.insert(List, i)
	end
	table.sort(List)
	
	return table.concat(List, ",")
end

return {
	sendTypeUsageEvent = function(p1)
		-- upvalues: SendSduiTypeUsageFunction (copy), joinSet (copy)
		SendSduiTypeUsageFunction({
			page = p1.page,
			version = p1.version,
			components = joinSet(p1.componentTypes),
			actions = joinSet(p1.actionTypes)
		})
	end,
	sendParameterUsageEvent = function(p1)
		-- upvalues: SduiUsageTelemetryModule (copy), joinSet (copy)
		SduiUsageTelemetryModule.sendSdui_param_usage({
			page = p1.page,
			version = p1.version,
			props = joinSet(p1.props),
			actionParams = joinSet(p1.actionParameters)
		})
	end
}