-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.1ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local ReactModule = require(BuildExperience.Parent.React)
local _ = require(BuildExperience.Chat.chatTypes)
local _ = require(BuildExperience.Stores.GetBuildPromptChipsStore)
local PromptChipsStatusModule = require(BuildExperience.Stores.GetBuildPromptChipsStore.promptChipsStatus)
local SendBuildExperienceEventModule = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local FIntBuildPromptChipEditDebounceMsModule: number = require(BuildExperience.Flags.FIntBuildPromptChipEditDebounceMs)
local FFlagBuildExperienceEventContextTelemetryModule = require(BuildExperience.Flags.FFlagBuildExperienceEventContextTelemetry)
local FFlagBuildExperienceFTUXChipExhaustedTelemetryModule = require(BuildExperience.Flags.FFlagBuildExperienceFTUXChipExhaustedTelemetry)
local FFlagBuildFTUXChipInfiniteScrollModule = require(BuildExperience.Flags.FFlagBuildFTUXChipInfiniteScroll)
local PromptChipsStatus = PromptChipsStatusModule.PROMPT_CHIPS_STATUS
local Delay = FIntBuildPromptChipEditDebounceMsModule / 1000

local function getChipClickParameters(p1, Text: string, Value)
	local Chips = p1.getChips()
	local FoundIndex: number? = table.find(Chips, Value)
	
	return {
		chipText = Value.value,
		index = if FoundIndex == nil then nil else tostring(FoundIndex),
		chipCount = tostring(#Chips),
		hasPrompt = tostring(string.find(Text, "%S") ~= nil)
	}
end

local function createChipLoadCallback(p1, p2)
	-- upvalues: SendBuildExperienceEventModule (copy), FFlagBuildFTUXChipInfiniteScrollModule (copy)
	local ClockTime = os.clock()
	
	return function(p3)
		-- upvalues: ClockTime (copy), SendBuildExperienceEventModule (upval), p1 (copy), FFlagBuildFTUXChipInfiniteScrollModule (upval), p2 (copy)
		SendBuildExperienceEventModule("CHIP_LOAD", p1, {
			elapsedMs = tostring((math.max(0, (math.round((os.clock() - ClockTime) * 1000))))),
			succeeded = tostring(p3),
			isContinuation = if FFlagBuildFTUXChipInfiniteScrollModule then tostring(p2) else nil
		})
	end
end

return function(p1, p2)
	-- upvalues: ReactModule (copy), FFlagBuildFTUXChipInfiniteScrollModule (copy), SendBuildExperienceEventModule (copy), PromptChipsStatus (copy), Delay (copy), FFlagBuildExperienceEventContextTelemetryModule (copy), getChipClickParameters (copy), FFlagBuildExperienceFTUXChipExhaustedTelemetryModule (copy)
	local IsActive = p2.isActive
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseRefResult2 = ReactModule.useRef(nil)
	local UseRefResult3 = ReactModule.useRef(nil)
	local UseRefResult4 = ReactModule.useRef(IsActive)
	local TelemetryGranularity = p2.telemetryGranularity
	local UseResult = ReactModule.useCallback(function(p3, p4)
		-- upvalues: FFlagBuildFTUXChipInfiniteScrollModule (upval), p1 (copy), TelemetryGranularity (copy), SendBuildExperienceEventModule (upval)
		if FFlagBuildFTUXChipInfiniteScrollModule then
			local RequestChipsFunction: (any, any, any) -> () = p1.requestChips
			local ClockTime = os.clock()
			local Enabled = false
			RequestChipsFunction(p3, p4, function(p5)
				-- upvalues: ClockTime (copy), SendBuildExperienceEventModule (upval), TelemetryGranularity (copy), FFlagBuildFTUXChipInfiniteScrollModule (upval), Enabled (copy)
				SendBuildExperienceEventModule("CHIP_LOAD", TelemetryGranularity, {
					elapsedMs = tostring((math.max(0, (math.round((os.clock() - ClockTime) * 1000))))),
					succeeded = tostring(p5),
					isContinuation = if FFlagBuildFTUXChipInfiniteScrollModule then tostring(Enabled) else nil
				})
			end)
		else
			local ClockTime1 = os.clock()
			p1.requestChips(p3, p4, function(p5)
				-- upvalues: ClockTime1 (copy), SendBuildExperienceEventModule (upval), TelemetryGranularity (upval)
				SendBuildExperienceEventModule("CHIP_LOAD", TelemetryGranularity, {
					elapsedMs = tostring((math.max(0, (math.round((os.clock() - ClockTime1) * 1000))))),
					succeeded = tostring(p5)
				})
			end)
		end
	end, { p1, TelemetryGranularity })
	local UseResult1 = if FFlagBuildFTUXChipInfiniteScrollModule then ReactModule.useCallback(function(Callback)
		-- upvalues: TelemetryGranularity (copy), SendBuildExperienceEventModule (upval), FFlagBuildFTUXChipInfiniteScrollModule (upval), p1 (copy)
		local ClockTime = os.clock()
		local Enabled = true
		
		local function v31(p3)
			-- upvalues: ClockTime (copy), SendBuildExperienceEventModule (upval), TelemetryGranularity (copy), FFlagBuildFTUXChipInfiniteScrollModule (upval), Enabled (copy)
			SendBuildExperienceEventModule("CHIP_LOAD", TelemetryGranularity, {
				elapsedMs = tostring((math.max(0, (math.round((os.clock() - ClockTime) * 1000))))),
				succeeded = tostring(p3),
				isContinuation = if FFlagBuildFTUXChipInfiniteScrollModule then tostring(Enabled) else nil
			})
		end
		
		p1.requestNextPage(function(p3)
			-- upvalues: v31 (copy), Callback (copy)
			v31(p3)
			Callback(p3)
		end)
	end, { p1, TelemetryGranularity }) else nil
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy)
		local Current = UseRefResult.current
		
		if Current ~= nil then
			task.cancel(Current)
			UseRefResult.current = nil
		end
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: IsActive (copy), UseRefResult4 (copy), UseResult2 (copy), UseRefResult1 (copy), UseRefResult2 (copy), UseRefResult3 (copy), p1 (copy)
		if IsActive then
			UseRefResult4.current = true
			
			return
		end
		UseResult2()
		UseRefResult1.current = nil
		UseRefResult2.current = nil
		UseRefResult3.current = nil
		
		if UseRefResult4.current then
			UseRefResult4.current = false
			p1.reset()
		end
	end, { p1, IsActive, UseResult2 })
	ReactModule.useEffect(function()
		-- upvalues: IsActive (copy), UseRefResult3 (copy), p2 (copy), UseResult2 (copy), UseRefResult1 (copy), UseRefResult2 (copy), p1 (copy), UseResult (copy)
		if not IsActive then return end
		if UseRefResult3.current ~= nil and UseRefResult3.current ~= p2.sessionKey then
			UseResult2()
			UseRefResult1.current = nil
			UseRefResult2.current = nil
			p1.reset()
		end
		UseRefResult3.current = p2.sessionKey
		
		if not p2.shouldRequestInitialChips then return end
		if UseRefResult2.current ~= p2.sessionKey then
			UseResult2()
			UseRefResult2.current = p2.sessionKey
			UseRefResult1.current = ""
			UseResult({ prompt = "" })
		end
	end, {
		p1, IsActive, p2.sessionKey, p2.shouldRequestInitialChips, UseResult2,
		UseResult
	})
	ReactModule.useEffect(function()
		-- upvalues: UseResult2 (copy), UseRefResult1 (copy), UseRefResult2 (copy), UseRefResult3 (copy), UseRefResult4 (copy), p1 (copy)
		return function()
			-- upvalues: UseResult2 (upval), UseRefResult1 (upval), UseRefResult2 (upval), UseRefResult3 (upval), UseRefResult4 (upval), p1 (upval)
			UseResult2()
			UseRefResult1.current = nil
			UseRefResult2.current = nil
			UseRefResult3.current = nil
			UseRefResult4.current = false
			p1.reset()
		end
	end, { p1, UseResult2 })
	
	return {
		requestChipsForEdit = ReactModule.useCallback(function(Text: string)
			-- upvalues: IsActive (copy), UseResult2 (copy), UseRefResult1 (copy), p1 (copy), PromptChipsStatus (upval), UseRefResult (copy), Delay (upval), SendBuildExperienceEventModule (upval), TelemetryGranularity (copy), UseResult (copy)
			if not IsActive then return end
			UseResult2()
			local Match: string = string.match(Text, "^%s*(.-)%s*$") or ""
			
			if Match == UseRefResult1.current then
				local Status = p1.getStatus()
				
				if Status ~= PromptChipsStatus.Idle and Status ~= PromptChipsStatus.Failed then return end
			end
			UseRefResult.current = task.delay(Delay, function()
				-- upvalues: UseRefResult (upval), UseRefResult1 (upval), Match (copy), SendBuildExperienceEventModule (upval), TelemetryGranularity (upval), UseResult (upval)
				UseRefResult.current = nil
				UseRefResult1.current = Match
				SendBuildExperienceEventModule("CHIP_PROMPT_EDIT", TelemetryGranularity)
				UseResult({ prompt = Match })
			end)
		end, {
			p1,
			IsActive,
			UseResult2,
			UseResult,
			TelemetryGranularity
		}),
		requestChipsForSelection = ReactModule.useCallback(function(Prompt, SelectedChip, p3)
			-- upvalues: IsActive (copy), UseResult2 (copy), UseRefResult1 (copy), SendBuildExperienceEventModule (upval), TelemetryGranularity (copy), FFlagBuildExperienceEventContextTelemetryModule (upval), getChipClickParameters (upval), p1 (copy), UseResult (copy)
			if IsActive then
				UseResult2()
				UseRefResult1.current = nil
				SendBuildExperienceEventModule("CHIP_CLICK", TelemetryGranularity, if FFlagBuildExperienceEventContextTelemetryModule then getChipClickParameters(p1, Prompt, SelectedChip) else nil)
				UseResult({ prompt = Prompt, selectedChip = SelectedChip }, p3)
			end
		end, {
			IsActive,
			UseResult2,
			UseResult,
			TelemetryGranularity,
			if FFlagBuildExperienceEventContextTelemetryModule then p1 else nil
		}),
		onChipExhausted = if FFlagBuildExperienceFTUXChipExhaustedTelemetryModule or FFlagBuildFTUXChipInfiniteScrollModule then ReactModule.useCallback(function(p3)
			-- upvalues: IsActive (copy), FFlagBuildExperienceFTUXChipExhaustedTelemetryModule (upval), SendBuildExperienceEventModule (upval), TelemetryGranularity (copy), FFlagBuildFTUXChipInfiniteScrollModule (upval), UseResult1 (copy)
			if IsActive then
				if FFlagBuildExperienceFTUXChipExhaustedTelemetryModule then
					SendBuildExperienceEventModule("CHIP_EXHAUSTED", TelemetryGranularity)
				end
				if FFlagBuildFTUXChipInfiniteScrollModule and UseResult1 ~= nil then
					UseResult1(p3)
				end
			end
		end, { IsActive, TelemetryGranularity, UseResult1 }) else nil
	}
end