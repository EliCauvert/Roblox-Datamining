-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor").Parent
local AvatarExperienceAnalyticsModule = require(Parent.AvatarExperienceAnalytics)
local SendUnifiedEventLogFunction = AvatarExperienceAnalyticsModule.sendUnifiedEventLog
local SendAXCounterV2Function = AvatarExperienceAnalyticsModule.sendAXCounterV2
local ReportAvatarEventCounterV1Function = AvatarExperienceAnalyticsModule.reportAvatarEventCounterV1
local UnifiedEventLogEnums = AvatarExperienceAnalyticsModule.UnifiedEventLogEnums
local UnifiedLoggingElementNameEnums = AvatarExperienceAnalyticsModule.Enums.UnifiedLoggingElementNameEnums
local UnifiedLoggingSurface = require(Parent.AvatarExperienceNavigation).Enums.UnifiedLoggingSurface
local Constants = AvatarExperienceAnalyticsModule.Constants
local FFlagAXUnifiedEventStrictPayloads = require(Parent.AvatarExperienceFlags).FFlagAXUnifiedEventStrictPayloads
local Config = {
	confirm = "R15_UPGRADE_CONFIRM",
	cancel = "R15_UPGRADE_CANCEL"
}

local function buildSaveElementMetadata(p1)
	-- upvalues: HttpService (copy)
	local Data = {
		mode = p1.mode,
		is_plus_subscriber = tostring(p1.isPlusSubscriber)
	}
	
	if p1.emoteAssetId ~= nil then
		Data.emote_asset_id = p1.emoteAssetId
	end
	if p1.frameAssetId ~= nil then
		Data.frame_asset_id = tostring(p1.frameAssetId)
	end
	return HttpService:JSONEncode(Data)
end

local function buildSubscribeElementMetadata(Input)
	-- upvalues: HttpService (copy)
	local Data = {
		mode = Input.mode,
		purchase_flow_uuid = Input.purchaseFlowUuid,
		source = Input.source
	}
	
	if Input.frameAssetId ~= nil then
		Data.frame_asset_id = tostring(Input.frameAssetId)
	end
	return HttpService:JSONEncode(Data)
end

return {
	logPageView = function(p1)
		-- upvalues: SendUnifiedEventLogFunction (copy), UnifiedEventLogEnums (copy), UnifiedLoggingSurface (copy), FFlagAXUnifiedEventStrictPayloads (copy), UnifiedLoggingElementNameEnums (copy), HttpService (copy), SendAXCounterV2Function (copy)
		SendUnifiedEventLogFunction({
			action = UnifiedEventLogEnums.MarketplaceUnifiedAction.PAGE_VIEW,
			surface = UnifiedLoggingSurface.EDIT_PROFILE_IMAGE,
			elementName = if FFlagAXUnifiedEventStrictPayloads then UnifiedLoggingElementNameEnums.EDIT_PROFILE_IMAGE else nil,
			elementMetadata = HttpService:JSONEncode({ mode = p1.mode })
		})
		SendAXCounterV2Function("EditProfileImagePageView", { mode = p1.mode })
	end,
	logSave = function(p1)
		-- upvalues: SendAXCounterV2Function (copy), SendUnifiedEventLogFunction (copy), UnifiedEventLogEnums (copy), UnifiedLoggingSurface (copy), buildSaveElementMetadata (copy), ReportAvatarEventCounterV1Function (copy), Constants (copy)
		SendAXCounterV2Function("EditProfileImageSave", {
			mode = p1.mode,
			is_plus_subscriber = if p1.isPlusSubscriber then "true" else "false",
			result = tostring(p1.result)
		})
		
		if p1.result == "success" then
			SendUnifiedEventLogFunction({
				elementName = "SAVE",
				action = UnifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
				surface = UnifiedLoggingSurface.EDIT_PROFILE_IMAGE,
				elementMetadata = buildSaveElementMetadata(p1)
			})
			ReportAvatarEventCounterV1Function(Constants.AVATAR_EVENT_COUNTER_NAME.AXUpdateProfilePicture)
		end
	end,
	logSubscribe = function(Input)
		-- upvalues: SendUnifiedEventLogFunction (copy), UnifiedEventLogEnums (copy), UnifiedLoggingSurface (copy), buildSubscribeElementMetadata (copy), SendAXCounterV2Function (copy)
		SendUnifiedEventLogFunction({
			elementName = "SUBSCRIBE",
			action = UnifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
			surface = UnifiedLoggingSurface.EDIT_PROFILE_IMAGE,
			elementMetadata = buildSubscribeElementMetadata(Input)
		})
		SendAXCounterV2Function("EditProfileImageSubscribe", { mode = Input.mode, source = tostring(Input.source) })
	end,
	logClose = function(p1)
		-- upvalues: SendUnifiedEventLogFunction (copy), UnifiedEventLogEnums (copy), UnifiedLoggingSurface (copy), HttpService (copy), SendAXCounterV2Function (copy)
		SendUnifiedEventLogFunction({
			elementName = "CLOSE",
			action = UnifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
			surface = UnifiedLoggingSurface.EDIT_PROFILE_IMAGE,
			elementMetadata = HttpService:JSONEncode({ mode = p1.mode, active_view = p1.activeView })
		})
		SendAXCounterV2Function("EditProfileImageClose", { mode = p1.mode })
	end,
	logBack = function(p1)
		-- upvalues: SendUnifiedEventLogFunction (copy), UnifiedEventLogEnums (copy), UnifiedLoggingSurface (copy), HttpService (copy), SendAXCounterV2Function (copy)
		SendUnifiedEventLogFunction({
			elementName = "BACK",
			action = UnifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
			surface = UnifiedLoggingSurface.EDIT_PROFILE_IMAGE,
			elementMetadata = HttpService:JSONEncode({
				mode = p1.mode,
				active_view = p1.activeView,
				outcome = p1.outcome
			})
		})
		SendAXCounterV2Function("EditProfileImageBack", { mode = p1.mode, outcome = tostring(p1.outcome) })
	end,
	logFetchFailure = function(p1)
		-- upvalues: SendAXCounterV2Function (copy)
		SendAXCounterV2Function("EditProfileImageFetchFailure", { asset_type = tostring(p1.assetType) })
	end,
	logRetry = function(p1)
		-- upvalues: SendAXCounterV2Function (copy)
		SendAXCounterV2Function("EditProfileImageRetry", { mode = p1.mode, asset_type = tostring(p1.assetType) })
	end,
	logR15UpgradePromptShown = function()
		-- upvalues: SendUnifiedEventLogFunction (copy), UnifiedEventLogEnums (copy), UnifiedLoggingSurface (copy), SendAXCounterV2Function (copy)
		SendUnifiedEventLogFunction({
			elementName = "R15_UPGRADE_PROMPT",
			action = UnifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_IMPRESSION,
			surface = UnifiedLoggingSurface.EDIT_PROFILE_IMAGE
		})
		SendAXCounterV2Function("EditProfileImageR15UpgradePromptShown")
	end,
	logR15UpgradePromptInteraction = function(p1)
		-- upvalues: SendUnifiedEventLogFunction (copy), UnifiedEventLogEnums (copy), UnifiedLoggingSurface (copy), Config (copy), SendAXCounterV2Function (copy)
		SendUnifiedEventLogFunction({
			action = UnifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
			surface = UnifiedLoggingSurface.EDIT_PROFILE_IMAGE,
			elementName = Config[p1]
		})
		SendAXCounterV2Function("EditProfileImageR15UpgradePromptInteraction", { action = tostring(p1) })
	end
}