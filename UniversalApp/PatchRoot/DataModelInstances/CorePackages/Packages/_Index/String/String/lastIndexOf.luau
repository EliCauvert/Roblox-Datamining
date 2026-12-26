-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

return function(Text: string, Pattern, A: number)
	local Length = string.len(Text)
	local Length1 = if A and Length < A then Length elseif A and A < 1 then 1 elseif A then A else Length
	
	if Pattern == "" then
		return Length1
	end
	local v1 = nil
	local B = 0
	local v2 = nil
	repeat
		v2 = v1
		v1, B = string.find(Text, Pattern, B + 1, true)
	until v1 == nil or Length1 < v1
	return if v2 == nil then -1 else v2
end