-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("GameJoinCard").Parent
local HttpService = game:GetService("HttpService")
local DiscoveryAnalyticsModule = require(Parent.DiscoveryAnalytics)
local GamePlayIntentFunction = DiscoveryAnalyticsModule.Events.gamePlayIntent
local PeopleListInHomePage = DiscoveryAnalyticsModule.Constants.Context.PeopleListInHomePage
local _ = require(script.Parent.Types)

return function(p1)
	-- upvalues: GamePlayIntentFunction (copy), PeopleListInHomePage (copy), HttpService (copy)
	local UserId = p1.userId
	
	if UserId == "" then return end
	local Presence = p1.presence
	local PlaceId = Presence.placeId
	local RootPlaceId = Presence.rootPlaceId
	local Text: string = if PlaceId == nil or tostring(PlaceId) == "" then "" else tostring(PlaceId)
	local Number: number? = tonumber(RootPlaceId)
	
	if Text ~= "" and Number ~= nil then
		GamePlayIntentFunction(p1.eventIngest, PeopleListInHomePage, {
			placeId = Text,
			rootPlaceId = Number,
			friendId = UserId,
			joinAttemptId = HttpService:GenerateGUID(false)
		})
	end
end