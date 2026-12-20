return function(Route)
	local t = {}
	
	return table.freeze({
		route = Route,
		attach = function(p1)
			-- upvalues: t (copy)
			return function(Key)
				-- upvalues: t (upval), p1 (copy)
				t[Key] = p1
				
				return function()
					-- upvalues: t (upval), Key (copy)
					t[Key] = nil
				end
			end
		end,
		payloadOf = function(p1)
			-- upvalues: t (copy)
			return t[p1]
		end
	})
end