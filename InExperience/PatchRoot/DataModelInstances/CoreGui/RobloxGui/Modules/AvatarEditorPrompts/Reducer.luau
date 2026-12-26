-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local RoduxModule = require(game:GetService("CorePackages").Packages.Rodux)
local ScreenSizeModule = require(script.ScreenSize)

return (RoduxModule.combineReducers({
	promptInfo = require(script.PromptInfo),
	screenSize = ScreenSizeModule,
	ScreenSize = ScreenSizeModule,
	gameName = require(script.GameName),
	analyticsInfo = require(script.AnalyticsInfo)
}))