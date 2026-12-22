local Parent = script:FindFirstAncestor("AppFocus").Parent
local GetFocusManagerFunction = require(Parent.AppFocus.createFocusManager).getFocusManager
local TypedReactModule = require(Parent.TypedReact.TypedReact)

return function(p1, p2)
	-- upvalues: TypedReactModule (copy), GetFocusManagerFunction (copy)
	local UseRefResult = TypedReactModule.useRef(nil)
	TypedReactModule.useLayoutEffect(function()
		-- upvalues: p1 (copy), GetFocusManagerFunction (upval), p2 (copy), UseRefResult (copy)
		local Current = p1.current
		
		if Current == nil then
			return nil
		else
			local OpenScopeResult = GetFocusManagerFunction().openScope({
				root = Current,
				isModal = p2.isModal,
				autoFocus = p2.autoFocus,
				targets = p2.targets,
				onBack = p2.onBack
			})
			UseRefResult.current = OpenScopeResult
			
			return function()
				-- upvalues: UseRefResult (upval), OpenScopeResult (copy)
				UseRefResult.current = nil
				OpenScopeResult.close()
			end
		end
	end, {})
	
	return TypedReactModule.useCallback(function(p3)
		-- upvalues: UseRefResult (copy)
		local Current = UseRefResult.current
		
		if Current ~= nil then
			Current.focus(p3)
		end
	end, {})
end