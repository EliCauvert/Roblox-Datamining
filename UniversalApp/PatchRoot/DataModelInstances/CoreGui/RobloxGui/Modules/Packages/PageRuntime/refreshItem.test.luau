local Parent = script:FindFirstAncestor("PageRuntime").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local LoadTimerModule = require(Parent.PageRuntime.LoadTimer)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function _(p1)
	local List = {}
	
	function p1.transport:request(Callback)
		-- upvalues: List (copy)
		table.insert(List, {
			complete = function(Body)
				-- upvalues: Callback (copy)
				Callback({ isOk = true, status = 200, body = Body, headers = {} })
			end,
			fail = function()
				-- upvalues: Callback (copy)
				Callback({ isOk = true, status = 500, body = "", headers = {} })
			end
		})
		
		return function() end
	end
	
	return List
end

local function createItemsPage(List, p1)
	-- upvalues: CreatePageFunction (copy)
	local Throws = if p1 and p1.throws then p1.throws else {}
	
	return CreatePageFunction({
		definition = table.freeze({
			name = "ItemsPage",
			data = {
				request = {
					name = "ItemsPage",
					method = "GET",
					base = "apis",
					path = "/items/v1",
					encoding = "json"
				},
				staleTimeSec = if p1 then p1.staleTimeSec else nil
			}
		}),
		adapter = table.freeze({
			encoding = "json",
			encodeRequest = function(_, _, _, p2)
				-- upvalues: List (copy)
				table.insert(List, p2)
				
				return { request = {} }
			end,
			decode = function(p2)
				return p2
			end,
			apply = function(p2)
				return p2
			end,
			beginItem = function(p2, p3)
				-- upvalues: Throws (copy)
				if Throws.begin then
					error("beginItem failed")
				end
				if p3 == nil or p3.items[p2.key] == nil then
					return nil
				else
					local Stamp = p3.stamp
					
					return function(p4): boolean
						-- upvalues: Throws (upval), Stamp (copy)
						if Throws.check then
							error("check failed")
						end
						return p4 ~= nil and p4.stamp == Stamp
					end
				end
			end,
			applyItem = function(p2, p3, p4)
				-- upvalues: p1 (copy)
				if p1 and p1.onApplyItem then
					p1.onApplyItem()
				end
				local Item = p2.items[p4.key]
				
				if p3 == nil then
					return nil, nil
				elseif Item == nil then
					return { stamp = p2.stamp or p3.stamp, items = p3.items }, false
				else
					local Copy = table.clone(p3.items)
					Copy[p4.key] = Item
					
					return { stamp = p3.stamp, items = Copy }, true
				end
			end
		}),
		beforePageBuild = if p1 then p1.beforePageBuild else nil
	})
end

DescribeFunction("PageResource.refreshItem", function()
	-- upvalues: ItFunction (copy), Callback (copy), LoadTimerModule (copy), createItemsPage (copy), ExpectFunction (copy)
	ItFunction("SHOULD keep the End mark applyItem made itself", function()
		-- upvalues: Callback (upval), LoadTimerModule (upval), createItemsPage (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local List = {}
		
		function CallbackResult.transport:request(Callback)
			-- upvalues: List (copy)
			table.insert(List, {
				complete = function(Body)
					-- upvalues: Callback (copy)
					Callback({ isOk = true, status = 200, body = Body, headers = {} })
				end,
				fail = function()
					-- upvalues: Callback (copy)
					Callback({ isOk = true, status = 500, body = "", headers = {} })
				end
			})
			
			return function() end
		end
		
		local NewLoadTimer = LoadTimerModule.create(CallbackResult.clock)
		local MarkedAtResult = nil
		local ItemsPage = createItemsPage({}, {
			onApplyItem = function()
				-- upvalues: NewLoadTimer (copy), LoadTimerModule (upval), MarkedAtResult (ref), CallbackResult (copy)
				NewLoadTimer.mark(LoadTimerModule.Milestone.ResponseDataUpdateEnd)
				MarkedAtResult = NewLoadTimer.markedAt(LoadTimerModule.Milestone.ResponseDataUpdateEnd)
				CallbackResult.advance(0.5)
			end
		})
		ItemsPage.load()
		List[1].complete("{\"stamp\":1,\"items\":{\"a\":\"a1\"}}")
		ItemsPage.refreshItem({ key = "a", timer = NewLoadTimer }):andThen(function() end)
		List[2].complete("{\"items\":{\"a\":\"a2\"}}")
		ExpectFunction(MarkedAtResult).never.toBeNil()
		ExpectFunction(NewLoadTimer.markedAt(LoadTimerModule.Milestone.ResponseDataUpdateEnd)).toBe(MarkedAtResult)
		CallbackResult.takeReportedErrors()
	end)
	ItFunction("SHOULD count the beforePageBuild hook as data-update time on the item's timer", function()
		-- upvalues: Callback (upval), createItemsPage (upval), LoadTimerModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local List = {}
		
		function CallbackResult.transport:request(Callback)
			-- upvalues: List (copy)
			table.insert(List, {
				complete = function(Body)
					-- upvalues: Callback (copy)
					Callback({ isOk = true, status = 200, body = Body, headers = {} })
				end,
				fail = function()
					-- upvalues: Callback (copy)
					Callback({ isOk = true, status = 500, body = "", headers = {} })
				end
			})
			
			return function() end
		end
		
		local ItemsPage = createItemsPage({}, {
			beforePageBuild = function()
				-- upvalues: CallbackResult (copy)
				CallbackResult.advance(0.25)
			end
		})
		ItemsPage.load()
		List[1].complete("{\"stamp\":1,\"items\":{\"a\":\"a1\"}}")
		local NewLoadTimer = LoadTimerModule.create(CallbackResult.clock)
		ItemsPage.refreshItem({ key = "a", timer = NewLoadTimer }):andThen(function() end)
		List[2].complete("{\"items\":{\"a\":\"a2\"}}")
		local MarkedAtResult = NewLoadTimer.markedAt(LoadTimerModule.Milestone.ResponseDataUpdateBegin)
		local MarkedAtResult1 = NewLoadTimer.markedAt(LoadTimerModule.Milestone.ResponseDataUpdateEnd)
		ExpectFunction(MarkedAtResult).never.toBeNil()
		ExpectFunction(MarkedAtResult1).never.toBeNil()
		ExpectFunction(MarkedAtResult1 - MarkedAtResult).toBe(0.25)
		CallbackResult.takeReportedErrors()
	end)
	ItFunction("SHOULD write only the item's data beside the page's send, and drop a superseded or stale response", function()
		-- upvalues: Callback (upval), createItemsPage (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local List = {}
		
		function CallbackResult.transport:request(Callback)
			-- upvalues: List (copy)
			table.insert(List, {
				complete = function(Body)
					-- upvalues: Callback (copy)
					Callback({ isOk = true, status = 200, body = Body, headers = {} })
				end,
				fail = function()
					-- upvalues: Callback (copy)
					Callback({ isOk = true, status = 500, body = "", headers = {} })
				end
			})
			
			return function() end
		end
		
		local t = {}
		local ItemsPage = createItemsPage(t)
		ItemsPage.load()
		ExpectFunction(t[1].cause).toBe("mount")
		List[1].complete("{\"stamp\":1,\"items\":{\"a\":\"a1\",\"b\":\"b1\"}}")
		ExpectFunction(ItemsPage.uiStatus(false)).toBe("Resolved")
		local RefreshGenerationResult: number = ItemsPage.refreshGeneration(false)
		local v1 = nil
		ItemsPage.refreshItem({ key = "z" }):andThen(function(Result)
			-- upvalues: v1 (ref)
			v1 = Result
		end)
		ExpectFunction(#List).toBe(1)
		ExpectFunction(v1).toBe(false)
		local t1 = {}
		ItemsPage.refreshItem({ key = "a", input = { selected_option = "first" } }):andThen(function(Result)
			-- upvalues: t1 (copy)
			t1.first = Result
		end)
		ItemsPage.refreshItem({ key = "a", input = { selected_option = "second" } }):andThen(function(Result)
			-- upvalues: t1 (copy)
			t1.second = Result
		end)
		ItemsPage.refreshItem({ key = "b" }):andThen(function(Result)
			-- upvalues: t1 (copy)
			t1.b = Result
		end)
		ExpectFunction(#List).toBe(4)
		ExpectFunction(t[2].cause).toBe("item")
		ExpectFunction(t[2].input.selected_option).toBe("first")
		ExpectFunction(t[3].item.key).toBe("a")
		ExpectFunction(ItemsPage.uiStatus(false)).toBe("Resolved")
		ExpectFunction(ItemsPage.isInFlight()).toBe(false)
		List[3].complete("{\"items\":{\"a\":\"a-second\"}}")
		ExpectFunction(t1.second).toBe(true)
		ExpectFunction(ItemsPage.data(false).items.a).toBe("a-second")
		List[2].complete("{\"items\":{\"a\":\"a-first\"}}")
		ExpectFunction(t1.first).toBe(false)
		ExpectFunction(ItemsPage.data(false).items.a).toBe("a-second")
		ItemsPage.refresh({
			cause = "pull",
			input = { request_intent = "manualRefresh" }
		})
		ExpectFunction(t[5].cause).toBe("pull")
		ExpectFunction(t[5].input.request_intent).toBe("manualRefresh")
		List[5].complete("{\"stamp\":2,\"items\":{\"a\":\"a2\",\"b\":\"b2\"}}")
		List[4].complete("{\"items\":{\"b\":\"b-stale\"}}")
		ExpectFunction(t1.b).toBe(false)
		ExpectFunction(ItemsPage.data(false).items.b).toBe("b2")
		local v2 = nil
		ItemsPage.refreshItem({ key = "a" }):andThen(function(Result)
			-- upvalues: v2 (ref)
			v2 = Result
		end)
		List[6].complete("{\"items\":{}}")
		ExpectFunction(v2).toBe(false)
		ExpectFunction(ItemsPage.data(false).items.a).toBe("a2")
		local v3 = nil
		ItemsPage.refreshItem({ key = "a" }):andThen(function(Result)
			-- upvalues: v3 (ref)
			v3 = Result
		end)
		List[7].fail()
		ExpectFunction(v3).toBe(false)
		ExpectFunction(ItemsPage.uiStatus(false)).toBe("Resolved")
		ExpectFunction(ItemsPage.refreshGeneration(false)).toBe(RefreshGenerationResult + 1)
		CallbackResult.takeReportedErrors()
	end)
	ItFunction("SHOULD leave the page's freshness as it was, and resolve false when beginItem or its check throws", function()
		-- upvalues: Callback (upval), createItemsPage (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local List = {}
		
		function CallbackResult.transport:request(Callback)
			-- upvalues: List (copy)
			table.insert(List, {
				complete = function(Body)
					-- upvalues: Callback (copy)
					Callback({ isOk = true, status = 200, body = Body, headers = {} })
				end,
				fail = function()
					-- upvalues: Callback (copy)
					Callback({ isOk = true, status = 500, body = "", headers = {} })
				end
			})
			
			return function() end
		end
		
		local Throws = {}
		local ItemsPage = createItemsPage({}, { staleTimeSec = 60, throws = Throws })
		ItemsPage.load()
		List[1].complete("{\"stamp\":1,\"items\":{\"a\":\"a1\"}}")
		CallbackResult.advance(61)
		local v1 = nil
		ItemsPage.refreshItem({ key = "a" }):andThen(function(Result)
			-- upvalues: v1 (ref)
			v1 = Result
		end)
		List[2].complete("{\"items\":{\"a\":\"a2\"}}")
		ExpectFunction(v1).toBe(true)
		ItemsPage.load()
		ExpectFunction(#List).toBe(3)
		List[3].complete("{\"stamp\":2,\"items\":{\"a\":\"a3\"}}")
		CallbackResult.takeReportedErrors()
		Throws.begin = true
		local v2 = nil
		ItemsPage.refreshItem({ key = "a" }):andThen(function(Result)
			-- upvalues: v2 (ref)
			v2 = Result
		end)
		ExpectFunction(v2).toBe(false)
		ExpectFunction(#List).toBe(3)
		ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(1)
		Throws.begin = false
		Throws.check = true
		local v3 = nil
		ItemsPage.refreshItem({ key = "a" }):andThen(function(Result)
			-- upvalues: v3 (ref)
			v3 = Result
		end)
		List[4].complete("{\"items\":{\"a\":\"a4\"}}")
		ExpectFunction(v3).toBe(false)
		ExpectFunction(ItemsPage.data(false).items.a).toBe("a3")
	end)
	ItFunction("SHOULD run beforePageBuild on a current item response, report a throw, and skip a stale one", function()
		-- upvalues: Callback (upval), createItemsPage (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local List = {}
		
		function CallbackResult.transport:request(Callback)
			-- upvalues: List (copy)
			table.insert(List, {
				complete = function(Body)
					-- upvalues: Callback (copy)
					Callback({ isOk = true, status = 200, body = Body, headers = {} })
				end,
				fail = function()
					-- upvalues: Callback (copy)
					Callback({ isOk = true, status = 500, body = "", headers = {} })
				end
			})
			
			return function() end
		end
		
		local List1 = {}
		local Flag = false
		local List2 = {}
		local ItemsPage = createItemsPage({}, {
			onApplyItem = function()
				-- upvalues: List2 (copy), List1 (copy)
				table.insert(List2, #List1)
			end,
			beforePageBuild = function(p1)
				-- upvalues: List1 (copy), Flag (ref)
				table.insert(List1, p1.items.a)
				
				if Flag then
					error("hook boom")
				end
			end
		})
		ItemsPage.load()
		List[1].complete("{\"stamp\":1,\"items\":{\"a\":\"a1\"}}")
		ExpectFunction(List1).toEqual({ "a1" })
		ItemsPage.refreshItem({ key = "a" })
		List[2].complete("{\"items\":{\"a\":\"a2\"}}")
		ExpectFunction(List1).toEqual({ "a1", "a2" })
		ExpectFunction(List2).toEqual({ 2 })
		ExpectFunction(ItemsPage.data(false).items.a).toBe("a2")
		Flag = true
		CallbackResult.takeReportedErrors()
		ItemsPage.refreshItem({ key = "a" })
		List[3].complete("{\"items\":{\"a\":\"a3\"}}")
		ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(1)
		ExpectFunction(ItemsPage.data(false).items.a).toBe("a3")
		Flag = false
		ItemsPage.refreshItem({ key = "a" })
		ItemsPage.refreshItem({ key = "a" })
		List[4].complete("{\"items\":{\"a\":\"a4\"}}")
		ExpectFunction(List1).toEqual({ "a1", "a2", "a3" })
		List[5].complete("{\"items\":{\"a\":\"a5\"}}")
		ExpectFunction(List1).toEqual({ "a1", "a2", "a3", "a5" })
	end)
	ItFunction("SHOULD write what a response that left the item out still merged, and resolve false", function()
		-- upvalues: Callback (upval), createItemsPage (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local List = {}
		
		function CallbackResult.transport:request(Callback)
			-- upvalues: List (copy)
			table.insert(List, {
				complete = function(Body)
					-- upvalues: Callback (copy)
					Callback({ isOk = true, status = 200, body = Body, headers = {} })
				end,
				fail = function()
					-- upvalues: Callback (copy)
					Callback({ isOk = true, status = 500, body = "", headers = {} })
				end
			})
			
			return function() end
		end
		
		local ItemsPage = createItemsPage({})
		ItemsPage.load()
		List[1].complete("{\"stamp\":1,\"items\":{\"a\":\"a1\",\"b\":\"b1\"}}")
		local v1 = nil
		ItemsPage.refreshItem({ key = "a" }):andThen(function(Result)
			-- upvalues: v1 (ref)
			v1 = Result
		end)
		List[2].complete("{\"stamp\":2,\"items\":{\"b\":\"b2\"}}")
		ExpectFunction(v1).toBe(false)
		ExpectFunction(ItemsPage.data(false).stamp).toBe(2)
		ExpectFunction(ItemsPage.data(false).items).toEqual({ a = "a1", b = "b1" })
		CallbackResult.takeReportedErrors()
	end)
end)