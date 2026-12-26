-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script:FindFirstAncestor("ExperienceStoreServerDrivenUi").Parent
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local Url = require(Parent.Http).Url
local SduiCapabilities = require(Parent.SduiSharedUtilities).SduiCapabilities
local FFlagLuaAppDevStoreSeeAllAdvertiseOpenGameItemDetails = require(Parent.SharedFlags).FFlagLuaAppDevStoreSeeAllAdvertiseOpenGameItemDetails
local NewUrlBuilder = UrlBuilder.new({
	path = "experience-store/v1beta1/universes/{universeId}/dev-store-see-all",
	base = Url.APIS_URL
})

return function(UniverseId)
	-- upvalues: NewUrlBuilder (copy), FFlagLuaAppDevStoreSeeAllAdvertiseOpenGameItemDetails (copy), SduiCapabilities (copy), UrlBuilder (copy)
	local UrlBuilder1 = NewUrlBuilder({ universeId = UniverseId })
	local T = {}
	local List = {
		"CAPABILITY_SUPPORTS_FOUNDATION_BADGE_OVERMEDIA_LIGHT",
		"CAPABILITY_SUPPORTS_EXPERIENCE_STORE_PURCHASE_SURFACE"
	}
	
	if FFlagLuaAppDevStoreSeeAllAdvertiseOpenGameItemDetails then
		table.insert(List, "CAPABILITY_SUPPORTS_OPEN_GAME_ITEM_DETAILS_ACTION")
	end
	SduiCapabilities.addToQueryParams(T, List)
	
	if next(T) ~= nil then
		UrlBuilder1 = UrlBuilder.addQueryString(UrlBuilder1, T)
	end
	return UrlBuilder1
end