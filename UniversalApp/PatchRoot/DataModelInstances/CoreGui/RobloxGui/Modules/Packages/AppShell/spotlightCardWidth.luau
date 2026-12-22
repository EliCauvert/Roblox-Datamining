local config = {
	windowFraction = 0.625,
	minWidth = 712,
	maxWidth = 1500,
	windowMargin = function(p1)
		return p1.Size.Size_1200
	end,
	shadowPadding = function(p1)
		return p1.Size.Size_350 * 2 + p1.Size.Size_600 * 2
	end
}

function config.of(p1: number, p2: number, p3): number
	-- upvalues: config (copy)
	return (math.max(math.clamp(p1 * 0.625, math.min(p2 * 712, p1 - config.windowMargin(p3)), p2 * 1500) - config.shadowPadding(p3), 0))
end

return table.freeze(config)