-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return {
	invariant = function(p1, p2)
		if not p1 then
			error(p2 or "Unexpected invariant triggered.")
		end
	end
}