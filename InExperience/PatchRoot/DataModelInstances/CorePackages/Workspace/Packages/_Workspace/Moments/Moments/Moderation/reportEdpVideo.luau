-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local HttpModule = require(Parent.Http)
local HttpClientModule = require(Parent.HttpClient)
local Text = HttpModule.Url.APIS_URL .. "post-moderation-api/v1/moderate/report-video"

return function(p1, Network)
	-- upvalues: HttpClientModule (copy), Text (copy)
	return HttpClientModule.asPromise(HttpClientModule.fetch({
		method = "POST",
		analyticsKey = "moments.report-video",
		url = Text,
		body = {
			feedItemId = p1.data.targetIdStr,
			category = p1.data.category,
			comment = p1.data.comment
		},
		network = Network,
		decode = function(p2)
			return {
				ok = true,
				reportCode = if type(p2) == "table" then p2.reportCode else nil
			}
		end
	}))
end