-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local DependenciesModule = require(script:FindFirstAncestor("AuthCommon").dependencies)
local KeystoreEventConstantsModule = require(script.Parent.KeystoreEventConstants)
local NewResult = DependenciesModule.Analytics.AnalyticsReporters.EventIngest.new((game:GetService("EventIngestService")))

return {
	sendPageLoadEvent = function(Origin, p1)
		-- upvalues: NewResult (copy), KeystoreEventConstantsModule (copy)
		NewResult:sendEventDeferred(KeystoreEventConstantsModule.ctx.keystoreLogin, KeystoreEventConstantsModule.eventNames.pageLoad, { origin = Origin, state = p1 or "" })
	end
}