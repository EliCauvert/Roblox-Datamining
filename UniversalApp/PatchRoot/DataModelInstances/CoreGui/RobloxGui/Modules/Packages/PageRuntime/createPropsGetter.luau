local Parent = script:FindFirstAncestor("PageRuntime").Parent
local SignalsModule = require(Parent.Signals)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)
local CreatePropsReaderFunction = require(script.Parent.viewModelProps).createPropsReader

return function(p1)
	-- upvalues: CreatePropsReaderFunction (copy), SignalsModule (copy), TypedTutilsModule (copy)
	return SignalsModule.createComputed(CreatePropsReaderFunction(p1), TypedTutilsModule.shallowEqual)
end