-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local _ = require(AvatarExperienceProfilePictureEditor.Components.AssetPicker.AssetPickerTile)
local UserLibModule = require(Parent.UserLib)
local GetRbxthumbWithTypeSizeAndOptionsFunction = UserLibModule.Utils.getRbxthumbWithTypeSizeAndOptions
local Constants = UserLibModule.Utils.Constants
local _ = require(AvatarExperienceProfilePictureEditor.Hooks.useOwnedEmotes)
local _ = require(AvatarExperienceProfilePictureEditor.Hooks.useRecommendedEmotes)
local _ = require(AvatarExperienceProfilePictureEditor.Utils.mapWidgetContentToFrameItems)
local GetRecommendationPriceLineContentModule = require(AvatarExperienceProfilePictureEditor.Utils.getRecommendationPriceLineContent)

local function buildOwnedEmoteItems(OwnedEmotes)
	-- upvalues: GetRbxthumbWithTypeSizeAndOptionsFunction (copy), Constants (copy)
	local List = {}
	
	for _, OwnedEmote in OwnedEmotes do
		table.insert(List, {
			id = OwnedEmote.id,
			label = OwnedEmote.label,
			image = GetRbxthumbWithTypeSizeAndOptionsFunction(OwnedEmote.id, Constants.RbxthumbTypes.Asset, 150)
		})
	end
	return List
end

local function buildRecommendedEmoteItems(OwnedEmotes, RecommendedEmotes, FreeLabel)
	-- upvalues: GetRbxthumbWithTypeSizeAndOptionsFunction (copy), Constants (copy), GetRecommendationPriceLineContentModule (copy)
	local List = {}
	local T = {}
	
	for _, OwnedEmote in OwnedEmotes do
		T[OwnedEmote.id] = true
	end
	for _, RecommendedEmote in RecommendedEmotes do
		if not T[RecommendedEmote.id] then
			table.insert(List, {
				id = RecommendedEmote.id,
				label = RecommendedEmote.label,
				image = GetRbxthumbWithTypeSizeAndOptionsFunction(RecommendedEmote.id, Constants.RbxthumbTypes.Asset, 150),
				priceLineContent = GetRecommendationPriceLineContentModule({
					priceInRobux = RecommendedEmote.priceInRobux,
					lowestPrice = RecommendedEmote.lowestPrice,
					priceStatus = RecommendedEmote.priceStatus,
					freeLabel = FreeLabel
				})
			})
		end
	end
	return List
end

local function buildCombinedEmoteItems(Tbl, RecommendedEmoteItems) --[[ Line: 81 | Recovered 1 call inlined by the compiler ]]
	local Copy = table.clone(Tbl)
	
	for _, RecommendedEmoteItem in RecommendedEmoteItems do
		table.insert(Copy, RecommendedEmoteItem)
	end
	return Copy
end

local function buildFrameAssetItems(FrameItems)
	local List = {}
	
	for _, FrameItem in FrameItems do
		table.insert(List, {
			id = FrameItem.id,
			label = FrameItem.label,
			image = FrameItem.image
		})
	end
	return List
end

return function(p1)
	-- upvalues: buildOwnedEmoteItems (copy), buildRecommendedEmoteItems (copy), buildFrameAssetItems (copy), buildCombinedEmoteItems (copy)
	local OwnedEmoteItems = buildOwnedEmoteItems(p1.ownedEmotes)
	local RecommendedEmoteItems = buildRecommendedEmoteItems(p1.ownedEmotes, p1.recommendedEmotes, p1.freeLabel)
	local Data = {
		ownedEmoteItems = OwnedEmoteItems,
		recommendedEmoteItems = RecommendedEmoteItems
	}
	Data.combinedEmoteItems = buildCombinedEmoteItems(OwnedEmoteItems, RecommendedEmoteItems)
	Data.frameAssetItems = buildFrameAssetItems(p1.frameItems)
	
	return Data
end