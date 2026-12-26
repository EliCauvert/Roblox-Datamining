-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local FFlagLuaAppSupportInterestTagCatcher = require(script.Parent.SharedFlags).FFlagLuaAppSupportInterestTagCatcher
local PostSendUserSignalsModule = require(script.PostSendUserSignals)

return {
	PostSendUserSignal = require(script.PostSendUserSignal),
	PostSendUserSignals = if FFlagLuaAppSupportInterestTagCatcher then PostSendUserSignalsModule else nil,
	UserSignalTypes = require(script.UserSignalTypes),
	["jest.config"] = script["jest.config"]
}