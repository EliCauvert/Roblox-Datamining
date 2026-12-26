-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

return function(p1): number
	local Total = 0
	
	for _, Value in utf8.codes(p1) do
		Total += if Value > 65535 then 2 else 1
	end
	return Total
end