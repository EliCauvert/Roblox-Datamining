-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 13.1ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local LocalizationService = game:GetService("LocalizationService")
local _ = require(Parent.AnalyticsMetricChart)
local BuilderIconsModule = require(Parent.BuilderIcons)
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local MomentsCommonModule = require(Parent.MomentsCommon)
local MomentsTypesModule = require(Parent.MomentsTypes)
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local FFlagMomentsCommentsListCountRefresh = require(Parent.SharedFlags).FFlagMomentsCommentsListCountRefresh
local AbbreviateCountFunction = LocalizationModule.abbreviateCount
local NumberLocalization = LocalizationModule.NumberLocalization
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local UseSignalStateFunction = SignalsReactModule.useSignalState
local UseTokensFunction = FoundationModule.Hooks.useTokens
local ReactionType = MomentsTypesModule.Enums.ReactionType
local CreatorAnalyticsModule = require(Parent.DataHydration.CreatorAnalytics)
local _ = require(script.Parent.createPostInsightsPageStore)
local MakeFeedActionFieldsModule = require(Moments.Analytics.makeFeedActionFields)
local PostInsightsStringsModule = require(script.Parent.postInsightsStrings)
local UsePostInsightsAnalyticsModule = require(script.Parent.usePostInsightsAnalytics)
local ToMediaItemModule = require(Moments.Components.Feed.Media.toMediaItem)
local DataStatus = CreatorAnalyticsModule.DataStatus
local EventNames = MomentsCommonModule.Analytics.EventNames

local function isAwaitingQueries(List): boolean
	-- upvalues: DataStatus (copy)
	local Flag = false
	
	for _, Value in List do
		if Value == DataStatus.Failed then
			return false
		elseif Value == DataStatus.NotReady then
			Flag = true
		end
	end
	return Flag
end

local function getPlayableSeconds(Metadata) --[[ Line: 79 | Recovered 1 call inlined by the compiler ]]
	local Trim = if Metadata.edits == nil then nil else Metadata.edits.trim
	
	if Trim ~= nil and Trim.startTime < Trim.endTime then
		return Trim.endTime - Trim.startTime
	else
		local AssetTotalDuration: number = Metadata.assetTotalDuration
		
		return if AssetTotalDuration == nil or not (AssetTotalDuration > 0) then nil else AssetTotalDuration
	end
end

local function percentKey(Scale: number, p1)
	-- upvalues: PostInsightsStringsModule (copy), NumberLocalization (copy)
	return {
		PostInsightsStringsModule.PERCENT_KEY,
		number = NumberLocalization.localize(math.round(Scale * 1000) / 10, p1)
	}
end

local ReactionTypes = {
	ReactionType.ThumbsUp, ReactionType.Heart, ReactionType.LaughJoy,
	ReactionType.Wow, ReactionType.Cry, ReactionType.Fire, ReactionType.Skull
}

return function(p1, Callback)
	-- upvalues: UseTokensFunction (copy), UseLocalizationFunction (copy), PostInsightsStringsModule (copy), UseSignalStateFunction (copy), FFlagMomentsCommentsListCountRefresh (copy), ReactModule (copy), ToMediaItemModule (copy), ReactionTypes (copy), AbbreviateCountFunction (copy), LocalizationService (copy), UsePostInsightsAnalyticsModule (copy), MakeFeedActionFieldsModule (copy), MomentsCommonModule (copy), DataStatus (copy), EventNames (copy), NumberLocalization (copy), CreatorAnalyticsModule (copy), BuilderIconsModule (copy), getPlayableSeconds (copy)
	local UseTokensResult = UseTokensFunction()
	local UseLocalizationResult = UseLocalizationFunction(PostInsightsStringsModule.PAGE_KEYS)
	local Moment = p1.moment
	local MomentStore = p1.momentStore
	local UseSignalStateResult = UseSignalStateFunction(MomentStore.getReactionCount)
	local UseSignalStateResult1 = UseSignalStateFunction(MomentStore.getIndividualReactionCounts)
	local UseSignalStateResult2 = UseSignalStateFunction(MomentStore.getCommentCount)
	local UseSignalStateResult3 = UseSignalStateFunction(MomentStore.getShareCount)
	local v1 = nil
	local GetCommentCountIsCapped = MomentStore.getCommentCountIsCapped
	
	if FFlagMomentsCommentsListCountRefresh and GetCommentCountIsCapped ~= nil then
		v1 = UseSignalStateFunction(GetCommentCountIsCapped)
	end
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: ToMediaItemModule (upval), Moment (copy), UseTokensResult (copy)
		local MediaItemModule = ToMediaItemModule({ kind = "moment", moment = Moment })
		
		if MediaItemModule ~= nil then
			MediaItemModule.cornerRadius = UseTokensResult.Radius.Small
		end
		return MediaItemModule
	end, { Moment.momentId })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: UseSignalStateResult1 (copy), ReactionTypes (upval), AbbreviateCountFunction (upval), LocalizationService (upval)
		local T = {}
		
		for _, Value in UseSignalStateResult1 do
			T[Value.reaction] = Value.count
		end
		local List = {}
		
		for _, ReactionType in ReactionTypes do
			table.insert(List, {
				reactionType = ReactionType,
				countText = AbbreviateCountFunction(T[ReactionType] or 0, LocalizationService.RobloxLocaleId)
			})
		end
		return List
	end, { UseSignalStateResult1 })
	local UsePostInsightsAnalyticsModuleResult = UsePostInsightsAnalyticsModule(Moment)
	local RobloxLocaleId = LocalizationService.RobloxLocaleId
	
	local function logPageEvent(PostInsightsBackButtonPressed, Str, RoundedCurrent) --[[ Line: 203 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Moment (copy), MakeFeedActionFieldsModule (upval), MomentsCommonModule (upval)
		local RecommendationMetadata = Moment.recommendationMetadata
		local FeedActionFieldsModule = MakeFeedActionFieldsModule(Moment.momentId, if RecommendationMetadata == nil then nil else RecommendationMetadata.feedItemId, if RecommendationMetadata == nil then nil else RecommendationMetadata.tracingId, Str)
		
		if FeedActionFieldsModule ~= nil then
			if RoundedCurrent ~= nil then
				FeedActionFieldsModule.durationMs = tostring(RoundedCurrent)
			end
			MomentsCommonModule.Analytics.fireAnalyticsEvent(PostInsightsBackButtonPressed, FeedActionFieldsModule)
		end
	end
	
	local IsNotLifetimeStatusMatch: boolean = UsePostInsightsAnalyticsModuleResult.viewsStatus ~= DataStatus.NotReady and UsePostInsightsAnalyticsModuleResult.lifetimeStatus ~= DataStatus.NotReady
	local UseRefResult = ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: IsNotLifetimeStatusMatch (copy), UseRefResult (copy), EventNames (upval), Moment (copy), MakeFeedActionFieldsModule (upval), MomentsCommonModule (upval)
		if not IsNotLifetimeStatusMatch or UseRefResult.current then return end
		UseRefResult.current = true
		local PostInsightsPageImpression = EventNames.PostInsightsPageImpression
		local RecommendationMetadata = Moment.recommendationMetadata
		local PostInsightsImpression = MakeFeedActionFieldsModule(Moment.momentId, if RecommendationMetadata == nil then nil else RecommendationMetadata.feedItemId, if RecommendationMetadata == nil then nil else RecommendationMetadata.tracingId, "post_insights_impression")
		
		if PostInsightsImpression ~= nil then
			MomentsCommonModule.Analytics.fireAnalyticsEvent(PostInsightsPageImpression, PostInsightsImpression)
		end
	end, { IsNotLifetimeStatusMatch })
	local UseRefResult1 = ReactModule.useRef(os.clock())
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRefResult1 (copy), EventNames (upval), Moment (copy), MakeFeedActionFieldsModule (upval), MomentsCommonModule (upval), Callback (copy), logPageEvent (copy)
		local RoundedCurrent = math.round((os.clock() - UseRefResult1.current) * 1000)
		local PostInsightsBackButtonPressed = EventNames.PostInsightsBackButtonPressed
		logPageEvent(PostInsightsBackButtonPressed, "post_insights_back", RoundedCurrent)
		Callback()
	end, { Callback, Moment })
	local LifetimeViews: number = UsePostInsightsAnalyticsModuleResult.lifetimeViews
	local Rounded: number? = nil
	local Smallest: number? = nil
	local LifetimeJoinsRatio = nil
	
	if LifetimeViews ~= nil and LifetimeViews > 0 then
		if UsePostInsightsAnalyticsModuleResult.lifetimeWatchTimeSeconds ~= nil then
			Rounded = math.round(UsePostInsightsAnalyticsModuleResult.lifetimeWatchTimeSeconds / LifetimeViews)
		end
		local Metadata = Moment.metadata
		local PlayableSeconds = getPlayableSeconds(Metadata)
		if UsePostInsightsAnalyticsModuleResult.lifetimeWatchTimeNoReplaySeconds ~= nil and PlayableSeconds ~= nil then
			Smallest = math.min(UsePostInsightsAnalyticsModuleResult.lifetimeWatchTimeNoReplaySeconds / LifetimeViews / PlayableSeconds, 1)
		end
		if UsePostInsightsAnalyticsModuleResult.lifetimeJoins ~= nil then
			LifetimeJoinsRatio = UsePostInsightsAnalyticsModuleResult.lifetimeJoins / LifetimeViews
		end
	end
	local UseLocalizationResult1 = UseLocalizationFunction((ReactModule.useMemo(function()
		-- upvalues: PostInsightsStringsModule (upval), Rounded (ref), Smallest (ref), RobloxLocaleId (copy), NumberLocalization (upval), LifetimeJoinsRatio (ref)
		return {
			averageWatchTime = {
				PostInsightsStringsModule.DURATION_SECONDS_KEY,
				seconds = Rounded or 0
			},
			averageCompletion = {
				PostInsightsStringsModule.PERCENT_KEY,
				number = NumberLocalization.localize(math.round((Smallest or 0) * 1000) / 10, RobloxLocaleId)
			},
			gameJoinConversion = {
				PostInsightsStringsModule.PERCENT_KEY,
				number = NumberLocalization.localize(math.round((LifetimeJoinsRatio or 0) * 1000) / 10, RobloxLocaleId)
			}
		}
	end, {
		Rounded or false,
		Smallest or false,
		LifetimeJoinsRatio or false,
		RobloxLocaleId
	})))
	local _DateTime = if Moment.createdAt == nil then nil else DateTime.fromIsoDate(Moment.createdAt)
	local L = if _DateTime == nil then nil else _DateTime:FormatLocalTime("L", RobloxLocaleId)
	local UseLocalizationResult2 = UseLocalizationFunction((ReactModule.useMemo(function()
		-- upvalues: PostInsightsStringsModule (upval), L (copy)
		return {
			postedOn = {
				PostInsightsStringsModule.POSTED_ON_DATE_KEY,
				date = L or ""
			}
		}
	end, { L or false })))
	local Flag = false
	local Flag1 = false
	local IsLoading = nil
	
	for _, Value in {
		UsePostInsightsAnalyticsModuleResult.lifetimeViewsStatus,
		UsePostInsightsAnalyticsModuleResult.lifetimeWatchTimeStatus
	} do
		if Value == DataStatus.Failed then
			IsLoading = false
			Flag1 = true
			break
		else
			if Value == DataStatus.NotReady then
				Flag = true
			end
		end
	end
	if not Flag1 then
		IsLoading = Flag
	end
	local Flag2 = false
	local Flag3 = false
	local IsLoading1 = nil
	
	for _, Value in {
		UsePostInsightsAnalyticsModuleResult.lifetimeViewsStatus,
		UsePostInsightsAnalyticsModuleResult.lifetimeWatchTimeNoReplayStatus
	} do
		if Value == DataStatus.Failed then
			IsLoading1 = false
			Flag3 = true
			break
		else
			if Value == DataStatus.NotReady then
				Flag2 = true
			end
		end
	end
	if not Flag3 then
		IsLoading1 = Flag2
	end
	local Flag4 = false
	local ViewsSeries = nil
	local IsLifetimeViewsStatusMatch = nil
	local formatTime = nil
	local ViewsChart = nil
	local AbbreviateCountResult = nil
	local IsLoading2 = nil
	local OverviewMetrics = nil
	local IsGranularityMatch = nil
	local IsViewsStatusMatch = nil
	local HasData = nil
	local LifetimeViews1 = nil
	local Description = nil
	local IsCountIsCapped = nil
	
	for _, Value in {
		UsePostInsightsAnalyticsModuleResult.lifetimeViewsStatus,
		UsePostInsightsAnalyticsModuleResult.lifetimeJoinsStatus
	} do
		if Value == DataStatus.Failed then
			IsLoading2 = false
			OverviewMetrics = {
				{
					key = "averageWatchTime",
					label = UseLocalizationResult.averageWatchTime,
					valueText = if Rounded == nil then "—" else UseLocalizationResult1.averageWatchTime,
					isLoading = IsLoading
				},
				{
					key = "averageCompletion",
					label = UseLocalizationResult.averageCompletion,
					valueText = if Smallest == nil then "—" else UseLocalizationResult1.averageCompletion,
					isLoading = IsLoading1
				},
				{
					key = "gameJoinConversion",
					label = UseLocalizationResult.gameJoinConversion,
					valueText = if LifetimeJoinsRatio == nil then "—" else UseLocalizationResult1.gameJoinConversion,
					isLoading = IsLoading2
				}
			}
			ViewsSeries = UsePostInsightsAnalyticsModuleResult.viewsSeries
			IsGranularityMatch = UsePostInsightsAnalyticsModuleResult.window ~= nil and UsePostInsightsAnalyticsModuleResult.window.granularity == CreatorAnalyticsModule.MetricGranularity.OneHour
			
			formatTime = function(p2)
				-- upvalues: IsGranularityMatch (copy), RobloxLocaleId (copy)
				local _DateTime = DateTime.fromIsoDate(p2)
				
				return if _DateTime == nil then p2 elseif IsGranularityMatch then _DateTime:FormatLocalTime("LT", RobloxLocaleId) else _DateTime:FormatUniversalTime("MMM D", RobloxLocaleId)
			end
			
			IsViewsStatusMatch = UsePostInsightsAnalyticsModuleResult.viewsStatus == DataStatus.NotReady
			HasData = ViewsSeries ~= nil and ViewsSeries.hasData
			IsLifetimeViewsStatusMatch = UsePostInsightsAnalyticsModuleResult.lifetimeViewsStatus == DataStatus.NotReady
			LifetimeViews1 = LifetimeViews
			
			if not HasData and LifetimeViews1 == 0 then
				LifetimeViews1 = nil
			end
			AbbreviateCountResult = if LifetimeViews1 == nil then "—" else AbbreviateCountFunction(LifetimeViews1, RobloxLocaleId)
			
			if not HasData and not IsViewsStatusMatch then
				table.insert(OverviewMetrics, 1, {
					key = "totalViews",
					label = UseLocalizationResult.totalViews,
					valueText = AbbreviateCountResult,
					isLoading = IsLifetimeViewsStatusMatch
				})
			end
			ViewsChart = {
				hideHeader = true,
				isDeltaPositive = false,
				testId = "post-insights-views-chart",
				plotId = `views:{Moment.momentId}`,
				series = if ViewsSeries == nil then nil else {
					{
						id = "views",
						name = UseLocalizationResult.totalViews,
						points = ViewsSeries.points
					}
				},
				hasData = HasData,
				title = UseLocalizationResult.totalViews,
				valueText = AbbreviateCountResult,
				yAxisFormatter = function(p2)
					-- upvalues: AbbreviateCountFunction (upval), RobloxLocaleId (copy)
					return AbbreviateCountFunction(p2.value, RobloxLocaleId)
				end,
				xAxisFormatter = function(p2)
					-- upvalues: IsGranularityMatch (copy), RobloxLocaleId (copy)
					local Value = p2.value
					local _DateTime = DateTime.fromIsoDate(Value)
					
					return if _DateTime == nil then Value elseif IsGranularityMatch then _DateTime:FormatLocalTime("LT", RobloxLocaleId) else _DateTime:FormatUniversalTime("MMM D", RobloxLocaleId)
				end,
				tooltipFormatters = {
					formatXForPoint = formatTime,
					formatSeriesValueForPoint = function(p2)
						-- upvalues: NumberLocalization (upval), RobloxLocaleId (copy)
						return NumberLocalization.localize(p2.y, RobloxLocaleId)
					end
				}
			}
			Description = Moment.metadata.description
			IsCountIsCapped = if FFlagMomentsCommentsListCountRefresh and v1 ~= nil then v1 else Moment.comments ~= nil and Moment.comments.countIsCapped == true
			
			return {
				title = UseLocalizationResult.title,
				overviewHeading = UseLocalizationResult.overview,
				engagementHeading = UseLocalizationResult.engagement,
				totalReactionsLabel = UseLocalizationResult.totalReactions,
				onBack = UseResult,
				mediaItem = UseMemoResult,
				caption = if Description == nil or Description == "" then nil else Description,
				postedOnText = if L == nil then nil else UseLocalizationResult2.postedOn,
				interactionCounts = {
					{
						key = "likes",
						icon = BuilderIconsModule.Icon.ThumbUp,
						countText = AbbreviateCountFunction(UseSignalStateResult or 0, LocalizationService.RobloxLocaleId)
					},
					{
						key = "comments",
						icon = BuilderIconsModule.Icon.SpeechBubbleAlignLeft,
						countText = AbbreviateCountFunction(UseSignalStateResult2 or 0, LocalizationService.RobloxLocaleId) .. (if IsCountIsCapped then "+" else "")
					},
					{
						key = "shares",
						icon = BuilderIconsModule.Icon.ArrowThickToRight,
						countText = AbbreviateCountFunction(UseSignalStateResult3 or 0, LocalizationService.RobloxLocaleId)
					}
				},
				totalViewsLabel = UseLocalizationResult.totalViews,
				totalViewsText = AbbreviateCountResult,
				isTotalViewsLoading = IsLifetimeViewsStatusMatch,
				viewsChart = ViewsChart,
				isViewsChartLoading = IsViewsStatusMatch,
				isViewsChartVisible = HasData,
				overviewMetrics = OverviewMetrics,
				totalReactionsText = AbbreviateCountFunction(UseSignalStateResult or 0, LocalizationService.RobloxLocaleId),
				reactionCounts = UseMemoResult1
			}
		elseif Value == DataStatus.NotReady then
			Flag4 = true
		end
	end
	IsLoading2 = Flag4
	OverviewMetrics = {
		{
			key = "averageWatchTime",
			label = UseLocalizationResult.averageWatchTime,
			valueText = if Rounded == nil then "—" else UseLocalizationResult1.averageWatchTime,
			isLoading = IsLoading
		},
		{
			key = "averageCompletion",
			label = UseLocalizationResult.averageCompletion,
			valueText = if Smallest == nil then "—" else UseLocalizationResult1.averageCompletion,
			isLoading = IsLoading1
		},
		{
			key = "gameJoinConversion",
			label = UseLocalizationResult.gameJoinConversion,
			valueText = if LifetimeJoinsRatio == nil then "—" else UseLocalizationResult1.gameJoinConversion,
			isLoading = IsLoading2
		}
	}
	ViewsSeries = UsePostInsightsAnalyticsModuleResult.viewsSeries
	IsGranularityMatch = UsePostInsightsAnalyticsModuleResult.window ~= nil and UsePostInsightsAnalyticsModuleResult.window.granularity == CreatorAnalyticsModule.MetricGranularity.OneHour
	
	formatTime = function(p2)
		-- upvalues: IsGranularityMatch (copy), RobloxLocaleId (copy)
		local _DateTime = DateTime.fromIsoDate(p2)
		
		return if _DateTime == nil then p2 elseif IsGranularityMatch then _DateTime:FormatLocalTime("LT", RobloxLocaleId) else _DateTime:FormatUniversalTime("MMM D", RobloxLocaleId)
	end
	
	IsViewsStatusMatch = UsePostInsightsAnalyticsModuleResult.viewsStatus == DataStatus.NotReady
	HasData = ViewsSeries ~= nil and ViewsSeries.hasData
	IsLifetimeViewsStatusMatch = UsePostInsightsAnalyticsModuleResult.lifetimeViewsStatus == DataStatus.NotReady
	LifetimeViews1 = LifetimeViews
	
	if not HasData and LifetimeViews1 == 0 then
		LifetimeViews1 = nil
	end
	AbbreviateCountResult = if LifetimeViews1 == nil then "—" else AbbreviateCountFunction(LifetimeViews1, RobloxLocaleId)
	
	if not HasData and not IsViewsStatusMatch then
		table.insert(OverviewMetrics, 1, {
			key = "totalViews",
			label = UseLocalizationResult.totalViews,
			valueText = AbbreviateCountResult,
			isLoading = IsLifetimeViewsStatusMatch
		})
	end
	ViewsChart = {
		hideHeader = true,
		isDeltaPositive = false,
		testId = "post-insights-views-chart",
		plotId = `views:{Moment.momentId}`,
		series = if ViewsSeries == nil then nil else {
			{
				id = "views",
				name = UseLocalizationResult.totalViews,
				points = ViewsSeries.points
			}
		},
		hasData = HasData,
		title = UseLocalizationResult.totalViews,
		valueText = AbbreviateCountResult,
		yAxisFormatter = function(p2)
			-- upvalues: AbbreviateCountFunction (upval), RobloxLocaleId (copy)
			return AbbreviateCountFunction(p2.value, RobloxLocaleId)
		end,
		xAxisFormatter = function(p2)
			-- upvalues: IsGranularityMatch (copy), RobloxLocaleId (copy)
			local Value = p2.value
			local _DateTime = DateTime.fromIsoDate(Value)
			
			return if _DateTime == nil then Value elseif IsGranularityMatch then _DateTime:FormatLocalTime("LT", RobloxLocaleId) else _DateTime:FormatUniversalTime("MMM D", RobloxLocaleId)
		end,
		tooltipFormatters = {
			formatXForPoint = formatTime,
			formatSeriesValueForPoint = function(p2)
				-- upvalues: NumberLocalization (upval), RobloxLocaleId (copy)
				return NumberLocalization.localize(p2.y, RobloxLocaleId)
			end
		}
	}
	Description = Moment.metadata.description
	IsCountIsCapped = if FFlagMomentsCommentsListCountRefresh and v1 ~= nil then v1 else Moment.comments ~= nil and Moment.comments.countIsCapped == true
	
	return {
		title = UseLocalizationResult.title,
		overviewHeading = UseLocalizationResult.overview,
		engagementHeading = UseLocalizationResult.engagement,
		totalReactionsLabel = UseLocalizationResult.totalReactions,
		onBack = UseResult,
		mediaItem = UseMemoResult,
		caption = if Description == nil or Description == "" then nil else Description,
		postedOnText = if L == nil then nil else UseLocalizationResult2.postedOn,
		interactionCounts = {
			{
				key = "likes",
				icon = BuilderIconsModule.Icon.ThumbUp,
				countText = AbbreviateCountFunction(UseSignalStateResult or 0, LocalizationService.RobloxLocaleId)
			},
			{
				key = "comments",
				icon = BuilderIconsModule.Icon.SpeechBubbleAlignLeft,
				countText = AbbreviateCountFunction(UseSignalStateResult2 or 0, LocalizationService.RobloxLocaleId) .. (if IsCountIsCapped then "+" else "")
			},
			{
				key = "shares",
				icon = BuilderIconsModule.Icon.ArrowThickToRight,
				countText = AbbreviateCountFunction(UseSignalStateResult3 or 0, LocalizationService.RobloxLocaleId)
			}
		},
		totalViewsLabel = UseLocalizationResult.totalViews,
		totalViewsText = AbbreviateCountResult,
		isTotalViewsLoading = IsLifetimeViewsStatusMatch,
		viewsChart = ViewsChart,
		isViewsChartLoading = IsViewsStatusMatch,
		isViewsChartVisible = HasData,
		overviewMetrics = OverviewMetrics,
		totalReactionsText = AbbreviateCountFunction(UseSignalStateResult or 0, LocalizationService.RobloxLocaleId),
		reactionCounts = UseMemoResult1
	}
end