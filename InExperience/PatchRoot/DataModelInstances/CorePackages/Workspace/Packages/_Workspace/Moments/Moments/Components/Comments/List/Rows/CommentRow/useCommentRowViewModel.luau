-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 13.7ms ]]

local LocalizationService = game:GetService("LocalizationService")
local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local _ = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local MomentsCommonModule = require(Parent.MomentsCommon)
local _ = require(Parent.MomentsTypes)
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local UIBloxModule = require(Parent.UIBlox)
local UserProfileModule = require(Parent.DataHydration.UserProfile)
local MomentsGetMomentsCommentsStoreModule = require(Parent.DataHydration.MomentsGetMomentsCommentsStore)
local FFlagMomentsEngagementToastsModule = require(Moments.Flags.FFlagMomentsEngagementToasts)
local GetCommentReactionsStoreModule = require(Moments.Stores.GetCommentReactionsStore)
local UseMomentGesturesModule = require(Moments.Components.Feed.Items.Moment.Reactions.useMomentGestures)
local UsePreferredInputModule = require(Moments.Hooks.usePreferredInput)
local CommentLongPressTimingModule = require(script.Parent.CommentLongPressTiming)
local _ = require(script.Parent.CommentRowView)
local UseCommentActionsMenuModule = require(script.Parent.useCommentActionsMenu)
local UseCommentBodyClampModule = require(script.Parent.useCommentBodyClamp)
local UseCommentBodyPressFeedbackModule = require(script.Parent.useCommentBodyPressFeedback)
local UseCommentBodyToggleModule = require(script.Parent.useCommentBodyToggle)
local UseCommentBodyTranslationFadeModule = require(script.Parent.useCommentBodyTranslationFade)
local UseCommentTimestampModule = require(script.Parent.useCommentTimestamp)
local _ = require(script.Parent.Parent.CommentRowTypes)
local GetMomentsCapabilitiesFunction = MomentsCommonModule.Stores.GetMomentsCapabilities
local FeedbackManagerInjectionContext = UIBloxModule.Core.Control.FeedbackManagerInjectionContext
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local Data = {
	info = SignalsModule.createComputed(function(_)
		return nil
	end),
	status = SignalsModule.createComputed(function(_): string
		return "Ready"
	end)
}

local function nonEmpty(DisplayName) --[[ Line: 83 | Recovered 5 calls inlined by the compiler ]]
	return if DisplayName == nil or DisplayName == "" then nil else DisplayName
end

local function getTranslationToggle(TranslationState, OnToggle) --[[ Line: 87 | Recovered 1 call inlined by the compiler ]]
	return if TranslationState == nil or OnToggle == nil then nil else {
		isShowingTranslation = TranslationState == "Translated",
		onToggle = OnToggle
	}
end

local function countForEmote(p1, EmoteId)
	if p1 == nil or EmoteId == nil then
		return 0
	end
	for _, Count in p1.counts do
		if Count.emoteId == EmoteId then
			return Count.count
		end
	end
	return 0
end

return function(p2)
	-- upvalues: ReactModule (copy), MomentsGetMomentsCommentsStoreModule (copy), SignalsReactModule (copy), UserProfileModule (copy), Data (copy), UseLocalizationFunction (copy), UseCommentTimestampModule (copy), GetCommentReactionsStoreModule (copy), SignalsModule (copy), LocalizationModule (copy), LocalizationService (copy), GetMomentsCapabilitiesFunction (copy), UsePreferredInputModule (copy), FeedbackManagerInjectionContext (copy), UseCommentActionsMenuModule (copy), UseCommentBodyClampModule (copy), UseCommentBodyToggleModule (copy), UseCommentBodyPressFeedbackModule (copy), UseCommentBodyTranslationFadeModule (copy), UseMomentGesturesModule (copy), CommentLongPressTimingModule (copy), FFlagMomentsEngagementToastsModule (copy), nonEmpty (copy), getTranslationToggle (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState(ReactModule.useMemo(function()
		-- upvalues: MomentsGetMomentsCommentsStoreModule (upval), p2 (copy)
		return MomentsGetMomentsCommentsStoreModule(false).getCachedComment(p2.commentId)
	end, { p2.commentId }).data)
	local UserId = if UseSignalStateResult == nil or UseSignalStateResult.author == nil then nil else UseSignalStateResult.author.userId
	local Number = if UserId == nil then nil else tonumber(UserId)
	
	if Number ~= nil and Number <= 0 then
		Number = nil
	end
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Number (ref), UserProfileModule (upval), Data (upval)
		if Number == nil then
			return Data
		else
			return UserProfileModule.getAndFetchUserInfo(Number)
		end
	end, { Number })
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(UseMemoResult.info)
	local UseSignalStateResult2 = SignalsReactModule.useSignalState(UseMemoResult.status)
	local v1 = nil
	
	if UseSignalStateResult == nil or UseSignalStateResult.author == nil then
		v1 = nil
	else
		local Username = UseSignalStateResult.author.username
		v1 = nonEmpty(Username)
	end
	local v2 = nil
	if UseSignalStateResult == nil or UseSignalStateResult.author == nil then
		v2 = nil
	else
		local DisplayName = UseSignalStateResult.author.displayName
		v2 = nonEmpty(DisplayName)
	end
	local NonEmptyResult = nil
	if UseSignalStateResult1 == nil then
		NonEmptyResult = nil
	else
		local Username = UseSignalStateResult1.username
		NonEmptyResult = nonEmpty(Username)
	end
	local NonEmptyResult1 = nil
	if UseSignalStateResult1 == nil then
		NonEmptyResult1 = nil
	else
		local DisplayName = UseSignalStateResult1.displayName
		NonEmptyResult1 = nonEmpty(DisplayName)
	end
	local Label = UseLocalizationFunction({
		label = if UserId == nil then "Feature.Moments.Label.CommentAuthorUnknown" else {
			"Feature.Moments.Label.CommentAuthorFallback",
			userId = UserId
		}
	}).label
	local ViewerUsername = p2.viewerUsername
	local NonEmptyResult2 = nonEmpty(ViewerUsername)
	local NonEmptyResult3 = if UseSignalStateResult == nil or not UseSignalStateResult.isAuthoredByViewer then nil else NonEmptyResult2
	local v3 = v1 or (NonEmptyResult3 or v2)
	local UseCommentTimestampModuleResult = UseCommentTimestampModule(if p2.createdAt == "" then if UseSignalStateResult == nil then "" else UseSignalStateResult.createdAt else p2.createdAt)
	local Reactions = if UseSignalStateResult == nil then nil else UseSignalStateResult.reactions
	local CommentReactionsStoreModule = GetCommentReactionsStoreModule(false)
	local UseSignalStateResult3 = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), CommentReactionsStoreModule (copy), p2 (copy), Reactions (copy)
		return SignalsModule.createComputed(function(p3)
			-- upvalues: CommentReactionsStoreModule (upval), p2 (upval), Reactions (upval)
			return CommentReactionsStoreModule.getProjection(p2.feedItemId, p2.commentId, Reactions, p3)
		end)
	end, {
		CommentReactionsStoreModule,
		p2.feedItemId,
		p2.commentId,
		Reactions or false
	})))
	local UseSignalStateResult4 = SignalsReactModule.useSignalState(CommentReactionsStoreModule.getCooldownUntilMs)
	local Reactions1 = UseSignalStateResult3.reactions
	local ThumbsUpEmoteId = p2.thumbsUpEmoteId
	local HasThumbsUpEmoteId: boolean = Reactions ~= nil and (Reactions1 ~= nil and ThumbsUpEmoteId ~= nil)
	local EmoteId = if Reactions1 == nil or Reactions1.userReaction == nil then nil else Reactions1.userReaction.emoteId
	local IsEmoteIdMatch: boolean = ThumbsUpEmoteId ~= nil and EmoteId == ThumbsUpEmoteId
	local NoCreatorEnabled: boolean = not p2.creatorEnabled or (not p2.viewerCanWrite or (UseSignalStateResult3.restriction ~= nil or (DateTime.now().UnixTimestampMillis < UseSignalStateResult4 or EmoteId ~= nil and not IsEmoteIdMatch)))
	local Count = nil
	
	if Reactions1 == nil or ThumbsUpEmoteId == nil then
		Count = 0
	else
		Count = 0
		
		for _, Count1 in Reactions1.counts do
			if Count1.emoteId == ThumbsUpEmoteId then
				Count = Count1.count
				break
			end
		end
	end
	local AbbreviateCountResult = LocalizationModule.abbreviateCount(Count, LocalizationService.RobloxLocaleId) or tostring(Count)
	local Inverted = not SignalsReactModule.useSignalState(GetMomentsCapabilitiesFunction(false).getIsEngagementMetricsEnabled)
	local NoIsEmoteIdMatch: boolean = HasThumbsUpEmoteId and (not NoCreatorEnabled and not IsEmoteIdMatch)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: HasThumbsUpEmoteId (copy), NoCreatorEnabled (copy), Reactions (copy), ThumbsUpEmoteId (copy), p2 (copy), IsEmoteIdMatch (copy)
		if HasThumbsUpEmoteId and not NoCreatorEnabled and Reactions ~= nil and ThumbsUpEmoteId ~= nil then
			p2.onToggleReaction(p2.commentId, ThumbsUpEmoteId, Reactions, IsEmoteIdMatch)
		end
	end, {
		HasThumbsUpEmoteId, NoCreatorEnabled, Reactions, ThumbsUpEmoteId,
		p2.onToggleReaction, p2.commentId, IsEmoteIdMatch
	})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: HasThumbsUpEmoteId (copy), NoCreatorEnabled (copy), IsEmoteIdMatch (copy), Reactions (copy), ThumbsUpEmoteId (copy), p2 (copy)
		if HasThumbsUpEmoteId and not NoCreatorEnabled and not IsEmoteIdMatch and Reactions ~= nil and ThumbsUpEmoteId ~= nil then
			p2.onAddReaction(p2.commentId, ThumbsUpEmoteId, Reactions)
		end
	end, {
		HasThumbsUpEmoteId, NoCreatorEnabled, IsEmoteIdMatch, Reactions,
		ThumbsUpEmoteId, p2.onAddReaction, p2.commentId
	})
	local IsUsePreferredInputModuleResultMatch = UsePreferredInputModule() == Enum.PreferredInput.Touch
	local UseContextResult = ReactModule.useContext(FeedbackManagerInjectionContext)
	local UseCommentActionsMenuModuleResult = UseCommentActionsMenuModule({
		commentId = p2.commentId,
		isAuthoredByViewer = UseSignalStateResult ~= nil and UseSignalStateResult.isAuthoredByViewer,
		authorUserId = if UseSignalStateResult == nil or Number == nil then nil else tostring(Number),
		onReportComment = p2.onReportComment,
		onBlockCommentAuthor = p2.onBlockCommentAuthor,
		onDeleteComment = p2.onDeleteComment
	})
	local Enabled = #UseCommentActionsMenuModuleResult.items > 0
	local Enabled1: boolean = IsUsePreferredInputModuleResultMatch and Enabled
	local IsIsExpanded = p2.isExpanded == true
	local UseCommentBodyClampModuleResult = UseCommentBodyClampModule(p2.text, IsIsExpanded)
	local UseCommentBodyToggleModuleResult = UseCommentBodyToggleModule(UseCommentBodyClampModuleResult, p2.onToggleExpanded, p2.commentId, IsIsExpanded, NoIsEmoteIdMatch)
	local UseCommentBodyPressFeedbackModuleResult = UseCommentBodyPressFeedbackModule(p2.commentId, UseCommentBodyToggleModuleResult.canToggle)
	local UseCommentBodyTranslationFadeModuleResult = UseCommentBodyTranslationFadeModule(p2.commentId, p2.translationState, UseCommentBodyPressFeedbackModuleResult.textStyle)
	local NoIsEmoteIdMatch1 = NoIsEmoteIdMatch or (Enabled1 or UseCommentBodyToggleModuleResult.isActive)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(nil)
	end, { p2.commentId })
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy), p2 (copy)
		UseStateResult2(p2.commentId)
	end, { p2.commentId })
	local UseResult3 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(nil)
	end, {})
	local OpenMenuFunction = UseCommentActionsMenuModuleResult.openMenu
	local UseResult4 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy), UseContextResult (copy), OpenMenuFunction (copy)
		UseStateResult2(nil)
		UseContextResult("TileLongPress", "Press")
		OpenMenuFunction()
	end, { UseContextResult, OpenMenuFunction })
	local UseMomentGesturesModuleResult = UseMomentGesturesModule(NoIsEmoteIdMatch1, {
		onTap = UseCommentBodyToggleModuleResult.onTap,
		onSingleTapConfirmed = UseCommentBodyToggleModuleResult.onSingleTapConfirmed,
		onDoubleTap = UseResult1,
		onLongPress = if Enabled1 then UseResult4 else nil,
		onLongPressStart = if Enabled1 then UseResult2 else nil,
		onLongPressCancel = if Enabled1 then UseResult3 else nil
	}, nil, {
		cancelWhenInactive = true,
		cancelOnUserScroll = true,
		scrollingFrameRef = p2.scrollingFrameRef,
		longPressThreshold = CommentLongPressTimingModule.HOLD_SECONDS
	})
	local TranslationState = p2.translationState
	local OnToggleTranslation = p2.onToggleTranslation
	
	return {
		commentId = p2.commentId,
		avatarUserId = Number,
		authorLabel = v1 or (NonEmptyResult3 or (NonEmptyResult or (v2 or (NonEmptyResult1 or Label)))),
		isAuthorLoading = v3 == nil and UseSignalStateResult1 == nil and UseSignalStateResult2 == "NotReady",
		text = p2.text,
		bodyText = UseCommentBodyClampModuleResult.bodyText,
		bodyRef = UseCommentBodyClampModuleResult.bodyRef,
		bodyMeasureRef = UseCommentBodyClampModuleResult.measureRef,
		onBodyAbsoluteSizeChanged = UseCommentBodyClampModuleResult.onBodyAbsoluteSizeChanged,
		bodyTextStyle = UseCommentBodyTranslationFadeModuleResult,
		metadataLabel = UseCommentTimestampModuleResult,
		avatarBackgroundStyle = p2.avatarBackgroundStyle,
		gestureRef = UseMomentGesturesModuleResult.ref,
		showReactionControl = HasThumbsUpEmoteId,
		isReactionSelected = IsEmoteIdMatch,
		isReactionDisabled = NoCreatorEnabled,
		reactionCountLabel = AbbreviateCountResult,
		isReactionCountHidden = Inverted,
		onReactionActivated = UseResult,
		actionsMenu = if Enabled then {
			items = UseCommentActionsMenuModuleResult.items,
			isOpen = UseCommentActionsMenuModuleResult.isOpen,
			anchorRef = if IsUsePreferredInputModuleResultMatch then UseMomentGesturesModuleResult.ref else nil,
			onButtonActivated = UseCommentActionsMenuModuleResult.toggleMenu,
			onClose = UseCommentActionsMenuModuleResult.closeMenu
		} else nil,
		deleteConfirmation = UseCommentActionsMenuModuleResult.deleteConfirmation,
		translationToggle = getTranslationToggle(TranslationState, OnToggleTranslation),
		isPinned = if FFlagMomentsEngagementToastsModule then p2.isPinned else nil,
		isLongPressCharging = UseStateResult == p2.commentId and Enabled1,
		isGestureSurfaceActive = NoIsEmoteIdMatch1,
		onContentStateChanged = UseCommentBodyPressFeedbackModuleResult.onStateChanged
	}
end