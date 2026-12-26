-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local function trim(Text: string): string --[[ Line: 12 | Recovered 6 calls inlined by the compiler ]]
	return string.match(Text, "^%s*(.-)%s*$") or ""
end

return {
	create = function()
		-- upvalues: trim (copy)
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
			addChip = function(Value, Str: string)
				-- upvalues: List (ref), ResolvedPrompt (ref), TypedText (ref), trim (upval)
				if Str ~= nil and trim(Str) == "" then
					List = {}
					ResolvedPrompt = nil
					TypedText = false
				end
				if table.find(List, Value) == nil then
					table.insert(List, Value)
				end
			end,
			setResolvedPrompt = function(Value, Str: string)
				-- upvalues: TypedText (ref), ResolvedPrompt (ref), trim (upval)
				if Str ~= nil and trim(Str) ~= "" then
					TypedText = TypedText or (ResolvedPrompt == nil or trim(Str) ~= trim(ResolvedPrompt))
				end
				ResolvedPrompt = Value
			end,
			snapshot = function(Str: string)
				-- upvalues: List (ref), ResolvedPrompt (ref), TypedText (ref), trim (upval)
				if #List == 0 then
					return nil
				else
					local ResolvedPrompt1: string = ResolvedPrompt
					
					return {
						chips = table.clone(List),
						typedText = TypedText or (ResolvedPrompt1 == nil or trim(Str) ~= trim(ResolvedPrompt1)),
						resolvedPrompt = ResolvedPrompt1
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