local ReactModule = require(script:FindFirstAncestor("BuildExperience").Parent.React)

return function(p1)
	-- upvalues: ReactModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseStateResult2 (copy)
		if p1 then
			UseStateResult2(nil)
		end
	end, { p1 })
	
	return {
		count = if p1 then nil else UseStateResult,
		show = ReactModule.useCallback(function()
			-- upvalues: p1 (copy), UseStateResult2 (copy)
			if not p1 then
				UseStateResult2(function(p2): number
					return (p2 or 0) + 1
				end)
				
				return
			end
		end, { p1 }),
		dismiss = ReactModule.useCallback(function()
			-- upvalues: UseStateResult2 (copy)
			UseStateResult2(nil)
		end, {})
	}
end