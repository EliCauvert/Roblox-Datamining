local _ = require(script.Parent.TypingTypes)

return function(p1)
	local Tbl = {}
	
	return {
		setTyping = function(p2, p3)
			-- upvalues: p1 (copy), Tbl (copy)
			local List = if p3 then { p1 } else {}
			for i in table.clone(Tbl) do
				i(p2, List)
			end
		end,
		onSnapshot = function(Key)
			-- upvalues: Tbl (copy)
			Tbl[Key] = true
			
			return function()
				-- upvalues: Tbl (upval), Key (copy)
				Tbl[Key] = nil
			end
		end
	}
end