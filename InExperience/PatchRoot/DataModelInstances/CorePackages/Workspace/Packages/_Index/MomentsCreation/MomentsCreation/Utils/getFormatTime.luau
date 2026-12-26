-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(Value: number): string
	local Largest = math.max(0, (math.floor(Value)))
	
	return string.format("%d:%02d", math.floor(Largest / 60), Largest % 60)
end