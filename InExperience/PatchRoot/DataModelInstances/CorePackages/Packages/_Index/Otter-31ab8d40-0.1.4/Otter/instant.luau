-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local function step(p1, _, _)
	return { complete = true, value = p1.__targetValue }
end

return function(p1)
	-- upvalues: step (copy)
	return { __targetValue = p1, step = step }
end