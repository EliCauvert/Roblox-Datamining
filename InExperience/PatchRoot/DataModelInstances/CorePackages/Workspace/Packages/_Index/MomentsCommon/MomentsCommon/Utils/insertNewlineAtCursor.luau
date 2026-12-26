-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return function(Text: string, A: number)
	local Length: number = utf8.len(Text) or #Text
	local NewLength = if A >= 1 and A <= Length + 1 then A else Length + 1
	local OffsetResult: number = (if NewLength > 1 then utf8.offset(Text, NewLength) else 1) or #Text + 1
	
	return string.sub(Text, 1, OffsetResult - 1) .. "\n" .. string.sub(Text, OffsetResult), NewLength + 1
end