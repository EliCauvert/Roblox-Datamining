-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(p1, p2, p3)
	return {
		isGamepadVideo = p1 and not p2,
		isGamepadPlacement = p1 and (not p2 or p3 == 3)
	}
end