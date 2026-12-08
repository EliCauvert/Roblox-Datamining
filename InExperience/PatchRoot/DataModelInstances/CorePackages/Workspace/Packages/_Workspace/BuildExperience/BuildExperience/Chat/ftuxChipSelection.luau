local function _(Text: string): string
	return string.match(Text, "^%s*(.-)%s*$") or ""
end

return {
	create = function()
		local List = {}
		local ResolvedPrompt = nil
		local TypedText = false
		
		return {
			getResolvedPrompt = function()
				-- upvalues: ResolvedPrompt (ref)
				return ResolvedPrompt
			end,
			reset = function()
				-- upvalues: List (ref), ResolvedPrompt (ref), TypedText (ref)
				List = {}
				ResolvedPrompt = nil
				TypedText = false
			end,
			addChip = function(Value, Text: string)
				-- upvalues: List (ref), ResolvedPrompt (ref), TypedText (ref)
				if Text ~= nil and (string.match(Text, "^%s*(.-)%s*$") or "") == "" then
					List = {}
					ResolvedPrompt = nil
					TypedText = false
				end
				if table.find(List, Value) == nil then
					table.insert(List, Value)
				end
			end,
			setResolvedPrompt = function(Value, Text: string)
				-- upvalues: TypedText (ref), ResolvedPrompt (ref)
				if Text ~= nil and (string.match(Text, "^%s*(.-)%s*$") or "") ~= "" then
					TypedText = TypedText or (ResolvedPrompt == nil or (string.match(Text, "^%s*(.-)%s*$") or "") ~= (string.match(ResolvedPrompt, "^%s*(.-)%s*$") or ""))
				end
				ResolvedPrompt = Value
			end,
			snapshot = function(Text: string)
				-- upvalues: List (ref), ResolvedPrompt (ref), TypedText (ref)
				if #List == 0 then
					return nil
				else
					local Text1: string = ResolvedPrompt
					
					return {
						chips = table.clone(List),
						typedText = TypedText or (Text1 == nil or (string.match(Text, "^%s*(.-)%s*$") or "") ~= (string.match(Text1, "^%s*(.-)%s*$") or "")),
						resolvedPrompt = Text1
					}
				end
			end,
			restore = function(p1)
				-- upvalues: List (ref), ResolvedPrompt (ref), TypedText (ref)
				List = table.clone(p1.chips)
				ResolvedPrompt = p1.resolvedPrompt
				TypedText = p1.typedText
			end
		}
	end
}