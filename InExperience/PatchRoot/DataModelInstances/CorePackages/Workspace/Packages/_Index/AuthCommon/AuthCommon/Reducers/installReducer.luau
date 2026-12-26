-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local RoduxModule = require(Parent.Rodux)
local CountryCodeListModule = require(AuthCommon.Reducers.CountryCodeList)
local FFlagUseSignalsForCountryCodeList = require(Parent.SharedFlags).FFlagUseSignalsForCountryCodeList

return function()
	-- upvalues: RoduxModule (copy), FFlagUseSignalsForCountryCodeList (copy), CountryCodeListModule (copy)
	return RoduxModule.combineReducers({
		CountryCodeList = if FFlagUseSignalsForCountryCodeList then nil else CountryCodeListModule
	})
end