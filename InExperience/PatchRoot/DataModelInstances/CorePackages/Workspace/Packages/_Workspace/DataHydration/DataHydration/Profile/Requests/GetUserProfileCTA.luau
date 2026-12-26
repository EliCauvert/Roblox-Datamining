-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Profile = DataHydration.Profile
local Parent = DataHydration.Parent
local Url = require(Parent.Http).Url
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local MyHttpRequestModule = require(Profile.Networking.myHttpRequest)
local FFlagJoinabilityCTARefactor = require(Parent.SharedFlags).FFlagJoinabilityCTARefactor
local FFlagUserListActionsV2 = require(Parent.SharedFlags).FFlagUserListActionsV2
local v1 = UrlBuilder.new({
	path = "profile-platform-api/v1/profiles/batch/get",
	base = Url.APIS_URL
})()
local List = {
	{ component = "Actions", excludeContextualActions = true }
}

return function(ProfileIds, Components)
	-- upvalues: FFlagJoinabilityCTARefactor (copy), List (copy), FFlagUserListActionsV2 (copy), MyHttpRequestModule (copy), v1 (copy)
	local PostBody = nil
	if FFlagJoinabilityCTARefactor then
		PostBody = {
			profileType = "User",
			profileIds = ProfileIds,
			components = Components or List
		}
	else
		PostBody = {
			profileType = "User",
			excludeContextualActions = true,
			profileIds = ProfileIds,
			components = { { component = "Actions" } }
		}
		
		if FFlagUserListActionsV2 and Components then
			PostBody.components = Components
		end
	end
	return MyHttpRequestModule(v1, "POST", { postBody = PostBody }):catch(function(Err)
		error(Err)
	end)
end