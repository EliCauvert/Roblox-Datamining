-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return {
	["jest.config"] = script["jest.config"],
	Actions = {
		SetAuthenticationStatus = require(script.Actions.SetAuthenticationStatus)
	},
	Reducers = {
		AuthenticationStatusReducer = require(script.Reducers.AuthenticationStatusReducer)
	},
	GetAuthenticationStatusStore = require(script.Stores.GetAuthenticationStatusStore)
}