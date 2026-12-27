local ContextActionService = game:GetService("ContextActionService")
local UserInputService = game:GetService("UserInputService")
local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local InternalProvidersModule = require(script.Parent.internalProviders)
local FFlagExpChatAutocompleteOptimization = require(Parent.SharedFlags).FFlagExpChatAutocompleteOptimization
local FFlagExpChatAutocompleteLazyBuildModule = require(ChatUIPrimitives.Flags.FFlagExpChatAutocompleteLazyBuild)
local FFlagExpChatMemoizeAutocompleteCallbackModule = require(ChatUIPrimitives.Flags.FFlagExpChatMemoizeAutocompleteCallback)
local FFlagExpChatAutocompleteResyncKeyboardOnPickModule = require(ChatUIPrimitives.Flags.FFlagExpChatAutocompleteResyncKeyboardOnPick)
local FFlagExpChatLegacyAutocompleteReportFocusAfterPickModule = require(ChatUIPrimitives.Flags.FFlagExpChatLegacyAutocompleteReportFocusAfterPick)
local config = {
	activated = false,
	selectedIndex = 0,
	keyboardIndex = 0,
	currentMatch = nil,
	results = {}
}

local function _(p1, p2: number, p3: number, Text): number
	local Text1: string = p1.Text
	p1.Text = string.sub(Text1, 1, p2 - 1) .. Text .. string.sub(Text1, p3 + 1)
	local CursorPosition = p2 + #Text
	p1.CursorPosition = CursorPosition
	
	return CursorPosition
end

local _ = function(TextBox): boolean
	if TextBox == nil or not TextBox:IsFocused() then
		return false
	else
		TextBox:ReleaseFocus()
		
		return true
	end
end

return function(p1, p2, Current)
	-- upvalues: ReactModule (copy), FFlagExpChatAutocompleteOptimization (copy), FFlagExpChatAutocompleteLazyBuildModule (copy), InternalProvidersModule (copy), config (copy), FFlagExpChatLegacyAutocompleteReportFocusAfterPickModule (copy), FFlagExpChatAutocompleteResyncKeyboardOnPickModule (copy), FFlagExpChatMemoizeAutocompleteCallbackModule (copy), UserInputService (copy), ContextActionService (copy), CryoModule (copy)
	local Commands = if p2 then p2.commands else nil
	local Current1: boolean = if p2 and p2.emojis then true else false
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Commands (copy), Current1 (copy), FFlagExpChatAutocompleteOptimization (upval), FFlagExpChatAutocompleteLazyBuildModule (upval), InternalProvidersModule (upval)
		return if Commands or Current1 then if FFlagExpChatAutocompleteOptimization then {
			emoji = if Current1 and not FFlagExpChatAutocompleteLazyBuildModule then InternalProvidersModule.getEmojiStructure() else nil,
			command = if Commands then InternalProvidersModule.buildCommandTrie(Commands) else nil
		} else InternalProvidersModule.buildTrie(Commands, Current1) else nil
	end, { Commands or false, Current1 })
	local UseStateResult, UseStateResult2 = ReactModule.useState(config)
	local UseRefResult = ReactModule.useRef(0)
	local UseRefResult1 = ReactModule.useRef(false)
	local UseRefResult2 = ReactModule.useRef(UseStateResult)
	UseRefResult2.current = UseStateResult
	local UseRefResult3 = ReactModule.useRef(UseMemoResult)
	UseRefResult3.current = UseMemoResult
	local UseRefResult4 = ReactModule.useRef(Current1)
	UseRefResult4.current = Current1
	local UseRefResult5 = if FFlagExpChatLegacyAutocompleteReportFocusAfterPickModule or FFlagExpChatAutocompleteResyncKeyboardOnPickModule then ReactModule.useRef(Current) else nil
	
	if UseRefResult5 ~= nil then
		UseRefResult5.current = Current
	end
	local function _(TextBox)
		-- upvalues: UseRefResult5 (copy)
		local Current: () -> () = if UseRefResult5 == nil then nil else UseRefResult5.current
		
		if Current ~= nil and TextBox:IsFocused() then
			Current()
		end
	end
	
	local _ = function(TextBox, p3, CursorPosition)
		-- upvalues: FFlagExpChatLegacyAutocompleteReportFocusAfterPickModule (upval), UseRefResult5 (copy)
		TextBox:CaptureFocus()
		
		if p3 and CursorPosition ~= nil then
			TextBox.CursorPosition = CursorPosition
		end
		if p3 or FFlagExpChatLegacyAutocompleteReportFocusAfterPickModule then
			local Current: () -> () = if UseRefResult5 == nil then nil else UseRefResult5.current
			
			if Current ~= nil and TextBox:IsFocused() then
				Current()
			end
		end
	end
	
	local Text = "ChatAutocompleteSink_" .. tostring(p1)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), p2 (copy), UseRefResult (copy)
		local Current = p1.current
		
		if not Current or not p2 then return end
		local Connection = Current:GetPropertyChangedSignal("CursorPosition"):Connect(function()
			-- upvalues: Current (copy), UseRefResult (upval)
			local CursorPosition: number = Current.CursorPosition
			
			if CursorPosition >= 0 then
				UseRefResult.current = CursorPosition
			end
		end)
		
		return function()
			-- upvalues: Connection (copy)
			Connection:Disconnect()
		end
	end, { p1.current, p2 })
	
	local function spliceResultImpl(p3): number?
		-- upvalues: UseRefResult2 (copy), p1 (copy), InternalProvidersModule (upval), UseStateResult2 (copy), config (upval)
		local Current = UseRefResult2.current
		local Result = Current.results[p3]
		local Current1 = p1.current
		local CurrentMatch = Current.currentMatch
		
		if Result and Current1 and CurrentMatch then
			local ReplaceStart: number = CurrentMatch.replaceStart
			local FormatReplacementResult = InternalProvidersModule.formatReplacement(Result)
			local Text: string = Current1.Text
			Current1.Text = string.sub(Text, 1, ReplaceStart - 1) .. FormatReplacementResult .. string.sub(Text, CurrentMatch.replaceFinish + 1)
			local NewReplaceStart = ReplaceStart + #FormatReplacementResult
			Current1.CursorPosition = NewReplaceStart
			UseStateResult2(config)
			
			return NewReplaceStart
		else
			return nil
		end
	end
	
	local UseResult = if FFlagExpChatMemoizeAutocompleteCallbackModule then ReactModule.useCallback(spliceResultImpl, { p1 }) else spliceResultImpl
	
	local function commitSelectionImpl(p3)
		-- upvalues: UseRefResult1 (copy), FFlagExpChatAutocompleteResyncKeyboardOnPickModule (upval), p1 (copy), UseResult (copy), FFlagExpChatLegacyAutocompleteReportFocusAfterPickModule (upval), UseRefResult5 (copy)
		UseRefResult1.current = true
		
		if not FFlagExpChatAutocompleteResyncKeyboardOnPickModule then
			UseResult(p3)
			task.defer(function()
				-- upvalues: UseRefResult1 (upval), p1 (upval), FFlagExpChatLegacyAutocompleteReportFocusAfterPickModule (upval), UseRefResult5 (upval)
				UseRefResult1.current = false
				local Current = p1.current
				
				if Current then
					Current:CaptureFocus()
					
					if FFlagExpChatLegacyAutocompleteReportFocusAfterPickModule then
						local Current1: () -> () = if UseRefResult5 == nil then nil else UseRefResult5.current
						
						if Current1 ~= nil and Current:IsFocused() then
							Current1()
						end
					end
				end
			end)
			
			return
		end
		local Current = p1.current
		local Flag = nil
		
		if Current == nil or not Current:IsFocused() then
			Flag = false
		else
			Current:ReleaseFocus()
			Flag = true
		end
		local UseResultResult = UseResult(p3)
		task.defer(function()
			-- upvalues: UseRefResult1 (upval), p1 (upval), Flag (copy), UseResultResult (copy), FFlagExpChatLegacyAutocompleteReportFocusAfterPickModule (upval), UseRefResult5 (upval)
			UseRefResult1.current = false
			local Current = p1.current
			
			if Current then
				Current:CaptureFocus()
				
				if Flag and UseResultResult ~= nil then
					Current.CursorPosition = UseResultResult
				end
				if Flag or FFlagExpChatLegacyAutocompleteReportFocusAfterPickModule then
					local Current1: () -> () = if UseRefResult5 == nil then nil else UseRefResult5.current
					
					if Current1 ~= nil and Current:IsFocused() then
						Current1()
					end
				end
			end
		end)
	end
	
	local UseResult1 = if FFlagExpChatMemoizeAutocompleteCallbackModule then ReactModule.useCallback(commitSelectionImpl, { UseResult, p1 }) else commitSelectionImpl
	ReactModule.useEffect(function()
		-- upvalues: p2 (copy), UserInputService (upval), UseRefResult2 (copy), UseStateResult2 (copy), config (upval), p1 (copy), UseRefResult (copy), FFlagExpChatLegacyAutocompleteReportFocusAfterPickModule (upval), UseRefResult5 (copy)
		if not p2 then return end
		local InputBeganConnection = UserInputService.InputBegan:Connect(function(Input)
			-- upvalues: UseRefResult2 (upval), UseStateResult2 (upval), config (upval), p1 (upval), UseRefResult (upval), FFlagExpChatLegacyAutocompleteReportFocusAfterPickModule (upval), UseRefResult5 (upval)
			local Current = UseRefResult2.current
			
			if not Current.activated or #Current.results == 0 then return end
			if Input.KeyCode == Enum.KeyCode.Up then
				UseStateResult2(function(p3)
					local CountResults: number = if p3.selectedIndex <= 0 then 1 elseif p3.selectedIndex == 1 then #p3.results else p3.selectedIndex - 1
					
					return {
						activated = p3.activated,
						results = p3.results,
						selectedIndex = CountResults,
						keyboardIndex = CountResults,
						currentMatch = p3.currentMatch
					}
				end)
				
				return
			end
			if Input.KeyCode == Enum.KeyCode.Down then
				UseStateResult2(function(p3)
					local NewSelectedIndex = p3.selectedIndex + 1
					
					if #p3.results < NewSelectedIndex then
						NewSelectedIndex = 1
					end
					return {
						activated = p3.activated,
						results = p3.results,
						selectedIndex = NewSelectedIndex,
						keyboardIndex = NewSelectedIndex,
						currentMatch = p3.currentMatch
					}
				end)
				
				return
			end
			if Input.KeyCode == Enum.KeyCode.Escape then
				UseStateResult2(config)
				local Current1 = p1.current
				task.defer(function()
					-- upvalues: Current1 (copy), UseRefResult (upval), FFlagExpChatLegacyAutocompleteReportFocusAfterPickModule (upval), UseRefResult5 (upval)
					if Current1 then
						Current1:CaptureFocus()
						Current1.CursorPosition = UseRefResult.current
						
						if FFlagExpChatLegacyAutocompleteReportFocusAfterPickModule then
							local Current1: () -> () = if UseRefResult5 == nil then nil else UseRefResult5.current
							
							if Current1 ~= nil and Current1:IsFocused() then
								Current1()
							end
						end
					end
				end)
			end
		end)
		
		return function()
			-- upvalues: InputBeganConnection (copy)
			InputBeganConnection:Disconnect()
		end
	end, { p2 })
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult (copy), ContextActionService (upval), Text (copy)
		if not UseStateResult.activated or #UseStateResult.results == 0 then return end
		ContextActionService:BindCoreAction(Text, function()
			return Enum.ContextActionResult.Sink
		end, false, Enum.KeyCode.Up, Enum.KeyCode.Down, Enum.KeyCode.Escape)
		
		return function()
			-- upvalues: ContextActionService (upval), Text (upval)
			ContextActionService:UnbindCoreAction(Text)
		end
	end, { UseStateResult.activated, #UseStateResult.results })
	
	return {
		isOpen = UseStateResult.activated and #UseStateResult.results > 0,
		results = UseStateResult.results,
		selectedIndex = UseStateResult.selectedIndex,
		keyboardIndex = UseStateResult.keyboardIndex,
		renderEntry = InternalProvidersModule.renderEntry,
		onTextChanged = ReactModule.useCallback(function(p3)
			-- upvalues: UseRefResult1 (copy), UseRefResult3 (copy), p1 (copy), UseRefResult (copy), UseRefResult4 (copy), InternalProvidersModule (upval), FFlagExpChatAutocompleteResyncKeyboardOnPickModule (upval), FFlagExpChatLegacyAutocompleteReportFocusAfterPickModule (upval), UseRefResult5 (copy), UseRefResult2 (copy), UseStateResult2 (copy), config (upval), FFlagExpChatAutocompleteOptimization (upval), FFlagExpChatAutocompleteLazyBuildModule (upval), CryoModule (upval)
			if UseRefResult1.current then return end
			local Current = UseRefResult3.current
			
			if not Current then return end
			local Current1 = p1.current
			local CursorPosition = if Current1 and Current1.CursorPosition >= 0 then Current1.CursorPosition else UseRefResult.current
			
			if UseRefResult4.current and Current1 then
				local MatchColonCompletionResult = InternalProvidersModule.matchColonCompletion(p3, CursorPosition)
				
				if MatchColonCompletionResult and FFlagExpChatAutocompleteResyncKeyboardOnPickModule then
					UseRefResult1.current = true
					local Flag = nil
					
					if Current1 == nil or not Current1:IsFocused() then
						Flag = false
					else
						Current1:ReleaseFocus()
						Flag = true
					end
					local ReplaceStart: number = MatchColonCompletionResult.replaceStart
					local Replacement = MatchColonCompletionResult.replacement
					local Text: string = Current1.Text
					Current1.Text = string.sub(Text, 1, ReplaceStart - 1) .. Replacement .. string.sub(Text, MatchColonCompletionResult.replaceFinish + 1)
					local NewReplaceStart = ReplaceStart + #Replacement
					Current1.CursorPosition = NewReplaceStart
					task.defer(function()
						-- upvalues: UseRefResult1 (upval), p1 (upval), Flag (copy), NewReplaceStart (copy), FFlagExpChatLegacyAutocompleteReportFocusAfterPickModule (upval), UseRefResult5 (upval)
						UseRefResult1.current = false
						local Current = p1.current
						
						if Current then
							Current:CaptureFocus()
							
							if Flag and NewReplaceStart ~= nil then
								Current.CursorPosition = NewReplaceStart
							end
							if Flag or FFlagExpChatLegacyAutocompleteReportFocusAfterPickModule then
								local Current1: () -> () = if UseRefResult5 == nil then nil else UseRefResult5.current
								
								if Current1 ~= nil and Current:IsFocused() then
									Current1()
								end
							end
						end
					end)
					
					if UseRefResult2.current.activated then
						UseStateResult2(config)
					end
					return
				elseif MatchColonCompletionResult then
					UseRefResult1.current = true
					local ReplaceStart: number = MatchColonCompletionResult.replaceStart
					local Replacement = MatchColonCompletionResult.replacement
					local Text: string = Current1.Text
					Current1.Text = string.sub(Text, 1, ReplaceStart - 1) .. Replacement .. string.sub(Text, MatchColonCompletionResult.replaceFinish + 1)
					Current1.CursorPosition = ReplaceStart + #Replacement
					task.defer(function()
						-- upvalues: UseRefResult1 (upval), p1 (upval), FFlagExpChatLegacyAutocompleteReportFocusAfterPickModule (upval), UseRefResult5 (upval)
						UseRefResult1.current = false
						local Current = p1.current
						
						if Current then
							Current:CaptureFocus()
							
							if FFlagExpChatLegacyAutocompleteReportFocusAfterPickModule then
								local Current1: () -> () = if UseRefResult5 == nil then nil else UseRefResult5.current
								
								if Current1 ~= nil and Current:IsFocused() then
									Current1()
								end
							end
						end
					end)
					
					if UseRefResult2.current.activated then
						UseStateResult2(config)
					end
					return
				end
			end
			local MatchTriggerResult = InternalProvidersModule.matchTrigger(p3, CursorPosition)
			
			if MatchTriggerResult then
				if FFlagExpChatAutocompleteOptimization and FFlagExpChatAutocompleteLazyBuildModule and UseRefResult4.current and not Current.emoji and string.sub(MatchTriggerResult.query, 1, 1) == ":" then
					Current.emoji = InternalProvidersModule.getEmojiStructure()
				end
				local SearchStructuresResult = if FFlagExpChatAutocompleteOptimization then InternalProvidersModule.searchStructures(Current, MatchTriggerResult.query) else InternalProvidersModule.search(Current, MatchTriggerResult.query)
				
				if #SearchStructuresResult > 20 then
					SearchStructuresResult = CryoModule.List.getRange(SearchStructuresResult, 1, 20)
				end
				UseStateResult2({
					selectedIndex = 0,
					keyboardIndex = 0,
					activated = #SearchStructuresResult > 0,
					results = SearchStructuresResult,
					currentMatch = MatchTriggerResult
				})
				
				return
			elseif UseRefResult2.current.activated then
				UseStateResult2(config)
			end
		end, {}),
		setSelectedIndex = ReactModule.useCallback(function(Value)
			-- upvalues: UseStateResult2 (copy)
			UseStateResult2(function(p3)
				-- upvalues: Value (copy)
				return {
					activated = p3.activated,
					results = p3.results,
					selectedIndex = math.clamp(Value, 1, (math.max(1, #p3.results))),
					keyboardIndex = p3.keyboardIndex,
					currentMatch = p3.currentMatch
				}
			end)
		end, {}),
		commitSelection = UseResult1,
		interceptSend = ReactModule.useCallback(function(TextBox, p3): boolean
			-- upvalues: UseRefResult2 (copy), UseRefResult1 (copy), UseResult (copy), FFlagExpChatLegacyAutocompleteReportFocusAfterPickModule (upval), UseRefResult5 (copy)
			if not p3 then
				return false
			end
			local Current = UseRefResult2.current
			
			if not Current.activated or #Current.results == 0 then
				return false
			elseif Current.selectedIndex < 1 then
				return false
			else
				UseRefResult1.current = true
				UseResult(Current.selectedIndex)
				task.defer(function()
					-- upvalues: UseRefResult1 (upval), TextBox (copy), FFlagExpChatLegacyAutocompleteReportFocusAfterPickModule (upval), UseRefResult5 (upval)
					UseRefResult1.current = false
					
					if TextBox then
						TextBox:CaptureFocus()
						
						if FFlagExpChatLegacyAutocompleteReportFocusAfterPickModule then
							local Current: () -> () = if UseRefResult5 == nil then nil else UseRefResult5.current
							
							if Current ~= nil and TextBox:IsFocused() then
								Current()
							end
						end
					end
				end)
				
				return true
			end
		end, {
			if FFlagExpChatMemoizeAutocompleteCallbackModule then UseResult else nil
		}),
		dismiss = ReactModule.useCallback(function()
			-- upvalues: UseStateResult2 (copy), config (upval)
			UseStateResult2(config)
		end, {})
	}
end