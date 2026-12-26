-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script.Parent
local Url = require(Parent.Parent.Http).Url
local TranslateModule = require(Parent.translate)
local Config = {
	PersonalizedRecommendations = "personalized-recommendations",
	AccountDataDeactivationAndDeletion = "privacy/AccountDataDeactivationAndDeletion"
}
local Config1 = {
	PersonalizedRecommendations = "Feature.AccountSettings.Heading.Tab.PersonalizedRecommendations",
	AccountDataDeactivationAndDeletion = "Feature.AccountSettings.Heading.Tab.Privacy"
}

return {
	PersonalizedRecommendations = "PersonalizedRecommendations",
	AccountDataDeactivationAndDeletion = "AccountDataDeactivationAndDeletion",
	getUrl = function(p1): string
		-- upvalues: Url (copy), Config (copy)
		return `{Url.WWW_URL}my/account#!/{Config[p1]}`
	end,
	getTitle = function(p1)
		-- upvalues: TranslateModule (copy), Config1 (copy)
		return TranslateModule(Config1[p1])
	end
}