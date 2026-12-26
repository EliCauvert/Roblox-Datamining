-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Parent = script:FindFirstAncestor("GameDetailRodux").Parent
local _DateTime = require(Parent.Time).DateTime
local GetZendeskUrlFunction = require(Parent.DiscoveryUtils).getZendeskUrl
local FFlagLuaAppEdpNonSduiBuildAttribution = require(Parent.SharedFlags).FFlagLuaAppEdpNonSduiBuildAttribution
local Module = {
	new = function()
		return {}
	end
}

function Module.mock(Id, Name, p1)
	-- upvalues: Module (copy), _DateTime (copy)
	local NewModule = Module.new()
	local NewResult = _DateTime.new()
	local FromUnixTimestampResult = _DateTime.fromUnixTimestamp(NewResult:GetUnixTimestamp() + 60)
	NewModule.id = Id
	NewModule.rootPlaceId = "370731277"
	NewModule.name = Name
	NewModule.description = "This is MeepCity"
	NewModule.creator = {
		id = 123247,
		name = "alexnewtron",
		type = "User",
		isRNVAccount = false,
		hasVerifiedBadge = false
	}
	NewModule.price = nil
	NewModule.isExperimental = false
	NewModule.allowedGearGenres = { "TownAndCity" }
	NewModule.allowedGearCategories = {}
	NewModule.playing = 49252
	NewModule.visits = 2358954901
	NewModule.maxPlayers = p1 or 110
	NewModule.created = NewResult:GetIsoDate()
	NewModule.updated = FromUnixTimestampResult:GetIsoDate()
	NewModule.studioAccessToApisAllowed = true
	NewModule.universeAvatarType = "MorphToR15"
	NewModule.genre = "Town and City"
	NewModule.genre_l1 = "Test Genre"
	NewModule.genre_l2 = "Test Subgenre"
	
	return NewModule
end

function Module.fromJsonData(p1)
	-- upvalues: Module (copy), GetZendeskUrlFunction (copy), FFlagLuaAppEdpNonSduiBuildAttribution (copy)
	local NewModule = Module.new()
	NewModule.id = tostring(p1.id)
	NewModule.rootPlaceId = tostring(p1.rootPlaceId)
	NewModule.name = p1.name
	NewModule.description = p1.description
	NewModule.creator = {
		id = p1.creator.id,
		name = p1.creator.name,
		type = p1.creator.type,
		isRNVAccount = p1.creator.isRNVAccount,
		hasVerifiedBadge = p1.creator.hasVerifiedBadge
	}
	NewModule.price = p1.price
	NewModule.isExperimental = p1.isExperimental
	NewModule.allowedGearGenres = p1.allowedGearGenres
	NewModule.allowedGearCategories = p1.allowedGearCategories
	NewModule.playing = p1.playing
	NewModule.visits = p1.visits
	NewModule.maxPlayers = p1.maxPlayers
	NewModule.created = p1.created
	NewModule.updated = p1.updated
	NewModule.studioAccessToApisAllowed = p1.studioAccessToApisAllowed
	NewModule.universeAvatarType = p1.universeAvatarType
	NewModule.genre = p1.genre
	NewModule.genre_l1 = p1.genre_l1
	NewModule.genre_l2 = p1.genre_l2
	NewModule.licenseDescription = p1.licenseDescription
	NewModule.localizedFiatPrice = p1.localizedFiatPrice
	NewModule.refundLink = p1.refundLink
	
	if p1.refundPolicy then
		NewModule.refundPolicy = {
			policyText = p1.refundPolicy.policyText,
			learnMoreUrl = GetZendeskUrlFunction(p1.refundPolicy.learnMoreBaseUrl, p1.refundPolicy.locale, p1.refundPolicy.articleId)
		}
	end
	if FFlagLuaAppEdpNonSduiBuildAttribution then
		NewModule.creationSource = p1.creationSource
	end
	return NewModule
end

return Module