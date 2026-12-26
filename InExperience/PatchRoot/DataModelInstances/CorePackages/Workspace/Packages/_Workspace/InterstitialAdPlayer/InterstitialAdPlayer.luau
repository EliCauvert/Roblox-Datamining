-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local v1 = script
local _ = require(v1.types)

return {
	["jest.config"] = v1["jest.config"],
	mount = require(v1.mount).mount,
	createEngineHost = require(v1.EngineHost).createEngineHost,
	createStudioAd = require(v1.StudioAd).createStudioAd,
	createStudioEnvironment = require(v1.StudioEnvironment).new,
	FFlagLuaAppStudioPrerollAdSimulation = require(v1.Flags.FFlagLuaAppStudioPrerollAdSimulation)
}