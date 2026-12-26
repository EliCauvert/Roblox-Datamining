-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("MomentsCreationFlow").Parent
local DashModule = require(Parent.Dash)

return require(Parent.React).createContext({
	captures = {},
	capturesPagesIsFinished = DashModule.noop,
	createMoment = DashModule.noop,
	exitCreationFlow = DashModule.noop,
	fetchAdditionalCaptures = DashModule.noop,
	fetchInitialCaptures = DashModule.noop,
	fireEvent = DashModule.noop,
	getLocalization = DashModule.noop,
	getUserConfiguration = DashModule.noop,
	isTextFiltered = DashModule.noop,
	setScreenOrientation = DashModule.noop
})