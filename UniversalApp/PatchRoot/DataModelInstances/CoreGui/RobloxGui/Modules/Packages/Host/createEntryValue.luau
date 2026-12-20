return function()
	local t = {}
	
	return table.freeze({
		hold = function(Key, p1)
			-- upvalues: t (copy)
			t[Key] = p1
			
			return function()
				-- upvalues: t (upval), Key (copy), p1 (copy)
				if t[Key] == p1 then
					t[Key] = nil
				end
			end
		end,
		valueOf = function(p1)
			-- upvalues: t (copy)
			return t[p1]
		end
	})
end