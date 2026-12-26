-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(p1): number
	local ScaledClockTime = (os.clock() - p1) * 1000
	
	return if ScaledClockTime <= 0 then 0 else math.round(ScaledClockTime * 100) / 100
end