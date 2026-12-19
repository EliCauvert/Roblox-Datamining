local Parent = script:FindFirstAncestor("SponsoredTile").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local GetFlowIdsFromPoolsModule = require(script.Parent.getFlowIdsFromPools)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
DescribeFunction("getFlowIdsFromPools", function()
	-- upvalues: ItFunction (copy), Callback (copy), GetFlowIdsFromPoolsModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD read the layout's camelCase fields before the snake_case ones, as the pool normalizer does", function()
		-- upvalues: Callback (upval), GetFlowIdsFromPoolsModule (upval), ExpectFunction (upval)
		Callback()
		local FlowIdsFromPoolsModule = GetFlowIdsFromPoolsModule({
			pool = {
				items = {
					{
						kind = {
							type = "universe",
							value = { universe_id = 1, native_ad_data = "first" }
						},
						layout = { col_span = 2, colSpan = 1, rowSpan = 2 }
					},
					{
						kind = {
							type = "universe",
							value = { universe_id = 2, native_ad_data = "second" }
						},
						layout = { col_span = 1, colSpan = 2, rowSpan = 2 }
					}
				}
			}
		})
		ExpectFunction(#FlowIdsFromPoolsModule).toBe(1)
		ExpectFunction(FlowIdsFromPoolsModule[1].adId).toBe("first")
	end)
	ItFunction("SHOULD skip a pool whose items or an item whose kind is not a table, and report the rest", function()
		-- upvalues: Callback (upval), GetFlowIdsFromPoolsModule (upval), ExpectFunction (upval)
		Callback()
		ExpectFunction(#GetFlowIdsFromPoolsModule({
			broken = { items = 42 },
			pool = {
				items = {
					{ kind = true, layout = { colSpan = 1, rowSpan = 2 } },
					{
						kind = { type = "universe", value = { universe_id = 3 } },
						layout = { colSpan = 1, rowSpan = 2 }
					}
				}
			}
		})).toBe(1)
	end)
end)