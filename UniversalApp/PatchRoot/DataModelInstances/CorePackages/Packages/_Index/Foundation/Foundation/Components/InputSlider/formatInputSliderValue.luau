-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(Scale: number): string
	local FlooredScaleRatio = math.floor(Scale * 1000 + 0.5) / 1000
	
	if FlooredScaleRatio == 0 then
		FlooredScaleRatio = 0
	end
	return (tostring(FlooredScaleRatio))
end