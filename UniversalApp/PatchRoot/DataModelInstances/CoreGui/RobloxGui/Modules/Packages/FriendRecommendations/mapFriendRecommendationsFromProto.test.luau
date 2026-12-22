local FriendRecommendations = script:FindFirstAncestor("FriendRecommendations")
local JestGlobalsModule = require(FriendRecommendations.Parent.Dev.JestGlobals)
local RecommendationTypeModule = require(FriendRecommendations.RecommendationType)
local MapFriendRecommendationsFromProtoModule = require(FriendRecommendations.mapFriendRecommendationsFromProto)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
JestGlobalsModule.describe("mapFriendRecommendationsFromProto", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), MapFriendRecommendationsFromProtoModule (copy), RecommendationTypeModule (copy)
	ItFunction("maps the user and contact enum names and keeps the other fields", function()
		-- upvalues: ExpectFunction (upval), MapFriendRecommendationsFromProtoModule (upval), RecommendationTypeModule (upval)
		ExpectFunction(MapFriendRecommendationsFromProtoModule({
			["123"] = {
				recommendationType = "RECOMMENDATION_TYPE_USER",
				contextType = "Frequents",
				mutualFriendsCount = 4
			},
			["contact-1"] = {
				recommendationType = "RECOMMENDATION_TYPE_CONTACT",
				contactName = "Contact Name",
				avatarThumbnailUrl = "avatar-url",
				headshotThumbnailUrl = "headshot-url"
			}
		})).toEqual({
			["123"] = {
				contextType = "Frequents",
				mutualFriendsCount = 4,
				recommendationType = RecommendationTypeModule.User
			},
			["contact-1"] = {
				contactName = "Contact Name",
				avatarThumbnailUrl = "avatar-url",
				headshotThumbnailUrl = "headshot-url",
				recommendationType = RecommendationTypeModule.Contact
			}
		})
	end)
	ItFunction("keeps already-mapped types", function()
		-- upvalues: MapFriendRecommendationsFromProtoModule (upval), RecommendationTypeModule (upval), ExpectFunction (upval)
		local MapFriendRecommendationsFromProtoModuleResult = MapFriendRecommendationsFromProtoModule({
			["123"] = { recommendationType = RecommendationTypeModule.User },
			["contact-1"] = { recommendationType = RecommendationTypeModule.Contact }
		})
		ExpectFunction(MapFriendRecommendationsFromProtoModuleResult["123"].recommendationType).toBe(RecommendationTypeModule.User)
		ExpectFunction(MapFriendRecommendationsFromProtoModuleResult["contact-1"].recommendationType).toBe(RecommendationTypeModule.Contact)
	end)
	ItFunction("maps unsupported types to Invalid", function()
		-- upvalues: MapFriendRecommendationsFromProtoModule (upval), ExpectFunction (upval), RecommendationTypeModule (upval)
		local MapFriendRecommendationsFromProtoModuleResult = MapFriendRecommendationsFromProtoModule({
			invalid = { recommendationType = "RECOMMENDATION_TYPE_INVALID" },
			unknown = { recommendationType = "RECOMMENDATION_TYPE_UNKNOWN" }
		})
		ExpectFunction(MapFriendRecommendationsFromProtoModuleResult.invalid.recommendationType).toBe(RecommendationTypeModule.Invalid)
		ExpectFunction(MapFriendRecommendationsFromProtoModuleResult.unknown.recommendationType).toBe(RecommendationTypeModule.Invalid)
	end)
end)