-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local _ = require(InExperienceShop.Types)
local FIntRedeemedTrialBlueDotMaxSecondsUntilEndModule = require(InExperienceShop.Flags.FIntRedeemedTrialBlueDotMaxSecondsUntilEnd)

return function(List): boolean
	-- upvalues: FIntRedeemedTrialBlueDotMaxSecondsUntilEndModule (copy)
	local UnixTimestamp = DateTime.now().UnixTimestamp
	
	for _, Value in List do
		local EndTime = Value.endTime
		
		if EndTime ~= nil and UnixTimestamp < EndTime.UnixTimestamp + FIntRedeemedTrialBlueDotMaxSecondsUntilEndModule then
			return true
		end
	end
	return false
end