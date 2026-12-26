-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script.Parent
local BooleanModule = require(Parent.Boolean)
local CollectionsModule = require(Parent.Collections)
local ConsoleModule = require(Parent.Console)
local MathModule = require(Parent.Math)
local NumberModule = require(Parent.Number)
local StringModule = require(Parent.String)
local SymbolModule = require(Parent.Symbol)
local TimersModule = require(Parent.Timers)
local _ = require(Parent.ES7Types)
local _ = require(script.Promise)

return {
	Array = CollectionsModule.Array,
	AssertionError = require(script.AssertionError),
	Boolean = BooleanModule,
	console = ConsoleModule,
	Error = require(script.Error),
	extends = require(script.extends),
	instanceof = require(Parent.InstanceOf),
	Math = MathModule,
	Number = NumberModule,
	Object = CollectionsModule.Object,
	Map = CollectionsModule.Map,
	coerceToMap = CollectionsModule.coerceToMap,
	coerceToTable = CollectionsModule.coerceToTable,
	Set = CollectionsModule.Set,
	WeakMap = CollectionsModule.WeakMap,
	String = StringModule,
	Symbol = SymbolModule,
	setTimeout = TimersModule.setTimeout,
	clearTimeout = TimersModule.clearTimeout,
	setInterval = TimersModule.setInterval,
	clearInterval = TimersModule.clearInterval,
	util = { inspect = CollectionsModule.inspect }
}