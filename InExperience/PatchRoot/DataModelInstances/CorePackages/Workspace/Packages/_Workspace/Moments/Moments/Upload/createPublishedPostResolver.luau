-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 20.0ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local _ = require(Parent.MomentsTypes)
local PromiseModule = require(Parent.Promise)
local SharedFlagsModule = require(Parent.SharedFlags)
local SignalsModule = require(Parent.Signals)
local _ = require(Parent.DataHydration.MomentsStoreTypes)
local MomentsGetMomentsUserStoreModule = require(Parent.DataHydration.MomentsGetMomentsUserStore)
local GetLocalUserIdModule = require(Moments.Utils.getLocalUserId)
local ShouldShowMomentInFeedModule = require(Moments.Stores.GetMomentsStore.shouldShowMomentInFeed)
local PostLifecycleSubscriptionModule = require(script.Parent.postLifecycleSubscription)
game:DefineFastInt("MomentsPublishedPostPollIntervalSeconds", 10)
game:DefineFastInt("MomentsPublishedPostMaxPollAttempts", 30)
local MomentsUpload = nil

local function getLogger() --[[ Line: 44 | Recovered 13 calls inlined by the compiler ]]
	-- upvalues: MomentsUpload (ref), Parent (copy)
	if MomentsUpload == nil then
		MomentsUpload = require(Parent.Loggers).Logger:new("Moments.Upload")
	end
	return MomentsUpload
end

local Count = 0

local function waitForLifecycleChange(WakeVersion, LocalUserId, Largest, Callback): boolean
	-- upvalues: PromiseModule (copy), SignalsModule (copy), PostLifecycleSubscriptionModule (copy)
	local function Effect() end
	
	local DeferredThread = nil
	local _, v1 = PromiseModule.race({
		PromiseModule.new(function(Callback)
			-- upvalues: Effect (ref), SignalsModule (upval), PostLifecycleSubscriptionModule (upval), LocalUserId (copy), WakeVersion (copy), DeferredThread (ref)
			Effect = SignalsModule.createEffect(function(p1)
				-- upvalues: PostLifecycleSubscriptionModule (upval), LocalUserId (upval), WakeVersion (upval), DeferredThread (upval), Callback (copy)
				if PostLifecycleSubscriptionModule.getWakeVersion(p1, LocalUserId) ~= WakeVersion and DeferredThread == nil then
					DeferredThread = task.defer(function()
						-- upvalues: DeferredThread (upval), Callback (upval)
						DeferredThread = nil
						Callback(true)
					end)
				end
			end)
		end),
		(PromiseModule.new(function(Callback1: (any) -> ())
			-- upvalues: Callback (copy), Largest (copy)
			Callback(Largest)
			Callback1(false)
		end))
	}):await()
	Effect()
	
	if DeferredThread ~= nil then
		task.cancel(DeferredThread)
	end
	return v1 == true
end

local function fetchPage(p1, p2, p3)
	local v1, v2 = p1.getFreshUserMoments(p2, p3):await()
	
	return if v1 then v2 else nil
end

local function addToSnapshot(p1, p2)
	for _, Moment in p2.moments do
		p1.knownMomentIds[Moment.momentId] = true
		local FeedItemId = Moment.recommendationMetadata.feedItemId
		
		if FeedItemId ~= nil then
			p1.knownMomentIds[FeedItemId] = true
		end
	end
	for _, Value in p2.excludedMomentIds or {} do
		p1.knownMomentIds[Value] = true
	end
end

local function isKnown(p3, p4): boolean
	local FeedItemId = p4.recommendationMetadata.feedItemId
	
	return p3.knownMomentIds[p4.momentId] == true or FeedItemId ~= nil and p3.knownMomentIds[FeedItemId] == true
end

local function trim(p3): string --[[ Line: 156 | Recovered 5 calls inlined by the compiler ]]
	return string.match(p3 or "", "^%s*(.-)%s*$") or ""
end

local function textMatches(Description, Description1): boolean
	-- upvalues: trim (copy)
	local TrimResult: string = trim(Description)
	local TrimResult1: string = trim(Description1)
	
	if TrimResult == TrimResult1 then
		return true
	end
	local Length = utf8.len(TrimResult)
	
	if Length == nil or Length ~= utf8.len(TrimResult1) then
		return false
	end
	local List = {}
	
	for _, Value in utf8.codes(TrimResult) do
		table.insert(List, Value)
	end
	local Index = 0
	
	for _, Value1 in utf8.codes(TrimResult1) do
		Index += 1
		
		if Value1 ~= List[Index] and Value1 ~= 35 then
			return false
		end
	end
	return true
end

local function getMusicAssetId(Edits) --[[ Line: 185 | Recovered 3 calls inlined by the compiler ]]
	local Music = if Edits == nil then nil else Edits.music
	
	return if Music == nil then nil else tonumber(Music.assetId)
end

local function getOverlayTexts(Edits)
	local List = {}
	
	for _, Value in if Edits == nil or Edits.textOverlays == nil then {} else Edits.textOverlays do
		table.insert(List, Value.text)
	end
	return List
end

local function getTextLength(Description): number --[[ Line: 201 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: trim (copy)
	return (utf8.len(trim(Description)))
end

local function overlayTextsMatch(Edits, Edits1): boolean
	-- upvalues: getOverlayTexts (copy), textMatches (copy)
	local OverlayTexts = getOverlayTexts(Edits)
	local OverlayTexts1 = getOverlayTexts(Edits1)
	
	if #OverlayTexts ~= #OverlayTexts1 then
		return false
	end
	for i, OverlayText in OverlayTexts do
		if not textMatches(OverlayText, OverlayTexts1[i]) then
			return false
		end
	end
	return true
end

local function isKnownPlace(A: number): boolean --[[ Line: 220 | Recovered 4 calls inlined by the compiler ]]
	return A ~= nil and A > 0
end

local function placeMatches(PlaceId: number, PlaceId1: number): boolean --[[ Line: 224 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: isKnownPlace (copy)
	return not isKnownPlace(PlaceId) or (not isKnownPlace(PlaceId1) or PlaceId == PlaceId1)
end

local function evaluate(Moment, Position, p3)
	-- upvalues: ShouldShowMomentInFeedModule (copy), textMatches (copy), overlayTextsMatch (copy), getMusicAssetId (copy), isKnownPlace (copy), placeMatches (copy)
	local Metadata = Moment.metadata
	local IsCaptureTypeMatch = Metadata.captureType == p3.captureType
	local Edits = p3.edits
	local MusicAssetId = getMusicAssetId(Edits)
	local Edits1 = Metadata.edits
	local Music = if Edits1 == nil then nil else Edits1.music
	local PlaceId: number = p3.placeId
	local PlaceId1: number = Metadata.placeId
	
	return {
		moment = Moment,
		position = Position,
		visible = ShouldShowMomentInFeedModule(Moment),
		captureType = IsCaptureTypeMatch,
		caption = textMatches(p3.description, Metadata.description),
		music = MusicAssetId == (if Music == nil then nil else tonumber(Music.assetId)),
		overlays = overlayTextsMatch(p3.edits, Metadata.edits),
		place = placeMatches(PlaceId, PlaceId1)
	}
end

local function isMatch(p3) --[[ Line: 243 | Recovered 2 calls inlined by the compiler ]]
	return p3.visible and (p3.captureType and (p3.caption and (p3.music and (p3.overlays and p3.place))))
end

local function findPublishedPost(p3, p4, p5)
	-- upvalues: evaluate (copy), isMatch (copy)
	local v1 = nil
	local List = {}
	
	for i, Moment in p3.moments do
		local FeedItemId = Moment.recommendationMetadata.feedItemId
		
		if p4.knownMomentIds[Moment.momentId] ~= true and (FeedItemId == nil or p4.knownMomentIds[FeedItemId] ~= true) then
			local EvaluateResult = evaluate(Moment, i, p5)
			table.insert(List, EvaluateResult)
			
			if v1 == nil and isMatch(EvaluateResult) then
				v1 = Moment
			end
		end
	end
	return v1, List
end

local function logIds(Str, List)
	-- upvalues: MomentsUpload (ref), Parent (copy), getLogger (copy)
	for i = 1, #List, 6 do
		local Smallest = math.min(i + 6 - 1, #List)
		getLogger():debug("event={} from={} ids=[{}]", Str, tostring(i), table.concat(List, ",", i, Smallest))
	end
end

local function logSnapshotPage(Count, p6, p7)
	-- upvalues: MomentsUpload (ref), Parent (copy), logIds (copy), getLogger (copy)
	local ExcludedMomentIds = p7.excludedMomentIds or {}
	getLogger():debug("event=published_post_snapshot_page resolverId={} page={} moments={} excluded={} hasNext={}", tostring(Count), tostring(p6), tostring(#p7.moments), tostring(#ExcludedMomentIds), (tostring(p7.nextCursor ~= nil)))
	local List = {}
	
	for _, Moment in p7.moments do
		table.insert(List, `{Moment.momentId}:{Moment.assetId}`)
	end
	logIds("published_post_snapshot_moments", List)
	logIds("published_post_snapshot_excluded", ExcludedMomentIds)
end

local function logExpectation(p8)
	-- upvalues: MomentsUpload (ref), Parent (copy), getOverlayTexts (copy), getMusicAssetId (copy), trim (copy), getTextLength (copy)
	if MomentsUpload == nil then
		MomentsUpload = require(Parent.Loggers).Logger:new("Moments.Upload")
	end
	local Edits = p8.edits
	MomentsUpload:debug("event=published_post_expectation captureType={} captionLength={} musicAssetId={} overlayCount={} placeId={}", p8.captureType.Name, tostring(getTextLength(p8.description)), tostring(getMusicAssetId(Edits)), tostring(#getOverlayTexts(p8.edits)), (tostring(p8.placeId)))
end

local function logCandidate(Count, p8)
	-- upvalues: MomentsUpload (ref), Parent (copy), getOverlayTexts (copy), getMusicAssetId (copy), isMatch (copy), trim (copy), getTextLength (copy)
	local Moment = p8.moment
	local Metadata = Moment.metadata
	
	if MomentsUpload == nil then
		MomentsUpload = require(Parent.Loggers).Logger:new("Moments.Upload")
	end
	local Edits = Metadata.edits
	MomentsUpload:debug("event=published_post_candidate attempt={} position={} momentId={} feedItemId={} assetId={} status={} matched={} visible={} captureType={} caption={} music={} overlays={} place={} storedCaptureType={} storedCaptionLength={} storedMusicAssetId={} storedOverlayCount={} storedPlaceId={}", tostring(Count), tostring(p8.position), Moment.momentId, tostring(Moment.recommendationMetadata.feedItemId), tostring(Moment.assetId), tostring(Moment.status), tostring(isMatch(p8)), tostring(p8.visible), tostring(p8.captureType), tostring(p8.caption), tostring(p8.music), tostring(p8.overlays), tostring(p8.place), Metadata.captureType.Name, tostring(getTextLength(Metadata.description)), tostring(getMusicAssetId(Edits)), tostring(#getOverlayTexts(Metadata.edits)), (tostring(Metadata.placeId)))
end

return function(p8, p9)
	-- upvalues: MomentsGetMomentsUserStoreModule (copy), Count (ref), MomentsUpload (ref), Parent (copy), addToSnapshot (copy), logSnapshotPage (copy), GetLocalUserIdModule (copy), logExpectation (copy), PromiseModule (copy), SharedFlagsModule (copy), PostLifecycleSubscriptionModule (copy), waitForLifecycleChange (copy), findPublishedPost (copy), logCandidate (copy), getLogger (copy)
	local p10 = p9 or {}
	local MomentsGetMomentsUserStoreModuleResult = if p10.userStore == nil then MomentsGetMomentsUserStoreModule(false) else p10.userStore
	local Wait = p10.wait or function(Duration)
		task.wait(Duration)
	end
	local Count1 = 0
	local LocalUserId = nil
	local NewResult = nil
	
	local function takeSnapshot(LocalUserId)
		-- upvalues: Wait (copy), MomentsGetMomentsUserStoreModuleResult (copy), MomentsUpload (upval), Parent (upval), Count1 (ref), addToSnapshot (upval), logSnapshotPage (upval), getLogger (upval)
		local v2 = nil
		
		for i = 1, 3 do
			if i > 1 then
				Wait(2)
			end
			local v3, v4 = MomentsGetMomentsUserStoreModuleResult.getFreshUserMoments(LocalUserId, nil):await()
			v2 = if v3 then v4 else nil
			
			if v2 ~= nil then break end
			getLogger():debug("event=published_post_snapshot_read_failed resolverId={} attempt={}", tostring(Count1), (tostring(i)))
		end
		if v2 == nil then
			return nil
		end
		local Config = { knownMomentIds = {} }
		addToSnapshot(Config, v2)
		logSnapshotPage(Count1, 1, v2)
		local NextCursor = v2.nextCursor
		
		for i1 = 2, 3 do
			if NextCursor == nil then break end
			local v5, v6 = MomentsGetMomentsUserStoreModuleResult.getFreshUserMoments(LocalUserId, NextCursor):await()
			local v7 = if v5 then v6 else nil
			
			if v7 == nil then break end
			addToSnapshot(Config, v7)
			logSnapshotPage(Count1, i1, v7)
			NextCursor = if v7.nextCursor == NextCursor then nil else v7.nextCursor
		end
		return Config
	end
	
	return {
		captureSnapshot = function()
			-- upvalues: Count (upval), Count1 (ref), p10 (copy), LocalUserId (ref), GetLocalUserIdModule (upval), MomentsUpload (upval), Parent (upval), logExpectation (upval), p8 (copy), NewResult (ref), PromiseModule (upval), takeSnapshot (copy), getLogger (upval)
			Count += 1
			Count1 = Count
			LocalUserId = if p10.getLocalUserId == nil then GetLocalUserIdModule() else p10.getLocalUserId()
			getLogger():debug("event=published_post_snapshot_started resolverId={} hasUser={}", tostring(Count1), (tostring(LocalUserId ~= nil)))
			logExpectation(p8)
			local LocalUserId1 = LocalUserId
			NewResult = PromiseModule.new(function(Callback: (any) -> ())
				-- upvalues: LocalUserId1 (copy), takeSnapshot (upval)
				Callback(if LocalUserId1 == nil then nil else takeSnapshot(LocalUserId1))
			end)
		end,
		resolve = function(MomentId, p11)
			-- upvalues: NewResult (ref), MomentsUpload (upval), Parent (upval), LocalUserId (ref), Count1 (ref), SharedFlagsModule (upval), PostLifecycleSubscriptionModule (upval), waitForLifecycleChange (upval), Wait (copy), Count (upval), MomentsGetMomentsUserStoreModuleResult (copy), findPublishedPost (upval), p8 (copy), logCandidate (upval), getLogger (upval)
			if NewResult == nil then
				getLogger():debug("event=published_post_unresolved reason=no_snapshot_started")
				
				return nil
			else
				local v8, v9 = NewResult:await()
				local LocalUserId1 = LocalUserId
				
				if v8 and v9 ~= nil and LocalUserId1 ~= nil then
					local MomentsPublishedPostPollIntervalSecondsFastInt = game:GetFastInt("MomentsPublishedPostPollIntervalSeconds")
					local MomentsPublishedPostMaxPollAttemptsFastInt = game:GetFastInt("MomentsPublishedPostMaxPollAttempts")
					getLogger():debug("event=published_post_polling resolverId={} intervalSeconds={} maxAttempts={}", tostring(Count1), tostring(MomentsPublishedPostPollIntervalSecondsFastInt), (tostring(MomentsPublishedPostMaxPollAttemptsFastInt)))
					local HasMomentId: boolean = SharedFlagsModule.FFlagMomentsOptimisticProfilePending and MomentId ~= nil
					local WakeVersion = if HasMomentId then PostLifecycleSubscriptionModule.getWakeVersion(false, LocalUserId1) else 0
					local NewClockTime = os.clock() + MomentsPublishedPostPollIntervalSecondsFastInt
					local Count2 = 0
					local Count3 = 0
					local Enabled = false
					local Callback: () -> () = p11
					local PublishedPost = nil
					local PublishedMoment = nil
					local Flag = nil
					while Count2 < MomentsPublishedPostMaxPollAttemptsFastInt or SharedFlagsModule.FFlagMomentsPostFeedbackListener and Enabled do
						if SharedFlagsModule.FFlagMomentsPostFeedbackListener and MomentsPublishedPostMaxPollAttemptsFastInt <= Count2 and Callback ~= nil then
							Callback()
							Callback = nil
						end
						if HasMomentId then
							if Count3 > 0 and not waitForLifecycleChange(WakeVersion, LocalUserId1, math.max(0, NewClockTime - os.clock()), Wait) then
								Count2 += 1
								NewClockTime = os.clock() + MomentsPublishedPostPollIntervalSecondsFastInt
							end
							WakeVersion = PostLifecycleSubscriptionModule.getWakeVersion(false, LocalUserId1)
						else
							Wait(MomentsPublishedPostPollIntervalSecondsFastInt)
							Count2 += 1
						end
						Count3 += 1
						
						if (Count1 == 0 or Count1 ~= Count) and (not SharedFlagsModule.FFlagMomentsOptimisticProfilePending or MomentId == nil) then
							getLogger():debug("event=published_post_unresolved resolverId={} reason=superseded attempt={}", tostring(Count1), (tostring(Count3)))
							
							return nil
						end
						if SharedFlagsModule.FFlagMomentsOptimisticProfilePending and MomentId ~= nil then
							Flag = false
							
							for _, Value in MomentsGetMomentsUserStoreModuleResult.getPendingUserMoments(false)[LocalUserId1] or {} do
								if Value.moment.momentId == MomentId then
									if Value.publishedMoment ~= nil then
										return Value.publishedMoment
									end
									if SharedFlagsModule.FFlagMomentsPostFeedbackListener and Value.status == "Moderated" then
										getLogger():debug("event=published_post_unresolved resolverId={} reason=moderated attempt={}", tostring(Count1), (tostring(Count3)))
										
										return nil
									end
									Flag = true
									Enabled = SharedFlagsModule.FFlagMomentsPostFeedbackListener and (Value.correlationId ~= nil and not PostLifecycleSubscriptionModule.hasPostOutcome(MomentId))
									break
								end
							end
							if not Flag then
								return nil
							end
						end
						local v10, v11 = MomentsGetMomentsUserStoreModuleResult.getFreshUserMoments(LocalUserId1, nil):await()
						local Tbl = if v10 then v11 else nil
						
						if SharedFlagsModule.FFlagMomentsOptimisticProfilePending and MomentId ~= nil and Tbl ~= nil then
							local T = {}
							
							for _, Value in MomentsGetMomentsUserStoreModuleResult.getPendingUserMoments(false)[LocalUserId1] or {} do
								PublishedMoment = Value.publishedMoment
								
								if PublishedMoment ~= nil then
									if SharedFlagsModule.FFlagMomentsPostFeedbackListener and Value.moment.momentId == MomentId then
										return PublishedMoment
									end
									T[PublishedMoment.momentId] = true
									local FeedItemId = PublishedMoment.recommendationMetadata.feedItemId
									
									if FeedItemId ~= nil and FeedItemId ~= "" then
										T[FeedItemId] = true
									end
								end
							end
							local Moments = {}
							
							for _, Moment in Tbl.moments do
								local FeedItemId = Moment.recommendationMetadata.feedItemId
								
								if not T[Moment.momentId] and (FeedItemId == nil or not T[FeedItemId]) then
									table.insert(Moments, Moment)
								end
							end
							Tbl = table.clone(Tbl)
							Tbl.moments = Moments
						end
						if Tbl == nil then
							getLogger():debug("event=published_post_poll_read_failed resolverId={} attempt={}", tostring(Count1), (tostring(Count3)))
						else
							local PublishedPost2
							PublishedPost, PublishedPost2 = findPublishedPost(Tbl, v9, p8)
							local ExcludedMomentIds = Tbl.excludedMomentIds or {}
							getLogger():debug("event=published_post_poll resolverId={} attempt={} moments={} excluded={} unknown={}", tostring(Count1), tostring(Count3), tostring(#Tbl.moments), tostring(#ExcludedMomentIds), (tostring(#PublishedPost2)))
							
							for _, Value in PublishedPost2 do
								logCandidate(Count3, Value)
							end
							if PublishedPost == nil then continue end
							if SharedFlagsModule.FFlagMomentsOptimisticProfilePending and MomentId ~= nil and not MomentsGetMomentsUserStoreModuleResult.resolvePendingUserMoment(LocalUserId1, MomentId, PublishedPost) then
								return nil
							end
							MomentsGetMomentsUserStoreModuleResult.invalidateUser(LocalUserId1)
							getLogger():debug("event=published_post_resolved resolverId={} attempt={} momentId={} feedItemId={} assetId={}", tostring(Count1), tostring(Count3), PublishedPost.momentId, tostring(PublishedPost.recommendationMetadata.feedItemId), (tostring(PublishedPost.assetId)))
							
							return PublishedPost
						end
					end
					getLogger():debug("event=published_post_unresolved resolverId={} reason=budget_exhausted attempts={}", tostring(Count1), (tostring(MomentsPublishedPostMaxPollAttemptsFastInt)))
					
					return nil
				else
					getLogger():debug("event=published_post_unresolved resolverId={} reason=snapshot_unavailable", (tostring(Count1)))
					
					return nil
				end
			end
		end,
		isCurrent = function(): boolean
			-- upvalues: Count1 (ref), Count (upval)
			return Count1 ~= 0 and Count1 == Count
		end
	}
end