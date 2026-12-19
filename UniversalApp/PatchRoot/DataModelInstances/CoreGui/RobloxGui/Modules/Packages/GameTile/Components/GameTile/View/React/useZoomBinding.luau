local Parent = script:FindFirstAncestor("Components").Parent.Parent
local OtterModule = require(Parent.Otter)
local TypedReactModule = require(Parent.TypedReact.TypedReact)

return function(p1, p2)
	-- upvalues: TypedReactModule (copy), OtterModule (copy)
	local UseRefResult = TypedReactModule.useRef(nil)
	local Current = UseRefResult.current
	
	if Current == nil then
		Current = OtterModule.createSingleMotor(0)
		UseRefResult.current = Current
	end
	local UseBindingResult, UseBindingResult2 = TypedReactModule.useBinding(0)
	TypedReactModule.useEffect(function()
		-- upvalues: Current (ref), UseBindingResult2 (copy)
		if Current then
			Current:onStep(UseBindingResult2)
		end
	end, {})
	TypedReactModule.useEffect(function()
		-- upvalues: p2 (copy), Current (ref), OtterModule (upval), p1 (copy)
		local config = { frequency = if p2 then 200 else 6.5 }
		
		if Current then
			Current:setGoal((OtterModule.spring(if p1 then 1 else 0, config)))
		end
	end, { p1, p2 })
	
	return UseBindingResult
end