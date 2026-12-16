local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local AnalyticsData = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.analytics_data

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), { prop_condition = require(script.Parent.prop_condition) }, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: AnalyticsData (copy)
	return require(AnalyticsData)
end))