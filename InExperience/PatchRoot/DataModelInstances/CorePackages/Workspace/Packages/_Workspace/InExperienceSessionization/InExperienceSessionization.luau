-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SessionServiceWrapper = require(script.Parent.SessionizationUtil).SessionServiceWrapper

return {
	["jest.config"] = script["jest.config"],
	SessionType = require(script.SessionType),
	ExperienceMenuSessionManagerInstance = require(script.ExperienceMenuSessionManager).new(SessionServiceWrapper)
}