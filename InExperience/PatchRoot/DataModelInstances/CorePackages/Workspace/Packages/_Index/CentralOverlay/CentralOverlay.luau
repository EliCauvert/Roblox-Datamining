-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return {
	["jest.config"] = script["jest.config"],
	Actions = {
		SetCentralOverlay = require(script.Actions.SetCentralOverlay)
	},
	Reducers = {
		CentralOverlayReducer = require(script.Reducers.CentralOverlayReducer)
	},
	Thunks = {
		CloseCentralOverlay = require(script.Thunks.CloseCentralOverlay)
	}
}