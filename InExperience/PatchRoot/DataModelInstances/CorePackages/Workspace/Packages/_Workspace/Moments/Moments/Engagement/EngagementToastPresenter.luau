-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.9ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local HttpService = game:GetService("HttpService")
local LocalizationService = game:GetService("LocalizationService")
local LocalizationModule = require(Parent.Localization)
local MomentsCommonModule = require(Parent.MomentsCommon)
local MomentsTypesModule = require(Parent.MomentsTypes)
local PromiseModule = require(Parent.Promise)
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local UserProfileModule = require(Parent.DataHydration.UserProfile)
local MakeEngagementToastEventFieldsModule = require(Moments.Analytics.makeEngagementToastEventFields)
local GetNextToastCoordinatorModule = require(Moments.Engagement.GetNextToastCoordinator)
local GetToastStoreModule = require(Moments.Stores.GetToastStore)
local FetchMomentsByIdsModule = require(Moments.Stores.GetMomentsStore.fetchMomentsByIds)
local OpenEngagementToastTargetModule = require(Moments.Engagement.openEngagementToastTarget)
local SelectEngagementToastCopyModule = require(Moments.Engagement.selectEngagementToastCopy)
local ShouldShowMomentInFeedModule = require(Moments.Stores.GetMomentsStore.shouldShowMomentInFeed)
local ShareLinkTargetIdType = MomentsTypesModule.Enums.ShareLinkTargetIdType
local EventNames = MomentsCommonModule.Analytics.EventNames
local AbbreviateCountFunction = LocalizationModule.abbreviateCount
local UseSignalStateFunction = SignalsReactModule.useSignalState
local FFlagMomentsEngagementDigestToastModule = require(Moments.Flags.FFlagMomentsEngagementDigestToast)
local FFlagMomentsEngagementToastAnalyticsModule = require(Moments.Flags.FFlagMomentsEngagementToastAnalytics)
local FIntMomentsEngagementToastDisplaySecondsModule = require(Moments.Flags.FIntMomentsEngagementToastDisplaySeconds)
local List = { "comments", "reactionMilestone", "likes" }

if FFlagMomentsEngagementDigestToastModule then
	table.insert(List, "rollup")
end
local Signal = SignalsModule.createSignal(nil)
local Thumbnails = {}
local v1 = nil

local function formatCount(p1)
	-- upvalues: AbbreviateCountFunction (copy), LocalizationService (copy)
	return AbbreviateCountFunction(p1, LocalizationService.RobloxLocaleId)
end

local function formatOrEmpty(UseContextResult, TextKey, Args) --[[ Line: 72 | Recovered 2 calls inlined by the compiler ]]
	if UseContextResult == nil or TextKey == nil then
		return ""
	else
		local Success, Result = pcall(UseContextResult.Format, UseContextResult, TextKey, Args)
		
		return if Success and type(Result) == "string" then Result else ""
	end
end

local function defaultSchedule(Delay, p1)
	local DelayedThread = task.delay(Delay, p1)
	
	return function()
		-- upvalues: DelayedThread (copy)
		pcall(task.cancel, DelayedThread)
	end
end

local function useWaitTimedOut(Toast, Callback): boolean
	-- upvalues: ReactModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	ReactModule.useEffect(function()
		-- upvalues: Toast (copy), Callback (copy), UseStateResult2 (copy)
		if Toast == nil then
			return nil
		else
			return Callback(2, function()
				-- upvalues: UseStateResult2 (upval), Toast (upval)
				UseStateResult2(Toast)
			end)
		end
	end, { Toast, Callback })
	
	return Toast ~= nil and UseStateResult == Toast
end

local function useActorName(Toast)
	-- upvalues: ReactModule (copy), Signal (copy), UserProfileModule (copy), UseSignalStateFunction (copy)
	local ActorUserId = if Toast == nil or Toast.kind ~= "comments" then nil else Toast.actorUserIds[1]
	local UseSignalStateResult = UseSignalStateFunction((ReactModule.useMemo(function()
		-- upvalues: ActorUserId (copy), Signal (upval), UserProfileModule (upval)
		if ActorUserId == nil then
			return Signal
		else
			return UserProfileModule.getAndFetchUserNamesByUserIds({ (tostring(ActorUserId)) })
		end
	end, { ActorUserId })))
	
	if ActorUserId == nil then
		return nil, true
	else
		local NamesByUserIdEntry = if UseSignalStateResult == nil then nil else UseSignalStateResult.namesByUserId[tostring(ActorUserId)]
		local CombinedName = if NamesByUserIdEntry == nil then nil else NamesByUserIdEntry.combinedName
		
		return CombinedName, CombinedName ~= nil or UseSignalStateResult ~= nil and UseSignalStateResult.status ~= "NotReady"
	end
end

local function useMomentThumbnail(Toast)
	-- upvalues: ReactModule (copy), Thumbnails (copy), PromiseModule (copy), FetchMomentsByIdsModule (copy), ShareLinkTargetIdType (copy), ShouldShowMomentInFeedModule (copy), HttpService (copy)
	local FeedItemId = if Toast == nil then nil else Toast.feedItemId
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	ReactModule.useEffect(function()
		-- upvalues: FeedItemId (copy), Thumbnails (upval), UseStateResult2 (copy), PromiseModule (upval), FetchMomentsByIdsModule (upval), ShareLinkTargetIdType (upval), ShouldShowMomentInFeedModule (upval), HttpService (upval)
		if FeedItemId == nil then
			return nil
		end
		local Thumbnail = Thumbnails[FeedItemId]
		
		if Thumbnail == nil then
			local Flag = true
			PromiseModule.try(FetchMomentsByIdsModule, { FeedItemId }, ShareLinkTargetIdType.FeedItemId):andThen(function(Result)
				-- upvalues: FeedItemId (upval), ShouldShowMomentInFeedModule (upval), HttpService (upval)
				for _, Moment in Result.moments do
					if Moment.momentId == FeedItemId or Moment.recommendationMetadata.feedItemId == FeedItemId then
						if not ShouldShowMomentInFeedModule(Moment) then
							return nil
						elseif Moment.metadata.captureType == Enum.CaptureType.Screenshot and Moment.assetId > 0 then
							local RbxthumbName: string = `rbxthumb://type=Asset&id={Moment.assetId}&w=150&h=150`
							local AssetAccessContext = Moment.metadata.assetAccessContext
							
							return if AssetAccessContext == nil or AssetAccessContext == "" then RbxthumbName else `{RbxthumbName}&accessContext={HttpService:UrlEncode(AssetAccessContext)}`
						else
							local UniverseId: number = Moment.metadata.universeId
							
							return if UniverseId == nil or not (UniverseId > 0) then nil else `rbxthumb://type=GameIcon&id={UniverseId}&w=150&h=150`
						end
					end
				end
				return nil
			end):catch(function()
				return nil
			end):andThen(function(Result)
				-- upvalues: Thumbnails (upval), FeedItemId (upval), Flag (ref), UseStateResult2 (upval)
				if Result ~= nil then
					Thumbnails[FeedItemId] = Result
				end
				if Flag then
					UseStateResult2({ feedItemId = FeedItemId, thumbnail = Result })
				end
			end)
			
			return function()
				-- upvalues: Flag (ref)
				Flag = false
			end
		else
			UseStateResult2({ feedItemId = FeedItemId, thumbnail = Thumbnail })
			
			return nil
		end
	end, { FeedItemId })
	
	if FeedItemId == nil then
		return nil, true
	elseif UseStateResult == nil or UseStateResult.feedItemId ~= FeedItemId then
		return nil, false
	else
		return UseStateResult.thumbnail, true
	end
end

local function watchEntry(p1, p2)
	-- upvalues: GetToastStoreModule (copy), SignalsModule (copy)
	local ToastStoreModule = GetToastStoreModule(false)
	local Enabled = false
	
	return SignalsModule.createEffect(function(p3)
		-- upvalues: ToastStoreModule (copy), p1 (copy), Enabled (ref), p2 (copy)
		for _, Value in ToastStoreModule.getToasts(p3) do
			if Value.id == p1 then return end
		end
		if not Enabled then
			Enabled = true
			p2()
		end
	end)
end

return function(p3)
	-- upvalues: GetNextToastCoordinatorModule (copy), ReactModule (copy), List (copy), UseSignalStateFunction (copy), useActorName (copy), useMomentThumbnail (copy), useWaitTimedOut (copy), defaultSchedule (copy), FIntMomentsEngagementToastDisplaySecondsModule (copy), LocalizationModule (copy), v1 (ref), SelectEngagementToastCopyModule (copy), formatCount (copy), GetToastStoreModule (copy), FFlagMomentsEngagementToastAnalyticsModule (copy), MakeEngagementToastEventFieldsModule (copy), MomentsCommonModule (copy), EventNames (copy), OpenEngagementToastTargetModule (copy), SignalsModule (copy), formatOrEmpty (copy)
	local NextToastCoordinatorModule = GetNextToastCoordinatorModule(false)
	ReactModule.useEffect(function()
		-- upvalues: NextToastCoordinatorModule (copy), List (upval)
		return NextToastCoordinatorModule.registerKinds(List)
	end, { NextToastCoordinatorModule })
	local UseSignalStateResult = UseSignalStateFunction(NextToastCoordinatorModule.getCurrentToast)
	local UseActorNameResult, UseActorNameResult2 = useActorName(UseSignalStateResult)
	local UseMomentThumbnailResult, UseMomentThumbnailResult2 = useMomentThumbnail(UseSignalStateResult)
	local UseWaitTimedOutResult = useWaitTimedOut(UseSignalStateResult, p3.schedule or defaultSchedule) or UseActorNameResult2 and UseMomentThumbnailResult2
	local DisplaySeconds = p3.displaySeconds or FIntMomentsEngagementToastDisplaySecondsModule
	local UseContextResult = ReactModule.useContext(LocalizationModule.LocalizationRoactContext)
	ReactModule.useEffect(function()
		-- upvalues: UseSignalStateResult (copy), UseWaitTimedOutResult (copy), v1 (upval), SelectEngagementToastCopyModule (upval), UseActorNameResult (copy), formatCount (upval), UseContextResult (copy), NextToastCoordinatorModule (copy), GetToastStoreModule (upval), FFlagMomentsEngagementToastAnalyticsModule (upval), MakeEngagementToastEventFieldsModule (upval), UseMomentThumbnailResult (copy), DisplaySeconds (copy), MomentsCommonModule (upval), EventNames (upval), OpenEngagementToastTargetModule (upval), SignalsModule (upval), formatOrEmpty (upval)
		if UseSignalStateResult == nil or not UseWaitTimedOutResult or v1 ~= nil and v1.toast == UseSignalStateResult then return end
		local SelectEngagementToastCopyModuleResult = SelectEngagementToastCopyModule(UseSignalStateResult, UseActorNameResult, formatCount)
		local FormatOrEmptyResult = nil
		
		if SelectEngagementToastCopyModuleResult == nil then
			FormatOrEmptyResult = ""
		else
			local TitleKey = SelectEngagementToastCopyModuleResult.titleKey
			local Args = SelectEngagementToastCopyModuleResult.args
			FormatOrEmptyResult = formatOrEmpty(UseContextResult, TitleKey, Args)
		end
		local FormatOrEmptyResult1 = nil
		if SelectEngagementToastCopyModuleResult == nil then
			FormatOrEmptyResult1 = ""
		else
			local TextKey = SelectEngagementToastCopyModuleResult.textKey
			local Args = SelectEngagementToastCopyModuleResult.args
			FormatOrEmptyResult1 = formatOrEmpty(UseContextResult, TextKey, Args)
		end
		if FormatOrEmptyResult == "" or FormatOrEmptyResult1 == "" then
			NextToastCoordinatorModule.toastClosed()
			
			return
		end
		local ToastStoreModule = GetToastStoreModule(false)
		local EngagementToastEventFieldsModule = if FFlagMomentsEngagementToastAnalyticsModule then MakeEngagementToastEventFieldsModule(UseSignalStateResult, NextToastCoordinatorModule.getCurrentToastTrigger()) else nil
		local v2 = nil
		local v3 = nil
		local TriggerToastFunction = ToastStoreModule.triggerToast
		local Data = {
			placement = "belowHeader",
			title = FormatOrEmptyResult,
			text = FormatOrEmptyResult1,
			thumbnail = UseMomentThumbnailResult,
			duration = if DisplaySeconds > 0 then DisplaySeconds else 7
		}
		local Actions = {}
		local T = {}
		local Text = nil
		
		if UseContextResult == nil then
			Text = ""
		else
			local Success, Result = pcall(UseContextResult.Format, UseContextResult, "CommonUI.Messages.Action.Dismiss", nil)
			Text = if Success and type(Result) == "string" then Result else ""
		end
		T.text = Text
		
		function T.onActivated()
			-- upvalues: FFlagMomentsEngagementToastAnalyticsModule (upval), v2 (ref), ToastStoreModule (copy), v3 (ref)
			if FFlagMomentsEngagementToastAnalyticsModule then
				v2 = "button"
			end
			ToastStoreModule.dismissToast(v3)
		end
		
		local T1 = {}
		local Text1 = nil
		
		if UseContextResult == nil then
			Text1 = ""
		else
			local Success1, Result1 = pcall(UseContextResult.Format, UseContextResult, "Feature.Moments.Action.View", nil)
			Text1 = if Success1 and type(Result1) == "string" then Result1 else ""
		end
		T1.text = Text1
		
		function T1.onActivated()
			-- upvalues: FFlagMomentsEngagementToastAnalyticsModule (upval), v2 (ref), EngagementToastEventFieldsModule (copy), MomentsCommonModule (upval), EventNames (upval), OpenEngagementToastTargetModule (upval), UseSignalStateResult (upval), ToastStoreModule (copy), v3 (ref)
			if FFlagMomentsEngagementToastAnalyticsModule then
				v2 = "tap"
			end
			if FFlagMomentsEngagementToastAnalyticsModule and EngagementToastEventFieldsModule ~= nil then
				MomentsCommonModule.Analytics.fireAnalyticsEvent(EventNames.MomentEngagementToastTapped, EngagementToastEventFieldsModule)
			end
			OpenEngagementToastTargetModule(UseSignalStateResult)
			ToastStoreModule.dismissToast(v3)
		end
		
		Actions[1] = T
		Actions[2] = T1
		Data.actions = Actions
		v3 = TriggerToastFunction(Data)
		local Data1 = {
			toast = UseSignalStateResult,
			stopWatching = function() end
		}
		v1 = Data1
		local Id = v3
		
		local function v86()
			-- upvalues: v1 (upval), Data1 (copy), FFlagMomentsEngagementToastAnalyticsModule (upval), EngagementToastEventFieldsModule (copy), v2 (ref), MomentsCommonModule (upval), EventNames (upval), NextToastCoordinatorModule (upval)
			if v1 == Data1 then
				v1 = nil
			end
			if FFlagMomentsEngagementToastAnalyticsModule and EngagementToastEventFieldsModule ~= nil and v2 ~= "tap" then
				local Copy = table.clone(EngagementToastEventFieldsModule)
				Copy.dismissMethod = if v2 == "button" then "button" else "noAction"
				MomentsCommonModule.Analytics.fireAnalyticsEvent(EventNames.MomentEngagementToastDismissed, Copy)
			end
			NextToastCoordinatorModule.toastClosed()
		end
		
		local ToastStoreModule1 = GetToastStoreModule(false)
		local Enabled = false
		Data1.stopWatching = SignalsModule.createEffect(function(p4)
			-- upvalues: ToastStoreModule1 (copy), Id (copy), Enabled (ref), v86 (copy)
			for _, Value in ToastStoreModule1.getToasts(p4) do
				if Value.id == Id then return end
			end
			if not Enabled then
				Enabled = true
				v86()
			end
		end)
		
		if FFlagMomentsEngagementToastAnalyticsModule and EngagementToastEventFieldsModule ~= nil then
			MomentsCommonModule.Analytics.fireAnalyticsEvent(EventNames.MomentEngagementToastShown, EngagementToastEventFieldsModule)
			MomentsCommonModule.Analytics.reportMomentsEngagementToastShown(UseSignalStateResult.kind)
		end
	end, {
		NextToastCoordinatorModule, UseContextResult, UseSignalStateResult,
		UseWaitTimedOutResult, UseActorNameResult, UseMomentThumbnailResult,
		DisplaySeconds
	})
	
	return nil
end