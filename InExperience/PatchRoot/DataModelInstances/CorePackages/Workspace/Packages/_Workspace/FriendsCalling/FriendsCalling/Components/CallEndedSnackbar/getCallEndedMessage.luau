-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local Config = {
	LocalHangup = "You left the call",
	RemoteHangup = "Call ended",
	Missed = "Call missed",
	Declined = "Call declined",
	Failed = "Call failed",
	Canceled = "Call canceled",
	NoReason = "Call ended"
}

return function(p1)
	-- upvalues: Config (copy)
	return Config[p1.Name]
end