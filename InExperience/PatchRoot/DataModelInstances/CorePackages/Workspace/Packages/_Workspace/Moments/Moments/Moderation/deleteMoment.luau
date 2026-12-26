-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local HttpModule = require(Parent.Http)
local HttpClientModule = require(Parent.HttpClient)
local PromiseModule = require(Parent.Promise)
local Text = HttpModule.Url.APIS_URL .. "content-captures-api/v2/moments/"

return function(Text1, Network)
	-- upvalues: PromiseModule (copy), HttpClientModule (copy), Text (copy)
	if Text1 == nil or Text1 == "" then
		return PromiseModule.reject("feedItemId is required to delete a Moment")
	else
		return HttpClientModule.asPromise(HttpClientModule.fetch({
			method = "DELETE",
			analyticsKey = "moments.delete-moment",
			url = Text .. ("by-feed-item/" .. Text1),
			network = Network,
			decode = function(_)
				return { ok = true }
			end
		}))
	end
end