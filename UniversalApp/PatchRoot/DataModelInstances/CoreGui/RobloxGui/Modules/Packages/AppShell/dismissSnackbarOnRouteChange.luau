local SignalsModule = require(script:FindFirstAncestor("AppShell").Parent.Signals)

return function(p1, Callback)
	-- upvalues: SignalsModule (copy)
	local v1 = nil
	local v2 = nil
	
	return SignalsModule.createEffect(function(p2)
		-- upvalues: p1 (copy), Callback (copy), v1 (ref), v2 (ref)
		local CurrentSnackbarResult = p1.currentSnackbar(p2)
		local CallbackResult = Callback(p2)
		local IsNotCallbackResultMatch: boolean = v1 ~= nil and (v1.shouldDismissOnNavigate == true and (CurrentSnackbarResult ~= nil and (CurrentSnackbarResult.shouldDismissOnNavigate == true and (v2 ~= nil and v2 ~= CallbackResult))))
		v1 = CurrentSnackbarResult
		v2 = CallbackResult
		
		if IsNotCallbackResultMatch then
			p1.removeCurrentSnackbar()
		end
	end)
end