-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

return function(Text: string, A: number)
	if A < 1 then
		local Length = utf8.len(Text)
		local Text1 = Text .. "\n"
		
		if Length then
			return Text1, Length + 1
		else
			return Text1, 1
		end
	else
		local OffsetResult = utf8.offset(Text, A)
		
		if OffsetResult ~= nil then
			return string.sub(Text, 1, OffsetResult - 1) .. "\n" .. string.sub(Text, OffsetResult), A + 1
		end
		local Length = utf8.len(Text)
		local Text2 = Text .. "\n"
		
		if Length then
			return Text2, Length + 1
		else
			return Text2, 1
		end
	end
end