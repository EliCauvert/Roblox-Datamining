return function(p1, p2)
	return (setmetatable(p1, {
		__index = function(_, p3)
			-- upvalues: p2 (copy)
			local Callback = p2[p3]
			
			return if type(Callback) == "function" then function(_, ...)
				-- upvalues: Callback (copy), p2 (upval)
				return Callback(p2, ...)
			end else Callback
		end
	}))
end