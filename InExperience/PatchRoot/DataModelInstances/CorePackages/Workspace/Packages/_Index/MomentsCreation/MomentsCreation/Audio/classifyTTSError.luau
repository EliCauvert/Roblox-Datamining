-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local _ = require(MomentsCreation.Types.CreationFlowTypes)
local FFlagMomentsTTSTooManyDigitsErrorModule = require(MomentsCreation.Flags.FFlagMomentsTTSTooManyDigitsError)
local Map = {
	FilteredText = "moderated",
	FilteredAudio = "moderated",
	NotEnoughQuota = "quotaExceeded",
	["Rate limited by the client"] = "quotaExceeded",
	Timeout = "timeout"
}

return function(p1)
	-- upvalues: FFlagMomentsTTSTooManyDigitsErrorModule (copy), Map (copy)
	return if p1 == nil then "failure" elseif FFlagMomentsTTSTooManyDigitsErrorModule and p1 == "TooManyDigits" then "tooManyDigits" else Map[p1] or "failure"
end