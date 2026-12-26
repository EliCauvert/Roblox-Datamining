-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local HttpModule = require(Parent.Http)
local HttpClientModule = require(Parent.HttpClient)
local Text = HttpModule.Url.APIS_URL .. "content-captures-api/v1/moment-generated-text-feedback"

return function(GenerationToken, Reason, Network)
	-- upvalues: HttpClientModule (copy), Text (copy)
	return HttpClientModule.asPromise(HttpClientModule.fetch({
		method = "POST",
		analyticsKey = "moments.moment-generated-text-feedback",
		url = Text,
		body = { generationToken = GenerationToken, reason = Reason },
		network = Network,
		decode = function(_)
			return { ok = true }
		end
	}))
end