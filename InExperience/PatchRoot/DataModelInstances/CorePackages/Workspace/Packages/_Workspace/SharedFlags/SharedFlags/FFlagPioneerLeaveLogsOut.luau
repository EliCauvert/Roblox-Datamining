-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local FFlagEnablePioneerPostAuthGameJoinModule = require(script.Parent.FFlagEnablePioneerPostAuthGameJoin)

return game:DefineFastFlag("PioneerLeaveLogsOut", false) and (FFlagEnablePioneerPostAuthGameJoinModule and (game:GetEngineFeature("ExperienceLeaveReasonEnabled") and game:GetEngineFeature("PioneerReturnToLuaAppOnReasonedLeave")))