-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(p1, CanvasHeight, HistoricalCount)
	local CanvasHeight1 = p1.canvasHeight
	local CanvasHeightDelta = if CanvasHeight1 then CanvasHeight - CanvasHeight1 else 0
	local IsHistoricalCountBelow = p1.historicalCount < HistoricalCount
	p1.canvasHeight = CanvasHeight
	p1.historicalCount = HistoricalCount
	
	return if IsHistoricalCountBelow and CanvasHeightDelta > 0 then CanvasHeightDelta else 0
end