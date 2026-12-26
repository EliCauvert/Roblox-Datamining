-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return {
	convertSecondsToTimeStr = function(Value: number): string
		return string.format("%02d", math.round(Value) // 60 // 60 // 24) .. ":" .. string.format("%02d", math.round(Value) // 60 % 60) .. ":" .. string.format("%02d", math.round(Value) % 60)
	end
}