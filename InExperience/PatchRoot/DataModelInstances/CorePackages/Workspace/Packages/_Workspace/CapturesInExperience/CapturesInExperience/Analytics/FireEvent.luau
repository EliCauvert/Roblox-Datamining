-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script.Parent.Parent
local Players = game:GetService("Players")
local AnalyticsServiceModule = require(Parent.Analytics.AnalyticsService)
local ConstantsModule = require(Parent.Constants)
local GetLocalUserIdModule = require(Parent.Utils.getLocalUserId)

return (require(Parent.Analytics.setupFireEvent)({
	analytics = AnalyticsServiceModule,
	infoForAllEvents = {
		isUnder13 = if Players.LocalPlayer then Players.LocalPlayer:GetUnder13() else nil,
		pid = tostring(game.PlaceId),
		source = ConstantsModule.AnalyticsSource,
		uid = GetLocalUserIdModule(Players)
	}
}))