local PageTelemetryModule = require(script.Parent.Generated.PageTelemetry)
local SendLuaPageLoadFunction = PageTelemetryModule.sendLuaPageLoad
local SendLuaPageUnloadFunction = PageTelemetryModule.sendLuaPageUnload
local SendPageHeartbeatFunction = PageTelemetryModule.sendPageHeartbeat
local SendUserInteractionsFunction = PageTelemetryModule.sendUserInteractions

return table.freeze({
	logLuaPageLoad = function(Page, PreviousPage, PreviousDetail)
		-- upvalues: SendLuaPageLoadFunction (copy)
		SendLuaPageLoadFunction("AppRouter", {
			page = Page,
			locale = game:GetService("LocalizationService").RobloxLocaleId,
			previousPage = PreviousPage,
			previousDetail = PreviousDetail
		})
	end,
	logLuaPageUnload = function(Page, NextPage, NextDetail, TimeOnPage)
		-- upvalues: SendLuaPageUnloadFunction (copy)
		SendLuaPageUnloadFunction("AppRouter", {
			page = Page,
			locale = game:GetService("LocalizationService").RobloxLocaleId,
			nextPage = NextPage,
			nextDetail = NextDetail,
			timeOnPage = TimeOnPage
		})
	end,
	logPageHeartbeat = function(p1, Url)
		-- upvalues: SendPageHeartbeatFunction (copy)
		SendPageHeartbeatFunction(`heartbeat{p1}`, { url = Url })
	end,
	logUserInteractions = function(p1)
		-- upvalues: SendUserInteractionsFunction (copy)
		SendUserInteractionsFunction(p1)
	end
})