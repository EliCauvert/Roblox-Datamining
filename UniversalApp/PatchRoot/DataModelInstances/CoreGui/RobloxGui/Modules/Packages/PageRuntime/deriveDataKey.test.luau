local JestGlobalsModule = require(script:FindFirstAncestor("PageRuntime").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local DeriveDataKeyModule = require(script.Parent.deriveDataKey)
local config = {
	name = "Sample",
	requestOptions = {
		requestFields = {
			a = { routeParameter = "a" },
			b = { routeParameter = "b" }
		}
	}
}
DescribeFunction("deriveDataKey", function()
	-- upvalues: ItFunction (copy), DeriveDataKeyModule (copy), config (copy), ExpectFunction (copy)
	ItFunction("SHOULD give other keys to route values that differ, even when a value holds the key's own separators", function()
		-- upvalues: DeriveDataKeyModule (upval), config (upval), ExpectFunction (upval)
		local DeriveDataKeyModuleResult = DeriveDataKeyModule(config, { a = "x#b=y", b = "z" })
		local DeriveDataKeyModuleResult1 = DeriveDataKeyModule(config, { a = "x", b = "y#b=z" })
		ExpectFunction(DeriveDataKeyModuleResult).never.toBeNil()
		ExpectFunction(DeriveDataKeyModuleResult1).never.toBeNil()
		ExpectFunction(DeriveDataKeyModuleResult).never.toBe(DeriveDataKeyModuleResult1)
	end)
	ItFunction("SHOULD key an absent route parameter apart from the text \"nil\"", function()
		-- upvalues: DeriveDataKeyModule (upval), config (upval), ExpectFunction (upval)
		local DeriveDataKeyModuleResult = DeriveDataKeyModule(config, { b = "z" })
		ExpectFunction(DeriveDataKeyModuleResult).never.toBe((DeriveDataKeyModule(config, { a = "nil", b = "z" })))
		ExpectFunction(DeriveDataKeyModule(config, { b = "z" })).toBe(DeriveDataKeyModuleResult)
	end)
	ItFunction("SHOULD key route values of other types apart, whatever they print as", function()
		-- upvalues: DeriveDataKeyModule (upval), config (upval), ExpectFunction (upval)
		local DeriveDataKeyModuleResult = DeriveDataKeyModule(config, { a = "false", b = "1" })
		local DeriveDataKeyModuleResult1 = DeriveDataKeyModule(config, { a = false, b = 1 })
		ExpectFunction(DeriveDataKeyModuleResult1).never.toBe(DeriveDataKeyModuleResult)
		ExpectFunction(DeriveDataKeyModule(config, { a = false, b = 1 })).toBe(DeriveDataKeyModuleResult1)
	end)
	ItFunction("SHOULD give no key to a page whose fields read no route parameter", function()
		-- upvalues: ExpectFunction (upval), DeriveDataKeyModule (upval)
		ExpectFunction(DeriveDataKeyModule({ name = "Sample", requestOptions = { requestFields = {} } }, {})).toBeNil()
	end)
end)