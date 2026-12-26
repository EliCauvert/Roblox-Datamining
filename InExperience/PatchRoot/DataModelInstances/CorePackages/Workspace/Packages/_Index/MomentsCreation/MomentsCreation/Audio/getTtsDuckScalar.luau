-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AudioDuckingFastInts = require(script:FindFirstAncestor("MomentsCreation").Parent.MomentsCommon).Media.audioDuckingFastInts

return function(): number
	-- upvalues: AudioDuckingFastInts (copy)
	local CompressorParams = AudioDuckingFastInts.getCompressorParams()
	
	return if CompressorParams.ratio <= 0 then 1 else math.clamp(10 ^ ((CompressorParams.makeupGain - -CompressorParams.threshold * (1 - 1 / CompressorParams.ratio)) / 20), 0, 1)
end