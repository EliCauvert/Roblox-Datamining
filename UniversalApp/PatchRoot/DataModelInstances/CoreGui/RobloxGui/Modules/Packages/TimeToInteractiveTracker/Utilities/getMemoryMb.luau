local function _()
	local StatsService = game:GetService("Stats")
	local PerformanceStats = StatsService and StatsService:FindFirstChild("PerformanceStats")
	
	return if PerformanceStats then PerformanceStats:FindFirstChild("Memory") else nil
end

local _ = function(): string
	local Success, Result = pcall(gcinfo)
	
	return if Success and Result then string.format("%.2f", Result / 1024) else "-1"
end

return function()
	local Success, Result = pcall(gcinfo)
	local Formatted: string = if Success and Result then string.format("%.2f", Result / 1024) else "-1"
	local StatsService = game:GetService("Stats")
	local PerformanceStats = StatsService and StatsService:FindFirstChild("PerformanceStats")
	local Memory = if PerformanceStats then PerformanceStats:FindFirstChild("Memory") else nil
	local Text = if Memory then tostring(Memory:GetValue()) else nil
	
	return {
		totalMemoryMB = if Text then tonumber(Text) else nil,
		luaHeapMB = tonumber(Formatted)
	}
end