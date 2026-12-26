-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(p1, p2, p3): number
	local MinRatio = (p1 - p3.Min) / p2
	local RoundedMinRatio = math.round(MinRatio)
	
	return if math.abs(MinRatio - RoundedMinRatio) < 0.000000001 then RoundedMinRatio else MinRatio
end