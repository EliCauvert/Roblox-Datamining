local _ = require(script.Promise)
local TimersModule = require(script.Timers)
local _ = require(script.types)

return {
	Array = require(script.Array),
	AssertionError = require(script.AssertionError),
	Boolean = require(script.Boolean),
	console = require(script.console),
	Error = require(script.Error),
	extends = require(script.extends),
	instanceof = require(script.instanceof),
	Math = require(script.Math),
	Number = require(script.Number),
	Object = require(script.Object),
	Map = require(script.Map),
	coerceToMap = require(script.Map.coerceToMap),
	coerceToTable = require(script.Map.coerceToTable),
	Set = require(script.Set),
	WeakMap = require(script.WeakMap),
	String = require(script.String),
	Symbol = require(script.Symbol),
	setTimeout = TimersModule.setTimeout,
	clearTimeout = TimersModule.clearTimeout,
	setInterval = TimersModule.setInterval,
	clearInterval = TimersModule.clearInterval,
	util = require(script.util)
}