local OpenPortPlaceholderModule = require(script.Parent.openPortPlaceholder)

return function()
	-- upvalues: OpenPortPlaceholderModule (copy)
	return {
		notifications = {
			onActivated = function()
				-- upvalues: OpenPortPlaceholderModule (upval)
				OpenPortPlaceholderModule.notificationStream()
			end
		},
		buyRobux = {
			onActivated = function()
				-- upvalues: OpenPortPlaceholderModule (upval)
				OpenPortPlaceholderModule.purchaseRobux()
			end
		}
	}
end