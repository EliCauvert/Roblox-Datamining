-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Set = { [Enum.KeyCode.Up] = true, [Enum.KeyCode.DPadUp] = true }

return function(p1, p2, p3): boolean
	-- upvalues: Set (copy)
	return if Set[p1] and p2 then p3 == nil or p3 == "" else false
end