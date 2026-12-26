-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

return {
	getDurationSeconds = function(p1)
		return p1.frameCount / p1.fps
	end,
	getFrameIndex = function(p1, Scale, p2): number
		local FlooredScale = math.floor(Scale * p1.fps)
		
		return if p2 then FlooredScale % p1.frameCount + 1 else math.min(FlooredScale + 1, p1.frameCount)
	end,
	getFrameRect = function(p1, Value: number)
		local ClampedValue = math.clamp(Value, 1, p1.frameCount)
		local ClampedValueDelta = ClampedValue - 1
		local ClampedValueDeltaRemainder = ClampedValueDelta % p1.columns
		local FlooredClampedValueDelta = math.floor(ClampedValueDelta / p1.columns)
		local Stride = p1.stride or (p1.cellSize or p1.frameSize + (p1.padding or 0))
		
		return {
			frameIndex = ClampedValue,
			offset = Vector2.new(ClampedValueDeltaRemainder * Stride, FlooredClampedValueDelta * Stride),
			size = Vector2.new(p1.frameSize, p1.frameSize)
		}
	end,
	getFrameStride = function(p1)
		return p1.stride or (p1.cellSize or p1.frameSize + (p1.padding or 0))
	end
}