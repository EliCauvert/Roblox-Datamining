-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ReactModule = require(Parent.React)
local _ = require(ProfilePlatform.Analytics.EventNames)

return ReactModule.createContext({
	fireAnalyticsEvent = function() end,
	scrollViewPositionChangedSignal = require(Parent.AppCommonLib).Signal.new()
})