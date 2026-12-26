-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local HttpModule = require(Parent.Http)
local HttpClientModule = require(Parent.HttpClient)
local Text = HttpModule.Url.APIS_URL .. "content-captures-api/v1/moderate/report"

return function(FeedItemId, ReportType, Network)
	-- upvalues: HttpClientModule (copy), Text (copy)
	return HttpClientModule.asPromise(HttpClientModule.fetch({
		method = "POST",
		analyticsKey = "moments.report-moment",
		url = Text,
		body = { feedItemId = FeedItemId, reportType = ReportType },
		network = Network,
		decode = function(p1)
			return { ok = true, reportCode = p1.reportCode }
		end
	}))
end