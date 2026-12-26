-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local HttpService = game:GetService("HttpService")
local MomentsTypesModule = require(Parent.MomentsTypes)
local _ = require(Parent.ShareLinksNetworking)
local ShareLinkClassificationModule = require(script.Parent.ShareLinkClassification)
local ShareLinkV2EnumsModule = require(script.Parent.ShareLinkV2Enums)
local FFlagAppChatPlusReferralAssetCardModule = require(AppChat.Flags.FFlagAppChatPlusReferralAssetCard)
local FFlagAppChatGenericShareLinkCardModule = require(AppChat.Flags.FFlagAppChatGenericShareLinkCard)
local FFlagAppChatGenericShareLinkPreviewModule = require(AppChat.Flags.FFlagAppChatGenericShareLinkPreview)
local ShareLinkTargetIdType = MomentsTypesModule.Enums.ShareLinkTargetIdType

local function getTargetIdType(CustomData) --[[ Line: 21 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: HttpService (copy), ShareLinkTargetIdType (copy)
	if CustomData == "" then
		return nil
	else
		local Success, Result = pcall(HttpService.JSONDecode, HttpService, CustomData)
		
		return if Success and type(Result) == "table" and Result.targetIdType == ShareLinkTargetIdType.FeedItemId then ShareLinkTargetIdType.FeedItemId else nil
	end
end

local function readNonEmptyString(Description) --[[ Line: 38 | Recovered 2 calls inlined by the compiler ]]
	return if type(Description) == "string" and Description ~= "" then Description else nil
end

local function readAssetId(Value: number) --[[ Line: 42 | Recovered 1 call inlined by the compiler ]]
	return if type(Value) == "number" and not (Value <= 0) and math.floor(Value) == Value then Value else nil
end

local function readLinkPreview(LinkPreview)
	-- upvalues: readNonEmptyString (copy), readAssetId (copy)
	if type(LinkPreview) ~= "table" then
		return nil
	end
	local Title = LinkPreview.title
	local NonEmptyString = readNonEmptyString(Title)
	local Description = LinkPreview.description
	local NonEmptyString1 = readNonEmptyString(Description)
	
	if NonEmptyString == nil and NonEmptyString1 == nil then
		return nil
	else
		local AssetId: number = LinkPreview.assetId
		
		return {
			title = NonEmptyString,
			description = NonEmptyString1,
			assetId = readAssetId(AssetId)
		}
	end
end

return function(p1)
	-- upvalues: ShareLinkV2EnumsModule (copy), ShareLinkClassificationModule (copy), FFlagAppChatGenericShareLinkCardModule (copy), HttpService (copy), ShareLinkTargetIdType (copy), FFlagAppChatPlusReferralAssetCardModule (copy), FFlagAppChatGenericShareLinkPreviewModule (copy), readLinkPreview (copy), getTargetIdType (copy)
	if p1.status ~= ShareLinkV2EnumsModule.Status.Valid then
		return {
			type = ShareLinkClassificationModule.Invalid,
			linkType = if FFlagAppChatGenericShareLinkCardModule then p1.linkType else nil,
			status = if FFlagAppChatGenericShareLinkCardModule then p1.status else nil
		}
	end
	if p1.linkType ~= ShareLinkV2EnumsModule.LinkType.Moments then
		return if FFlagAppChatPlusReferralAssetCardModule and p1.linkType == ShareLinkV2EnumsModule.LinkType.Referral then {
			type = ShareLinkClassificationModule.PlusReferral,
			referrerId = p1.targetId
		} else {
			type = ShareLinkClassificationModule.Unhandled,
			linkType = if FFlagAppChatGenericShareLinkCardModule then p1.linkType else nil,
			preview = if FFlagAppChatGenericShareLinkPreviewModule then readLinkPreview(p1.linkPreview) else nil
		}
	end
	local Data = {
		type = ShareLinkClassificationModule.Moment,
		momentId = p1.targetId
	}
	local CustomData = p1.customData
	local TargetIdType = getTargetIdType(CustomData)
	Data.targetIdType = TargetIdType
	
	return Data
end