local RuntimeHostModule = require(script.Parent.RuntimeHost)

return function(p1)
	-- upvalues: RuntimeHostModule (copy)
	local Callback = nil
	
	local function closeAlert()
		-- upvalues: Callback (ref)
		if Callback then
			Callback()
		end
	end
	
	Callback = RuntimeHostModule.getRuntimeHost().showDialog({
		showCloseButton = true,
		title = p1.title,
		body = p1.body,
		actions = { { text = p1.button, onActivated = closeAlert } },
		onDismiss = closeAlert,
		isLocalized = p1.isLocalized
	})
	
	return closeAlert
end