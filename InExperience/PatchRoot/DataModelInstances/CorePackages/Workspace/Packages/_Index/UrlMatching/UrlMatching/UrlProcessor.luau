-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local UrlMatcherModule = require(script.Parent.UrlMatcher)
local UrlValidationModule = require(script.Parent.UrlValidation)
local _ = require(script.Parent.Types)
local CryoModule = require(script.Parent.Parent.Cryo)
local Module = {}
Module.__index = Module

function Module.new(UnionResult, _urlMap)
	-- upvalues: CryoModule (copy), UrlMatcherModule (copy), Module (copy)
	local UnionResult1 = CryoModule.Dictionary.union(UnionResult or {}, { pathPatterns = CryoModule.Dictionary.keys(_urlMap) })
	local Data = {
		_urlMatcher = UrlMatcherModule.new(UnionResult1),
		_urlMap = _urlMap
	}
	setmetatable(Data, Module)
	
	return Data
end

function Module:process(p1)
	-- upvalues: CryoModule (copy), UrlValidationModule (copy)
	return CryoModule.List.filterMap(self._urlMatcher:match(p1), function(p2)
		-- upvalues: UrlValidationModule (upval), self (copy)
		local ValidateUrlMatchResult, ValidateUrlMatchResult2 = UrlValidationModule.validateUrlMatch(p2, self._urlMap)
		
		return if ValidateUrlMatchResult then {
			startIndex = p2.startIndex,
			endIndex = p2.endIndex,
			result = ValidateUrlMatchResult2
		} else nil
	end)
end

return Module