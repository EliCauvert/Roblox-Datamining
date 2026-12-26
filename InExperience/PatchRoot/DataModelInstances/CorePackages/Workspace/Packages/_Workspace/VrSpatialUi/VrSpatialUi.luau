-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local IsInExperienceUIVREnabled = require(script.Parent.SharedExperimentDefinition).isInExperienceUIVREnabled

return {
	UIManager = require(script.UIManager),
	Constants = require(script.Constants),
	registerRoactPanel = require(script.registerRoactPanel),
	Panel3DInSpatialUI = if IsInExperienceUIVREnabled then require(script.Panel3DInSpatialUI) else nil,
	VrEnvironmentScene = require(script.VrEnvironmentScene),
	["jest.config"] = script["jest.config"]
}