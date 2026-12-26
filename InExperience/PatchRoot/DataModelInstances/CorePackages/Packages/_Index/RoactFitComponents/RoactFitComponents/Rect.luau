-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return {
	rectangle = function(Left, Bottom)
		return { top = Bottom, bottom = Bottom, left = Left, right = Left }
	end,
	square = function(Bottom)
		return {
			top = Bottom,
			bottom = Bottom,
			left = Bottom,
			right = Bottom
		}
	end,
	quad = function(Top, Right, Bottom, Left)
		return { top = Top, bottom = Bottom, left = Left, right = Right }
	end
}