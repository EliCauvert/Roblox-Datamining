-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local _ = require(GenericAbuseReporting.Bedui.Provider.AbuseReportBeduiTypes)
local AbuseVectorModule = require(GenericAbuseReporting.Enums.AbuseVector)
local UpdateAbuseReportRevampItemAbuseVector = game:DefineFastFlag("UpdateAbuseReportRevampItemAbuseVector", false)
local FFlagLuaAppEnableReportBadge = require(Parent.SharedFlags).FFlagLuaAppEnableReportBadge
local FFlagEnableReportingFlowForDevSubs = require(Parent.SharedFlags).FFlagEnableReportingFlowForDevSubs
local FFlagEnableReportingFlowForExperienceShop = require(Parent.SharedFlags).FFlagEnableReportingFlowForExperienceShop

return function(p1)
	-- upvalues: AbuseVectorModule (copy), FFlagEnableReportingFlowForDevSubs (copy), FFlagEnableReportingFlowForExperienceShop (copy), FFlagLuaAppEnableReportBadge (copy), UpdateAbuseReportRevampItemAbuseVector (copy)
	local T = {}
	
	if p1.abuseVector == AbuseVectorModule.Looks then
		local TargetId = p1.targetId
		T.REPORT_TARGET_LOOK_ID = TargetId.lookId
		T.REPORT_TARGET_LOOK_INCLUDED_ASSET_IDS = TargetId.lookAssetsIds
	elseif p1.abuseVector == AbuseVectorModule.UgcBundle then
		T.UGC_BUNDLE_ID = p1.targetId
	elseif p1.abuseVector == AbuseVectorModule.ContentPostScreenshot then
		T.CONTENT_POST_ID = p1.targetId
	elseif p1.abuseVector == AbuseVectorModule.UserProfile then
		T.REPORT_TARGET_USER_ID = p1.targetId
	elseif p1.abuseVector == AbuseVectorModule.Accessory then
		T.REPORT_TARGET_ASSET_ID = p1.targetId
	elseif p1.abuseVector == AbuseVectorModule.Place then
		T.REPORT_TARGET_ASSET_ID = p1.targetId
	elseif FFlagEnableReportingFlowForDevSubs and p1.abuseVector == AbuseVectorModule.Subscription then
		local TargetId = p1.targetId
		T.REPORT_TARGET_SUBSCRIPTION_TARGET_KEY = TargetId.subscriptionTargetKey
		T.REPORT_TARGET_ASSET_ID = TargetId.imageAssetId
	elseif FFlagEnableReportingFlowForExperienceShop and p1.abuseVector == AbuseVectorModule.DeveloperProduct then
		T.REPORT_TARGET_DEVELOPER_PRODUCT_ID = p1.targetId
	elseif FFlagEnableReportingFlowForExperienceShop and p1.abuseVector == AbuseVectorModule.GamePass then
		T.REPORT_TARGET_GAME_PASS_ID = p1.targetId
	elseif FFlagEnableReportingFlowForExperienceShop and p1.abuseVector == AbuseVectorModule.InExperienceShop then
		T.PLACE_ID = p1.targetId
	elseif p1.abuseVector == AbuseVectorModule.Group then
		T.REPORT_TARGET_GROUP_ID = p1.targetId
	elseif p1.abuseVector == AbuseVectorModule.Notifications then
		T.NOTIFICATION_ID = p1.targetId
	elseif FFlagLuaAppEnableReportBadge and p1.abuseVector == AbuseVectorModule.Badge then
		T.REPORT_TARGET_BADGE_ID = p1.targetId
	end
	T.ENTRY_POINT = "in-app"
	T.SUBMITTER_USER_ID = p1.submitterId
	T.REPORTED_ABUSE_CATEGORY = p1.abuseCategory
	T.REPORTER_COMMENT = p1.comment or ""
	
	if UpdateAbuseReportRevampItemAbuseVector and p1.abuseVector == AbuseVectorModule.Accessory then
		T.REPORTED_ABUSE_VECTOR = p1.custom and p1.custom.assetTypeName or AbuseVectorModule.Accessory
		
		if T.REPORTED_ABUSE_VECTOR == "EmoteAnimation" then
			T.REPORTED_ABUSE_VECTOR = AbuseVectorModule.Accessory
			
			return T
		end
	else
		T.REPORTED_ABUSE_VECTOR = p1.abuseVector
	end
	return T
end