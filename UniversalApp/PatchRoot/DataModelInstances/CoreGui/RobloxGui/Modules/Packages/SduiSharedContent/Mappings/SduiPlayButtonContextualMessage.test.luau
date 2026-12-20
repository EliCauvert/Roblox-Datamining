local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local JestGlobalsModule = require(SduiSharedContent.Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local SduiPlayButtonContextualMessageModule = require(SduiSharedContent.Mappings.SduiPlayButtonContextualMessage)

local function nodeWith(p1)
	return {
		props = function()
			-- upvalues: p1 (copy)
			return p1
		end,
		inherited = function()
			return {}
		end
	}
end

DescribeFunction("SDUI PlayButtonContextualMessage inputs", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), SduiPlayButtonContextualMessageModule (copy), nodeWith (copy)
	ItFunction("SHOULD have no inputs while the node has no universeId", function()
		-- upvalues: ExpectFunction (upval), SduiPlayButtonContextualMessageModule (upval), nodeWith (upval)
		ExpectFunction(SduiPlayButtonContextualMessageModule.inputs(nodeWith({ sduiContext = { appPage = "Home" } }), false)).toBeNil()
	end)
	ItFunction("SHOULD map the universeId and the page context", function()
		-- upvalues: SduiPlayButtonContextualMessageModule (upval), nodeWith (upval), ExpectFunction (upval)
		local InputsResult = SduiPlayButtonContextualMessageModule.inputs(nodeWith({ universeId = "7", sduiContext = { appPage = "Home" } }), false)
		ExpectFunction(InputsResult and InputsResult.universeId).toBe("7")
		ExpectFunction(InputsResult and InputsResult.pageContext).toBe("Home")
	end)
end)