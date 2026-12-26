-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpService = game:GetService("HttpService")
local HttpRequestModule = require(Parent.HttpRequest)
local PromiseModule = require(Parent.Promise)
local GetLocalPlayerUserIdFunction = require(DataHydration.DataHydrationUtils).getLocalPlayerUserId
local FollowingsUrlBuilderModule = require(script.Parent.FollowingsUrlBuilder)

return function(p1, p2)
	-- upvalues: GetLocalPlayerUserIdFunction (copy), PromiseModule (copy), FollowingsUrlBuilderModule (copy), HttpRequestModule (copy), HttpService (copy)
	local LocalPlayerUserId: number = GetLocalPlayerUserIdFunction()
	
	if not LocalPlayerUserId or LocalPlayerUserId <= 0 then
		return PromiseModule.reject({
			ClientError = "Missing or invalid local player ID",
			message = "Cannot update following status: missing or invalid local player ID"
		})
	else
		local FollowingUpdateUrl = FollowingsUrlBuilderModule.buildFollowingUpdateUrl(tostring(LocalPlayerUserId), p1)
		
		return HttpRequestModule.config({
			requestFunction = function(p3, p4, p5)
				-- upvalues: HttpRequestModule (upval)
				return HttpRequestModule.requestFunctions.RequestInternal(p3, p4, p5)
			end
		})(FollowingUpdateUrl, if p2 then "POST" else "DELETE", {
			postBody = if p2 then HttpService:JSONEncode({}) else nil
		})
	end
end