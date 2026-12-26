-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(p1, p2)
	local p3 = p2 or tostring(p1)
	
	return (setmetatable(p1, {
		__index = function(_, p4)
			-- upvalues: p3 (copy)
			error(("%q (%s) is not a valid member of %s"):format(tostring(p4), typeof(p4), p3), 2)
		end,
		__newindex = function(_, p4, _)
			-- upvalues: p3 (copy)
			error(("%q (%s) is not a valid member of %s"):format(tostring(p4), typeof(p4), p3), 2)
		end
	}))
end