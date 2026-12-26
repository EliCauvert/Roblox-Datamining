-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Proxy = newproxy(false)

return function(Callback)
	-- upvalues: Proxy (copy)
	return {
		setTimeout = function(Callback1, A: number, ...)
			-- upvalues: Proxy (upval), Callback (copy)
			local List = { ... }
			local Map = { [Proxy] = 1 }
			
			if A == nil then
				A = 0
			end
			Callback(A / 1000, function()
				-- upvalues: Map (copy), Proxy (upval), Callback1 (copy), List (copy)
				if Map[Proxy] == 1 then
					Callback1(unpack(List))
					Map[Proxy] = 2
				end
			end)
			
			return Map
		end,
		clearTimeout = function(p1)
			-- upvalues: Proxy (upval)
			if p1 == nil then return end
			if p1[Proxy] == 1 then
				p1[Proxy] = 3
			end
		end
	}
end