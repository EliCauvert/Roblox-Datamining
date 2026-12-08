local PostSendUserSignalsModule = require(script.PostSendUserSignals)

return {
	PostSendUserSignal = require(script.PostSendUserSignal),
	PostSendUserSignals = if require(script.Parent.SharedFlags).FFlagLuaAppSupportInterestTagCatcher then PostSendUserSignalsModule else nil,
	UserSignalTypes = require(script.UserSignalTypes),
	["jest.config"] = script["jest.config"]
}