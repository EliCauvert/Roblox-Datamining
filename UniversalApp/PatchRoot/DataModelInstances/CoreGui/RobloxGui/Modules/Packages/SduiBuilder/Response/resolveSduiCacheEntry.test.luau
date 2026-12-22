local JestGlobalsModule = require(script:FindFirstAncestor("SduiBuilder").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local ResolveSduiCacheEntryModule = require(script.Parent.resolveSduiCacheEntry)
DescribeFunction("resolveSduiCacheEntry", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), ResolveSduiCacheEntryModule (copy)
	ItFunction("SHOULD return the entry under the exact key, preferring it over the fallback", function()
		-- upvalues: ExpectFunction (upval), ResolveSduiCacheEntryModule (upval)
		local ConfigKey = { config = "exactRoot" }
		local ConfigKey_id1 = { config = "identifiedRoot" }
		local config = { configKey = ConfigKey, configKey_id1 = ConfigKey_id1 }
		ExpectFunction(ResolveSduiCacheEntryModule(config, "configKey")).toBe(ConfigKey)
		ExpectFunction(ResolveSduiCacheEntryModule(config, "configKey", "configKey_id1")).toBe(ConfigKey_id1)
	end)
	ItFunction("SHOULD fall back to the sole entry when no identifier is passed", function()
		-- upvalues: ExpectFunction (upval), ResolveSduiCacheEntryModule (upval)
		local ConfigKey_id1 = { config = "rootConfig" }
		ExpectFunction(ResolveSduiCacheEntryModule({ configKey_id1 = ConfigKey_id1 }, "configKey")).toBe(ConfigKey_id1)
	end)
	ItFunction("SHOULD NOT fall back with an identifier, with several entries or without data", function()
		-- upvalues: ExpectFunction (upval), ResolveSduiCacheEntryModule (upval)
		ExpectFunction(ResolveSduiCacheEntryModule({ configKey_id1 = {} }, "configKey", "configKey_missing")).toBeNil()
		ExpectFunction(ResolveSduiCacheEntryModule({ configKey_id1 = {}, configKey_id2 = {} }, "configKey")).toBeNil()
		ExpectFunction(ResolveSduiCacheEntryModule(nil, "configKey")).toBeNil()
	end)
end)