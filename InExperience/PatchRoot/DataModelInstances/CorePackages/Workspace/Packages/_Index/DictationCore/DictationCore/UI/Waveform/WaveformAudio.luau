-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local _Random = Random.new()

return {
	BAR_WIDTH = 2,
	BAR_GAP = 2,
	ITEM_WIDTH = 4,
	RENDER_INTERVAL = 0.1,
	amplitudeToDecibels = function(A: number): number
		return if A <= 0 then -math.huge else math.log10(A) * 20
	end,
	amplitudeToNormalized = function(A: number): number
		local ScaledLog10Result: number = if A <= 0 then -math.huge else math.log10(A) * 20
		
		return if ScaledLog10Result == -math.huge then 0 else math.clamp((ScaledLog10Result - -60) / 60, 0, 1)
	end,
	sampleVolume = function(p1, p2, p3)
		-- upvalues: _Random (copy)
		if p1 then
			local RmsLevel: number = p1.RmsLevel
			local ScaledLog10Result: number = if RmsLevel <= 0 then -math.huge else math.log10(RmsLevel) * 20
			local ClampedScaledLog10Result: number = if ScaledLog10Result == -math.huge then 0 else math.clamp((ScaledLog10Result - -60) / 60, 0, 1)
			local Largest = math.max(p2.current * 0.95, ClampedScaledLog10Result)
			p2.current = Largest
			
			return if p3 and Largest > 0.01 then ClampedScaledLog10Result / Largest else ClampedScaledLog10Result
		else
			return _Random:NextNumber(0, 1)
		end
	end,
	useAudioAnalyzer = require(script.Parent.useAudioAnalyzer)
}