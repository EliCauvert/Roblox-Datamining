local config = {
	["Feature.Catalog.Action.Report"] = "Report",
	["Feature.FriendsCalling.Label.YourCallEnded"] = "Your call ended",
	["Feature.FriendsCalling.Label.SomethingWentWrong"] = "Something went wrong",
	["Feature.FriendsCalling.Label.CantCall"] = "You can't call right now",
	["Feature.FriendsCalling.Label.CantConnect"] = "Your call can't connect",
	["Feature.FriendsCalling.Label.LeftPreviousCall"] = "You left your previous call to join this one.",
	["Feature.FriendsCalling.Label.LeftPreviousParty"] = "You left your previous party to join this one."
}

return function()
	-- upvalues: config (copy)
	return {
		Format = function(_, p1)
			-- upvalues: config (upval)
			return config[p1] or p1
		end,
		GetLocale = function(): string
			return "en-us"
		end,
		changed = {
			connect = function()
				return { disconnect = function() end }
			end
		}
	}
end