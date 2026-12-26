-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return function(Text: string, Text1, p1): boolean
	local Length: number = Text1:len()
	
	if Length == 0 then
		return true
	end
	local Length1 = Text:len()
	local p2 = p1 or Length1
	
	if Length1 < p2 then
		p2 = Length1
	end
	if p2 < 1 then
		return false
	else
		local NewP = p2 - Length + 1
		
		return Text:find(Text1, NewP, true) == NewP
	end
end