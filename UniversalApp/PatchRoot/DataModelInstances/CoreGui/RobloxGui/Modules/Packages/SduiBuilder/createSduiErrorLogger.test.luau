local JestGlobalsModule = require(script:FindFirstAncestor("SduiBuilder").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ItFunction = JestGlobalsModule.it
local ExpectFunction = JestGlobalsModule.expect
local Jest = JestGlobalsModule.jest
local CreateSduiErrorLoggerModule = require(script.Parent.createSduiErrorLogger)
DescribeFunction("createSduiErrorLogger", function()
	-- upvalues: ItFunction (copy), Jest (copy), CreateSduiErrorLoggerModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD inherit node fields for actions and call the base logger directly", function()
		-- upvalues: Jest (upval), CreateSduiErrorLoggerModule (upval), ExpectFunction (upval)
		local FnResult = Jest.fn()
		local config = { reportError = FnResult }
		local config1 = {
			fullName = "Home.Feed.Tile",
			rctPath = "Feed.Tile",
			templateId = "tile"
		}
		local SduiErrorLoggerModule = CreateSduiErrorLoggerModule(CreateSduiErrorLoggerModule(config, { fullName = "Home.Feed", templateId = "feed" }), config1)
		SduiErrorLoggerModule.reportError = Jest.fn(function()
			error("Nested scopes must call the base logger")
		end)
		CreateSduiErrorLoggerModule(SduiErrorLoggerModule, nil, "OpenGameDetails").reportError("InvalidActionParams", { message = "invalid params" }, "Home")
		ExpectFunction(FnResult).toHaveBeenCalledWith("InvalidActionParams", {
			message = "invalid params",
			name = "OpenGameDetails",
			fullName = config1.fullName,
			rctPath = config1.rctPath,
			templateId = config1.templateId
		}, "Home")
		ExpectFunction(SduiErrorLoggerModule.reportError).never.toHaveBeenCalled()
		ExpectFunction(config.reportError).toBe(FnResult)
	end)
	ItFunction("SHOULD preserve explicit child attribution and frozen dimensions without filling a parent template", function()
		-- upvalues: Jest (upval), CreateSduiErrorLoggerModule (upval), ExpectFunction (upval)
		local FnResult = Jest.fn()
		local Frozen = table.freeze({
			fullName = "Home.Feed.Tile",
			rctPath = "Feed.Tile",
			name = "OtherAction"
		})
		CreateSduiErrorLoggerModule({ reportError = FnResult }, { fullName = "Home.Feed", templateId = "parent" }, "Link").reportError("InvalidActionParams", Frozen, "Home")
		ExpectFunction(FnResult).toHaveBeenCalledWith("InvalidActionParams", Frozen, "Home")
		ExpectFunction(FnResult.mock.calls[1][2]).never.toBe(Frozen)
		ExpectFunction(FnResult.mock.calls[1][2].templateId).toBeNil()
	end)
end)