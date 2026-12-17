local config = {
	["Feature.FriendsCalling.Label.YourCallEnded"] = "Your call ended",
	["Feature.FriendsCalling.Label.SomethingWentWrong"] = "Something went wrong"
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