-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local PromiseModule = require(Parent.Promise)
local PerformFetch = require(Parent.Http).PerformFetch
local GetCountryCodesModule = require(AuthCommon.Http.Requests.GetCountryCodes)
local CountryCodeModule = require(AuthCommon.Models.CountryCode)
local SetCountryCodeListModule = require(AuthCommon.Actions.SetCountryCodeList)
local FFlagUseSignalsForCountryCodeList = require(Parent.SharedFlags).FFlagUseSignalsForCountryCodeList
local GetCountryCodeListStoreModule = require(AuthCommon.Stores.GetCountryCodeListStore)
local Module = {
	_updateStoreWithCountryCodes = function(p1, p2)
		-- upvalues: CountryCodeModule (copy), FFlagUseSignalsForCountryCodeList (copy), GetCountryCodeListStoreModule (copy), SetCountryCodeListModule (copy), PromiseModule (copy)
		local FromJSONResults = {}
		
		for i, Value in pairs(p2.responseBody) do
			FromJSONResults[i] = CountryCodeModule.fromJSON(Value)
		end
		if FFlagUseSignalsForCountryCodeList then
			GetCountryCodeListStoreModule(false).setCountryCodeList(FromJSONResults)
		else
			p1:dispatch(SetCountryCodeListModule(FromJSONResults))
		end
		return PromiseModule.resolve()
	end
}

function Module.Fetch(p3)
	-- upvalues: PerformFetch (copy), GetCountryCodesModule (copy), Module (copy), PromiseModule (copy)
	return PerformFetch.Single("luaapp.countriesapi.countrycodes", function(p4)
		-- upvalues: GetCountryCodesModule (upval), p3 (copy), Module (upval), PromiseModule (upval)
		return GetCountryCodesModule(p3):andThen(function(Result)
			-- upvalues: Module (upval), p4 (copy), PromiseModule (upval)
			if Result and Result.responseBody then
				return Module._updateStoreWithCountryCodes(p4, Result)
			else
				return PromiseModule.reject()
			end
		end)
	end)
end

function Module.GetFetchingStatus(p3)
	-- upvalues: PerformFetch (copy)
	return PerformFetch.GetStatus(p3, "luaapp.countriesapi.countrycodes")
end

return Module