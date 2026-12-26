-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local HttpRequestModule = require(script:FindFirstAncestor("DataHydration").Parent.HttpRequest)
local HttpService = game:GetService("HttpService")
local BadgesUrlBuilderModule = require(script.Parent.BadgesUrlBuilder)

return function(p1)
	-- upvalues: BadgesUrlBuilderModule (copy), HttpRequestModule (copy), HttpService (copy)
	local BadgeRemoveUrl = BadgesUrlBuilderModule.buildBadgeRemoveUrl(p1)
	
	return HttpRequestModule.config({
		requestFunction = function(p2, p3, p4)
			-- upvalues: HttpRequestModule (upval)
			return HttpRequestModule.requestFunctions.RequestInternal(p2, p3, p4)
		end
	})(BadgeRemoveUrl, "DELETE", { postBody = HttpService:JSONEncode({}) })
end