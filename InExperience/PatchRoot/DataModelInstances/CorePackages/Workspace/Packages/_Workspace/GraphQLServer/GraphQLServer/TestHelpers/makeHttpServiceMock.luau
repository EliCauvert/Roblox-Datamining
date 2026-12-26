-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return function(p1, p2)
	return {
		RequestInternal = function(_)
			-- upvalues: p1 (copy), p2 (copy)
			return {
				Start = function(_, Callback: (any, any) -> ())
					-- upvalues: p1 (upval), p2 (upval)
					Callback(p1, p2)
				end
			}
		end
	}
end