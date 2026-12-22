local ReactModule = require(script:FindFirstAncestor("Foundation").Parent.React)

return function()
	-- upvalues: ReactModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
	local UseRefResult = ReactModule.useRef({})
	local UseRefResult1 = ReactModule.useRef({})
	local UseRefResult2 = ReactModule.useRef(0)
	
	return {
		hasTrailing = UseStateResult,
		trailingColumnWidth = UseBindingResult,
		setTrailingItemWidth = ReactModule.useCallback(function(Key, p1, p2)
			-- upvalues: UseRefResult (copy), UseRefResult1 (copy), UseRefResult2 (copy), UseBindingResult2 (copy), UseStateResult2 (copy)
			local Current = UseRefResult.current
			local Current1 = UseRefResult1.current
			local IsCurrentEntry = Current1[Key] == true
			
			if p1 == nil then
				Current[Key] = nil
				Current1[Key] = nil
			else
				Current[Key] = p1
				
				if p2 then
					Current1[Key] = true
				end
			end
			local Current2 = 0
			
			for _, value in Current do
				if Current2 < value then
					Current2 = value
				end
			end
			if UseRefResult2.current ~= Current2 then
				UseRefResult2.current = Current2
				UseBindingResult2(Current2)
			end
			if p2 or IsCurrentEntry then
				UseStateResult2(next(Current1) ~= nil)
			end
		end, {})
	}
end