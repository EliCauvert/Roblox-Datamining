-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(Text: string, p1): string
	if #Text <= p1 then
		return Text
	end
	local Total = 0
	
	for i, Value in utf8.codes(Text) do
		Total += if Value > 65535 then 2 else 1
		
		if p1 < Total then
			return (string.sub(Text, 1, i - 1))
		end
	end
	return Text
end