-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local HttpService = game:GetService("HttpService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ExpChatSharedModule = require(Parent.ExpChatShared)
local EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint = require(Parent.SharedFlags).EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint
local ExpChatOpenExpressionTrayExperimentation = require(Parent.SocialExperiments).ExpChatOpenExpressionTrayExperimentation
local ConstantsModule = require(ExpChat.PresetChat.Constants)
local _ = require(ExpChat.Stores.GetPresetChatStore.createPresetChatStore)
local FFlagExpChatOpenExpressionTrayExposureModule = require(ExpChat.Flags.FFlagExpChatOpenExpressionTrayExposure)
local FFlagExpChatPresetTrayDismissAnalyticsModule = require(ExpChat.Flags.FFlagExpChatPresetTrayDismissAnalytics)
local EmojiUnicodeToIdModule = require(ExpChat.PresetChat.emojiUnicodeToId)

local function buildPresetTrayItems(CategoryGroups, PresetClickCounts, ViewedGroupIds)
	-- upvalues: FFlagExpChatPresetTrayDismissAnalyticsModule (copy), EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint (copy), EmojiUnicodeToIdModule (copy)
	local List = {}
	
	for _, CategoryGroup in CategoryGroups do
		if not FFlagExpChatPresetTrayDismissAnalyticsModule or ViewedGroupIds[CategoryGroup.categoryGroupId] then
			for _, Category in CategoryGroup.categories do
				local Name = Category.name or Category.categoryId
				
				for i, Value in if EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint then Category.contents else Category.messages do
					if FFlagExpChatPresetTrayDismissAnalyticsModule then
						local IsEmoji: boolean = EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint and Value.kind == "Emoji"
						local EmojiUnicodeToIdModuleResult = if IsEmoji then EmojiUnicodeToIdModule(Value.unicode) else Value.presetId
						table.insert(List, {
							category = Name,
							tab = CategoryGroup.name or CategoryGroup.categoryGroupId,
							preset_id = EmojiUnicodeToIdModuleResult,
							index = i - 1,
							click = math.min(PresetClickCounts[EmojiUnicodeToIdModuleResult] or 0, 1)
						})
					elseif EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint and Value.kind == "Emoji" then
						table.insert(List, {
							category = Name,
							emote_id = Value.emoteId,
							index = i - 1,
							click = PresetClickCounts[Value.emoteId] or 0
						})
					else
						table.insert(List, {
							category = Name,
							preset_id = Value.presetId,
							index = i - 1,
							click = PresetClickCounts[Value.presetId] or 0
						})
					end
				end
			end
		end
	end
	return List
end

return function(p1, IsTrayOpen)
	-- upvalues: FFlagExpChatPresetTrayDismissAnalyticsModule (copy), FFlagExpChatOpenExpressionTrayExposureModule (copy), ExpChatOpenExpressionTrayExperimentation (copy), ExpChatSharedModule (copy), ConstantsModule (copy), HttpService (copy), buildPresetTrayItems (copy)
	if IsTrayOpen == p1.getIsTrayOpen(false) then return end
	if FFlagExpChatPresetTrayDismissAnalyticsModule and IsTrayOpen then
		p1.setPresetClickCounts({})
		p1.setViewedGroupIds({})
	end
	p1.setIsTrayOpen(IsTrayOpen)
	
	if FFlagExpChatOpenExpressionTrayExposureModule and IsTrayOpen then
		ExpChatOpenExpressionTrayExperimentation.logExposure()
	end
	if IsTrayOpen then
		ExpChatSharedModule.Analytics:TelemetryLogEvent(ExpChatSharedModule.Analytics.ExpChatPresetActionConfig, {
			event_type = ConstantsModule.Analytics.EventTypes.Show,
			component = ConstantsModule.Analytics.Components.PresetTray
		}, ExpChatSharedModule.Analytics.DefaultStandardizedFields)
	else
		ExpChatSharedModule.Analytics:TelemetryLogEvent(ExpChatSharedModule.Analytics.ExpChatPresetActionConfig, {
			event_type = ConstantsModule.Analytics.EventTypes.Dismiss,
			component = ConstantsModule.Analytics.Components.PresetTray,
			preset_items = HttpService:JSONEncode((buildPresetTrayItems(p1.getCategoryGroups(false), p1.getPresetClickCounts(false), p1.getViewedGroupIds(false))))
		}, ExpChatSharedModule.Analytics.DefaultStandardizedFields)
	end
end