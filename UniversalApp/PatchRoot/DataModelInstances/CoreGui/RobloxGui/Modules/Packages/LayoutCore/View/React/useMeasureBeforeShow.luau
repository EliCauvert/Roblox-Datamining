local Parent = script:FindFirstAncestor("LayoutCore").Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)

return function(p1)
	-- upvalues: SignalsReactModule (copy), TypedReactModule (copy), SignalsModule (copy)
	local UseSignalBindingResult = SignalsReactModule.useSignalBinding(p1.isShown)
	local UseResult = TypedReactModule.useCallback(function(p2)
		-- upvalues: p1 (copy)
		p1.attach(p2)
	end, { p1 })
	local UseRefResult = TypedReactModule.useRef(nil)
	local UseResult1 = TypedReactModule.useCallback(function(p2)
		-- upvalues: UseRefResult (copy), SignalsModule (upval), p1 (copy)
		if UseRefResult.current ~= nil then
			UseRefResult.current()
			UseRefResult.current = nil
		end
		if p2 ~= nil then
			UseRefResult.current = SignalsModule.createEffect(function(p3)
				-- upvalues: p2 (copy), p1 (upval)
				p2.Visible = p1.isShown(p3)
			end)
		end
	end, { p1 })
	TypedReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseRefResult (copy)
		return function()
			-- upvalues: p1 (upval), UseRefResult (upval)
			p1.attach(nil)
			
			if UseRefResult.current ~= nil then
				UseRefResult.current()
				UseRefResult.current = nil
			end
		end
	end, { p1 })
	
	return {
		ref = UseResult,
		visible = UseSignalBindingResult,
		foundationRootRef = UseResult1
	}
end