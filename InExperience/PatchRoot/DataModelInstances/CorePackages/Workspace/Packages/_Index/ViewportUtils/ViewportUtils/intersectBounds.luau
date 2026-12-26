-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Frozen = table.freeze({ min = Vector2.zero, max = Vector2.zero })

return function(p1, p2)
	-- upvalues: Frozen (copy)
	local Data = {
		min = Vector2.new(math.max(p1.min.X, p2.min.X), (math.max(p1.min.Y, p2.min.Y))),
		max = Vector2.new(math.min(p1.max.X, p2.max.X), (math.min(p1.max.Y, p2.max.Y)))
	}
	
	return if Data.max.X <= Data.min.X then Frozen elseif Data.max.Y <= Data.min.Y then Frozen else Data
end