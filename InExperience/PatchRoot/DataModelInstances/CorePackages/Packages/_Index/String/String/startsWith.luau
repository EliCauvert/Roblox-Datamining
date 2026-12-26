-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(Text1: string, Text: string, A: number): boolean
	if string.len(Text) == 0 then
		return true
	else
		local StartIndex = if A == nil or A < 1 then 1 else A
		
		return not (string.len(Text1) < StartIndex) and Text1:find(Text, StartIndex, true) == StartIndex
	end
end