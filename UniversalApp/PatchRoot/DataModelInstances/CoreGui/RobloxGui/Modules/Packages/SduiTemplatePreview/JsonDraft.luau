local HttpService = game:GetService("HttpService")
local SignalsModule = require(script:FindFirstAncestor("SduiTemplatePreview").Parent.Signals)

local function prettyJson(Text: string): string
	local Buffer = table.create(#Text * 2)
	local Count = 0
	local Flag = false
	local Flag1 = false
	
	local function _()
		-- upvalues: Buffer (copy), Count (ref)
		table.insert(Buffer, "\n" .. string.rep("  ", Count))
	end
	
	for i = 1, #Text do
		local Segment = string.sub(Text, i, i)
		
		if Flag then
			table.insert(Buffer, Segment)
			
			if Flag1 then
				Flag1 = false
			elseif Segment == "\\" then
				Flag1 = true
			elseif Segment == "\"" then
				Flag = false
			end
		else
			if Segment == "\"" then
				Flag = true
				table.insert(Buffer, Segment)
			elseif Segment == "{" or Segment == "[" then
				table.insert(Buffer, Segment)
				local Segment1 = string.sub(Text, i + 1, i + 1)
				
				if Segment1 ~= "}" and Segment1 ~= "]" then
					Count += 1
					table.insert(Buffer, "\n" .. string.rep("  ", Count))
				end
			elseif Segment == "}" or Segment == "]" then
				local Segment2 = string.sub(Text, i - 1, i - 1)
				
				if Segment2 ~= "{" and Segment2 ~= "[" then
					Count -= 1
					table.insert(Buffer, "\n" .. string.rep("  ", Count))
				end
				table.insert(Buffer, Segment)
			elseif Segment == "," then
				table.insert(Buffer, Segment)
				table.insert(Buffer, "\n" .. string.rep("  ", Count))
			elseif Segment == ":" then
				table.insert(Buffer, ": ")
			else
				table.insert(Buffer, Segment)
			end
		end
	end
	return table.concat(Buffer)
end

return table.freeze({
	encodeJson = function(p1, p2)
		-- upvalues: HttpService (copy), prettyJson (copy)
		if p1 == nil then
			return ""
		else
			local Success, Result = pcall(HttpService.JSONEncode, HttpService, p1)
			
			return if Success and (Result == "[]" or Result == "{}") then p2 or "{}" elseif Success then prettyJson(Result) else `<unencodable: {Result}>`
		end
	end,
	create = function(p1)
		-- upvalues: SignalsModule (copy), HttpService (copy), prettyJson (copy)
		local Computed = SignalsModule.createComputed(function(p2)
			-- upvalues: p1 (copy), HttpService (upval), prettyJson (upval)
			local ValueResult = p1.value(p2)
			local EmptyText = p1.emptyText
			
			if ValueResult == nil then
				return ""
			else
				local Success, Result = pcall(HttpService.JSONEncode, HttpService, ValueResult)
				
				return if Success and (Result == "[]" or Result == "{}") then EmptyText or "{}" elseif Success then prettyJson(Result) else `<unencodable: {Result}>`
			end
		end)
		local Signal, Signal2 = SignalsModule.createSignal(nil)
		
		local function _(p2)
			-- upvalues: Signal (copy), p1 (copy)
			local SignalResult = Signal(p2)
			
			return if SignalResult == nil or SignalResult.committed ~= p1.value(p2) then nil else SignalResult
		end
		
		local Computed1 = SignalsModule.createComputed(function(p2)
			-- upvalues: Signal (copy), p1 (copy), Computed (copy)
			local SignalResult = Signal(p2)
			local SignalResult1 = if SignalResult == nil or SignalResult.committed ~= p1.value(p2) then nil else SignalResult
			
			return if SignalResult1 == nil then Computed(p2) else SignalResult1.text
		end)
		
		local _ = function()
			-- upvalues: Signal (copy), p1 (copy), Computed (copy)
			local SignalResult = Signal(false)
			local SignalResult1 = if SignalResult == nil or SignalResult.committed ~= p1.value(false) then nil else SignalResult
			
			return if SignalResult1 == nil then Computed(false) else SignalResult1.committedText
		end
		
		return {
			text = Computed1,
			parseError = SignalsModule.createComputed(function(p2)
				-- upvalues: Signal (copy), p1 (copy)
				local SignalResult = Signal(p2)
				local SignalResult1 = if SignalResult == nil or SignalResult.committed ~= p1.value(p2) then nil else SignalResult
				
				return if SignalResult1 == nil then nil else SignalResult1.parseError
			end),
			onTextChanged = function(Text)
				-- upvalues: Computed1 (copy), Signal2 (copy), p1 (copy), Signal (copy), Computed (copy)
				if Text ~= Computed1(false) then
					local config = {
						parseError = nil,
						text = Text,
						committed = p1.value(false),
						committedText = if SignalResult1 == nil then Computed(false) else SignalResult1.committedText
					}
					local SignalResult = Signal(false)
					local SignalResult1 = if SignalResult == nil or SignalResult.committed ~= p1.value(false) then nil else SignalResult
					Signal2(config)
					
					return
				end
			end,
			onTextCommitted = function(Text: string)
				-- upvalues: Signal (copy), p1 (copy), Computed (copy), Signal2 (copy), HttpService (upval)
				local SignalResult = Signal(false)
				local SignalResult1 = if SignalResult == nil or SignalResult.committed ~= p1.value(false) then nil else SignalResult
				
				if Text == (if SignalResult1 == nil then Computed(false) else SignalResult1.committedText) then return end
				local function _(ParseError)
					-- upvalues: Signal2 (upval), Text (copy), p1 (upval), Signal (upval), Computed (upval)
					local config = {
						text = Text,
						committed = p1.value(false),
						committedText = if SignalResult1 == nil then Computed(false) else SignalResult1.committedText,
						parseError = ParseError
					}
					local SignalResult = Signal(false)
					local SignalResult1 = if SignalResult == nil or SignalResult.committed ~= p1.value(false) then nil else SignalResult
					Signal2(config)
				end
				
				local HasMatch = string.match(Text, "^%s*$") ~= nil
				local Committed = nil
				
				if not HasMatch then
					local Success, Result = pcall(HttpService.JSONDecode, HttpService, Text)
					
					if not Success then
						local config = {
							text = Text,
							committed = p1.value(false),
							committedText = if SignalResult2 == nil then Computed(false) else SignalResult2.committedText,
							parseError = `Invalid JSON: {Result}`
						}
						local SignalResult2 = Signal(false)
						local SignalResult21 = if SignalResult2 == nil or SignalResult2.committed ~= p1.value(false) then nil else SignalResult2
						Signal2(config)
						
						return
					end
					Committed = Result
				end
				local ValidateResult = if p1.validate == nil then nil else p1.validate(Committed)
				
				if ValidateResult == nil then
					Signal2({
						parseError = nil,
						text = if HasMatch then "" else Text,
						committed = Committed,
						committedText = if HasMatch then "" else Text
					})
					p1.commit(Committed)
					
					return
				else
					local config = {
						text = Text,
						committed = p1.value(false),
						committedText = if SignalResult3 == nil then Computed(false) else SignalResult3.committedText,
						parseError = ValidateResult
					}
					local SignalResult3 = Signal(false)
					local SignalResult31 = if SignalResult3 == nil or SignalResult3.committed ~= p1.value(false) then nil else SignalResult3
					Signal2(config)
				end
			end
		}
	end
})