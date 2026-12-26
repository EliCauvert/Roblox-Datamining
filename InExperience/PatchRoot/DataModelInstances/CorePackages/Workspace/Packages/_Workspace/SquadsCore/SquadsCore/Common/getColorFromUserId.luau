-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Map = {
	[1] = Color3.fromRGB(245, 190, 240),
	[2] = Color3.fromRGB(192, 206, 251),
	[3] = Color3.fromRGB(145, 223, 188),
	[4] = Color3.fromRGB(63, 64, 70),
	[5] = Color3.fromRGB(250, 212, 106)
}

return function(A: number)
	-- upvalues: Map (copy)
	return Map[A % #Map + 1]
end