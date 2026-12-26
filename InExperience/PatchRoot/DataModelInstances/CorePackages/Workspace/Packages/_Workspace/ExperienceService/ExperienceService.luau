-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = require(script.GameProtocolTypes)

return {
	GameProtocol = require(script.GameProtocol),
	GameParams = require(script.GameParams),
	ExperienceService = require(script.ExperienceServiceWrapper),
	Flags = {
		GetFFlagMoveLuaExpLaunchBegin = require(script.Flags.GetFFlagMoveLuaExpLaunchBegin)
	}
}