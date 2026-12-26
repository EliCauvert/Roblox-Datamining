-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor").Parent
local HttpModule = require(Parent.Http)
local ConstantsModule = require(script.Parent.Parent.Constants)
local Normalize = require(Parent.AvatarExperienceCommon).Utils.normalize
local Url = HttpModule.Url
local NormalizeNumberFunction = Normalize.normalizeNumber
local NormalizeStringFunction = Normalize.normalizeString
local Text = tostring(Enum.AvatarAssetType.EmoteAnimation.Value)

return {
	EMOTE_ASSET_TYPE_ID = Text,
	buildEmoteRecommendationsUrl = function(NumItems): string
		-- upvalues: Url (copy), Text (copy)
		return `{Url.CATALOG_URL}v2/recommendations/user-inventory?assetTypeId={Text}&{Url:makeQueryString({ details = true, numItems = NumItems })}`
	end,
	parseEmoteRecommendationsResponse = function(p1)
		-- upvalues: NormalizeStringFunction (copy), NormalizeNumberFunction (copy)
		local Data = if p1 then p1.data else nil
		
		if typeof(Data) ~= "table" then
			return {}
		end
		local List = {}
		
		for _, Entry in Data do
			if typeof(Entry) == "table" and Entry.id ~= nil then
				local Name = Entry.name
				local NormalizeStringResult = NormalizeStringFunction(Entry.priceStatus)
				table.insert(List, {
					id = tostring(Entry.id),
					label = if typeof(Name) == "string" then Name else "",
					priceInRobux = NormalizeNumberFunction(Entry.price),
					lowestPrice = NormalizeNumberFunction(Entry.lowestPrice),
					priceStatus = if NormalizeStringResult == nil or NormalizeStringResult == "" then nil else NormalizeStringResult
				})
			end
		end
		return List
	end,
	getEmoteRecommendationsUrl = function(p2): string
		-- upvalues: ConstantsModule (copy), Url (copy), Text (copy)
		local QueryString = Url:makeQueryString({
			details = true,
			numItems = (p2 or {}).numItems or ConstantsModule.RecommendedEmoteCount
		})
		
		return `{Url.CATALOG_URL}v2/recommendations/user-inventory?assetTypeId={Text}&{QueryString}`
	end
}