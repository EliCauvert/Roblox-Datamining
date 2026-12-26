-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(Text: string, MaxValue: number): number
	local Value = 1
	
	if Text ~= "" then
		for _ in string.gmatch(Text, "\n") do
			Value += 1
		end
	end
	return (math.clamp(Value, 1, MaxValue))
end