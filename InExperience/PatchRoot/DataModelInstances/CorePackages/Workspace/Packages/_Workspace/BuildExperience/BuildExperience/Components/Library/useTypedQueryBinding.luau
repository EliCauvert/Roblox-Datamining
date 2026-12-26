-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local ReactModule = require(script:FindFirstAncestor("BuildExperience").Parent.React)

return function(p1)
	-- upvalues: ReactModule (copy)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(p1 or "")
	local UseRefResult = ReactModule.useRef({})
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseRefResult (copy), UseBindingResult (copy), UseBindingResult2 (copy)
		local p2 = p1 or ""
		local Current = UseRefResult.current
		local FoundIndex: number? = table.find(Current, p2)
		
		if FoundIndex == nil then
			table.clear(Current)
			
			if UseBindingResult:getValue() ~= p2 then
				UseBindingResult2(p2)
			end
		else
			for _ = 1, FoundIndex do
				table.remove(Current, 1)
			end
		end
	end, { p1 })
	
	return UseBindingResult, (ReactModule.useCallback(function(p3)
		-- upvalues: UseRefResult (copy), UseBindingResult2 (copy)
		table.insert(UseRefResult.current, p3)
		UseBindingResult2(p3)
	end, { UseBindingResult2 }))
end