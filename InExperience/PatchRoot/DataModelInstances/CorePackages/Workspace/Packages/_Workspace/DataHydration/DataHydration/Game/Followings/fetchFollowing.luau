-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpRequestModule = require(Parent.HttpRequest)
local PromiseModule = require(Parent.Promise)
local GetLocalPlayerUserIdFunction = require(DataHydration.DataHydrationUtils).getLocalPlayerUserId
local FollowingsUrlBuilderModule = require(script.Parent.FollowingsUrlBuilder)

return function(p1)
	-- upvalues: GetLocalPlayerUserIdFunction (copy), PromiseModule (copy), FollowingsUrlBuilderModule (copy), HttpRequestModule (copy)
	local LocalPlayerUserId: number = GetLocalPlayerUserIdFunction()
	
	if not LocalPlayerUserId or LocalPlayerUserId <= 0 then
		return PromiseModule.reject({
			ClientError = "Missing or invalid local player ID",
			message = "Cannot fetch following status: missing or invalid local player ID"
		})
	else
		local FollowingStatusUrl = FollowingsUrlBuilderModule.buildFollowingStatusUrl(tostring(LocalPlayerUserId), p1)
		
		return HttpRequestModule.config({
			requestFunction = function(p2, p3, p4)
				-- upvalues: HttpRequestModule (upval)
				return HttpRequestModule.requestFunctions.HttpRbxApi(p2, p3, p4)
			end
		})(FollowingStatusUrl, "GET")
	end
end