-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Proxy = newproxy(false)

return function(Callback)
	-- upvalues: Proxy (copy)
	return {
		setInterval = function(Callback1, A: number, ...)
			-- upvalues: Proxy (upval), Callback (copy)
			local List = { ... }
			local Map = { [Proxy] = 1 }
			
			if A == nil then
				A = 0
			end
			local B = A / 1000
			local _ = nil
			
			local function v5()
				-- upvalues: Callback (upval), B (copy), Map (copy), Proxy (upval), Callback1 (copy), List (copy), v5 (ref)
				Callback(B, function()
					-- upvalues: Map (upval), Proxy (upval), Callback1 (upval), List (upval), v5 (upval)
					if Map[Proxy] == 1 then
						Callback1(unpack(List))
						v5()
					end
				end)
			end
			
			v5()
			
			return Map
		end,
		clearInterval = function(p1)
			-- upvalues: Proxy (upval)
			if p1 == nil then return end
			if p1[Proxy] == 1 then
				p1[Proxy] = 3
			end
		end
	}
end