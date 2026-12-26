-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.0ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local DisplayModule = require(Parent.Display)
local SignalsModule = require(Parent.Signals)
local CreateSignalFunction = SignalsModule.createSignal
local CreateComputedFunction = SignalsModule.createComputed
local CreateEffectFunction = SignalsModule.createEffect
local IsUserChatEnabledModule = require(ExpChat.isUserChatEnabled)
local GetChatStatusStoreModule = require(script.Parent.Parent.GetChatStatusStore)
local GetPresetChatStoreModule = require(script.Parent.Parent.GetPresetChatStore)
local PromptsApiModule = require(script.Parent.promptsApi)
local List = { "GlobalChatTooltip", "PresetChatTooltip" }
local Flags = {
	isEligible = false,
	isDismissed = false,
	shouldShow = false
}

return function()
	-- upvalues: CreateSignalFunction (copy), CreateComputedFunction (copy), DisplayModule (copy), GetChatStatusStoreModule (copy), GetPresetChatStoreModule (copy), IsUserChatEnabledModule (copy), Flags (copy), List (copy), CreateEffectFunction (copy), PromptsApiModule (copy)
	local Signal, Signal2 = CreateSignalFunction(false)
	local Signal1, Signal2_1 = CreateSignalFunction(false)
	local Signal3, Signal2_2 = CreateSignalFunction(false)
	local Computed = CreateComputedFunction(function(p1): boolean
		-- upvalues: DisplayModule (upval)
		return DisplayModule.GetDisplayStore(p1).getViewportSize(p1).X >= 720
	end)
	local ChatStatusStoreModule = GetChatStatusStoreModule(false)
	local PresetChatStoreModule = GetPresetChatStoreModule(false)
	local Methods = {
		GlobalChatTooltip = function(p1)
			-- upvalues: IsUserChatEnabledModule (upval), ChatStatusStoreModule (copy), Signal3 (copy)
			return IsUserChatEnabledModule(ChatStatusStoreModule.getChatStatus(p1)) and Signal3(p1)
		end,
		PresetChatTooltip = function(p1): boolean
			-- upvalues: PresetChatStoreModule (copy)
			return PresetChatStoreModule.getIsEnabled(p1) and PresetChatStoreModule.getAccessLevel(p1) == "Enabled"
		end
	}
	local T = {}
	
	local function ensureTooltip(Key)
		-- upvalues: T (copy), CreateSignalFunction (upval), Flags (upval), CreateComputedFunction (upval)
		local Entry = T[Key]
		
		if Entry then
			return Entry
		else
			local Signal, Signal2 = CreateSignalFunction(Flags)
			local Data = {
				getEntry = Signal,
				setEntry = Signal2,
				getIsEligible = CreateComputedFunction(function(p1)
					-- upvalues: Signal (copy)
					return Signal(p1).isEligible
				end),
				getIsDismissed = CreateComputedFunction(function(p1)
					-- upvalues: Signal (copy)
					return Signal(p1).isDismissed
				end),
				getShouldShow = CreateComputedFunction(function(p1)
					-- upvalues: Signal (copy)
					return Signal(p1).shouldShow
				end)
			}
			T[Key] = Data
			
			return Data
		end
	end
	
	for _, Value in List do
		ensureTooltip(Value)
	end
	local function setField(p1, p2, p3)
		-- upvalues: ensureTooltip (copy)
		ensureTooltip(p1).setEntry(function(Tbl)
			-- upvalues: p2 (copy), p3 (copy)
			if Tbl[p2] == p3 then
				return Tbl
			else
				local Copy = table.clone(Tbl)
				Copy[p2] = p3
				
				return Copy
			end
		end)
	end
	
	local function isTooltipValid(p1, p2): boolean
		-- upvalues: Methods (copy), T (copy)
		local Method = Methods[p2]
		
		if Method ~= nil and not Method(p1) then
			return false
		end
		local Entry = T[p2]
		
		if Entry == nil then
			return false
		else
			local Entry1 = Entry.getEntry(p1)
			
			return Entry1.isEligible and not Entry1.isDismissed
		end
	end
	
	local Signal4, Signal2_3 = CreateSignalFunction(nil)
	
	return {
		getIsChatWindowOpen = Signal,
		setIsChatWindowOpen = Signal2,
		getIsChatInputBarVisible = Signal1,
		setIsChatInputBarVisible = Signal2_1,
		getIsScreenWideEnough = Computed,
		setIsGlobalChatAvailable = Signal2_2,
		getActiveTooltipKey = Signal4,
		getIsEligible = function(p1)
			-- upvalues: ensureTooltip (copy)
			return ensureTooltip(p1).getIsEligible
		end,
		setIsEligible = function(p1, p2)
			-- upvalues: ensureTooltip (copy)
			local Str = "isEligible"
			ensureTooltip(p1).setEntry(function(Tbl)
				-- upvalues: Str (copy), p2 (copy)
				if Tbl[Str] == p2 then
					return Tbl
				else
					local Copy = table.clone(Tbl)
					Copy[Str] = p2
					
					return Copy
				end
			end)
		end,
		getIsDismissed = function(p1)
			-- upvalues: ensureTooltip (copy)
			return ensureTooltip(p1).getIsDismissed
		end,
		setIsDismissed = function(p1, p2)
			-- upvalues: ensureTooltip (copy)
			local Str = "isDismissed"
			ensureTooltip(p1).setEntry(function(Tbl)
				-- upvalues: Str (copy), p2 (copy)
				if Tbl[Str] == p2 then
					return Tbl
				else
					local Copy = table.clone(Tbl)
					Copy[Str] = p2
					
					return Copy
				end
			end)
		end,
		getShouldShow = function(p1)
			-- upvalues: ensureTooltip (copy)
			return ensureTooltip(p1).getShouldShow
		end,
		setShouldShow = function(p1, p2)
			-- upvalues: ensureTooltip (copy)
			local Str = "shouldShow"
			ensureTooltip(p1).setEntry(function(Tbl)
				-- upvalues: Str (copy), p2 (copy)
				if Tbl[Str] == p2 then
					return Tbl
				else
					local Copy = table.clone(Tbl)
					Copy[Str] = p2
					
					return Copy
				end
			end)
		end,
		reportImpression = function(p1)
			-- upvalues: PromptsApiModule (upval)
			PromptsApiModule.reportImpression(p1)
		end,
		activeTooltipKeyEffect = CreateEffectFunction(function(p1)
			-- upvalues: Signal4 (copy), Methods (copy), T (copy), List (upval), Signal2_3 (copy)
			local SignalResult = Signal4(false)
			
			if SignalResult ~= nil then
				local Method = Methods[SignalResult]
				local NoIsDismissed = nil
				
				if Method == nil or Method(p1) then
					local Entry = T[SignalResult]
					
					if Entry == nil then
						NoIsDismissed = false
					else
						local Entry1 = Entry.getEntry(p1)
						NoIsDismissed = Entry1.isEligible and not Entry1.isDismissed
					end
				else
					NoIsDismissed = false
				end
				if NoIsDismissed then return end
			end
			for _, Value in List do
				local Method = Methods[Value]
				local NoIsDismissed = nil
				
				if Method == nil or Method(p1) then
					local Entry = T[Value]
					
					if Entry == nil then
						NoIsDismissed = false
					else
						local Entry2 = Entry.getEntry(p1)
						NoIsDismissed = Entry2.isEligible and not Entry2.isDismissed
					end
				else
					NoIsDismissed = false
				end
				if NoIsDismissed then
					if SignalResult ~= Value then
						Signal2_3(Value)
					end
					return
				end
			end
			if SignalResult ~= nil then
				Signal2_3(nil)
			end
		end)
	}
end