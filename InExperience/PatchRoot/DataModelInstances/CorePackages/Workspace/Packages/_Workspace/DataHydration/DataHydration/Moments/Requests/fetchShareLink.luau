-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpService = game:GetService("HttpService")
local HttpModule = require(Parent.Http)
local HttpClientModule = require(Parent.HttpClient)
local MomentsTypesModule = require(Parent.MomentsTypes)
local _ = require(DataHydration.Moments.MomentsStoreTypes)
local Text = HttpModule.Url.APIS_URL .. "deeplinks/v2/get-or-create-static"
local ShareLinkTargetIdType = MomentsTypesModule.Enums.ShareLinkTargetIdType

local function decodeShareLink(p1)
	return if p1.link and type(p1.link) == "string" then p1.link else nil
end

return function(p1, Network)
	-- upvalues: ShareLinkTargetIdType (copy), HttpClientModule (copy), Text (copy), HttpService (copy), decodeShareLink (copy)
	local Data = { momentId = p1.momentId }
	local FeedItemId = p1.feedItemId
	assert(FeedItemId ~= nil and FeedItemId ~= "", "feedItemId is required to create a Moments share link")
	Data.targetIdType = ShareLinkTargetIdType.FeedItemId
	
	return HttpClientModule.fetch({
		method = "POST",
		analyticsKey = "moments.get-or-create-static-share-link",
		url = Text,
		body = {
			linkType = 6,
			linkPreviewAssetId = 0,
			targetId = FeedItemId,
			linkPreviewTitle = p1.title,
			linkPreviewDescription = p1.description or "",
			customData = HttpService:JSONEncode(Data)
		},
		network = Network,
		decode = decodeShareLink
	})
end