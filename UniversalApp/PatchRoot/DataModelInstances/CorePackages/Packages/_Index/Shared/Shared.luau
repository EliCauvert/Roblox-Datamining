-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local _ = require(script.Parent.LuauPolyfill)
local _ = require(script["flowtypes.roblox"])
local _ = require(script.ReactElementType)
local ErrorHandlingRobloxModule = require(script["ErrorHandling.roblox"])

return {
	checkPropTypes = require(script.checkPropTypes),
	console = require(script.console),
	ConsolePatchingDev = require(script["ConsolePatchingDev.roblox"]),
	consoleWithStackDev = require(script.consoleWithStackDev),
	enqueueTask = require(script["enqueueTask.roblox"]),
	ExecutionEnvironment = require(script.ExecutionEnvironment),
	formatProdErrorMessage = require(script.formatProdErrorMessage),
	getComponentName = require(script.getComponentName),
	invariant = require(script.invariant),
	invokeGuardedCallbackImpl = require(script.invokeGuardedCallbackImpl),
	isValidElementType = require(script.isValidElementType),
	MemoValues = require(script["MemoValues.roblox"]),
	objectIs = require(script.objectIs),
	ReactComponentStackFrame = require(script.ReactComponentStackFrame),
	ReactElementType = require(script.ReactElementType),
	ReactErrorUtils = require(script.ReactErrorUtils),
	ReactFeatureFlags = require(script.ReactFeatureFlags),
	ReactInstanceMap = require(script.ReactInstanceMap),
	ReactSharedInternals = require(script.ReactSharedInternals),
	ReactFiberHostConfig = require(script.ReactFiberHostConfig),
	ReactSymbols = require(script.ReactSymbols),
	ReactVersion = require(script.ReactVersion),
	shallowEqual = require(script.shallowEqual),
	UninitializedState = require(script["UninitializedState.roblox"]),
	ReactTypes = require(script.ReactTypes),
	describeError = ErrorHandlingRobloxModule.describeError,
	errorToString = ErrorHandlingRobloxModule.errorToString,
	parseReactError = ErrorHandlingRobloxModule.parseReactError,
	Symbol = require(script["Symbol.roblox"]),
	Type = require(script["Type.roblox"]),
	Change = require(script.PropMarkers.Change),
	Event = require(script.PropMarkers.Event),
	Tag = require(script.PropMarkers.Tag)
}