local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local JestGlobalsModule = require(SduiSharedContent.Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local SduiActionSequenceActionModule = require(SduiSharedContent.Generated.Actions.SduiActionSequenceAction)

local function run(FnResult, ActionParams)
	-- upvalues: SduiActionSequenceActionModule (copy)
	SduiActionSequenceActionModule.handler({
		actionType = "ActionSequence",
		actionParams = ActionParams
	}, {}, {
		appPage = "Home",
		dependencies = { logger = { reportError = FnResult } }
	})
end

DescribeFunction("ActionSequence", function()
	-- upvalues: ItFunction (copy), Jest (copy), run (copy), ExpectFunction (copy)
	ItFunction("SHOULD report InvalidActionParams without actionParams or a table of actions", function()
		-- upvalues: Jest (upval), run (upval), ExpectFunction (upval)
		local FnResult = Jest.fn()
		run(FnResult, nil)
		run(FnResult, { actions = "no" })
		ExpectFunction(FnResult.mock.calls).toEqual({
			{
				"InvalidActionParams",
				{
					name = "ActionSequence",
					message = "Missing actionParams"
				},
				"Home"
			},
			{
				"InvalidActionParams",
				{
					name = "ActionSequence",
					message = "Invalid actionParam: actions is string",
					propName = "actions"
				},
				"Home"
			}
		})
	end)
	ItFunction("SHOULD run the children in index order, skip a gap, and carry on after a child throws", function()
		-- upvalues: Jest (upval), run (upval), ExpectFunction (upval)
		local FnResult = Jest.fn()
		local List = {}
		run(FnResult, {
			actions = {
				[1] = function()
					-- upvalues: List (copy)
					table.insert(List, "a")
				end,
				[3] = function()
					error("boom")
				end,
				[4] = function()
					-- upvalues: List (copy)
					table.insert(List, "d")
				end
			}
		})
		ExpectFunction(List).toEqual({ "a", "d" })
		ExpectFunction(#FnResult.mock.calls).toBe(1)
		ExpectFunction(FnResult.mock.calls[1][1]).toBe("FailedToExecuteAction")
	end)
end)