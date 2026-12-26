-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Module = {
	getOffset = function(p1, Scale, p2)
		return p1 / p2 * Scale
	end
}

function Module.get(p1, p2, p3, p4)
	-- upvalues: Module (copy)
	return p1 + Module.getOffset(p2, p3, p4)
end

return Module