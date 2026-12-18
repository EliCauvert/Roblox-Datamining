local CallSnackbarMessageModule = require(script.Parent.CallSnackbarMessage)
local config = {
	[CallSnackbarMessageModule.YourCallEnded] = "Feature.FriendsCalling.Label.YourCallEnded",
	[CallSnackbarMessageModule.SomethingWentWrong] = "Feature.FriendsCalling.Label.SomethingWentWrong",
	[CallSnackbarMessageModule.LeftPreviousCall] = "Feature.FriendsCalling.Label.LeftPreviousCall",
	[CallSnackbarMessageModule.LeftPreviousParty] = "Feature.FriendsCalling.Label.LeftPreviousParty"
}

return function(p1)
	-- upvalues: config (copy)
	return config[p1]
end