-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.5ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local CreatorAgentChatModule = require(Parent.DataHydration.CreatorAgentChat)
local SignalsModule = require(Parent.Signals)
local _ = require(BuildExperience.Chat.chatTypes)
local FFlagBuildFTUXChipInfiniteScrollModule = require(BuildExperience.Flags.FFlagBuildFTUXChipInfiniteScroll)
local PromptChipsStatus = require(script.Parent.promptChipsStatus).PROMPT_CHIPS_STATUS

return function(p1)
	-- upvalues: CreatorAgentChatModule (copy), SignalsModule (copy), PromptChipsStatus (copy), FFlagBuildFTUXChipInfiniteScrollModule (copy)
	local RequestBuildSuggestions = if p1 == nil or p1.requestSuggestions == nil then CreatorAgentChatModule.requestBuildSuggestions else p1.requestSuggestions
	local Signal, Signal2 = SignalsModule.createSignal({})
	local Signal1, Signal2_1 = SignalsModule.createSignal(PromptChipsStatus.Idle)
	local Callback: (() -> ())? = nil
	local Count = 0
	local Data = nil
	
	local function cancel() --[[ Line: 56 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: Count (ref), Callback (ref)
		Count += 1
		
		if Callback ~= nil then
			Callback()
			Callback = nil
		end
	end
	
	local function cacheContinuation(p2, Prompt)
		-- upvalues: Data (ref)
		if p2.cursor == nil then
			Data = nil
			
			return
		end
		if p2.seed == nil then
			warn("Build suggestions response has a cursor without a seed")
			Data = nil
		else
			Data = {
				prompt = p2.prompt or Prompt,
				seed = p2.seed,
				cursor = p2.cursor
			}
		end
	end
	
	local function startRequest(p2, Callback1: () -> (), Callback2): boolean
		-- upvalues: Count (ref), Callback (ref), Signal2_1 (copy), PromptChipsStatus (upval), RequestBuildSuggestions (copy), SignalsModule (upval), cancel (copy)
		cancel()
		local Count1: number = Count
		
		if Callback1 ~= nil then
			Callback1()
		end
		Signal2_1(PromptChipsStatus.Loading)
		local RequestBuildSuggestionsResult = RequestBuildSuggestions(p2)
		local Flag = false
		local Effect: () -> () = SignalsModule.createEffect(function(p3)
			-- upvalues: RequestBuildSuggestionsResult (copy), Flag (ref), Callback2 (copy)
			local StateResult = RequestBuildSuggestionsResult.state(p3)
			
			if not Flag and StateResult.status ~= "pending" then
				Flag = true
				Callback2(StateResult.status == "succeeded", StateResult.result)
			end
		end)
		
		if Count1 == Count then
			Callback = function()
				-- upvalues: Effect (copy), RequestBuildSuggestionsResult (copy)
				Effect()
				RequestBuildSuggestionsResult.dispose()
			end
			
			return true
		else
			Effect()
			RequestBuildSuggestionsResult.dispose()
			
			return false
		end
	end
	
	return {
		getChips = Signal,
		getStatus = Signal1,
		requestChips = function(p2, Callback1, Callback2)
			-- upvalues: FFlagBuildFTUXChipInfiniteScrollModule (upval), startRequest (copy), Data (ref), Signal2 (copy), cacheContinuation (copy), Signal2_1 (copy), PromptChipsStatus (upval), Count (ref), Callback (ref), RequestBuildSuggestions (copy), SignalsModule (upval), cancel (copy)
			if FFlagBuildFTUXChipInfiniteScrollModule then
				startRequest({
					prompt = p2.prompt,
					selectedChip = if p2.selectedChip == nil then nil else p2.selectedChip.value
				}, function()
					-- upvalues: Data (upval), Signal2 (upval)
					Data = nil
					Signal2({})
				end, function(p3, p4)
					-- upvalues: cacheContinuation (upval), p2 (copy), Signal2 (upval), Signal2_1 (upval), PromptChipsStatus (upval), Callback1 (copy), Callback2 (copy)
					if p3 and p4 ~= nil then
						cacheContinuation(p4, p2.prompt)
						Signal2(p4.chips)
						Signal2_1(PromptChipsStatus.Succeeded)
						
						if p4.prompt ~= nil and Callback1 ~= nil then
							Callback1(p4.prompt)
						end
						if Callback2 ~= nil then
							Callback2(true)
						end
					else
						Signal2({})
						Signal2_1(PromptChipsStatus.Failed)
						
						if Callback2 ~= nil then
							Callback2(false)
						end
					end
				end)
				
				return
			end
			cancel()
			local Count1: number = Count
			Signal2_1(PromptChipsStatus.Loading)
			local RequestBuildSuggestionsResult = RequestBuildSuggestions({
				prompt = p2.prompt,
				selectedChip = if p2.selectedChip == nil then nil else p2.selectedChip.value
			})
			local Flag = false
			local Effect: () -> () = SignalsModule.createEffect(function(p3)
				-- upvalues: RequestBuildSuggestionsResult (copy), Flag (ref), Signal2 (upval), Signal2_1 (upval), PromptChipsStatus (upval), Callback1 (copy), Callback2 (copy)
				local StateResult = RequestBuildSuggestionsResult.state(p3)
				
				if Flag or StateResult.status == "pending" then return end
				Flag = true
				local Result = StateResult.result
				
				if StateResult.status == "succeeded" and Result ~= nil then
					Signal2(Result.chips)
					Signal2_1(PromptChipsStatus.Succeeded)
					
					if Result.prompt ~= nil and Callback1 ~= nil then
						Callback1(Result.prompt)
					end
					if Callback2 ~= nil then
						Callback2(true)
					end
				else
					Signal2({})
					Signal2_1(PromptChipsStatus.Failed)
					
					if Callback2 ~= nil then
						Callback2(false)
					end
				end
			end)
			
			if Count1 == Count then
				Callback = function()
					-- upvalues: Effect (copy), RequestBuildSuggestionsResult (copy)
					Effect()
					RequestBuildSuggestionsResult.dispose()
				end
			else
				Effect()
				RequestBuildSuggestionsResult.dispose()
			end
		end,
		requestNextPage = function(Callback)
			-- upvalues: Data (ref), Signal1 (copy), PromptChipsStatus (upval), startRequest (copy), Signal (copy), cacheContinuation (copy), Signal2 (copy), Signal2_1 (copy)
			if Data == nil or Signal1() == PromptChipsStatus.Loading then
				return false
			else
				local Data1 = Data
				
				return (startRequest({
					prompt = Data1.prompt,
					seed = Data1.seed,
					cursor = Data1.cursor
				}, nil, function(p2, p3)
					-- upvalues: Signal (upval), cacheContinuation (upval), Data1 (copy), Signal2 (upval), Signal2_1 (upval), PromptChipsStatus (upval), Callback (copy)
					if p2 and p3 ~= nil then
						local Copy = table.clone(Signal())
						
						for _, Chip in p3.chips do
							table.insert(Copy, Chip)
						end
						cacheContinuation(p3, Data1.prompt)
						Signal2(Copy)
					end
					Signal2_1(PromptChipsStatus.Succeeded)
					
					if Callback ~= nil then
						Callback(p2 and p3 ~= nil)
					end
				end))
			end
		end,
		reset = function()
			-- upvalues: Count (ref), Callback (ref), FFlagBuildFTUXChipInfiniteScrollModule (upval), Data (ref), Signal2 (copy), Signal2_1 (copy), PromptChipsStatus (upval), cancel (copy)
			cancel()
			if FFlagBuildFTUXChipInfiniteScrollModule then
				Data = nil
			end
			Signal2({})
			Signal2_1(PromptChipsStatus.Idle)
		end
	}
end