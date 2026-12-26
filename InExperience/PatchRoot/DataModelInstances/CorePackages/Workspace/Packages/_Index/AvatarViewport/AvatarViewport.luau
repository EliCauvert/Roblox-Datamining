-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local _ = require(script.Types)

return {
	["jest.config"] = script["jest.config"],
	CameraMath = require(script.CameraMath),
	Constants = require(script.Constants),
	ModelSources = {
		fromUserId = require(script.ModelSources.createUserIdModelSource),
		fromUserIdWithRigType = require(script.ModelSources.createUserIdRigTypeModelSource),
		finishModelSetup = require(script.ModelSources.finishModelSetup)
	},
	useRotatableOrbitViewport = require(script.Hooks.useRotatableOrbitViewport),
	useAvatarViewportScene = require(script.Hooks.useAvatarViewportScene),
	useViewportModelLoader = require(script.Hooks.useViewportModelLoader),
	useViewportOrbitInteractions = require(script.Hooks.useViewportOrbitInteractions),
	useViewportGamepadOrbit = require(script.Hooks.useViewportGamepadOrbit),
	useOrbitHeadCamera = require(script.Hooks.useOrbitHeadCamera),
	AvatarViewportScene = require(script.Components.AvatarViewportScene),
	ViewportInteractionOverlay = require(script.Components.ViewportInteractionOverlay)
}