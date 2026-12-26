-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

return function(p1, p2)
	local function load(p3) --[[ Line: 8 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: p2 (copy), p1 (copy)
		local v1 = p2[p3]()
		rawset(p1, p3, v1)
		
		return v1
	end
	
	setmetatable(p1, {
		__index = function(_, p3)
			-- upvalues: p2 (copy), p1 (copy), load (copy)
			if p2[p3] == nil then
				return nil
			else
				return load(p3)
			end
		end,
		__iter = function(p3)
			-- upvalues: p2 (copy), p1 (copy)
			for i in p2 do
				if rawget(p3, i) == nil then
					rawset(p1, i, (p2[i]()))
				end
			end
			return next, p3
		end
	})
end