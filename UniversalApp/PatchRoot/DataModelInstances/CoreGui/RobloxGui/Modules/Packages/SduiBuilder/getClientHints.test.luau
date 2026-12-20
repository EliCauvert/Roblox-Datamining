local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local GetClientHintsFunction = require(SduiBuilder.getClientHints).getClientHints
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
DescribeFunction("client hints", function()
	-- upvalues: ItFunction (copy), Callback (copy), GetClientHintsFunction (copy), ExpectFunction (copy)
	ItFunction("reads a registered hint by tag and starts empty per host", function()
		-- upvalues: Callback (upval), GetClientHintsFunction (upval), ExpectFunction (upval)
		Callback()
		local List = {}
		GetClientHintsFunction().register("prewarm_icon", {
			contentType = "universe",
			idKey = "universe_id",
			fetchMany = function(p1)
				-- upvalues: List (copy)
				table.insert(List, p1)
			end
		})
		local PrewarmIcon = GetClientHintsFunction().get("prewarm_icon")
		ExpectFunction(PrewarmIcon and PrewarmIcon.contentType).toBe("universe")
		ExpectFunction(PrewarmIcon and PrewarmIcon.idKey).toBe("universe_id")
		
		if PrewarmIcon then
			PrewarmIcon.fetchMany({ "1", "2" })
		end
		ExpectFunction(List).toEqual({ { "1", "2" } })
		ExpectFunction(GetClientHintsFunction().get("unknown_tag")).toBeNil()
		Callback()
		ExpectFunction(GetClientHintsFunction().get("prewarm_icon")).toBeNil()
	end)
end)