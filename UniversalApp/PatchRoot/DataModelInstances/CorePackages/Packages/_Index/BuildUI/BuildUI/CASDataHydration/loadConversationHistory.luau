local BuildUI = script:FindFirstAncestor("BuildUI")
local SignalsModule = require(BuildUI.Parent.Signals)
local _ = require(BuildUI.CASDataHydration.Types.acpSession)
local _ = require(BuildUI.CASDataHydration.types)
local FormatConversationHistoryModule = require(BuildUI.CASDataHydration.formatConversationHistory)

local function sortBySequenceId(List)
	local t = {}
	
	for i, value in List do
		t[value] = i
	end
	table.sort(List, function(A, B): boolean
		-- upvalues: t (copy)
		local SequenceId = A.sequenceId
		local SequenceId1 = B.sequenceId
		
		return if SequenceId == nil or SequenceId1 == nil or SequenceId == SequenceId1 then t[A] < t[B] else SequenceId < SequenceId1
	end)
end

return function(p1, UniverseId, Callback)
	-- upvalues: SignalsModule (copy), sortBySequenceId (copy), FormatConversationHistoryModule (copy)
	local Flag = false
	local List = {}
	
	local function _(p2, p3)
		-- upvalues: Flag (ref), Callback (copy)
		if not Flag then
			Flag = true
			Callback(p2, p3)
			
			return
		end
	end
	
	local _ = function(p2, Callback1)
		-- upvalues: SignalsModule (upval), Flag (ref), Callback (copy), List (copy)
		local v1 = false
		local Effect = SignalsModule.createEffect(function(p3)
			-- upvalues: p2 (copy), v1 (ref), Flag (upval), Callback (upval), Callback1 (copy)
			local StateResult = p2.state(p3)
			
			if v1 or StateResult.status == "pending" then return end
			v1 = true
			
			if StateResult.status ~= "failed" then
				task.defer(Callback1, StateResult.result)
				
				return
			end
			local Message: string = `The request failed: {StateResult.error or "unknown error"}`
			
			if not Flag then
				Flag = true
				Callback(nil, Message)
				
				return
			end
		end)
		table.insert(List, function()
			-- upvalues: Effect (copy), p2 (copy)
			Effect()
			p2.dispose()
		end)
	end
	
	local function loadPages(SessionId, HistoryPageToken, List1, p2)
		-- upvalues: Flag (ref), p1 (copy), loadPages (copy), sortBySequenceId (upval), FormatConversationHistoryModule (upval), Callback (copy), SignalsModule (upval), List (copy)
		if not Flag then
			local SessionLoadResult = p1.sessionLoad(SessionId, { historyPageToken = HistoryPageToken })
			
			local function Callback1(p3)
				-- upvalues: List1 (copy), p2 (copy), loadPages (upval), SessionId (copy), sortBySequenceId (upval), FormatConversationHistoryModule (upval), Flag (upval), Callback (upval)
				local History = p3.history or {}
				for _, value in History do
					table.insert(List1, value)
				end
				local NextHistoryPageToken = p3.nextHistoryPageToken
				
				if NextHistoryPageToken ~= nil and NextHistoryPageToken ~= "" and p2 < 20 then
					loadPages(SessionId, NextHistoryPageToken, List1, p2 + 1)
					
					return
				end
				sortBySequenceId(List1)
				local config = {
					sessionId = SessionId,
					history = List1,
					text = FormatConversationHistoryModule(List1)
				}
				
				if not Flag then
					Flag = true
					Callback(config, nil)
					
					return
				end
			end
			
			local v1 = false
			local Effect = SignalsModule.createEffect(function(p4)
				-- upvalues: SessionLoadResult (copy), v1 (ref), Flag (upval), Callback (upval), Callback1 (copy)
				local StateResult = SessionLoadResult.state(p4)
				
				if v1 or StateResult.status == "pending" then return end
				v1 = true
				
				if StateResult.status ~= "failed" then
					task.defer(Callback1, StateResult.result)
					
					return
				end
				local Message: string = `The request failed: {StateResult.error or "unknown error"}`
				
				if not Flag then
					Flag = true
					Callback(nil, Message)
					
					return
				end
			end)
			table.insert(List, function()
				-- upvalues: Effect (copy), SessionLoadResult (copy)
				Effect()
				SessionLoadResult.dispose()
			end)
			
			return
		end
	end
	
	local SessionFindByUniverseResult = p1.sessionFindByUniverse({
		sort = "desc",
		application = "build",
		filterByPinForBuild = true,
		universeId = UniverseId
	})
	
	local function Callback1(p3)
		-- upvalues: UniverseId (copy), Flag (ref), Callback (copy), loadPages (copy)
		local Session = p3.sessions[1]
		
		if Session ~= nil then
			loadPages(Session.sessionId, nil, {}, 1)
			
			return
		end
		local Message: string = `No conversation found for universe {UniverseId}`
		
		if not Flag then
			Flag = true
			Callback(nil, Message)
			
			return
		end
	end
	
	local v1 = false
	local Effect = SignalsModule.createEffect(function(p4)
		-- upvalues: SessionFindByUniverseResult (copy), v1 (ref), Flag (ref), Callback (copy), Callback1 (copy)
		local StateResult = SessionFindByUniverseResult.state(p4)
		
		if v1 or StateResult.status == "pending" then return end
		v1 = true
		
		if StateResult.status ~= "failed" then
			task.defer(Callback1, StateResult.result)
			
			return
		end
		local Message: string = `The request failed: {StateResult.error or "unknown error"}`
		
		if not Flag then
			Flag = true
			Callback(nil, Message)
			
			return
		end
	end)
	table.insert(List, function()
		-- upvalues: Effect (copy), SessionFindByUniverseResult (copy)
		Effect()
		SessionFindByUniverseResult.dispose()
	end)
	
	return function()
		-- upvalues: Flag (ref), List (copy)
		Flag = true
		
		for _, value in List do
			value()
		end
	end
end