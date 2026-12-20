local DiscoverySdui = script:FindFirstAncestor("DiscoverySdui")
local JestGlobalsModule = require(DiscoverySdui.Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local SduiLinkActionModule = require(DiscoverySdui.Generated.Actions.SduiLinkAction)

local function run(ActionParams)
	-- upvalues: Jest (copy), SduiLinkActionModule (copy)
	local FnResult = Jest.fn()
	SduiLinkActionModule.handler(if ActionParams == nil then nil else { actionParams = ActionParams }, {}, {
		appPage = "Home",
		dependencies = { logger = { reportError = FnResult } }
	}, nil)
	
	return FnResult
end

DescribeFunction("Link", function()
	-- upvalues: ItFunction (copy), run (copy), ExpectFunction (copy)
	ItFunction("SHOULD report a missing actionParams", function()
		-- upvalues: run (upval), ExpectFunction (upval)
		ExpectFunction((run(nil))).toHaveBeenCalledWith("InvalidActionParams", { name = "Link", message = "Missing actionParams" }, "Home")
	end)
	ItFunction("SHOULD report a non-string url and nothing for a string one", function()
		-- upvalues: run (upval), ExpectFunction (upval)
		ExpectFunction((run({ url = 5 }))).toHaveBeenCalledWith("InvalidActionParams", {
			name = "Link",
			message = "Invalid or missing url: 5",
			propName = "url"
		}, "Home")
		ExpectFunction((run({ url = "/the-hunt" }))).never.toHaveBeenCalled()
	end)
end)