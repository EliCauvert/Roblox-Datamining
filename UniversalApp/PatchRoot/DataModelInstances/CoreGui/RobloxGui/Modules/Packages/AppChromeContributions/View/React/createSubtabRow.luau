local TypedReactModule = require(script:FindFirstAncestor("AppChromeContributions").Parent.TypedReact.TypedReact)

return function(p1)
	-- upvalues: TypedReactModule (copy)
	return TypedReactModule.memo(function(p2)
		-- upvalues: p1 (copy), TypedReactModule (upval)
		local Callback = p1[p2.headerRouteName]
		
		if Callback == nil then
			return nil
		else
			local CallbackResult = Callback()
			
			return if CallbackResult == nil then nil else TypedReactModule.createElement(CallbackResult.react(), p2)
		end
	end)
end