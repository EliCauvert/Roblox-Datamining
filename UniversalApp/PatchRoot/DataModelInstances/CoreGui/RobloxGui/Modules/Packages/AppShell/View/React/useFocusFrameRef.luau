local TypedReactModule = require(script:FindFirstAncestor("AppShell").Parent.TypedReact.TypedReact)

return function(Callback)
	-- upvalues: TypedReactModule (copy)
	local UseRefResult = TypedReactModule.useRef(nil)
	
	return TypedReactModule.useCallback(function(p1)
		-- upvalues: UseRefResult (copy), Callback (copy)
		local CurrentFunction: () -> () = UseRefResult.current
		UseRefResult.current = nil
		
		if CurrentFunction ~= nil then
			CurrentFunction()
		end
		if p1 ~= nil then
			UseRefResult.current = Callback(p1)
		end
	end, { Callback })
end