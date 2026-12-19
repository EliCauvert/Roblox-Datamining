local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local Parent = SduiSharedContent.Parent
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local ExecuteActionModule = require(Parent.SduiBuilder.executeAction)
local FindAnalyticsFieldModule = require(Parent.SduiBuilder.findAnalyticsField)
local GamePlayIntentFromAnalyticsModule = require(SduiSharedContent.gamePlayIntentFromAnalytics)
local GetSduiActionHandlerRegistryModule = require(Parent.SduiBuilder.getSduiActionHandlerRegistry)

return table.freeze({
	defaultFetchDelaySec = 0.1,
	fromProps = function(p1, p2)
		-- upvalues: FindAnalyticsFieldModule (copy), GamePlayIntentFromAnalyticsModule (copy), ExecuteActionModule (copy), SduiActionTypeModule (copy), GetSduiActionHandlerRegistryModule (copy)
		local Variant = if p2 then p2.variant else nil
		local AnalyticsContext = p1.analyticsContext
		local SduiContext = p1.sduiContext
		local PlaceId = p1.placeId or p1.rootPlaceId
		local RootPlaceId = p1.rootPlaceId or PlaceId
		local AnalyticsData = AnalyticsContext.analyticsData
		local EventContext = FindAnalyticsFieldModule("eventContext", AnalyticsData, "ExperienceTile")
		local ReferralSource = FindAnalyticsFieldModule("referralSource", AnalyticsData)
		local LaunchSource = FindAnalyticsFieldModule("launchSource", AnalyticsData)
		local ExperienceJoinData = p1.experienceJoinData
		local GamePlayIntentFromAnalyticsModuleResult = GamePlayIntentFromAnalyticsModule(SduiContext, AnalyticsContext, {
			placeId = PlaceId,
			rootPlaceId = RootPlaceId,
			appliedFilters = p1.appliedFilters,
			launchData = if ExperienceJoinData then ExperienceJoinData.launchData else nil
		})
		local OnActivatedEffectFunction = p1.onActivatedEffect
		local IsExperienceDetail: boolean = SduiContext.appPage == "ExperienceDetail" or SduiContext.appPage == "GameDetail"
		
		return {
			universeId = tostring(p1.universeId),
			placeId = p1.placeId,
			analytics = {
				eventContext = if EventContext == nil then nil else tostring(EventContext),
				referralSource = if ReferralSource == nil then nil else tostring(ReferralSource),
				launchSource = if LaunchSource == nil then nil else tostring(LaunchSource),
				gamePlayIntent = GamePlayIntentFromAnalyticsModuleResult
			},
			variant = Variant,
			width = p1.width,
			buttonSize = p1.buttonSize,
			fillBehavior = if p1.fillBehavior == nil and p1.width == nil and Variant == nil then "Fit" else p1.fillBehavior,
			position = p1.position,
			layoutOrder = p1.layoutOrder,
			playableText = p1.playableText,
			hidePlayableIcon = p1.hidePlayableIcon,
			hideIfLoading = p1.hideIfLoading,
			hideIfUnplayable = p1.hideIfUnplayable,
			enableEarlyAccessState = IsExperienceDetail,
			enableEarlyAccessPlusTooltip = IsExperienceDetail,
			expandWidthForSecondaryPlayButton = p1.expandWidthForSecondaryPlayButton,
			preferSecondaryPlayButton = p1.preferSecondaryPlayButton,
			launchOnReleaseAfterUnmount = p1.launchOnReleaseAfterUnmount,
			isPlayableWhenLoading = if p2 then p2.isPlayableWhenLoading else nil,
			fetchDelaySec = p1.fetchDelayInSeconds or 0.1,
			experienceJoinData = ExperienceJoinData,
			onActivated = function()
				-- upvalues: OnActivatedEffectFunction (copy), ExecuteActionModule (upval), SduiActionTypeModule (upval), AnalyticsContext (copy), SduiContext (copy)
				if OnActivatedEffectFunction then
					OnActivatedEffectFunction()
				end
				ExecuteActionModule({ actionType = SduiActionTypeModule.PlayButtonClick }, AnalyticsContext, SduiContext, nil)
			end,
			onPurchaseRequired = if p1.openGameDetailsOnPurchaseRequired then function()
				-- upvalues: GetSduiActionHandlerRegistryModule (upval), SduiActionTypeModule (upval), AnalyticsContext (copy), SduiContext (copy)
				local GetResult = GetSduiActionHandlerRegistryModule().get(SduiActionTypeModule.OpenGameDetails)
				
				if GetResult and GetResult.handler then
					GetResult.handler(nil, AnalyticsContext, SduiContext)
				end
			end else nil
		}
	end
})