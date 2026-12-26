-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(p1, p2)
	local p3 = p1 or Vector2.new(0, 0)
	assert(p3, "")
	
	return if p2 and p2.screenSize then p2.screenSize else p3
end