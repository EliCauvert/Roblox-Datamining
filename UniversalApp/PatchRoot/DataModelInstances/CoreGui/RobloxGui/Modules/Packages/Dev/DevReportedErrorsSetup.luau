local ReportedErrorsModule = require(script.Parent.HostDev.reportedErrors)
require(script.Parent.JestGlobals).afterEach(function()
	-- upvalues: ReportedErrorsModule (copy)
	local TakeAllResult = ReportedErrorsModule.takeAll()
	
	if #TakeAllResult > 0 then
		error(`host.analytics.reportError was given {#TakeAllResult} error(s) this test did not take (fake.takeReportedErrors()):\n{table.concat(TakeAllResult, "\n")}`, 0)
	end
end)