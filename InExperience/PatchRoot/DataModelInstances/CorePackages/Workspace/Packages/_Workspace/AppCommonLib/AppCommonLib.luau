-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local _ = require(script.AsyncQueue.AsyncQueueTypes)

return {
	["jest.config"] = script["jest.config"],
	Signal = require(script.Signal),
	Immutable = require(script.Immutable),
	IsVRAppBuild = require(script.IsVRAppBuild),
	isSpatial = require(script.isSpatial),
	isTenFootInterface = require(script.isTenFootInterface),
	connectToIsSpatialChanged = require(script.connectToIsSpatialChanged),
	createIdleWaiter = require(script.createIdleWaiter),
	GetDefaultQualityLevel = require(script.GetDefaultQualityLevel),
	Color = require(script.Color),
	Functional = require(script.Functional),
	callOnce = require(script.callOnce),
	memoize = require(script.memoize),
	nextWrappedInteger = require(script.nextWrappedInteger),
	OrderedMap = require(script.OrderedMap),
	Text = require(script.Text),
	Symbol = require(script.Symbol),
	ThrottleUserId = require(script.Release.ThrottleUserId),
	rolloutByApplicationId = require(script.Release.rolloutByApplicationId),
	AsyncQueue = require(script.AsyncQueue.AsyncQueue),
	Utils = require(script.utils),
	isRunningInStudio = require(script.isRunningInStudio),
	getDeviceType = require(script.getDeviceType),
	Create = require(script.Create),
	Logging = require(script.Logging),
	GenerateStringId = require(script.GenerateStringId),
	isPlatformSingleSignOnSupported = function(ThirdPartyUserService): boolean
		return not not (ThirdPartyUserService and (ThirdPartyUserService.IsSingleSignOnSupported and ThirdPartyUserService:IsSingleSignOnSupported()))
	end
}