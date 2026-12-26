-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local CorePackages = game:GetService("CorePackages")

return (require(CorePackages.Packages.Rodux).combineReducers({
	common = require(script.common),
	displayOptions = require(script.displayOptions),
	feedbackFlowState = require(script.feedbackFlowState),
	FetchingStatus = require(CorePackages.Workspace.Packages.Http).Reducers.FetchingStatus
}))