local config = {
	RemoteHangup = "Feature.FriendsCalling.Label.YourCallEnded",
	Declined = "Feature.FriendsCalling.Label.YourCallEnded",
	Failed = "Feature.FriendsCalling.Label.SomethingWentWrong",
	Canceled = "Feature.FriendsCalling.Label.YourCallEnded",
	NoReason = "Feature.FriendsCalling.Label.YourCallEnded"
}

return function(p1)
	-- upvalues: config (copy)
	return config[p1.Name]
end