local ReportAppErrorModule = require(script:FindFirstAncestor("BuyRobuxHeaderWidget").Parent.TelemetryFields.reportAppError)

return table.freeze({
	report = function(p1, p2, p3)
		-- upvalues: ReportAppErrorModule (copy)
		ReportAppErrorModule("BuyRobuxHeaderWidget", p1, p2, p3)
	end
})