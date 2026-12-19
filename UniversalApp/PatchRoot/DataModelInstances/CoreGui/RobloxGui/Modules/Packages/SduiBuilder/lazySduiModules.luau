return table.freeze({
	getSduiLoadTimer = function()
		return require(script.Parent.Response.SduiLoadTimer)
	end,
	getSduiLogger = function()
		return require(script.Parent.SduiLogger)
	end,
	getSduiParseHelpers = function()
		return require(script.Parent.SduiParseHelpers)
	end,
	getSduiRetryPolicy = function()
		return require(script.Parent.Response.SduiRetryPolicy)
	end,
	getSduiPageAnalytics = function()
		return require(script.Parent.Analytics.SduiPageAnalytics)
	end,
	getSduiProtobufResponseHelpers = function()
		return require(script.Parent.Response.SduiProtobufResponseHelpers)
	end
})