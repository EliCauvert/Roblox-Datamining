local Parent = script:FindFirstAncestor("SponsoredTile").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local GetPoolItemHooksModule = require(Parent.SduiBuilder.getPoolItemHooks)
local SetFunnelListenerModule = require(script.Parent.setFunnelListener)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
DescribeFunction("OneByTwoTile pool-item hook", function()
	-- upvalues: ItFunction (copy), Callback (copy), SetFunnelListenerModule (copy), GetPoolItemHooksModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD tag a 1x2 item, then report it placed and skipped with the same ids", function()
		-- upvalues: Callback (upval), SetFunnelListenerModule (upval), GetPoolItemHooksModule (upval), ExpectFunction (upval)
		Callback()
		local List = {}
		local List1 = {}
		SetFunnelListenerModule({
			onPlaced = function(Fields, AppPage)
				-- upvalues: List (copy)
				table.insert(List, { fields = Fields, appPage = AppPage })
			end,
			onSkipped = function(Fields, AppPage)
				-- upvalues: List1 (copy)
				table.insert(List1, { fields = Fields, appPage = AppPage })
			end
		})
		local Count = 0
		GetPoolItemHooksModule().register("OneByTwoTile", function()
			-- upvalues: Count (ref)
			Count += 1
			
			return require(script.Parent.createOneByTwoTileHook)()
		end)
		ExpectFunction(Count).toBe(0)
		local PoolItemHooksModule = GetPoolItemHooksModule()
		local OneByTwoTile = PoolItemHooksModule.get("OneByTwoTile")
		ExpectFunction(Count).toBe(1)
		ExpectFunction(PoolItemHooksModule.get("OneByTwoTile")).toBe(OneByTwoTile)
		ExpectFunction(Count).toBe(1)
		local config = {
			poolId = "p",
			index = 2,
			kindType = "ad_link",
			layout = { colSpan = 1, rowSpan = 2 }
		}
		local config1 = { universe_id = 7, native_ad_data = "ad-1" }
		local OnNormalizeResult = OneByTwoTile.onNormalize(config1, config)
		ExpectFunction((OneByTwoTile.onNormalize({ universe_id = 8 }, {
			poolId = "p",
			index = 3,
			kindType = "universe",
			layout = { colSpan = 2, rowSpan = 1 }
		}))).toBeNil()
		ExpectFunction(config1.oneByTwoTileFlowId).toBeNil()
		ExpectFunction((typeof(OnNormalizeResult.oneByTwoTileFlowId))).toBe("string")
		ExpectFunction(OnNormalizeResult.adId).toBe("ad-1")
		ExpectFunction(OnNormalizeResult.contentType).toBe("AdLink")
		local OnSkippedFunction: (any, any) -> () = OneByTwoTile.onSkipped
		OneByTwoTile.onPlaced(OnNormalizeResult, { gridRow = 1, gridCol = 3 }, "Home")
		OnSkippedFunction(OnNormalizeResult, "Home")
		ExpectFunction(#List).toBe(1)
		ExpectFunction(#List1).toBe(1)
		ExpectFunction(List[1].appPage).toBe("Home")
		ExpectFunction(List[1].fields.oneByTwoTileFlowId).toBe(OnNormalizeResult.oneByTwoTileFlowId)
		ExpectFunction(List1[1].fields.oneByTwoTileFlowId).toBe(OnNormalizeResult.oneByTwoTileFlowId)
		ExpectFunction(List[1].fields.adId).toBe("ad-1")
		ExpectFunction(List[1].fields.contentType).toBe("AdLink")
		ExpectFunction(List[1].fields.componentType).toBe("OneByTwoTile")
		ExpectFunction(List[1].fields.isSdui).toBe(true)
		ExpectFunction(List[1].fields.gridRow).toBe(1)
		ExpectFunction(List[1].fields.gridCol).toBe(3)
		ExpectFunction(List1[1].fields.gridRow).toBeNil()
		ExpectFunction(List1[1].fields.isSdui).toBe(true)
		ExpectFunction(OneByTwoTile.onNormalize(config1, config).oneByTwoTileFlowId).toBe(OnNormalizeResult.oneByTwoTileFlowId)
	end)
end)