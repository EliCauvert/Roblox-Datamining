-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local function trim(Text: string): string --[[ Line: 8 | Recovered 2 calls inlined by the compiler ]]
	return (string.match(Text, "^%s*(.-)%s*$"))
end

return function(Text: string)
	-- upvalues: trim (copy)
	local T = {}
	
	for _, Value in string.split(Text, ",") do
		local Match, Match2 = string.match(Value, "^([^=]*)=(.*)$")
		local TrimResult: string? = trim(Match or Value)
		
		if TrimResult ~= "" then
			local TrimResult1: string = if Match2 then trim(Match2) else ""
			T[TrimResult] = {
				chatTarget = if TrimResult1 == "" then nil else TrimResult1
			}
		end
	end
	return T
end