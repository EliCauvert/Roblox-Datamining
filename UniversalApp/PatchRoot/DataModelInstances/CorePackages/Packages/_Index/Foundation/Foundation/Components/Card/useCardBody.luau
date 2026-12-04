local ReactModule = require(script:FindFirstAncestor("Foundation").Parent.React)

return function(p1)
	-- upvalues: ReactModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(0)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(Vector2.zero)
	local UseRefResult = ReactModule.useRef(nil)
	local UseResult = ReactModule.useCallback(function(Frame)
		-- upvalues: UseStateResult2 (copy)
		local X = Frame.AbsoluteSize.X
		UseStateResult2(function(X1)
			-- upvalues: X (copy)
			return if X1 == X then X1 else X
		end)
	end, {})
	local UseResult1 = ReactModule.useCallback(function(Frame)
		-- upvalues: UseResult (copy), UseBindingResult2 (copy)
		UseResult(Frame)
		UseBindingResult2(Frame.AbsoluteSize)
	end, { UseResult })
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseRefResult (copy), UseBindingResult2 (copy)
		if p1 and UseRefResult.current ~= nil then
			UseBindingResult2(UseRefResult.current.AbsoluteSize)
		end
	end, { p1 })
	
	return {
		width = UseStateResult,
		bodyAbsoluteSize = UseBindingResult,
		sizeProps = if p1 then { ref = UseRefResult, onAbsoluteSizeChanged = UseResult1 } else { onAbsoluteSizeChanged = UseResult }
	}
end