local _ = require(script:FindFirstAncestor("MomentsCreation").Types.CreationFlowTypes)
local config = {
	FilteredText = "moderated",
	FilteredAudio = "moderated",
	NotEnoughQuota = "quotaExceeded",
	["Rate limited by the client"] = "quotaExceeded",
	Timeout = "timeout"
}

return function(p1)
	-- upvalues: config (copy)
	return if p1 == nil then "failure" elseif p1 == "TooManyDigits" then "tooManyDigits" else config[p1] or "failure"
end