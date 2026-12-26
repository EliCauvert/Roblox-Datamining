-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local PioneerUtils = script:FindFirstAncestor("PioneerUtils")
local ExperienceService = require(PioneerUtils.Parent.ExperienceService).ExperienceService
local _ = require(PioneerUtils.PioneerLeaveReason)

return function(Reason)
	-- upvalues: ExperienceService (copy)
	ExperienceService:LeaveExperienceWithReason(Reason)
end