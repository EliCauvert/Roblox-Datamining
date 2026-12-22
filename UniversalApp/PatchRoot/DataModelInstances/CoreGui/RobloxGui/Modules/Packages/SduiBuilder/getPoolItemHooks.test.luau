local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local SduiLoggerModule = require(SduiBuilder.SduiLogger)
local PoolItemHooksModule = require(SduiBuilder.PoolItemHooks)
local GetPoolItemHooksModule = require(SduiBuilder.getPoolItemHooks)
local RegisterAppSduiFunction = require(SduiBuilder.AppSduiInstaller).registerAppSdui
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
DescribeFunction("pool item hooks", function()
	-- upvalues: ItFunction (copy), Callback (copy), GetPoolItemHooksModule (copy), PoolItemHooksModule (copy), ExpectFunction (copy), Jest (copy), SduiLoggerModule (copy)
	ItFunction("tracks the items a hook claims and tells it about placement and skips", function()
		-- upvalues: Callback (upval), GetPoolItemHooksModule (upval), PoolItemHooksModule (upval), ExpectFunction (upval), Jest (upval), SduiLoggerModule (upval)
		Callback()
		local List = {}
		local List1 = {}
		local config = {
			name = "OneByTwoTile",
			onNormalize = function(Tbl, p1)
				if (p1.layout.colSpan or 1) == 1 and (p1.layout.rowSpan or 1) == 2 then
					local Copy = table.clone(Tbl)
					Copy.flowId = `{p1.poolId}:{p1.index}`
					
					return Copy
				else
					return nil
				end
			end,
			onPlaced = function(Item, p1, _)
				-- upvalues: List (copy)
				table.insert(List, { item = Item, row = p1.gridRow, col = p1.gridCol })
			end,
			onSkipped = function(p1, _)
				-- upvalues: List1 (copy)
				table.insert(List1, p1)
			end
		}
		GetPoolItemHooksModule().register(config.name, function()
			-- upvalues: config (copy)
			return config
		end)
		local ListHooksResult = PoolItemHooksModule.listHooks()
		local TrackResult, TrackResult2 = PoolItemHooksModule.track(ListHooksResult, { universe_id = 1 }, {
			poolId = "p",
			index = 2,
			kindType = "universe",
			layout = { colSpan = 1, rowSpan = 2 }
		})
		local TrackResult1, TrackResult2_1 = PoolItemHooksModule.track(ListHooksResult, { universe_id = 2 }, {
			poolId = "p",
			index = 3,
			kindType = "universe",
			layout = { colSpan = 2, rowSpan = 1 }
		})
		ExpectFunction(TrackResult.flowId).toBe("p:2")
		ExpectFunction(TrackResult2).toBe(config)
		ExpectFunction(TrackResult1.flowId).toBeNil()
		ExpectFunction(TrackResult2_1).toBeNil()
		local config1 = { [2] = config }
		local Item = { universe_id = 0 }
		local list = {
			{ realIndex = 1, item = Item },
			{ realIndex = 2, item = TrackResult }
		}
		PoolItemHooksModule.notifyPlaced(config1, list, 2, "Home")
		PoolItemHooksModule.notifyPlaced(nil, list, 2, "Home")
		ExpectFunction(#List).toBe(1)
		ExpectFunction(List[1].item).toBe(TrackResult)
		ExpectFunction(List[1].row).toBe(1)
		ExpectFunction(List[1].col).toBe(2)
		PoolItemHooksModule.notifySkipped(config1, 1, Item, "Home")
		PoolItemHooksModule.notifySkipped(config1, 2, TrackResult, "Home")
		ExpectFunction(List1).toEqual({ TrackResult })
		local MockImplementationResult = Jest.spyOn(SduiLoggerModule, "reportError").mockImplementation(function() end)
		GetPoolItemHooksModule().register("Broken", function()
			return {
				name = "Broken",
				onNormalize = function(_, _)
					return nil
				end,
				onSkipped = function(_, _)
					error("boom")
				end
			}
		end)
		PoolItemHooksModule.notifySkipped({ [1] = GetPoolItemHooksModule().get("Broken") }, 1, Item, "Home")
		ExpectFunction(MockImplementationResult).toHaveBeenCalledTimes(1)
		ExpectFunction(MockImplementationResult.mock.calls[1][2].name).toBe("BrokenSkipped")
		MockImplementationResult:mockRestore()
		Callback()
		ExpectFunction(GetPoolItemHooksModule().get(config.name)).toBeNil()
		ExpectFunction(#PoolItemHooksModule.listHooks()).toBe(0)
	end)
end)
DescribeFunction("pool item hook loaders", function()
	-- upvalues: ItFunction (copy), Callback (copy), GetPoolItemHooksModule (copy), ExpectFunction (copy), PoolItemHooksModule (copy)
	ItFunction("SHOULD call a loader once, on the first listing, never at register", function()
		-- upvalues: Callback (upval), GetPoolItemHooksModule (upval), ExpectFunction (upval), PoolItemHooksModule (upval)
		Callback()
		local Count = 0
		GetPoolItemHooksModule().register("Lazy", function()
			-- upvalues: Count (ref)
			Count += 1
			
			return {
				name = "Lazy",
				onNormalize = function(_, _)
					return nil
				end
			}
		end)
		ExpectFunction(Count).toBe(0)
		ExpectFunction(#PoolItemHooksModule.listHooks()).toBe(1)
		ExpectFunction(#PoolItemHooksModule.listHooks()).toBe(1)
		ExpectFunction(Count).toBe(1)
	end)
end)
DescribeFunction("pool item hooks and the app installer", function()
	-- upvalues: ItFunction (copy), Callback (copy), RegisterAppSduiFunction (copy), GetPoolItemHooksModule (copy), ExpectFunction (copy), PoolItemHooksModule (copy)
	ItFunction("SHOULD NOT run the installer at register, and run it once on the first listing", function()
		-- upvalues: Callback (upval), RegisterAppSduiFunction (upval), GetPoolItemHooksModule (upval), ExpectFunction (upval), PoolItemHooksModule (upval)
		Callback()
		local Count = 0
		RegisterAppSduiFunction(function()
			-- upvalues: Count (ref), GetPoolItemHooksModule (upval)
			Count += 1
			GetPoolItemHooksModule().register("Installed", function()
				return {
					name = "Installed",
					onNormalize = function(_, _)
						return nil
					end
				}
			end)
		end)
		GetPoolItemHooksModule().register("Early", function()
			return {
				name = "Early",
				onNormalize = function(_, _)
					return nil
				end
			}
		end)
		ExpectFunction(Count).toBe(0)
		ExpectFunction(#PoolItemHooksModule.listHooks()).toBe(2)
		ExpectFunction(#PoolItemHooksModule.listHooks()).toBe(2)
		ExpectFunction(Count).toBe(1)
	end)
end)