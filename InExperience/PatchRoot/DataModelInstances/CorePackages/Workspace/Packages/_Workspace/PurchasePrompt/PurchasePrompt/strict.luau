-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local function invalidKey(p1, p2)
	error(("%q (%s) is not a valid member of %s"):format(tostring(p2), typeof(p2), (tostring(p1))), 2)
end

return function(p1, p2)
	-- upvalues: invalidKey (copy)
	return (setmetatable(p1, {
		__index = invalidKey,
		__newindex = invalidKey,
		__tostring = function()
			-- upvalues: p2 (copy)
			return p2
		end
	}))
end