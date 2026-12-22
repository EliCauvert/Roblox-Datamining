local JestUtil = {
	clearLine = require(script.clearLine).default,
	createDirectory = require(script.createDirectory).default,
	ErrorWithStack = require(script.ErrorWithStack).default,
	installCommonGlobals = require(script.installCommonGlobals)().default,
	isInteractive = require(script.isInteractive).default,
	isPromise = require(script.isPromise).default,
	setGlobal = require(script.setGlobal).default,
	deepCyclicCopy = require(script.deepCyclicCopy).default,
	convertDescriptorToString = require(script.convertDescriptorToString).default
}
local SpecialCharsModule = require(script.specialChars)
require(script.Parent.LuauPolyfill).Object.assign(JestUtil, SpecialCharsModule)
JestUtil.specialChars = SpecialCharsModule
JestUtil.ARROW = SpecialCharsModule.ARROW
JestUtil.ICONS = SpecialCharsModule.ICONS
JestUtil.CLEAR = SpecialCharsModule.CLEAR
JestUtil.testPathPatternToRegExp = require(script.testPathPatternToRegExp).default
JestUtil.globsToMatcher = require(script.globsToMatcher).default
local PreRunMessageModule = require(script.preRunMessage)
JestUtil.preRunMessage = PreRunMessageModule
JestUtil.print = PreRunMessageModule.print
JestUtil.remove = PreRunMessageModule.remove
JestUtil.pluralize = require(script.pluralize).default
JestUtil.formatTime = require(script.formatTime).default

return JestUtil