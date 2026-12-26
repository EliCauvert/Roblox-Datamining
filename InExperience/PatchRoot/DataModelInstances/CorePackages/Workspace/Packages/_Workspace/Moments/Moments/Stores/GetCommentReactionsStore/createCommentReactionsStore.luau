-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 14.0ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local SignalsModule = require(Parent.Signals)
local _ = require(Parent.MomentsTypes)

local function selectedEmoteId(p1) --[[ Line: 90 | Recovered 6 calls inlined by the compiler ]]
	return if p1 == nil or p1.userReaction == nil then nil else p1.userReaction.emoteId
end

local function selectionsAgree(p1, p2): boolean
	-- upvalues: selectedEmoteId (copy)
	return selectedEmoteId(p1) == p2
end

local function restrictionFromState(p1, FeedItemId, p2)
	local CommentRestrictionsByCommentIdEntry = p1.commentRestrictionsByCommentId[p2]
	local GlobalRestriction = p1.globalRestriction
	
	if not GlobalRestriction then
		GlobalRestriction = p1.feedRestrictionsByFeedItemId[FeedItemId]
		
		if not GlobalRestriction then
			if CommentRestrictionsByCommentIdEntry ~= nil and CommentRestrictionsByCommentIdEntry.feedItemId == FeedItemId then
				return CommentRestrictionsByCommentIdEntry.errorCode
			end
			GlobalRestriction = nil
		end
	end
	return GlobalRestriction
end

local function transitionDeltas(Key, DesiredEmoteId) --[[ Line: 107 | Recovered 4 calls inlined by the compiler ]]
	local T = {}
	
	if Key ~= nil and Key ~= DesiredEmoteId then
		T[Key] = -1
	end
	if DesiredEmoteId ~= nil and DesiredEmoteId ~= Key then
		T[DesiredEmoteId] = (T[DesiredEmoteId] or 0) + 1
	end
	return T
end

local function combineDeltas(Tbl, List)
	local Copy = table.clone(Tbl)
	
	for i, Value in List do
		local v1 = (Copy[i] or 0) + Value
		
		if v1 == 0 then
			Copy[i] = nil
		else
			Copy[i] = v1
		end
	end
	return Copy
end

local function projectReactions(p1, RollbackState)
	local Buffer = table.create(#p1.counts)
	local T = {}
	
	for EmoteId, Count in p1.counts do
		table.insert(Buffer, {
			emoteId = Count.emoteId,
			count = math.max(0, Count.count + (RollbackState.countDeltas[Count.emoteId] or 0))
		})
		T[Count.emoteId] = true
	end
	for EmoteId, CountDelta in RollbackState.countDeltas do
		if not T[EmoteId] and CountDelta > 0 then
			table.insert(Buffer, { emoteId = EmoteId, count = CountDelta })
		end
	end
	return {
		counts = Buffer,
		userReaction = if RollbackState.desiredEmoteId == nil then nil else { emoteId = RollbackState.desiredEmoteId }
	}
end

return function()
	-- upvalues: SignalsModule (copy), projectReactions (copy), combineDeltas (copy), transitionDeltas (copy), selectedEmoteId (copy)
	local Signal, Signal2 = SignalsModule.createSignal({
		globalRestriction = nil,
		cooldownUntilMs = 0,
		intentsByCommentId = {},
		feedRestrictionsByFeedItemId = {},
		commentRestrictionsByCommentId = {}
	})
	local Signal1, Signal2_1 = SignalsModule.createSignal(0)
	local Flag = false
	
	local function updateState(Callback)
		-- upvalues: Flag (ref), Signal2 (copy), Signal (copy)
		if not Flag then
			Signal2(Callback(Signal(false)))
		end
	end
	
	local function updateIntentStatus(p2, Generation, Status): boolean
		-- upvalues: Signal (copy), Flag (ref), Signal2 (copy)
		local IntentsByCommentIdEntry = Signal(false).intentsByCommentId[p2]
		
		if Flag or IntentsByCommentIdEntry == nil or IntentsByCommentIdEntry.generation ~= Generation then
			return false
		end
		local function v40(p3)
			-- upvalues: IntentsByCommentIdEntry (copy), Status (copy), p2 (copy)
			local Copy = table.clone(p3.intentsByCommentId)
			local Copy1 = table.clone(IntentsByCommentIdEntry)
			Copy1.status = Status
			
			if Status == "LocallyConfirmed" then
				Copy1.rollbackState = nil
			end
			Copy[p2] = Copy1
			
			return {
				intentsByCommentId = Copy,
				globalRestriction = p3.globalRestriction,
				feedRestrictionsByFeedItemId = p3.feedRestrictionsByFeedItemId,
				commentRestrictionsByCommentId = p3.commentRestrictionsByCommentId,
				cooldownUntilMs = p3.cooldownUntilMs
			}
		end
		
		if not Flag then
			Signal2((v40(Signal(false))))
		end
		return true
	end
	
	local function clear()
		-- upvalues: Flag (ref), Signal2_1 (copy), Signal1 (copy), Signal2 (copy)
		if not Flag then
			Signal2_1(Signal1(false) + 1)
			Signal2({
				globalRestriction = nil,
				cooldownUntilMs = 0,
				intentsByCommentId = {},
				feedRestrictionsByFeedItemId = {},
				commentRestrictionsByCommentId = {}
			})
		end
	end
	
	return {
		getGeneration = Signal1,
		getCooldownUntilMs = function(p2)
			-- upvalues: Signal (copy)
			return Signal(p2 or false).cooldownUntilMs
		end,
		getIntent = function(p2, p3)
			-- upvalues: Signal (copy)
			return Signal(p3 or false).intentsByCommentId[p2]
		end,
		getRestriction = function(FeedItemId, p2, p3)
			-- upvalues: Signal (copy)
			local SignalResult = Signal(p3 or false)
			local CommentRestrictionsByCommentIdEntry = SignalResult.commentRestrictionsByCommentId[p2]
			local GlobalRestriction = SignalResult.globalRestriction
			
			if not GlobalRestriction then
				GlobalRestriction = SignalResult.feedRestrictionsByFeedItemId[FeedItemId]
				
				if not GlobalRestriction then
					if CommentRestrictionsByCommentIdEntry ~= nil and CommentRestrictionsByCommentIdEntry.feedItemId == FeedItemId then
						return CommentRestrictionsByCommentIdEntry.errorCode
					end
					GlobalRestriction = nil
				end
			end
			return GlobalRestriction
		end,
		getProjection = function(FeedItemId, p2, p3, p4)
			-- upvalues: Signal (copy), projectReactions (upval)
			local SignalResult = Signal(p4 or false)
			local IntentsByCommentIdEntry = SignalResult.intentsByCommentId[p2]
			local CommentRestrictionsByCommentIdEntry = SignalResult.commentRestrictionsByCommentId[p2]
			
			return {
				reactions = if p3 == nil or IntentsByCommentIdEntry == nil then p3 else projectReactions(p3, IntentsByCommentIdEntry),
				status = if IntentsByCommentIdEntry == nil then nil else IntentsByCommentIdEntry.status,
				restriction = SignalResult.globalRestriction or (SignalResult.feedRestrictionsByFeedItemId[FeedItemId] or (if CommentRestrictionsByCommentIdEntry == nil or CommentRestrictionsByCommentIdEntry.feedItemId ~= FeedItemId then nil else CommentRestrictionsByCommentIdEntry.errorCode)),
				generation = if IntentsByCommentIdEntry == nil then nil else IntentsByCommentIdEntry.generation
			}
		end,
		beginIntent = function(FeedItemId, p2, p3, DesiredEmoteId)
			-- upvalues: Flag (ref), Signal1 (copy), Signal2_1 (copy), combineDeltas (upval), Signal2 (copy), Signal (copy), transitionDeltas (upval), selectedEmoteId (upval)
			if Flag then
				return Signal1(false)
			end
			local NewSignalResult = Signal1(false) + 1
			Signal2_1(NewSignalResult)
			
			local function v31(p4)
				-- upvalues: p2 (copy), p3 (copy), FeedItemId (copy), DesiredEmoteId (copy), combineDeltas (upval), NewSignalResult (copy), transitionDeltas (upval), selectedEmoteId (upval)
				local Copy = table.clone(p4.intentsByCommentId)
				local Entry = Copy[p2]
				local SelectedEmoteIdResult = selectedEmoteId(p3)
				local CountDeltas = {}
				local RollbackState = nil
				
				if Entry ~= nil then
					SelectedEmoteIdResult = Entry.desiredEmoteId
					CountDeltas = Entry.countDeltas
					
					if Entry.rollbackState == nil then
						if Entry.status == "LocallyConfirmed" then
							RollbackState = {
								desiredEmoteId = Entry.desiredEmoteId,
								countDeltas = table.clone(Entry.countDeltas)
							}
						end
					else
						RollbackState = {
							desiredEmoteId = Entry.rollbackState.desiredEmoteId,
							countDeltas = table.clone(Entry.rollbackState.countDeltas)
						}
					end
				end
				local Data = {
					status = "Pending",
					feedItemId = FeedItemId,
					desiredEmoteId = DesiredEmoteId
				}
				local CountDeltas1 = CountDeltas
				Data.countDeltas = combineDeltas(CountDeltas1, transitionDeltas(SelectedEmoteIdResult, DesiredEmoteId))
				Data.generation = NewSignalResult
				Data.rollbackState = RollbackState
				Copy[p2] = Data
				
				return {
					intentsByCommentId = Copy,
					globalRestriction = p4.globalRestriction,
					feedRestrictionsByFeedItemId = p4.feedRestrictionsByFeedItemId,
					commentRestrictionsByCommentId = p4.commentRestrictionsByCommentId,
					cooldownUntilMs = p4.cooldownUntilMs
				}
			end
			
			if not Flag then
				Signal2((v31(Signal(false))))
			end
			return NewSignalResult
		end,
		markPending = function(p2, Generation): boolean
			-- upvalues: Signal (copy), Flag (ref), Signal2 (copy)
			local IntentsByCommentIdEntry = Signal(false).intentsByCommentId[p2]
			
			if Flag or IntentsByCommentIdEntry == nil or IntentsByCommentIdEntry.generation ~= Generation then
				return false
			end
			local Status = "Pending"
			
			local function v85(p3)
				-- upvalues: IntentsByCommentIdEntry (copy), Status (copy), p2 (copy)
				local Copy = table.clone(p3.intentsByCommentId)
				local Copy1 = table.clone(IntentsByCommentIdEntry)
				Copy1.status = Status
				
				if Status == "LocallyConfirmed" then
					Copy1.rollbackState = nil
				end
				Copy[p2] = Copy1
				
				return {
					intentsByCommentId = Copy,
					globalRestriction = p3.globalRestriction,
					feedRestrictionsByFeedItemId = p3.feedRestrictionsByFeedItemId,
					commentRestrictionsByCommentId = p3.commentRestrictionsByCommentId,
					cooldownUntilMs = p3.cooldownUntilMs
				}
			end
			
			if not Flag then
				Signal2((v85(Signal(false))))
			end
			return true
		end,
		markUncertain = function(p2, Generation): boolean
			-- upvalues: Signal (copy), Flag (ref), Signal2 (copy)
			local IntentsByCommentIdEntry = Signal(false).intentsByCommentId[p2]
			
			if Flag or IntentsByCommentIdEntry == nil or IntentsByCommentIdEntry.generation ~= Generation then
				return false
			end
			local Status = "Uncertain"
			
			local function v88(p3)
				-- upvalues: IntentsByCommentIdEntry (copy), Status (copy), p2 (copy)
				local Copy = table.clone(p3.intentsByCommentId)
				local Copy1 = table.clone(IntentsByCommentIdEntry)
				Copy1.status = Status
				
				if Status == "LocallyConfirmed" then
					Copy1.rollbackState = nil
				end
				Copy[p2] = Copy1
				
				return {
					intentsByCommentId = Copy,
					globalRestriction = p3.globalRestriction,
					feedRestrictionsByFeedItemId = p3.feedRestrictionsByFeedItemId,
					commentRestrictionsByCommentId = p3.commentRestrictionsByCommentId,
					cooldownUntilMs = p3.cooldownUntilMs
				}
			end
			
			if not Flag then
				Signal2((v88(Signal(false))))
			end
			return true
		end,
		markLocallyConfirmed = function(p2, Generation): boolean
			-- upvalues: Signal (copy), Flag (ref), Signal2 (copy)
			local IntentsByCommentIdEntry = Signal(false).intentsByCommentId[p2]
			
			if Flag or IntentsByCommentIdEntry == nil or IntentsByCommentIdEntry.generation ~= Generation then
				return false
			end
			local Status = "LocallyConfirmed"
			
			local function v91(p3)
				-- upvalues: IntentsByCommentIdEntry (copy), Status (copy), p2 (copy)
				local Copy = table.clone(p3.intentsByCommentId)
				local Copy1 = table.clone(IntentsByCommentIdEntry)
				Copy1.status = Status
				
				if Status == "LocallyConfirmed" then
					Copy1.rollbackState = nil
				end
				Copy[p2] = Copy1
				
				return {
					intentsByCommentId = Copy,
					globalRestriction = p3.globalRestriction,
					feedRestrictionsByFeedItemId = p3.feedRestrictionsByFeedItemId,
					commentRestrictionsByCommentId = p3.commentRestrictionsByCommentId,
					cooldownUntilMs = p3.cooldownUntilMs
				}
			end
			
			if not Flag then
				Signal2((v91(Signal(false))))
			end
			return true
		end,
		confirmAndRebase = function(p2, Generation, p3): boolean
			-- upvalues: Signal (copy), Flag (ref), Signal2 (copy), transitionDeltas (upval), selectedEmoteId (upval)
			local IntentsByCommentIdEntry = Signal(false).intentsByCommentId[p2]
			
			if Flag or IntentsByCommentIdEntry == nil or IntentsByCommentIdEntry.generation ~= Generation then
				return false
			end
			local function v44(p4)
				-- upvalues: IntentsByCommentIdEntry (copy), p3 (copy), p2 (copy), transitionDeltas (upval), selectedEmoteId (upval)
				local Copy = table.clone(p4.intentsByCommentId)
				local Copy1 = table.clone(IntentsByCommentIdEntry)
				local SelectedEmoteIdResult = selectedEmoteId(p3)
				local DesiredEmoteId = IntentsByCommentIdEntry.desiredEmoteId
				Copy1.countDeltas = transitionDeltas(SelectedEmoteIdResult, DesiredEmoteId)
				Copy1.rollbackState = nil
				Copy1.status = "LocallyConfirmed"
				Copy[p2] = Copy1
				
				return {
					intentsByCommentId = Copy,
					globalRestriction = p4.globalRestriction,
					feedRestrictionsByFeedItemId = p4.feedRestrictionsByFeedItemId,
					commentRestrictionsByCommentId = p4.commentRestrictionsByCommentId,
					cooldownUntilMs = p4.cooldownUntilMs
				}
			end
			
			if not Flag then
				Signal2((v44(Signal(false))))
			end
			return true
		end,
		rollback = function(p2, Generation, ErrorCode): boolean
			-- upvalues: Signal (copy), Flag (ref), Signal2 (copy)
			local IntentsByCommentIdEntry = Signal(false).intentsByCommentId[p2]
			
			if Flag or IntentsByCommentIdEntry == nil or IntentsByCommentIdEntry.generation ~= Generation then
				return false
			end
			local function v50(p3)
				-- upvalues: IntentsByCommentIdEntry (copy), p2 (copy), ErrorCode (copy)
				local Copy = table.clone(p3.intentsByCommentId)
				
				if IntentsByCommentIdEntry.rollbackState == nil then
					Copy[p2] = nil
				else
					Copy[p2] = {
						rollbackState = nil,
						status = "LocallyConfirmed",
						feedItemId = IntentsByCommentIdEntry.feedItemId,
						desiredEmoteId = IntentsByCommentIdEntry.rollbackState.desiredEmoteId,
						countDeltas = table.clone(IntentsByCommentIdEntry.rollbackState.countDeltas),
						generation = IntentsByCommentIdEntry.generation
					}
				end
				local Copy1 = table.clone(p3.commentRestrictionsByCommentId)
				
				if ErrorCode == nil then
					Copy1[p2] = nil
				else
					Copy1[p2] = {
						feedItemId = IntentsByCommentIdEntry.feedItemId,
						errorCode = ErrorCode,
						generation = IntentsByCommentIdEntry.generation
					}
				end
				return {
					intentsByCommentId = Copy,
					globalRestriction = p3.globalRestriction,
					feedRestrictionsByFeedItemId = p3.feedRestrictionsByFeedItemId,
					commentRestrictionsByCommentId = Copy1,
					cooldownUntilMs = p3.cooldownUntilMs
				}
			end
			
			if not Flag then
				Signal2((v50(Signal(false))))
			end
			return true
		end,
		expireIntent = function(p2, Generation): boolean
			-- upvalues: Signal (copy), Flag (ref), Signal2 (copy)
			local IntentsByCommentIdEntry = Signal(false).intentsByCommentId[p2]
			
			if Flag or IntentsByCommentIdEntry == nil or IntentsByCommentIdEntry.generation ~= Generation then
				return false
			end
			local function v54(p3) --[[ Line: 352 | Recovered 1 call inlined by the compiler ]]
				-- upvalues: p2 (copy)
				local Copy = table.clone(p3.intentsByCommentId)
				Copy[p2] = nil
				
				return {
					intentsByCommentId = Copy,
					globalRestriction = p3.globalRestriction,
					feedRestrictionsByFeedItemId = p3.feedRestrictionsByFeedItemId,
					commentRestrictionsByCommentId = p3.commentRestrictionsByCommentId,
					cooldownUntilMs = p3.cooldownUntilMs
				}
			end
			
			if not Flag then
				Signal2(v54((Signal(false))))
			end
			return true
		end,
		reconcile = function(FeedItemId, p2, p3, p4): boolean
			-- upvalues: Flag (ref), Signal2 (copy), Signal (copy), transitionDeltas (upval), selectedEmoteId (upval)
			if p3 == nil then
				return false
			end
			local Flag1 = false
			
			local function v57(p5)
				-- upvalues: p2 (copy), FeedItemId (copy), p4 (copy), p3 (copy), Flag1 (ref), transitionDeltas (upval), selectedEmoteId (upval)
				local Copy = table.clone(p5.commentRestrictionsByCommentId)
				local Entry = Copy[p2]
				
				if Entry ~= nil and Entry.feedItemId == FeedItemId and Entry.generation <= p4 then
					Copy[p2] = nil
				end
				local IntentsByCommentIdEntry = p5.intentsByCommentId[p2]
				local Copy1 = table.clone(p5.intentsByCommentId)
				
				if IntentsByCommentIdEntry ~= nil then
					if selectedEmoteId(p3) == IntentsByCommentIdEntry.desiredEmoteId then
						Copy1[p2] = nil
						Flag1 = true
					elseif IntentsByCommentIdEntry.generation <= p4 then
						local Copy2 = table.clone(IntentsByCommentIdEntry)
						local SelectedEmoteIdResult = selectedEmoteId(p3)
						local DesiredEmoteId = IntentsByCommentIdEntry.desiredEmoteId
						Copy2.countDeltas = transitionDeltas(SelectedEmoteIdResult, DesiredEmoteId)
						
						if IntentsByCommentIdEntry.rollbackState ~= nil then
							local RollbackState = {
								desiredEmoteId = IntentsByCommentIdEntry.rollbackState.desiredEmoteId
							}
							local SelectedEmoteIdResult1 = selectedEmoteId(p3)
							local DesiredEmoteId1 = IntentsByCommentIdEntry.rollbackState.desiredEmoteId
							RollbackState.countDeltas = transitionDeltas(SelectedEmoteIdResult1, DesiredEmoteId1)
							Copy2.rollbackState = RollbackState
						end
						Copy1[p2] = Copy2
					end
				end
				return {
					intentsByCommentId = Copy1,
					globalRestriction = p5.globalRestriction,
					feedRestrictionsByFeedItemId = p5.feedRestrictionsByFeedItemId,
					commentRestrictionsByCommentId = Copy,
					cooldownUntilMs = p5.cooldownUntilMs
				}
			end
			
			if not Flag then
				Signal2((v57(Signal(false))))
			end
			return Flag1
		end,
		setGlobalRestriction = function(GlobalRestriction)
			-- upvalues: Flag (ref), Signal2 (copy), Signal (copy)
			local function _(p2)
				-- upvalues: GlobalRestriction (copy)
				return {
					intentsByCommentId = p2.intentsByCommentId,
					globalRestriction = GlobalRestriction,
					feedRestrictionsByFeedItemId = p2.feedRestrictionsByFeedItemId,
					commentRestrictionsByCommentId = p2.commentRestrictionsByCommentId,
					cooldownUntilMs = p2.cooldownUntilMs
				}
			end
			
			if not Flag then
				local SignalResult = Signal(false)
				Signal2({
					intentsByCommentId = SignalResult.intentsByCommentId,
					globalRestriction = GlobalRestriction,
					feedRestrictionsByFeedItemId = SignalResult.feedRestrictionsByFeedItemId,
					commentRestrictionsByCommentId = SignalResult.commentRestrictionsByCommentId,
					cooldownUntilMs = SignalResult.cooldownUntilMs
				})
			end
		end,
		setFeedRestriction = function(p2, p3)
			-- upvalues: Flag (ref), Signal2 (copy), Signal (copy)
			local function v70(p4)
				-- upvalues: p3 (copy), p2 (copy)
				local Copy = table.clone(p4.feedRestrictionsByFeedItemId)
				
				if p3 == nil then
					Copy[p2] = nil
				else
					Copy[p2] = p3
				end
				return {
					intentsByCommentId = p4.intentsByCommentId,
					globalRestriction = p4.globalRestriction,
					feedRestrictionsByFeedItemId = Copy,
					commentRestrictionsByCommentId = p4.commentRestrictionsByCommentId,
					cooldownUntilMs = p4.cooldownUntilMs
				}
			end
			
			if not Flag then
				Signal2((v70(Signal(false))))
			end
		end,
		setCommentRestriction = function(FeedItemId, p2, ErrorCode, Generation)
			-- upvalues: Flag (ref), Signal2 (copy), Signal (copy)
			local function v72(p3)
				-- upvalues: ErrorCode (copy), p2 (copy), FeedItemId (copy), Generation (copy)
				local Copy = table.clone(p3.commentRestrictionsByCommentId)
				
				if ErrorCode == nil then
					Copy[p2] = nil
				else
					Copy[p2] = {
						feedItemId = FeedItemId,
						errorCode = ErrorCode,
						generation = Generation
					}
				end
				return {
					intentsByCommentId = p3.intentsByCommentId,
					globalRestriction = p3.globalRestriction,
					feedRestrictionsByFeedItemId = p3.feedRestrictionsByFeedItemId,
					commentRestrictionsByCommentId = Copy,
					cooldownUntilMs = p3.cooldownUntilMs
				}
			end
			
			if not Flag then
				Signal2((v72(Signal(false))))
			end
		end,
		setCooldownUntilMs = function(A: number)
			-- upvalues: Flag (ref), Signal2 (copy), Signal (copy)
			local function _(p2)
				-- upvalues: A (copy)
				return {
					intentsByCommentId = p2.intentsByCommentId,
					globalRestriction = p2.globalRestriction,
					feedRestrictionsByFeedItemId = p2.feedRestrictionsByFeedItemId,
					commentRestrictionsByCommentId = p2.commentRestrictionsByCommentId,
					cooldownUntilMs = math.max(0, A)
				}
			end
			
			if not Flag then
				local SignalResult = Signal(false)
				Signal2({
					intentsByCommentId = SignalResult.intentsByCommentId,
					globalRestriction = SignalResult.globalRestriction,
					feedRestrictionsByFeedItemId = SignalResult.feedRestrictionsByFeedItemId,
					commentRestrictionsByCommentId = SignalResult.commentRestrictionsByCommentId,
					cooldownUntilMs = math.max(0, A)
				})
			end
		end,
		clearComment = function(p2)
			-- upvalues: Flag (ref), Signal2 (copy), Signal (copy)
			local function v76(p3)
				-- upvalues: p2 (copy)
				local Copy = table.clone(p3.intentsByCommentId)
				Copy[p2] = nil
				local Copy1 = table.clone(p3.commentRestrictionsByCommentId)
				Copy1[p2] = nil
				
				return {
					intentsByCommentId = Copy,
					globalRestriction = p3.globalRestriction,
					feedRestrictionsByFeedItemId = p3.feedRestrictionsByFeedItemId,
					commentRestrictionsByCommentId = Copy1,
					cooldownUntilMs = p3.cooldownUntilMs
				}
			end
			
			if not Flag then
				Signal2((v76(Signal(false))))
			end
		end,
		clearFeed = function(FeedItemId)
			-- upvalues: Flag (ref), Signal2 (copy), Signal (copy)
			local function v79(p2)
				-- upvalues: FeedItemId (copy)
				local Copy = table.clone(p2.intentsByCommentId)
				
				for i, Value in Copy do
					if Value.feedItemId == FeedItemId then
						Copy[i] = nil
					end
				end
				local Copy1 = table.clone(p2.feedRestrictionsByFeedItemId)
				Copy1[FeedItemId] = nil
				local Copy2 = table.clone(p2.commentRestrictionsByCommentId)
				
				for i, Value1 in Copy2 do
					if Value1.feedItemId == FeedItemId then
						Copy2[i] = nil
					end
				end
				return {
					intentsByCommentId = Copy,
					globalRestriction = p2.globalRestriction,
					feedRestrictionsByFeedItemId = Copy1,
					commentRestrictionsByCommentId = Copy2,
					cooldownUntilMs = p2.cooldownUntilMs
				}
			end
			
			if not Flag then
				Signal2((v79(Signal(false))))
			end
		end,
		clear = clear,
		dispose = function()
			-- upvalues: Flag (ref), clear (copy)
			if not Flag then
				clear()
				Flag = true
			end
		end
	}
end