-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local AvatarExperienceCommonModule = require(Parent.AvatarExperienceCommon)
local AvatarExperienceFlagsModule = require(Parent.AvatarExperienceFlags)
local Normalize = AvatarExperienceCommonModule.Utils.normalize
local NormalizeNotEmptyStringFunction = Normalize.normalizeNotEmptyString
local MakeNormalizeTableFnFunction = Normalize.makeNormalizeTableFn
local MakeRequiredFunction = Normalize.makeRequired
local _ = require(script.Parent.MarketplaceOffersBannerTypes)
local DecodeLuauUnicodeEscapesModule = require(script.Parent.decodeLuauUnicodeEscapes)
local FFlagAXUpdateOffersEndsUIWithBadge = AvatarExperienceFlagsModule.FFlagAXUpdateOffersEndsUIWithBadge

local function normalizeDisplayString(p1)
	-- upvalues: NormalizeNotEmptyStringFunction (copy), DecodeLuauUnicodeEscapesModule (copy)
	local NormalizeNotEmptyStringResult, NormalizeNotEmptyStringResult2 = NormalizeNotEmptyStringFunction(p1)
	
	if NormalizeNotEmptyStringResult == nil then
		return nil, NormalizeNotEmptyStringResult2
	else
		return DecodeLuauUnicodeEscapesModule(NormalizeNotEmptyStringResult), nil
	end
end

local NormalizeTableFn = MakeNormalizeTableFnFunction({
	modalTitle = MakeRequiredFunction(normalizeDisplayString),
	offerBodyLinkText = MakeRequiredFunction(normalizeDisplayString),
	modalHeroIcon = NormalizeNotEmptyStringFunction,
	termsBody = normalizeDisplayString,
	termsModalTitle = normalizeDisplayString
})

local function normalizeModalForOfferRow(p1) --[[ Line: 81 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: NormalizeNotEmptyStringFunction (copy), NormalizeTableFn (copy)
	local Modal = nil
	
	if type(p1.modal) == "table" then
		Modal = p1.modal
	elseif NormalizeNotEmptyStringFunction(p1.modalTitle) ~= nil then
		Modal = p1
	end
	if Modal then
		local NormalizeTableFnResult = NormalizeTableFn(Modal)
		
		return if NormalizeTableFnResult and NormalizeTableFnResult.modalTitle and NormalizeTableFnResult.offerBodyLinkText then NormalizeTableFnResult else nil
	else
		return nil
	end
end

local function normalizeOfferRow(p1)
	-- upvalues: NormalizeNotEmptyStringFunction (copy), DecodeLuauUnicodeEscapesModule (copy), FFlagAXUpdateOffersEndsUIWithBadge (copy), NormalizeTableFn (copy), normalizeModalForOfferRow (copy)
	if type(p1) ~= "table" then
		return nil, `expected offer row to be a table, got {type(p1)}`
	end
	local NormalizeNotEmptyStringResult = NormalizeNotEmptyStringFunction(p1.icon)
	local NormalizeNotEmptyStringResult1, _ = NormalizeNotEmptyStringFunction(p1.localizedText)
	local DecodeLuauUnicodeEscapesModuleResult = if NormalizeNotEmptyStringResult1 == nil then nil else DecodeLuauUnicodeEscapesModule(NormalizeNotEmptyStringResult1)
	local NormalizeNotEmptyStringResult2 = NormalizeNotEmptyStringFunction(p1.offerId)
	local NormalizeNotEmptyStringResult3 = if FFlagAXUpdateOffersEndsUIWithBadge then NormalizeNotEmptyStringFunction(p1.expirationTimeInUTC) else nil
	
	if not NormalizeNotEmptyStringResult and not DecodeLuauUnicodeEscapesModuleResult and not NormalizeNotEmptyStringResult2 then
		return nil, "offer row has no recognized identity fields (icon, localizedText, offerId)"
	end
	local T = {}
	
	if NormalizeNotEmptyStringResult then
		T.icon = NormalizeNotEmptyStringResult
	end
	if DecodeLuauUnicodeEscapesModuleResult then
		T.localizedText = DecodeLuauUnicodeEscapesModuleResult
	end
	if NormalizeNotEmptyStringResult2 then
		T.offerId = NormalizeNotEmptyStringResult2
	end
	if FFlagAXUpdateOffersEndsUIWithBadge and NormalizeNotEmptyStringResult3 then
		T.expirationTimeInUTC = NormalizeNotEmptyStringResult3
	end
	local NormalizeModalForOfferRowResult = normalizeModalForOfferRow(p1)
	T.modal = NormalizeModalForOfferRowResult
	
	return T, nil
end

return function(p1)
	-- upvalues: normalizeOfferRow (copy)
	if p1 == nil then
		return nil, nil
	end
	if type(p1) ~= "table" then
		return nil, `MarketplaceOffersBanner: expected response body to be a table, got {type(p1)}`
	end
	local Offers = p1.offers
	
	if Offers == nil then
		return nil, nil
	end
	if type(Offers) ~= "table" then
		return nil, `MarketplaceOffersBanner: expected 'offers' field to be a table, got {type(Offers)}`
	end
	if #Offers == 0 then
		return nil, nil
	end
	local List = {}
	local Offers1 = {}
	
	for i, Offer in Offers do
		local NormalizeOfferRowResult, NormalizeOfferRowResult2 = normalizeOfferRow(Offer)
		
		if NormalizeOfferRowResult2 then
			table.insert(List, `offers[{i}]: {NormalizeOfferRowResult2}`)
		end
		if NormalizeOfferRowResult then
			table.insert(Offers1, NormalizeOfferRowResult)
		end
	end
	local Text = if next(List) then "MarketplaceOffersBanner: " .. table.concat(List, "; ") else nil
	
	if #Offers1 == 0 then
		return nil, Text
	else
		return { offers = Offers1 }, Text
	end
end