-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(Text): number
	if utf8.len(Text) == nil then
		return #Text
	end
	local Total = 0
	
	for _, Value in utf8.codes(Text) do
		Total += if Value > 65535 then 2 else 1
	end
	return Total
end