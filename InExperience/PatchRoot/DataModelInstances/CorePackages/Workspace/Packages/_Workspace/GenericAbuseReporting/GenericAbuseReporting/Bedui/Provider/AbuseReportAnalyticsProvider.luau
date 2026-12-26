-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local ReactModule = require(GenericAbuseReporting.Parent.React)
local AbuseReportAnalyticsContextModule = require(GenericAbuseReporting.Bedui.Provider.AbuseReportAnalyticsContext)
local _ = require(GenericAbuseReporting.Enums.AbuseVector)
local _ = require(GenericAbuseReporting.Bedui.Utils.BeduiAnalytics)

return function(p1)
	-- upvalues: ReactModule (copy), AbuseReportAnalyticsContextModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	
	return ReactModule.createElement(AbuseReportAnalyticsContextModule.Provider, {
		value = {
			abuseVector = p1.abuseVector,
			isReportSubmitted = UseStateResult,
			setIsReportSubmitted = UseStateResult2
		}
	}, p1.children)
end