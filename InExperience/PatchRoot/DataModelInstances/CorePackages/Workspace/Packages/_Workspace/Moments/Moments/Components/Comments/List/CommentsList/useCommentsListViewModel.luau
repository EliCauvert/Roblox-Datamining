-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 14.5ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local ViewRecyclerModule = require(Parent.ViewRecycler)
local MomentsCommonModule = require(Parent.MomentsCommon)
local FFlagMomentsComments = require(Parent.SharedFlags).FFlagMomentsComments
local FFlagMomentsCommentActionsRealtimeModule = require(Moments.Flags.FFlagMomentsCommentActionsRealtime)
local FFlagMomentsCommentTranslationModule = require(Moments.Flags.FFlagMomentsCommentTranslation)
local FFlagMomentsCommentTranslationShownByDefaultModule = require(Moments.Flags.FFlagMomentsCommentTranslationShownByDefault)
local FFlagMomentsCommentsRevealAfterMeasureModule = require(Moments.Flags.FFlagMomentsCommentsRevealAfterMeasure)
local FFlagMomentsCommentsScrollToPostedCommentModule = require(Moments.Flags.FFlagMomentsCommentsScrollToPostedComment)
local FFlagMomentsCommentsAttachSheetScrollerModule = require(Moments.Flags.FFlagMomentsCommentsAttachSheetScroller)
local FFlagMomentsCommentLevelEventsModule = require(Moments.Flags.FFlagMomentsCommentLevelEvents)
local EventNames = MomentsCommonModule.Analytics.EventNames
local MomentsGetMomentsCommentsStoreModule = require(Parent.DataHydration.MomentsGetMomentsCommentsStore)
local MomentsGetMomentsReactionsStoreModule = require(Parent.DataHydration.MomentsGetMomentsReactionsStore)
local MomentsResolveEmoteIdModule = require(Parent.DataHydration.MomentsResolveEmoteId)
local _ = require(Parent.MomentsTypes)
local GetCommentCollectionStoreModule = require(Moments.Components.Comments.GetCommentCollectionStore)
local CommentCollectionTypesModule = require(Moments.Components.Comments.GetCommentCollectionStore.CommentCollectionTypes)
local GetCommentsListCoordinatorModule = require(script.Parent.Parent.getCommentsListCoordinator)
local GetCommentsSheetStoreModule = require(Moments.Components.Comments.Sheet.getCommentsSheetStore)
local UseCommentCapabilitiesModule = require(Moments.Components.Comments.useCommentCapabilities)
local GetToastStoreModule = require(Moments.Stores.GetToastStore)
local UseMomentsHostFunction = require(Moments.MomentsHostContext).useMomentsHost
local ReactionTypeModule = require(Moments.Enums.ReactionType)
local BuildCommentRowsModule = require(script.Parent.Parent.Rows.buildCommentRows)
local _ = require(script.Parent.Parent.Rows.CommentRowTypes)
local CommentsListItemsModule = require(script.Parent.CommentsListItems)
local _ = require(script.Parent.CommentsListRowContext)
local _ = require(script.Parent.CommentsListView)
local CreateExpandedCommentsStoreModule = require(script.Parent.createExpandedCommentsStore)
local CreateToggledTranslationsStoreModule = require(script.Parent.createToggledTranslationsStore)
local GetImpressionCommentsModule = if FFlagMomentsCommentLevelEventsModule then require(script.Parent.getImpressionComments) else nil
local UseCommentsListRevealModule = require(script.Parent.useCommentsListReveal)
local Players = game:GetService("Players")
local LoadStatus = CommentCollectionTypesModule.LoadStatus
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local Config = {
	deleteFailed = "Feature.Moments.Label.CommentDeleteFailed"
}

local function showDeleteFailedToast(Title) --[[ Line: 81 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: GetToastStoreModule (copy)
	GetToastStoreModule(false).triggerToast({ text = "", title = Title })
end

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), Config (copy), Players (copy), GetCommentCollectionStoreModule (copy), ReactModule (copy), SignalsReactModule (copy), CreateExpandedCommentsStoreModule (copy), FFlagMomentsCommentTranslationModule (copy), CreateToggledTranslationsStoreModule (copy), SignalsModule (copy), BuildCommentRowsModule (copy), MomentsGetMomentsCommentsStoreModule (copy), FFlagMomentsCommentTranslationShownByDefaultModule (copy), MomentsGetMomentsReactionsStoreModule (copy), MomentsResolveEmoteIdModule (copy), ReactionTypeModule (copy), UseCommentCapabilitiesModule (copy), FoundationModule (copy), ViewRecyclerModule (copy), LoadStatus (copy), CommentsListItemsModule (copy), FFlagMomentsCommentLevelEventsModule (copy), FFlagMomentsCommentsRevealAfterMeasureModule (copy), FFlagMomentsCommentsAttachSheetScrollerModule (copy), UseCommentsListRevealModule (copy), GetCommentsSheetStoreModule (copy), GetImpressionCommentsModule (copy), GetCommentsListCoordinatorModule (copy), FFlagMomentsComments (copy), EventNames (copy), UseMomentsHostFunction (copy), FFlagMomentsCommentActionsRealtimeModule (copy), GetToastStoreModule (copy), FFlagMomentsCommentsScrollToPostedCommentModule (copy), showDeleteFailedToast (copy)
	local DeleteFailed = UseLocalizationFunction(Config).deleteFailed
	local LocalPlayer = Players.LocalPlayer
	local Name = if LocalPlayer == nil then "" else LocalPlayer.Name
	local CommentCollectionStoreModule = GetCommentCollectionStoreModule(false)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: CommentCollectionStoreModule (copy), p1 (copy)
		return CommentCollectionStoreModule.getState(p1.feedItemId)
	end, { CommentCollectionStoreModule, p1.feedItemId })
	local UseSignalStateResult = SignalsReactModule.useSignalState(UseMemoResult)
	local UseStateResult = ReactModule.useState(CreateExpandedCommentsStoreModule)
	local GetExpandedCommentIdsFunction = UseStateResult.getExpandedCommentIds
	local UseStateResult1 = if FFlagMomentsCommentTranslationModule then ReactModule.useState(CreateToggledTranslationsStoreModule) else nil
	local GetToggledCommentIds = if UseStateResult1 == nil then nil else UseStateResult1.getToggledCommentIds
	local UseSignalStateResult1 = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), UseMemoResult (copy), BuildCommentRowsModule (upval), MomentsGetMomentsCommentsStoreModule (upval), GetExpandedCommentIdsFunction (copy), GetToggledCommentIds (copy), FFlagMomentsCommentTranslationShownByDefaultModule (upval)
		local PreviousRows = nil
		
		return SignalsModule.createComputed(function(p2)
			-- upvalues: UseMemoResult (upval), BuildCommentRowsModule (upval), MomentsGetMomentsCommentsStoreModule (upval), PreviousRows (ref), GetExpandedCommentIdsFunction (upval), GetToggledCommentIds (upval), FFlagMomentsCommentTranslationShownByDefaultModule (upval)
			local CommentRowsModule = BuildCommentRowsModule({
				state = UseMemoResult(p2),
				resolveComment = function(p3)
					-- upvalues: MomentsGetMomentsCommentsStoreModule (upval), p2 (copy)
					return MomentsGetMomentsCommentsStoreModule(false).getCachedComment(p3).data(p2)
				end,
				previousRows = PreviousRows,
				expandedCommentIds = GetExpandedCommentIdsFunction(p2),
				translation = if GetToggledCommentIds == nil then nil else {
					showsTranslationByDefault = FFlagMomentsCommentTranslationShownByDefaultModule,
					toggledCommentIds = GetToggledCommentIds(p2)
				}
			})
			PreviousRows = CommentRowsModule
			
			return CommentRowsModule
		end)
	end, {
		UseMemoResult,
		GetExpandedCommentIdsFunction,
		GetToggledCommentIds or false
	})))
	local MomentsGetMomentsCommentsStoreModuleResult = MomentsGetMomentsCommentsStoreModule(false)
	local UseSignalStateResult2 = SignalsReactModule.useSignalState(ReactModule.useMemo(function()
		-- upvalues: MomentsGetMomentsCommentsStoreModuleResult (copy), p1 (copy)
		return MomentsGetMomentsCommentsStoreModuleResult.getCachedMomentComments(p1.feedItemId)
	end, {
		MomentsGetMomentsCommentsStoreModuleResult,
		p1.feedItemId
	}).data)
	local MomentsGetMomentsReactionsStoreModuleResult = MomentsGetMomentsReactionsStoreModule(false)
	local UseSignalStateResult3 = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), MomentsGetMomentsReactionsStoreModuleResult (copy), MomentsResolveEmoteIdModule (upval), ReactionTypeModule (upval)
		return SignalsModule.createComputed(function(p2)
			-- upvalues: MomentsGetMomentsReactionsStoreModuleResult (upval), MomentsResolveEmoteIdModule (upval), ReactionTypeModule (upval)
			local GetCachedEmojiCatalogFunction = MomentsGetMomentsReactionsStoreModuleResult.getCachedEmojiCatalog
			
			if GetCachedEmojiCatalogFunction == nil then
				return nil
			end
			local CachedEmojiCatalog = GetCachedEmojiCatalogFunction(p2)
			
			if CachedEmojiCatalog.source == "cache" and CachedEmojiCatalog.status == "Ready" then
				return MomentsResolveEmoteIdModule.resolveOptionalEmoteIdForReaction(CachedEmojiCatalog.emojis, ReactionTypeModule.ThumbsUp)
			else
				return nil
			end
		end)
	end, { MomentsGetMomentsReactionsStoreModuleResult })))
	local UseSignalStateResult4 = if UseCommentCapabilitiesModule().canReact then UseSignalStateResult3 else nil
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local Small = UseTokensResult.Padding.Small
	local Size2000 = UseTokensResult.Size.Size_2000
	local UseStateResult2 = ReactModule.useState(function()
		-- upvalues: ViewRecyclerModule (upval), Size2000 (copy)
		return ViewRecyclerModule.Layout.measured({ estimatedItemLength = Size2000 })
	end)
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2 (copy)
		return function()
			-- upvalues: UseStateResult2 (upval)
			UseStateResult2.destroy()
		end
	end, { UseStateResult2 })
	local LoadMoreStatus = UseSignalStateResult.loadMoreStatus
	local IsReadOnly = p1.isReadOnly
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: UseSignalStateResult1 (copy), LoadMoreStatus (copy), LoadStatus (upval), CommentsListItemsModule (upval), IsReadOnly (copy)
		local Buffer = table.create(#UseSignalStateResult1 + 2)
		
		for i, Value in UseSignalStateResult1 do
			Buffer[i] = Value
		end
		if LoadMoreStatus == LoadStatus.Loading or LoadMoreStatus == LoadStatus.Failed then
			table.insert(Buffer, CommentsListItemsModule.loadMore(LoadMoreStatus))
		end
		if IsReadOnly then
			table.insert(Buffer, CommentsListItemsModule.readOnlyNotice())
		end
		return Buffer
	end, { UseSignalStateResult1, LoadMoreStatus, IsReadOnly })
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: UseMemoResult1 (copy), CommentsListItemsModule (upval)
		return {
			items = UseMemoResult1,
			getItemKey = CommentsListItemsModule.getItemKey
		}
	end, { UseMemoResult1 })
	local OnRevealed = p1.onRevealed
	local Enabled = true
	
	if FFlagMomentsCommentLevelEventsModule and FFlagMomentsCommentsRevealAfterMeasureModule then
		local UseStateResult2_1
		Enabled, UseStateResult2_1 = ReactModule.useState(false)
		local OnRevealedFunction = p1.onRevealed
		OnRevealed = ReactModule.useCallback(function()
			-- upvalues: UseStateResult2_1 (copy), OnRevealedFunction (copy)
			UseStateResult2_1(true)
			
			if OnRevealedFunction ~= nil then
				OnRevealedFunction()
			end
		end, { OnRevealedFunction or false })
	end
	local v1 = nil
	local OnVisibleItemsPresented = nil
	
	if FFlagMomentsCommentsRevealAfterMeasureModule and FFlagMomentsCommentsAttachSheetScrollerModule then
		local UseRefResult = ReactModule.useRef(OnRevealed)
		UseRefResult.current = OnRevealed
		local UseResult = ReactModule.useCallback(function()
			-- upvalues: UseRefResult (copy)
			local CurrentFunction: () -> () = UseRefResult.current
			
			if CurrentFunction ~= nil then
				CurrentFunction()
			end
		end, {})
		OnVisibleItemsPresented = UseResult
		ReactModule.useEffect(function()
			-- upvalues: UseResult (copy)
			local DelayedThread = task.delay(1, UseResult)
			
			return function()
				-- upvalues: DelayedThread (copy)
				pcall(task.cancel, DelayedThread)
			end
		end, { UseResult })
	elseif FFlagMomentsCommentsRevealAfterMeasureModule then
		v1 = UseCommentsListRevealModule(UseStateResult2, UseMemoResult1, OnRevealed)
	end
	local OnVisibleRangeChanged = if v1 == nil then nil else v1.onVisibleRangeChanged
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseResult1 = nil
	local Callback1 = nil
	
	if FFlagMomentsCommentLevelEventsModule then
		local RecommendationSession = GetCommentsSheetStoreModule(false).getRecommendationSession(p1.feedItemId, p1.sessionId)
		local UseRefResult2 = ReactModule.useRef(nil)
		local UseRefResult3 = ReactModule.useRef(0)
		local UseRefResult4 = ReactModule.useRef(nil)
		local ActionsFrame = p1.actionsFrame
		local UseResult2 = ReactModule.useCallback(function()
			-- upvalues: UseRefResult2 (copy), RecommendationSession (copy), ActionsFrame (copy), Enabled (ref), UseRefResult1 (copy), UseRefResult3 (copy), UseStateResult2 (copy), UseRefResult4 (copy), GetImpressionCommentsModule (upval), UseMemoResult1 (copy), MomentsGetMomentsCommentsStoreModuleResult (copy)
			local Current = UseRefResult2.current
			
			if RecommendationSession == nil or Current == nil or ActionsFrame == nil or not Enabled then return end
			local LastIndex = Current.lastIndex
			local Current1 = UseRefResult1.current
			
			if Current1 ~= nil then
				local NewCurrent = UseRefResult3.current + math.clamp(ActionsFrame.AbsolutePosition.Y - Current1.AbsolutePosition.Y, 0, Current1.AbsoluteWindowSize.Y)
				while Current.firstIndex <= LastIndex and NewCurrent <= UseStateResult2.getItemLayout(LastIndex).startOffset do
					LastIndex -= 1
				end
			end
			local Current2 = UseRefResult4.current
			
			if Current2 == nil or Current2.firstIndex ~= Current.firstIndex or Current2.lastIndex ~= LastIndex then
				local Current3 = { firstIndex = Current.firstIndex, lastIndex = LastIndex }
				UseRefResult4.current = Current3
				RecommendationSession.setVisibleComments(GetImpressionCommentsModule({
					items = UseMemoResult1,
					visibleRange = Current3,
					resolveComment = function(p2)
						-- upvalues: MomentsGetMomentsCommentsStoreModuleResult (upval)
						return MomentsGetMomentsCommentsStoreModuleResult.getCachedComment(p2).data(false)
					end
				}))
			end
		end, {
			RecommendationSession or false, UseMemoResult1, UseStateResult2,
			ActionsFrame or false, Enabled, MomentsGetMomentsCommentsStoreModuleResult
		})
		ReactModule.useEffect(function()
			-- upvalues: UseRefResult4 (copy), UseResult2 (copy), UseRefResult1 (copy), ActionsFrame (copy)
			UseRefResult4.current = nil
			UseResult2()
			local Connections = {}
			local Current = UseRefResult1.current
			
			if Current ~= nil then
				table.insert(Connections, Current:GetPropertyChangedSignal("AbsolutePosition"):Connect(UseResult2))
				table.insert(Connections, Current:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(UseResult2))
			end
			if ActionsFrame ~= nil then
				table.insert(Connections, ActionsFrame:GetPropertyChangedSignal("AbsolutePosition"):Connect(UseResult2))
			end
			return function()
				-- upvalues: Connections (copy)
				for _, Connection in Connections do
					Connection:Disconnect()
				end
			end
		end, { UseResult2, p1.scrollingFrame or false })
		ReactModule.useEffect(function()
			-- upvalues: RecommendationSession (copy)
			return function()
				-- upvalues: RecommendationSession (upval)
				if RecommendationSession ~= nil then
					RecommendationSession.setVisibleComments({})
				end
			end
		end, { RecommendationSession or false })
		Callback1 = UseResult2
		UseResult1 = ReactModule.useCallback(function(Current)
			-- upvalues: UseRefResult3 (copy), UseResult2 (copy)
			UseRefResult3.current = Current
			UseResult2()
		end, { UseResult2 })
		local Callback = OnVisibleRangeChanged
		OnVisibleRangeChanged = ReactModule.useCallback(function(Current)
			-- upvalues: UseRefResult2 (copy), UseResult2 (copy), Callback (copy)
			UseRefResult2.current = Current
			UseResult2()
			
			if Callback ~= nil then
				Callback(Current)
			end
		end, { UseResult2, Callback or false })
	end
	local CommentsListCoordinatorModule = GetCommentsListCoordinatorModule(false)
	local UseResult3 = ReactModule.useCallback(function()
		-- upvalues: CommentsListCoordinatorModule (copy), p1 (copy)
		return CommentsListCoordinatorModule.loadMore(p1.feedItemId, p1.sessionId)
	end, {
		CommentsListCoordinatorModule,
		p1.feedItemId,
		p1.sessionId
	})
	local UseResult4 = ReactModule.useCallback(function()
		-- upvalues: UseResult3 (copy)
		UseResult3()
	end, { UseResult3 })
	local UseRefResult5 = ReactModule.useRef(0)
	local UseRefResult6 = ReactModule.useRef(0)
	local UseResult5 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult5 (copy), UseRefResult6 (copy), UseResult3 (copy)
		if UseRefResult5.current > 0 and UseRefResult6.current > 0 and UseRefResult6.current <= UseRefResult5.current then
			UseResult3()
		end
	end, { UseResult3 })
	local UseResult6 = ReactModule.useCallback(function(p2)
		-- upvalues: UseRefResult5 (copy), UseResult5 (copy)
		UseRefResult5.current = p2.Y
		UseResult5()
	end, { UseResult5 })
	local UseResult7 = ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult6 (copy), UseResult5 (copy), Callback1 (ref)
		UseRefResult6.current = Current
		UseResult5()
		
		if Callback1 ~= nil then
			Callback1()
		end
	end, { UseResult5, Callback1 or false })
	local UseResult8 = ReactModule.useCallback(function()
		-- upvalues: CommentsListCoordinatorModule (copy), p1 (copy)
		CommentsListCoordinatorModule.retryLoadMore(p1.feedItemId, p1.sessionId)
	end, {
		CommentsListCoordinatorModule,
		p1.feedItemId,
		p1.sessionId
	})
	local UseResult9 = ReactModule.useCallback(function()
		-- upvalues: CommentsListCoordinatorModule (copy), p1 (copy)
		CommentsListCoordinatorModule.retryPendingSubmission(p1.feedItemId, p1.sessionId)
	end, {
		CommentsListCoordinatorModule,
		p1.feedItemId,
		p1.sessionId
	})
	local UseResult10 = ReactModule.useCallback(function()
		-- upvalues: CommentsListCoordinatorModule (copy), p1 (copy)
		CommentsListCoordinatorModule.editPendingSubmission(p1.feedItemId, p1.sessionId)
	end, {
		CommentsListCoordinatorModule,
		p1.feedItemId,
		p1.sessionId
	})
	local AnalyticsSession = if FFlagMomentsComments then GetCommentsSheetStoreModule(false).getAnalyticsSession(p1.feedItemId, p1.sessionId) else nil
	local UseResult11 = ReactModule.useCallback(function(CommentId, p2, p3, p4)
		-- upvalues: FFlagMomentsComments (upval), AnalyticsSession (copy), EventNames (upval), CommentsListCoordinatorModule (copy), p1 (copy)
		if FFlagMomentsComments and AnalyticsSession ~= nil then
			AnalyticsSession.logEvent(EventNames.MomentCommentReactButtonClicked, {
				commentId = CommentId,
				reactionSelected = tostring(not p4)
			})
		end
		if p4 then
			return CommentsListCoordinatorModule.ensureReactionAbsent(p1.feedItemId, CommentId, p2, p3)
		else
			return CommentsListCoordinatorModule.ensureReactionPresent(p1.feedItemId, CommentId, p2, p3)
		end
	end, {
		CommentsListCoordinatorModule,
		p1.feedItemId,
		AnalyticsSession
	})
	local UseResult12 = ReactModule.useCallback(function(p2, p3, p4)
		-- upvalues: CommentsListCoordinatorModule (copy), p1 (copy)
		return CommentsListCoordinatorModule.ensureReactionPresent(p1.feedItemId, p2, p3, p4)
	end, { CommentsListCoordinatorModule, p1.feedItemId })
	local UseResult13 = if FFlagMomentsCommentTranslationModule then ReactModule.useCallback(function(CommentId)
		-- upvalues: UseStateResult1 (copy), AnalyticsSession (copy), EventNames (upval), FFlagMomentsCommentTranslationShownByDefaultModule (upval)
		local IsNotToggledCommentId = UseStateResult1.getToggledCommentIds(false)[CommentId] ~= true
		UseStateResult1.toggle(CommentId)
		
		if AnalyticsSession ~= nil then
			AnalyticsSession.logEvent(EventNames.MomentCommentTranslationToggled, {
				commentId = CommentId,
				isTranslationShown = tostring(IsNotToggledCommentId ~= FFlagMomentsCommentTranslationShownByDefaultModule)
			})
		end
	end, { UseStateResult1, AnalyticsSession }) else nil
	local UseMomentsHostResult = UseMomentsHostFunction()
	local OpenMomentCommentReportFunction = UseMomentsHostResult.openMomentCommentReport
	local ChannelId = UseSignalStateResult.channelId
	local UseMemoResult3 = ReactModule.useMemo(function()
		-- upvalues: OpenMomentCommentReportFunction (copy), ChannelId (copy), FFlagMomentsComments (upval), AnalyticsSession (copy), EventNames (upval), FFlagMomentsCommentActionsRealtimeModule (upval)
		return if OpenMomentCommentReportFunction == nil or ChannelId == nil then nil else function(CommentId, ReportedUserId)
			-- upvalues: FFlagMomentsComments (upval), AnalyticsSession (upval), EventNames (upval), FFlagMomentsCommentActionsRealtimeModule (upval), OpenMomentCommentReportFunction (upval), ChannelId (upval)
			if FFlagMomentsComments and AnalyticsSession ~= nil then
				AnalyticsSession.logEvent(EventNames.MomentCommentReportClicked, { commentId = CommentId })
			end
			if FFlagMomentsCommentActionsRealtimeModule and AnalyticsSession ~= nil then
				AnalyticsSession.logRealtimeEvent("MomentsCommentReport", { status = "clicked" })
			end
			OpenMomentCommentReportFunction({
				commentId = CommentId,
				channelId = ChannelId,
				reportedUserId = ReportedUserId
			})
		end
	end, {
		OpenMomentCommentReportFunction,
		ChannelId,
		AnalyticsSession
	})
	local OpenBlockUserFunction = UseMomentsHostResult.openBlockUser
	local UseMemoResult4 = ReactModule.useMemo(function()
		-- upvalues: OpenBlockUserFunction (copy), FFlagMomentsCommentActionsRealtimeModule (upval), AnalyticsSession (copy), CommentsListCoordinatorModule (copy), p1 (copy), UseMemoResult3 (copy)
		return if OpenBlockUserFunction == nil then nil else function(p2, UserId)
			-- upvalues: OpenBlockUserFunction (upval), FFlagMomentsCommentActionsRealtimeModule (upval), AnalyticsSession (upval), CommentsListCoordinatorModule (upval), p1 (upval), UseMemoResult3 (upval)
			OpenBlockUserFunction({
				userId = UserId,
				onBlockConfirmed = function()
					-- upvalues: FFlagMomentsCommentActionsRealtimeModule (upval), AnalyticsSession (upval), CommentsListCoordinatorModule (upval), p1 (upval), UserId (copy)
					if FFlagMomentsCommentActionsRealtimeModule and AnalyticsSession ~= nil then
						AnalyticsSession.logRealtimeEvent("MomentsCommentAuthorBlock", { status = "attempted" })
					end
					CommentsListCoordinatorModule.hideCommentsByAuthor(p1.feedItemId, UserId)
				end,
				onBlockFailed = function()
					-- upvalues: FFlagMomentsCommentActionsRealtimeModule (upval), AnalyticsSession (upval), CommentsListCoordinatorModule (upval), p1 (upval), UserId (copy)
					if FFlagMomentsCommentActionsRealtimeModule and AnalyticsSession ~= nil then
						AnalyticsSession.logRealtimeEvent("MomentsCommentAuthorBlock", { status = "failed" })
					end
					CommentsListCoordinatorModule.restoreCommentsByAuthor(p1.feedItemId, UserId)
				end,
				onBlockSucceeded = if FFlagMomentsCommentActionsRealtimeModule and AnalyticsSession ~= nil then function()
					-- upvalues: AnalyticsSession (upval)
					AnalyticsSession.logRealtimeEvent("MomentsCommentAuthorBlock", { status = "succeeded" })
				end else nil,
				openReportUser = if UseMemoResult3 == nil then nil else function()
					-- upvalues: UseMemoResult3 (upval), p2 (copy), UserId (copy)
					UseMemoResult3(p2, UserId)
				end
			})
		end
	end, {
		OpenBlockUserFunction,
		UseMemoResult3,
		CommentsListCoordinatorModule,
		p1.feedItemId,
		AnalyticsSession
	})
	local UseResult14 = ReactModule.useCallback(function(CommentId)
		-- upvalues: FFlagMomentsComments (upval), AnalyticsSession (copy), EventNames (upval), DeleteFailed (copy), GetToastStoreModule (upval), CommentsListCoordinatorModule (copy), p1 (copy), showDeleteFailedToast (upval)
		return CommentsListCoordinatorModule.deleteComment(p1.feedItemId, CommentId, function()
			-- upvalues: DeleteFailed (upval), GetToastStoreModule (upval), showDeleteFailedToast (upval)
			showDeleteFailedToast(DeleteFailed)
		end, if FFlagMomentsComments and AnalyticsSession ~= nil then function()
			-- upvalues: AnalyticsSession (upval), EventNames (upval), CommentId (copy)
			AnalyticsSession.logEvent(EventNames.MomentCommentDeleted, { commentId = CommentId })
		end else nil)
	end, {
		CommentsListCoordinatorModule,
		p1.feedItemId,
		AnalyticsSession,
		DeleteFailed
	})
	local ListRef = nil
	
	if FFlagMomentsCommentsScrollToPostedCommentModule then
		local UseRefResult7 = ReactModule.useRef(nil)
		ListRef = UseRefResult7
		local PendingSubmission = UseSignalStateResult.pendingSubmission
		local ClientRequestId = if PendingSubmission == nil then nil else PendingSubmission.clientRequestId
		local UseRefResult8 = ReactModule.useRef(ClientRequestId)
		ReactModule.useEffect(function()
			-- upvalues: ClientRequestId (copy), UseRefResult8 (copy), UseRefResult7 (copy)
			if ClientRequestId == nil or ClientRequestId == UseRefResult8.current then return end
			UseRefResult8.current = ClientRequestId
			local Current = UseRefResult7.current
			
			if Current ~= nil then
				Current.scrollToOffset(0)
			end
		end, { ClientRequestId })
	end
	local Shift300 = UseTokensResult.Color.Shift.Shift_300
	local CreatorEnabled = UseSignalStateResult2 ~= nil and UseSignalStateResult2.creatorEnabled
	local ViewerCanWrite = UseSignalStateResult2 ~= nil and UseSignalStateResult2.viewerCanWrite
	
	return {
		data = UseMemoResult2,
		layout = UseStateResult2,
		rowBleed = Small,
		row = ReactModule.useMemo(function()
			-- upvalues: Name (copy), p1 (copy), UseSignalStateResult4 (copy), CreatorEnabled (copy), ViewerCanWrite (copy), Shift300 (copy), UseRefResult1 (copy), UseResult11 (copy), UseResult12 (copy), UseMemoResult3 (copy), UseMemoResult4 (copy), UseResult14 (copy), UseStateResult (copy), UseResult13 (ref), UseResult9 (copy), UseResult10 (copy), UseResult8 (copy)
			return {
				viewerUsername = Name,
				feedItemId = p1.feedItemId,
				thumbsUpEmoteId = UseSignalStateResult4,
				creatorEnabled = CreatorEnabled,
				viewerCanWrite = ViewerCanWrite,
				avatarBackgroundStyle = Shift300,
				scrollingFrameRef = UseRefResult1,
				onToggleReaction = UseResult11,
				onAddReaction = UseResult12,
				onReportComment = UseMemoResult3,
				onBlockCommentAuthor = UseMemoResult4,
				onDeleteComment = UseResult14,
				onToggleCommentExpanded = UseStateResult.toggle,
				onToggleCommentTranslation = UseResult13,
				onRetryPendingSubmission = UseResult9,
				onEditPendingSubmission = UseResult10,
				onRetryLoadMore = UseResult8
			}
		end, {
			Name, p1.feedItemId, UseSignalStateResult4, CreatorEnabled, ViewerCanWrite,
			Shift300, UseResult11, UseResult12, UseMemoResult3, UseMemoResult4,
			UseResult14, UseStateResult, UseResult13 or false, UseResult9, UseResult10,
			UseResult8
		}),
		scrollingFrame = if FFlagMomentsCommentsAttachSheetScrollerModule then p1.scrollingFrame else nil,
		listScrollingFrameRef = UseRefResult1,
		listRef = ListRef,
		isScrollingEnabled = if FFlagMomentsCommentsAttachSheetScrollerModule then nil else SignalsReactModule.useSignalBinding(GetCommentsSheetStoreModule(false).getIsListScrollingEnabled),
		onEndReached = if UseSignalStateResult.hasMore then UseResult4 else nil,
		onViewportChanged = UseResult6,
		onContentLengthChanged = UseResult7,
		onVisibleRangeChanged = OnVisibleRangeChanged,
		onScrollOffsetChanged = UseResult1,
		onVisibleItemsPresented = OnVisibleItemsPresented
	}
end