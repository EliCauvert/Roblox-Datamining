local CallSnackbarMessageModule = require(script.Parent.CallSnackbarMessage)
local config = {
	RemoteHangup = CallSnackbarMessageModule.YourCallEnded,
	Declined = CallSnackbarMessageModule.YourCallEnded,
	Failed = CallSnackbarMessageModule.SomethingWentWrong,
	Canceled = CallSnackbarMessageModule.YourCallEnded,
	NoReason = CallSnackbarMessageModule.YourCallEnded
}

return function(p1)
	-- upvalues: config (copy)
	return config[p1.Name]
end