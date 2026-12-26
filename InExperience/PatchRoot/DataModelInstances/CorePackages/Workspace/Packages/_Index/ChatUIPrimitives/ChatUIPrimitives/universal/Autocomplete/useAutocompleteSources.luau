-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 14.8ms ]]

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local ReactModule = require(ChatUIPrimitives.Parent.React)
local _ = require(script.Parent.AutocompleteTypes)
local AssertUniqueSourceIdsModule = require(script.Parent.assertUniqueSourceIds)
local TextBoxRangeModule = require(script.Parent.textBoxRange)
local UseAutocompleteKeyboardNavigationModule = require(script.Parent.useAutocompleteKeyboardNavigation)
local FFlagExpChatAutocompleteRematchOnCursorMoveModule = require(ChatUIPrimitives.Flags.FFlagExpChatAutocompleteRematchOnCursorMove)
local FFlagExpChatComposerReportFocusAfterPickModule = require(ChatUIPrimitives.Flags.FFlagExpChatComposerReportFocusAfterPick)
local FFlagExpChatAutocompleteResyncKeyboardOnPickModule = require(ChatUIPrimitives.Flags.FFlagExpChatAutocompleteResyncKeyboardOnPick)
local Config = {
	activated = false,
	selectedIndex = 0,
	keyboardIndex = 0,
	sections = {},
	rows = {}
}

local function nextIndex(KeyCode, SelectedIndex: number, CountRows) --[[ Line: 53 | Recovered 2 calls inlined by the compiler ]]
	if KeyCode == Enum.KeyCode.Up then
		return if SelectedIndex <= 0 then 1 elseif SelectedIndex == 1 then CountRows else SelectedIndex - 1
	elseif KeyCode == Enum.KeyCode.Down then
		local NewSelectedIndex = SelectedIndex + 1
		
		return if CountRows < NewSelectedIndex then 1 else NewSelectedIndex
	else
		return nil
	end
end

local function indexSources(p1)
	-- upvalues: AssertUniqueSourceIdsModule (copy)
	local T = {}
	
	if p1 == nil then
		return T
	end
	AssertUniqueSourceIdsModule(p1.sources)
	
	for _, Source in p1.sources do
		T[Source.id] = Source
	end
	return T
end

local function releaseForWrite(TextBox): boolean --[[ Line: 84 | Recovered 2 calls inlined by the compiler ]]
	if TextBox:IsFocused() then
		TextBox:ReleaseFocus()
		
		return true
	else
		return false
	end
end

local function capResults(SearchResult, MaxResults) --[[ Line: 92 | Recovered 1 call inlined by the compiler ]]
	if #SearchResult <= MaxResults then
		return SearchResult
	end
	local T = {}
	
	for i = 1, MaxResults do
		T[i] = SearchResult[i]
	end
	return T
end

return function(p2, Current, p3, Current1)
	-- upvalues: ReactModule (copy), Config (copy), TextBoxRangeModule (copy), FFlagExpChatAutocompleteRematchOnCursorMoveModule (copy), FFlagExpChatComposerReportFocusAfterPickModule (copy), FFlagExpChatAutocompleteResyncKeyboardOnPickModule (copy), UseAutocompleteKeyboardNavigationModule (copy), AssertUniqueSourceIdsModule (copy), releaseForWrite (copy), capResults (copy), nextIndex (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(Config)
	local UseRefResult = ReactModule.useRef(UseStateResult)
	UseRefResult.current = UseStateResult
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseRefResult2 = ReactModule.useRef({})
	local UseRefResult3 = ReactModule.useRef(Current)
	local UseRefResult4 = ReactModule.useRef(0)
	local UseRefResult5 = ReactModule.useRef("")
	local UseRefResult6 = ReactModule.useRef(false)
	local UseRefResult7 = ReactModule.useRef(0)
	local UseRefResult8 = ReactModule.useRef(0)
	local UseRefResult9 = ReactModule.useRef(Current1)
	UseRefResult9.current = Current1
	
	local function reportRefocus(Current) --[[ Line: 128 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: UseRefResult9 (copy)
		local CurrentFunction: () -> () = UseRefResult9.current
		
		if CurrentFunction ~= nil and Current:IsFocused() then
			CurrentFunction()
		end
	end
	
	local function readCursor()
		-- upvalues: p2 (copy), TextBoxRangeModule (upval), UseRefResult4 (copy)
		local Current = p2.current
		
		if Current ~= nil then
			local Cursor = TextBoxRangeModule.readCursor(Current)
			
			if Cursor ~= nil then
				return Cursor
			end
		end
		return UseRefResult4.current
	end
	
	local function restoreFocus(p4, p5)
		-- upvalues: UseRefResult6 (copy), FFlagExpChatAutocompleteRematchOnCursorMoveModule (upval), UseRefResult7 (copy), p2 (copy), TextBoxRangeModule (upval), FFlagExpChatComposerReportFocusAfterPickModule (upval), FFlagExpChatAutocompleteResyncKeyboardOnPickModule (upval), UseRefResult9 (copy), reportRefocus (copy)
		task.defer(function()
			-- upvalues: UseRefResult6 (upval), FFlagExpChatAutocompleteRematchOnCursorMoveModule (upval), UseRefResult7 (upval), p2 (upval), p4 (copy), TextBoxRangeModule (upval), FFlagExpChatComposerReportFocusAfterPickModule (upval), FFlagExpChatAutocompleteResyncKeyboardOnPickModule (upval), p5 (copy), UseRefResult9 (upval), reportRefocus (upval)
			UseRefResult6.current = false
			
			if FFlagExpChatAutocompleteRematchOnCursorMoveModule then
				UseRefResult7.current = 0
			end
			local Current = p2.current
			
			if Current == nil then return end
			Current:CaptureFocus()
			
			if p4 ~= nil then
				TextBoxRangeModule.placeCursor(Current, p4)
			end
			if FFlagExpChatComposerReportFocusAfterPickModule or FFlagExpChatAutocompleteResyncKeyboardOnPickModule and p5 then
				reportRefocus(Current)
			end
		end)
	end
	
	local function commitRow(SelectedIndex): boolean
		-- upvalues: UseRefResult (copy), p2 (copy), UseRefResult6 (copy), FFlagExpChatAutocompleteRematchOnCursorMoveModule (upval), UseRefResult7 (copy), TextBoxRangeModule (upval), FFlagExpChatComposerReportFocusAfterPickModule (upval), FFlagExpChatAutocompleteResyncKeyboardOnPickModule (upval), UseRefResult9 (copy), UseRefResult2 (copy), UseRefResult4 (copy), UseStateResult2 (copy), Config (upval), UseRefResult1 (copy), releaseForWrite (upval)
		local Current = UseRefResult.current
		local Row = Current.rows[SelectedIndex]
		local Current1 = p2.current
		
		if Row == nil or Current1 == nil then
			UseRefResult6.current = true
			local v1 = nil
			local v2 = nil
			task.defer(function()
				-- upvalues: UseRefResult6 (upval), FFlagExpChatAutocompleteRematchOnCursorMoveModule (upval), UseRefResult7 (upval), p2 (upval), v1 (copy), TextBoxRangeModule (upval), FFlagExpChatComposerReportFocusAfterPickModule (upval), FFlagExpChatAutocompleteResyncKeyboardOnPickModule (upval), v2 (copy), UseRefResult9 (upval)
				UseRefResult6.current = false
				
				if FFlagExpChatAutocompleteRematchOnCursorMoveModule then
					UseRefResult7.current = 0
				end
				local Current = p2.current
				
				if Current == nil then return end
				Current:CaptureFocus()
				
				if v1 ~= nil then
					TextBoxRangeModule.placeCursor(Current, v1)
				end
				if FFlagExpChatComposerReportFocusAfterPickModule or FFlagExpChatAutocompleteResyncKeyboardOnPickModule and v2 then
					reportRefocus(Current)
				end
			end)
			
			return false
		end
		local Section = Current.sections[Row.sectionIndex]
		local CurrentEntry = UseRefResult2.current[Row.sourceId]
		
		if Section == nil or CurrentEntry == nil then
			UseRefResult6.current = true
			local v3 = nil
			local v4 = nil
			task.defer(function()
				-- upvalues: UseRefResult6 (upval), FFlagExpChatAutocompleteRematchOnCursorMoveModule (upval), UseRefResult7 (upval), p2 (upval), v3 (copy), TextBoxRangeModule (upval), FFlagExpChatComposerReportFocusAfterPickModule (upval), FFlagExpChatAutocompleteResyncKeyboardOnPickModule (upval), v4 (copy), UseRefResult9 (upval)
				UseRefResult6.current = false
				
				if FFlagExpChatAutocompleteRematchOnCursorMoveModule then
					UseRefResult7.current = 0
				end
				local Current = p2.current
				
				if Current == nil then return end
				Current:CaptureFocus()
				
				if v3 ~= nil then
					TextBoxRangeModule.placeCursor(Current, v3)
				end
				if FFlagExpChatComposerReportFocusAfterPickModule or FFlagExpChatAutocompleteResyncKeyboardOnPickModule and v4 then
					reportRefocus(Current)
				end
			end)
			
			return false
		end
		local v5 = CurrentEntry.select(Row.item)
		
		if v5 == nil then
			local Current2 = p2.current
			local Flag = false
			local Current3 = nil
			
			if Current2 == nil then
				Flag = true
			else
				local Cursor = TextBoxRangeModule.readCursor(Current2)
				
				if Cursor == nil then
					Flag = true
				else
					Current3 = Cursor
				end
			end
			if Flag then
				Current3 = UseRefResult4.current
			end
			local v6 = nil
			task.defer(function()
				-- upvalues: UseRefResult6 (upval), FFlagExpChatAutocompleteRematchOnCursorMoveModule (upval), UseRefResult7 (upval), p2 (upval), Current3 (copy), TextBoxRangeModule (upval), FFlagExpChatComposerReportFocusAfterPickModule (upval), FFlagExpChatAutocompleteResyncKeyboardOnPickModule (upval), v6 (copy), UseRefResult9 (upval)
				UseRefResult6.current = false
				
				if FFlagExpChatAutocompleteRematchOnCursorMoveModule then
					UseRefResult7.current = 0
				end
				local Current = p2.current
				
				if Current == nil then return end
				Current:CaptureFocus()
				
				if Current3 ~= nil then
					TextBoxRangeModule.placeCursor(Current, Current3)
				end
				if FFlagExpChatComposerReportFocusAfterPickModule or FFlagExpChatAutocompleteResyncKeyboardOnPickModule and v6 then
					reportRefocus(Current)
				end
			end)
			
			return true
		elseif v5.kind == "insert" then
			UseRefResult6.current = true
			local ReleaseForWriteResult = nil
			
			if FFlagExpChatAutocompleteResyncKeyboardOnPickModule then
				ReleaseForWriteResult = releaseForWrite(Current1)
			else
				ReleaseForWriteResult = nil
			end
			local SpliceResult, SpliceResult2 = TextBoxRangeModule.splice(Current1, Section.replaceStart, Section.replaceFinish, v5.text)
			
			if SpliceResult then
				UseStateResult2(Config)
			end
			task.defer(function()
				-- upvalues: UseRefResult6 (upval), FFlagExpChatAutocompleteRematchOnCursorMoveModule (upval), UseRefResult7 (upval), p2 (upval), SpliceResult2 (copy), TextBoxRangeModule (upval), FFlagExpChatComposerReportFocusAfterPickModule (upval), FFlagExpChatAutocompleteResyncKeyboardOnPickModule (upval), ReleaseForWriteResult (copy), UseRefResult9 (upval)
				UseRefResult6.current = false
				
				if FFlagExpChatAutocompleteRematchOnCursorMoveModule then
					UseRefResult7.current = 0
				end
				local Current = p2.current
				
				if Current == nil then return end
				Current:CaptureFocus()
				
				if SpliceResult2 ~= nil then
					TextBoxRangeModule.placeCursor(Current, SpliceResult2)
				end
				if FFlagExpChatComposerReportFocusAfterPickModule or FFlagExpChatAutocompleteResyncKeyboardOnPickModule and ReleaseForWriteResult then
					reportRefocus(Current)
				end
			end)
			
			return SpliceResult == true
		elseif v5.kind == "sendDraft" then
			local Current3 = UseRefResult1.current
			local OnAction = if Current3 == nil then nil else Current3.onAction
			
			if OnAction ~= nil and OnAction(v5) then
				UseRefResult6.current = true
				Current1.Text = ""
				UseStateResult2(Config)
				local A = 1
				local v7 = nil
				task.defer(function()
					-- upvalues: UseRefResult6 (upval), FFlagExpChatAutocompleteRematchOnCursorMoveModule (upval), UseRefResult7 (upval), p2 (upval), A (copy), TextBoxRangeModule (upval), FFlagExpChatComposerReportFocusAfterPickModule (upval), FFlagExpChatAutocompleteResyncKeyboardOnPickModule (upval), v7 (copy), UseRefResult9 (upval)
					UseRefResult6.current = false
					
					if FFlagExpChatAutocompleteRematchOnCursorMoveModule then
						UseRefResult7.current = 0
					end
					local Current = p2.current
					
					if Current == nil then return end
					Current:CaptureFocus()
					
					if A ~= nil then
						TextBoxRangeModule.placeCursor(Current, A)
					end
					if FFlagExpChatComposerReportFocusAfterPickModule or FFlagExpChatAutocompleteResyncKeyboardOnPickModule and v7 then
						reportRefocus(Current)
					end
				end)
				
				return true
			end
			local Current5 = p2.current
			local Flag2 = false
			local Current6 = nil
			
			if Current5 == nil then
				Flag2 = true
			else
				local Cursor = TextBoxRangeModule.readCursor(Current5)
				
				if Cursor == nil then
					Flag2 = true
				else
					Current6 = Cursor
				end
			end
			if Flag2 then
				Current6 = UseRefResult4.current
			end
			local v8 = nil
			task.defer(function()
				-- upvalues: UseRefResult6 (upval), FFlagExpChatAutocompleteRematchOnCursorMoveModule (upval), UseRefResult7 (upval), p2 (upval), Current6 (copy), TextBoxRangeModule (upval), FFlagExpChatComposerReportFocusAfterPickModule (upval), FFlagExpChatAutocompleteResyncKeyboardOnPickModule (upval), v8 (copy), UseRefResult9 (upval)
				UseRefResult6.current = false
				
				if FFlagExpChatAutocompleteRematchOnCursorMoveModule then
					UseRefResult7.current = 0
				end
				local Current = p2.current
				
				if Current == nil then return end
				Current:CaptureFocus()
				
				if Current6 ~= nil then
					TextBoxRangeModule.placeCursor(Current, Current6)
				end
				if FFlagExpChatComposerReportFocusAfterPickModule or FFlagExpChatAutocompleteResyncKeyboardOnPickModule and v8 then
					reportRefocus(Current)
				end
			end)
			
			return true
		else
			local Current4 = p2.current
			local Flag1 = false
			local Current2 = nil
			
			if Current4 == nil then
				Flag1 = true
			else
				local Cursor = TextBoxRangeModule.readCursor(Current4)
				
				if Cursor == nil then
					Flag1 = true
				else
					Current2 = Cursor
				end
			end
			if Flag1 then
				Current2 = UseRefResult4.current
			end
			local v9 = nil
			task.defer(function()
				-- upvalues: UseRefResult6 (upval), FFlagExpChatAutocompleteRematchOnCursorMoveModule (upval), UseRefResult7 (upval), p2 (upval), Current2 (copy), TextBoxRangeModule (upval), FFlagExpChatComposerReportFocusAfterPickModule (upval), FFlagExpChatAutocompleteResyncKeyboardOnPickModule (upval), v9 (copy), UseRefResult9 (upval)
				UseRefResult6.current = false
				
				if FFlagExpChatAutocompleteRematchOnCursorMoveModule then
					UseRefResult7.current = 0
				end
				local Current = p2.current
				
				if Current == nil then return end
				Current:CaptureFocus()
				
				if Current2 ~= nil then
					TextBoxRangeModule.placeCursor(Current, Current2)
				end
				if FFlagExpChatComposerReportFocusAfterPickModule or FFlagExpChatAutocompleteResyncKeyboardOnPickModule and v9 then
					reportRefocus(Current)
				end
			end)
			
			return true
		end
	end
	
	local UseResult = ReactModule.useCallback(function(Text)
		-- upvalues: UseRefResult6 (copy), UseRefResult1 (copy), UseRefResult (copy), UseStateResult2 (copy), Config (upval), p2 (copy), TextBoxRangeModule (upval), UseRefResult4 (copy), FFlagExpChatAutocompleteResyncKeyboardOnPickModule (upval), FFlagExpChatAutocompleteRematchOnCursorMoveModule (upval), UseRefResult7 (copy), FFlagExpChatComposerReportFocusAfterPickModule (upval), UseRefResult9 (copy), reportRefocus (copy), releaseForWrite (upval), capResults (upval)
		if UseRefResult6.current then return end
		local Current = UseRefResult1.current
		
		if Current == nil then return end
		if utf8.len(Text) ~= nil then
			local Current1 = p2.current
			local Flag = false
			local Current2 = nil
			
			if Current1 == nil then
				Flag = true
			else
				local Cursor = TextBoxRangeModule.readCursor(Current1)
				
				if Cursor == nil then
					Flag = true
				else
					Current2 = Cursor
				end
			end
			if Flag then
				Current2 = UseRefResult4.current
			end
			local Current3 = p2.current
			
			if Current3 ~= nil then
				local SpliceResult2 = nil
				local ReleaseForWriteResult = nil
				for _, Source in Current.sources do
					if Source.matchCompletion ~= nil then
						local MatchCompletionResult = Source.matchCompletion(Text, Current2)
						
						if MatchCompletionResult ~= nil then
							UseRefResult6.current = true
							
							if FFlagExpChatAutocompleteResyncKeyboardOnPickModule then
								ReleaseForWriteResult = releaseForWrite(Current3)
							else
								ReleaseForWriteResult = nil
							end
							local SpliceResult
							SpliceResult, SpliceResult2 = TextBoxRangeModule.splice(Current3, MatchCompletionResult.replaceStart, MatchCompletionResult.replaceFinish, MatchCompletionResult.replacement)
							
							if SpliceResult then
								if UseRefResult.current.activated then
									UseStateResult2(Config)
								end
								task.defer(function()
									-- upvalues: UseRefResult6 (upval), FFlagExpChatAutocompleteRematchOnCursorMoveModule (upval), UseRefResult7 (upval), p2 (upval), SpliceResult2 (copy), TextBoxRangeModule (upval), FFlagExpChatComposerReportFocusAfterPickModule (upval), FFlagExpChatAutocompleteResyncKeyboardOnPickModule (upval), ReleaseForWriteResult (copy), UseRefResult9 (upval)
									UseRefResult6.current = false
									
									if FFlagExpChatAutocompleteRematchOnCursorMoveModule then
										UseRefResult7.current = 0
									end
									local Current = p2.current
									
									if Current == nil then return end
									Current:CaptureFocus()
									
									if SpliceResult2 ~= nil then
										TextBoxRangeModule.placeCursor(Current, SpliceResult2)
									end
									if FFlagExpChatComposerReportFocusAfterPickModule or FFlagExpChatAutocompleteResyncKeyboardOnPickModule and ReleaseForWriteResult then
										reportRefocus(Current)
									end
								end)
								
								return
							else
								UseRefResult6.current = false
								
								if ReleaseForWriteResult then
									Current3:CaptureFocus()
									reportRefocus(Current3)
								end
							end
						end
					end
				end
			end
			local Sections = {}
			local Rows = {}
			
			for _, Source in Current.sources do
				local MatchTriggerResult = Source.matchTrigger(Text, Current2)
				
				if MatchTriggerResult ~= nil then
					local MaxResults = if Source.maxResults == nil then 20 else Source.maxResults
					local SearchResult = Source.search(MatchTriggerResult.query)
					local CapResultsResult = capResults(SearchResult, MaxResults)
					if #CapResultsResult > 0 then
						table.insert(Sections, {
							sourceId = Source.id,
							results = CapResultsResult,
							replaceStart = MatchTriggerResult.replaceStart,
							replaceFinish = MatchTriggerResult.replaceFinish
						})
						local CountSections = #Sections
						
						for RowIndex, Item in CapResultsResult do
							table.insert(Rows, {
								sourceId = Source.id,
								item = Item,
								sectionIndex = CountSections,
								rowIndex = RowIndex
							})
						end
					end
				end
			end
			if #Rows > 0 then
				UseStateResult2({
					activated = true,
					selectedIndex = 0,
					keyboardIndex = 0,
					sections = Sections,
					rows = Rows
				})
				
				return
			end
			if UseRefResult.current.activated then
				UseStateResult2(Config)
			end
		elseif UseRefResult.current.activated then
			UseStateResult2(Config)
		end
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: p2 (copy), Current (copy), TextBoxRangeModule (upval), UseRefResult4 (copy), FFlagExpChatAutocompleteRematchOnCursorMoveModule (upval), UseRefResult7 (copy), UseRefResult5 (copy), UseRefResult8 (copy), UseResult (copy)
		local Current1 = p2.current
		
		if Current1 == nil or Current == nil then return end
		local Connection = Current1:GetPropertyChangedSignal("CursorPosition"):Connect(function()
			-- upvalues: TextBoxRangeModule (upval), Current1 (copy), UseRefResult4 (upval), FFlagExpChatAutocompleteRematchOnCursorMoveModule (upval), UseRefResult7 (upval), UseRefResult5 (upval), UseRefResult8 (upval), UseResult (upval)
			local Cursor = TextBoxRangeModule.readCursor(Current1)
			
			if Cursor ~= nil then
				UseRefResult4.current = Cursor
				
				if FFlagExpChatAutocompleteRematchOnCursorMoveModule and os.clock() <= UseRefResult7.current then
					UseRefResult7.current = 0
					
					if Current1:IsFocused() and Current1.Text == UseRefResult5.current and Cursor ~= UseRefResult8.current then
						UseResult(Current1.Text)
					end
				end
			end
		end)
		
		return function()
			-- upvalues: Connection (copy)
			Connection:Disconnect()
		end
	end, { p2.current, Current })
	local UseResult1 = ReactModule.useCallback(function(KeyCode)
		-- upvalues: UseRefResult (copy), UseStateResult2 (copy), Config (upval), FFlagExpChatAutocompleteRematchOnCursorMoveModule (upval), UseRefResult7 (copy), p2 (copy), UseRefResult4 (copy), TextBoxRangeModule (upval), FFlagExpChatComposerReportFocusAfterPickModule (upval), UseRefResult9 (copy), reportRefocus (copy), nextIndex (upval)
		local Current = UseRefResult.current
		
		if not Current.activated or #Current.rows == 0 then return end
		if KeyCode == Enum.KeyCode.Escape then
			UseStateResult2(Config)
			
			if FFlagExpChatAutocompleteRematchOnCursorMoveModule then
				UseRefResult7.current = 0
			end
			local Current1 = p2.current
			local Current11 = UseRefResult4.current
			task.defer(function()
				-- upvalues: Current1 (copy), TextBoxRangeModule (upval), Current11 (copy), FFlagExpChatComposerReportFocusAfterPickModule (upval), UseRefResult9 (upval), reportRefocus (upval)
				if Current1 then
					Current1:CaptureFocus()
					TextBoxRangeModule.placeCursor(Current1, Current11)
					
					if FFlagExpChatComposerReportFocusAfterPickModule then
						reportRefocus(Current1)
					end
				end
			end)
		else
			local SelectedIndex: number = Current.selectedIndex
			local CountRows = #Current.rows
			local NextIndexResult = nextIndex(KeyCode, SelectedIndex, CountRows)
			if NextIndexResult ~= nil then
				UseStateResult2(function(p4)
					-- upvalues: KeyCode (copy), nextIndex (upval)
					local SelectedIndex: number = p4.selectedIndex
					local CountRows = #p4.rows
					local NextIndexResult = nextIndex(KeyCode, SelectedIndex, CountRows)
					return if NextIndexResult == nil then p4 else {
						activated = p4.activated,
						sections = p4.sections,
						rows = p4.rows,
						selectedIndex = NextIndexResult,
						keyboardIndex = NextIndexResult
					}
				end)
			end
		end
	end, {})
	UseAutocompleteKeyboardNavigationModule(UseStateResult.activated and #UseStateResult.rows > 0, if Current == nil then nil else UseResult1, p3)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult1 (copy), UseResult (copy), UseRefResult5 (copy), p2 (copy), UseStateResult2 (copy), Config (upval)
		local Current = UseRefResult1.current
		
		if Current == nil then return end
		local Flag = false
		local SubscribeResults = {}
		
		for _, Source in Current.sources do
			if Source.subscribe ~= nil then
				table.insert(SubscribeResults, (Source.subscribe(function()
					-- upvalues: Flag (ref), UseResult (upval), UseRefResult5 (upval)
					if not Flag then
						UseResult(UseRefResult5.current)
					end
				end)))
			end
		end
		local Current1 = p2.current
		local Current11 = if Current1 == nil then UseRefResult5.current else Current1.Text
		UseRefResult5.current = Current11
		UseResult(Current11)
		
		return function()
			-- upvalues: Flag (ref), SubscribeResults (copy), UseStateResult2 (upval), Config (upval)
			Flag = true
			
			for _, SubscribeResult in SubscribeResults do
				SubscribeResult()
			end
			UseStateResult2(Config)
		end
	end, { Current, UseResult })
	local UseResult2 = ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult5 (copy), FFlagExpChatAutocompleteRematchOnCursorMoveModule (upval), UseRefResult6 (copy), UseRefResult7 (copy), UseRefResult8 (copy), p2 (copy), TextBoxRangeModule (upval), UseRefResult4 (copy), UseResult (copy)
		UseRefResult5.current = Current
		
		if FFlagExpChatAutocompleteRematchOnCursorMoveModule and not UseRefResult6.current then
			UseRefResult7.current = os.clock() + 0.5
			local Current1 = p2.current
			local Flag = false
			local Current2 = nil
			
			if Current1 == nil then
				Flag = true
			else
				local Cursor = TextBoxRangeModule.readCursor(Current1)
				
				if Cursor == nil then
					Flag = true
				else
					Current2 = Cursor
				end
			end
			if Flag then
				Current2 = UseRefResult4.current
			end
			UseRefResult8.current = Current2
		end
		UseResult(Current)
	end, { UseResult })
	local UseResult3 = ReactModule.useCallback(function(p4)
		-- upvalues: commitRow (copy)
		commitRow(p4)
	end, {})
	local UseResult4 = ReactModule.useCallback(function(_, p4)
		-- upvalues: UseRefResult (copy), commitRow (copy)
		if p4 then
			local Current = UseRefResult.current
			
			return if Current.activated and #Current.rows ~= 0 and not (Current.selectedIndex < 1) then commitRow(Current.selectedIndex) else false
		else
			return false
		end
	end, {})
	local UseResult5 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy), Config (upval)
		UseStateResult2(Config)
	end, {})
	local UseResult6 = ReactModule.useCallback(function(Value)
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(function(p4)
			-- upvalues: Value (copy)
			return {
				activated = p4.activated,
				sections = p4.sections,
				rows = p4.rows,
				selectedIndex = math.clamp(Value, 1, (math.max(1, #p4.rows))),
				keyboardIndex = p4.keyboardIndex
			}
		end)
	end, {})
	local UseResult7 = ReactModule.useCallback(function(p4, p5)
		-- upvalues: UseRefResult2 (copy)
		local CurrentEntry = UseRefResult2.current[p4.sourceId]
		
		if CurrentEntry == nil then
			return nil
		else
			return CurrentEntry.renderEntry(p4.item, p5)
		end
	end, {})
	local Current2 = {}
	
	if Current ~= nil then
		AssertUniqueSourceIdsModule(Current.sources)
		
		for _, Source in Current.sources do
			Current2[Source.id] = Source
		end
	end
	if UseRefResult3.current ~= Current then
		UseRefResult3.current = Current
		
		if UseStateResult.activated then
			UseStateResult2(Config)
		end
	end
	UseRefResult1.current = Current
	UseRefResult2.current = Current2
	
	return {
		isOpen = UseStateResult.activated and #UseStateResult.rows > 0,
		results = UseStateResult.rows,
		selectedIndex = UseStateResult.selectedIndex,
		keyboardIndex = UseStateResult.keyboardIndex,
		renderEntry = UseResult7,
		onTextChanged = UseResult2,
		setSelectedIndex = UseResult6,
		commitSelection = UseResult3,
		interceptSend = UseResult4,
		dismiss = UseResult5
	}
end