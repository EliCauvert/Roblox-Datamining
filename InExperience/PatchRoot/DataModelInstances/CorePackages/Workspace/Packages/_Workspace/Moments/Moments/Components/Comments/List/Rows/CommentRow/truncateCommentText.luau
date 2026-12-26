-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local EscapeRichTextModule = require(script:FindFirstAncestor("Moments").Utils.escapeRichText)

return function(Text: string, p1, p2, Callback): string?
	-- upvalues: EscapeRichTextModule (copy)
	if Callback(EscapeRichTextModule(Text)) <= p2 then
		return nil
	end
	local List = {}
	
	for _, Value in utf8.graphemes(Text) do
		table.insert(List, Value)
	end
	local function candidate(A: number): string --[[ Line: 26 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Text (copy), List (copy), EscapeRichTextModule (upval), p1 (copy)
		return EscapeRichTextModule((string.gsub(if A > 0 then string.sub(Text, 1, List[A]) else "", "%s+$", ""))) .. p1
	end
	
	local A = 0
	local B = #List - 1
	while A < B do
		local C = (A + B + 1) // 2
		
		if Callback(candidate(C)) <= p2 then
			A = C
		else
			B = C - 1
		end
	end
	return candidate(A)
end