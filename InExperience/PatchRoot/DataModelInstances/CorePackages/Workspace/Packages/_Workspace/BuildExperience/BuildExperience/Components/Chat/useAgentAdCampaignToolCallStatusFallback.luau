-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.6ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Players = game:GetService("Players")
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local AdCampaignToolCallStatusModule = require(Parent.DataHydration.AdCampaignToolCallStatus)
local _ = require(BuildExperience.Chat.chatTypes)
local Computed = SignalsModule.createComputed(function()
	return { cardStates = {}, pendingToolCallIds = {} }
end)

local function toolCallIdsKey(List): string
	return table.concat(List, "\0")
end

return function(List, p1)
	-- upvalues: Players (copy), AdCampaignToolCallStatusModule (copy), ReactModule (copy), Computed (copy), SignalsModule (copy), SignalsReactModule (copy)
	local LocalPlayer = Players.LocalPlayer
	local p2 = p1 or (if LocalPlayer == nil or not (LocalPlayer.UserId > 0) then nil else LocalPlayer.UserId)
	local AdCampaignToolCallStatusStore = AdCampaignToolCallStatusModule.getAdCampaignToolCallStatusStore(false)
	local Joined = table.concat(List, "\0")
	local UseRefResult = ReactModule.useRef({ key = "", value = {} })
	
	if UseRefResult.current.key ~= Joined then
		UseRefResult.current = { key = Joined, value = table.clone(List) }
	end
	local Value = UseRefResult.current.value
	local UseSignalStateResult = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: p2 (copy), Value (copy), Computed (upval), SignalsModule (upval), AdCampaignToolCallStatusStore (copy)
		if p2 == nil or #Value == 0 then
			return Computed
		else
			return SignalsModule.createComputed(function(p3)
				-- upvalues: Value (upval), AdCampaignToolCallStatusStore (upval), p2 (upval)
				local CardStates = {}
				local PendingToolCallIds = {}
				
				for _, Value1 in Value do
					local AndFetchToolCallStatus = AdCampaignToolCallStatusStore.getAndFetchToolCallStatus(p2, Value1)
					local DataResult = AndFetchToolCallStatus.data(p3)
					local StatusResult = AndFetchToolCallStatus.status(p3)
					
					if StatusResult == "NotReady" then
						PendingToolCallIds[Value1] = true
					elseif StatusResult == "Ready" and DataResult ~= nil then
						if DataResult.campaignId ~= nil then
							CardStates[Value1] = {
								variant = nil,
								campaignStartDate = nil,
								campaignEndDate = nil,
								campaignId = DataResult.campaignId
							}
						elseif DataResult.status == "processing" or DataResult.status == "created" then
							PendingToolCallIds[Value1] = true
						end
					end
				end
				return {
					cardStates = CardStates,
					pendingToolCallIds = PendingToolCallIds
				}
			end)
		end
	end, { AdCampaignToolCallStatusStore, p2, Value })))
	local UseRefResult1 = ReactModule.useRef({})
	ReactModule.useEffect(function()
		-- upvalues: p2 (copy), UseSignalStateResult (copy), UseRefResult1 (copy), AdCampaignToolCallStatusStore (copy)
		if p2 == nil or next(UseSignalStateResult.pendingToolCallIds) == nil then return end
		local Current = UseRefResult1.current
		
		for i in Current do
			if UseSignalStateResult.pendingToolCallIds[i] == nil then
				Current[i] = nil
			end
		end
		local T = {}
		
		for PendingToolCallId in UseSignalStateResult.pendingToolCallIds do
			local CurrentEntry = Current[PendingToolCallId] or 0
			
			if CurrentEntry >= 3 then continue end
			local DelayedThread = nil
			DelayedThread = task.delay(5 * 2 ^ CurrentEntry, function()
				-- upvalues: DelayedThread (ref), T (copy), AdCampaignToolCallStatusStore (upval), p2 (upval), PendingToolCallId (copy), Current (copy), CurrentEntry (copy)
				if DelayedThread ~= nil then
					T[DelayedThread] = nil
				end
				local ToolCallStatus = AdCampaignToolCallStatusStore.getToolCallStatus(p2, PendingToolCallId)
				local DataResult = ToolCallStatus.data(false)
				
				if ToolCallStatus.status(false) == "Ready" and DataResult ~= nil and DataResult.campaignId == nil and (DataResult.status == "processing" or DataResult.status == "created") then
					Current[PendingToolCallId] = CurrentEntry + 1
					AdCampaignToolCallStatusStore.fetchToolCallStatus(p2, PendingToolCallId)
				end
			end)
			
			if DelayedThread ~= nil then
				T[DelayedThread] = true
			end
		end
		return function()
			-- upvalues: T (copy)
			for i in T do
				task.cancel(i)
			end
		end
	end, {
		UseSignalStateResult,
		p2,
		AdCampaignToolCallStatusStore
	})
	
	return UseSignalStateResult
end