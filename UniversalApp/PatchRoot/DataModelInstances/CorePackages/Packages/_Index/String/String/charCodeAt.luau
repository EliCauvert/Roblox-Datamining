-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local NaN = require(script.Parent.Parent.Number).NaN

return function(Text: string, A: number)
	-- upvalues: NaN (copy)
	if type(A) ~= "number" then
		A = 1
	end
	local Length = string.len(Text)
	
	if A < 1 or Length < A then
		return NaN
	end
	local OffsetResult = utf8.offset(Text, A)
	
	if OffsetResult == nil or Length < OffsetResult then
		return NaN
	else
		local Codepoint = utf8.codepoint(Text, OffsetResult, OffsetResult)
		
		return if Codepoint == nil then NaN else Codepoint
	end
end