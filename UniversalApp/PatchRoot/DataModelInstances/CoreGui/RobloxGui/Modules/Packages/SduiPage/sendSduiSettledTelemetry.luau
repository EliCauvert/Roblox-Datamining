local GetSduiPageAnalyticsFunction = require(script:FindFirstAncestor("SduiPage").Parent.SduiBuilder.lazySduiModules).getSduiPageAnalytics

return function(p1, p2, p3, p4)
	-- upvalues: GetSduiPageAnalyticsFunction (copy)
	local SduiPageAnalytics = GetSduiPageAnalyticsFunction()
	local Response = p4.response
	local StatusCode = if Response then Response.statusCode else nil
	SduiPageAnalytics.sendPageStatusEvent(p1, p2, StatusCode, nil)
	
	if not p4.isDropped and Response and Response.statusCode < 400 and Response.responseBody ~= nil then
		SduiPageAnalytics.sendPagePayloadSizeEvent(p1, p2, Response.responseBody)
	end
	SduiPageAnalytics.sendRequestOutcomeCounter(p1, p2, p3, if p4.isOk or p4.isDropped then "success" else "failure", StatusCode, nil)
end