local Parent = script:FindFirstAncestor("Components").Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactOtterModule = require(Parent.ReactOtter)

return function(p1, p2, p3, Callback)
	-- upvalues: TypedReactModule (copy), ReactOtterModule (copy)
	local UseRefResult = TypedReactModule.useRef(false)
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(p1, (TypedReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy), Callback (copy)
		if UseRefResult.current then
			UseRefResult.current = false
			Callback()
		end
	end, { Callback })))
	TypedReactModule.useLayoutEffect(function()
		-- upvalues: p2 (copy), p3 (copy), UseRefResult (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), p1 (copy), Callback (copy)
		if p2 and not p3 then
			UseRefResult.current = true
			UseAnimatedBindingResult2(ReactOtterModule.spring(p1, { dampingRatio = 0.9, frequency = 6 }))
			
			return
		end
		UseRefResult.current = false
		UseAnimatedBindingResult2(ReactOtterModule.instant(p1))
		
		if p2 then
			Callback()
		end
	end, { p1, p2, p3 })
	
	return {
		viewportSize = TypedReactModule.useMemo(function()
			-- upvalues: UseAnimatedBindingResult (copy)
			return UseAnimatedBindingResult:map(function(Value: number): UDim2
				return UDim2.new(1, 0, 0, (math.ceil(Value)))
			end)
		end, { UseAnimatedBindingResult }),
		fadeSize = TypedReactModule.useMemo(function()
			-- upvalues: UseAnimatedBindingResult (copy)
			return UseAnimatedBindingResult:map(function(p4: number): UDim2
				return UDim2.new(1, 0, 0, (math.ceil(p4 * 0.25)))
			end)
		end, { UseAnimatedBindingResult })
	}
end