-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local HttpService = game:GetService("HttpService")
local NotificationsOrchestrator = script:FindFirstAncestor("NotificationsOrchestrator")
local Parent = NotificationsOrchestrator.Parent
local AvatarExperienceAnalyticsModule = require(Parent.AvatarExperienceAnalytics)
local MarketplaceUnifiedAction = AvatarExperienceAnalyticsModule.UnifiedEventLogEnums.MarketplaceUnifiedAction
local SendPassthroughUnifiedEventLogFunction = AvatarExperienceAnalyticsModule.sendPassthroughUnifiedEventLog
local SendUnifiedEventLogFunction = AvatarExperienceAnalyticsModule.sendUnifiedEventLog
local UnifiedLoggingSurface = require(Parent.AvatarExperienceNavigation).Enums.UnifiedLoggingSurface
local _ = require(NotificationsOrchestrator.Types)
local Set = {
	suppressed = true,
	submitDropped = true,
	capReached = true,
	promoteDropped = true,
	revoked = true
}

local function metadataString(ActionId) --[[ Line: 59 | Recovered 5 calls inlined by the compiler ]]
	return if ActionId == nil then nil else tostring(ActionId)
end

local function actionFor(p1) --[[ Line: 66 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: MarketplaceUnifiedAction (copy), Set (copy)
	return if p1.eventType == "mounted" then nil elseif p1.eventType == "viewed" then MarketplaceUnifiedAction.UI_ELEMENT_IMPRESSION elseif p1.eventType == "activated" or p1.eventType == "dismissed" then MarketplaceUnifiedAction.UI_ELEMENT_CLICK elseif p1.eventType == "queued" then 12 elseif Set[p1.eventType] then 13 else nil
end

local function metadataFor(p1)
	-- upvalues: HttpService (copy), metadataString (copy)
	local Reason = p1.reason
	local MetadataStringResult = metadataString(Reason)
	local ActionId = p1.actionId
	local MetadataStringResult1 = metadataString(ActionId)
	local Handle = p1.handle
	local MetadataStringResult2 = metadataString(Handle)
	local LifecycleKey = p1.lifecycleKey
	local MetadataStringResult3 = metadataString(LifecycleKey)
	local Source = p1.source
	
	return HttpService:JSONEncode({
		eventType = tostring(p1.eventType),
		reason = MetadataStringResult,
		actionId = MetadataStringResult1,
		handle = MetadataStringResult2,
		lifecycleKey = MetadataStringResult3,
		source = metadataString(Source)
	})
end

return {
	send = function(p1)
		-- upvalues: MarketplaceUnifiedAction (copy), Set (copy), UnifiedLoggingSurface (copy), metadataFor (copy), AvatarExperienceAnalyticsModule (copy), SendPassthroughUnifiedEventLogFunction (copy), SendUnifiedEventLogFunction (copy), actionFor (copy)
		local ActionForResult = actionFor(p1)
		
		if ActionForResult == nil then return end
		local Data = {
			action = ActionForResult,
			surface = UnifiedLoggingSurface.IN_EXPERIENCE_NOTIFICATIONS,
			elementName = p1.slot,
			elementMetadata = metadataFor(p1),
			universeId = game.GameId,
			itemId = p1.itemId,
			itemType = p1.itemType
		}
		
		if AvatarExperienceAnalyticsModule.Flags.FFlagAXUnifiedEventStrictPayloads then
			SendPassthroughUnifiedEventLogFunction(Data)
		else
			SendUnifiedEventLogFunction(Data)
		end
	end
}