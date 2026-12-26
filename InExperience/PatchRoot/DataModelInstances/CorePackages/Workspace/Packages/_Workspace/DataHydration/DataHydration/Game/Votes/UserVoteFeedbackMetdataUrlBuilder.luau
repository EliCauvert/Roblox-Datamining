-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local Url = require(Parent.Http).Url
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local GetFStringEdpPlayerFeedbackServiceRouteFunction = require(Parent.SharedFlags).GetFStringEdpPlayerFeedbackServiceRoute

return {
	USER_VOTE_FEEDBACK_METADATA_URL = UrlBuilder.new({
		path = "{serviceRoute}/v1/channels/{channel}/assets",
		base = Url.APIS_URL
	})({
		channel = "experience-discovery-page",
		serviceRoute = GetFStringEdpPlayerFeedbackServiceRouteFunction()
	}),
	buildUserVoteFeedbackMetadataUrl = function(RootPlaceId)
		-- upvalues: UrlBuilder (copy), Url (copy), GetFStringEdpPlayerFeedbackServiceRouteFunction (copy)
		return UrlBuilder.new({
			path = "{serviceRoute}/v1/channels/{channel}/assets/{rootPlaceId}",
			base = Url.APIS_URL
		})({
			channel = "experience-discovery-page",
			serviceRoute = GetFStringEdpPlayerFeedbackServiceRouteFunction(),
			rootPlaceId = RootPlaceId
		})
	end
}