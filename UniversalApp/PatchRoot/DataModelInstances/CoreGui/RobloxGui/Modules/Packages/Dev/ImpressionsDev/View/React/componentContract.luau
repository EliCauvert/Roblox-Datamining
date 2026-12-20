local Parent = script:FindFirstAncestor("ImpressionsDev").Parent.Parent
local FakeInputStoreMockModule = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)
local DebugName = nil
local Tbl = {}
local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")

local function layoutSteps()
	-- upvalues: RunService (copy)
	RunService.PreRender:Wait()
	RunService.PreRender:Wait()
	RunService.PreRender:Wait()
	RunService.PreRender:Wait()
end

local function flatten(Sent)
	local List = {}
	
	for _, value in Sent do
		for _, value1 in value do
			table.insert(List, value1)
		end
	end
	return List
end

local function _(Tbl)
	local Copy = table.clone(Tbl)
	table.sort(Copy)
	
	return Copy
end

local _ = function(List): boolean
	local t = {}
	
	for _, value in List do
		if t[value] then
			return true
		end
		t[value] = true
	end
	return false
end

return function(p1, p2)
	-- upvalues: FakeInputStoreMockModule (copy), Parent (copy), DebugName (ref), Tbl (copy), CoreGui (copy), layoutSteps (copy), flatten (copy)
	local AfterEachFunction = p1.afterEach
	local DescribeFunction = p1.describe
	local ExpectFunction = p1.expect
	local ItFunction = p1.it
	local Jest = p1.jest
	local FakeInputStoreMockModuleResult = FakeInputStoreMockModule(AfterEachFunction)
	Jest.mock(Parent.Adaptivity.Input.getInputStore, function()
		-- upvalues: FakeInputStoreMockModuleResult (copy)
		return FakeInputStoreMockModuleResult.getInputStore
	end)
	Jest.mock(Parent.Impressions.attachImpressions, function()
		-- upvalues: Jest (copy), Parent (upval), DebugName (upval), Tbl (upval)
		local RequireActualResult = Jest.requireActual(Parent.Impressions.attachImpressions)
		
		return function(p3, p4, Tbl1)
			-- upvalues: DebugName (upval), RequireActualResult (copy), Tbl (upval)
			if p4.debugName == DebugName then
				local Copy = table.clone(Tbl1)
				
				function Copy.send(...)
					-- upvalues: Tbl1 (copy), Tbl (upval)
					local SendResult = Tbl1.send(...)
					
					return function(Tbl1)
						-- upvalues: Tbl (upval), SendResult (copy)
						table.insert(Tbl, table.clone(Tbl1))
						SendResult(Tbl1)
					end
				end
				
				return RequireActualResult(p3, p4, Copy)
			else
				return RequireActualResult(p3, p4, Tbl1)
			end
		end
	end)
	local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
	local FoundationModule = require(Parent.Foundation)
	local CodecsModule = require(Parent.HttpClient.codecs)
	local GetSeenLedgersModule = require(Parent.Impressions.getSeenLedgers)
	local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
	local TypedReactModule = require(Parent.TypedReact.TypedReact)
	local SignalsModule = require(Parent.Signals)
	
	return function(p3)
		-- upvalues: DebugName (upval), AfterEachFunction (copy), p2 (copy), Tbl (upval), FakeRuntimeHostsWithDisplayModule (copy), CodecsModule (copy), FakeInputStoreMockModuleResult (copy), SignalsModule (copy), Jest (copy), CoreGui (upval), CreateViewModelParentModule (copy), GetSeenLedgersModule (copy), TypedReactModule (copy), FoundationModule (copy), layoutSteps (upval), DescribeFunction (copy), ItFunction (copy), flatten (upval), ExpectFunction (copy)
		DebugName = `{p3.package}.{p3.component}`
		local Fixture: string = p3.fixture
		assert(Fixture ~= nil, `{p3.package}.{p3.component}: componentContract needs a component fixture`)
		local Match: string = string.match(Fixture, "([^/]+)%.json$") or p3.component
		local Fixtures = p3.fixtures
		local ComponentModule = p3.componentModule
		
		if Fixtures == nil or ComponentModule == nil then
			error(`{p3.package}.{p3.component}: componentContract needs the component's module and its package's fixtures`)
		end
		local List = {}
		AfterEachFunction(function()
			-- upvalues: p2 (upval), List (copy), Tbl (upval)
			p2.cleanup()
			
			for i = #List, 1, -1 do
				List[i]()
			end
			table.clear(List)
			table.clear(Tbl)
		end)
		local FakeRuntimeHostsWithDisplayModuleResult = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
		
		local function mount(p4)
			-- upvalues: CodecsModule (upval), Fixtures (copy), Match (copy), p3 (copy), FakeRuntimeHostsWithDisplayModuleResult (copy), FakeInputStoreMockModuleResult (upval), Tbl (upval), SignalsModule (upval), Jest (upval), CoreGui (upval), CreateViewModelParentModule (upval), List (copy), GetSeenLedgersModule (upval), ComponentModule (copy), p2 (upval), TypedReactModule (upval), FoundationModule (upval), layoutSteps (upval)
			local TryJsonDecodeResult = CodecsModule.tryJsonDecode(Fixtures[Match])
			assert(TryJsonDecodeResult ~= nil, `{p3.package}Dev has no fixture {Match} (or it is not JSON)`)
			local FakeRuntimeHostsWithDisplayModuleResultResult, FakeRuntimeHostsWithDisplayModuleResultResult2 = FakeRuntimeHostsWithDisplayModuleResult({ viewport = Vector2.new(1200, 800) })
			FakeInputStoreMockModuleResult.install()
			table.clear(Tbl)
			local Served = TryJsonDecodeResult.served
			
			if Served ~= nil then
				FakeRuntimeHostsWithDisplayModuleResultResult.respond(function(p5)
					-- upvalues: Served (copy), CodecsModule (upval)
					local ServedEntry = Served[string.match(p5.url, "^%a+://[^/]+(/[^?]*)") or p5.url]
					
					return if ServedEntry == nil then { ok = false, status = 404, body = "", headers = {} } else {
						ok = true,
						status = 200,
						body = CodecsModule.encodeJson(ServedEntry),
						headers = {}
					}
				end)
			end
			local ContractEntryName: string = `{p3.package}.{p3.component}.contractEntry`
			local Signal = SignalsModule.createSignal(p4.active == nil or p4.active)
			local FnResult = if TryJsonDecodeResult.send == nil then nil else Jest.fn()
			local Signal1, Signal2 = SignalsModule.createSignal(1)
			local ScrollFrame = Instance.new("ScrollingFrame")
			ScrollFrame.Size = UDim2.fromOffset(1200, 400)
			ScrollFrame.BackgroundTransparency = 1
			ScrollFrame.CanvasSize = UDim2.fromOffset(0, 0)
			ScrollFrame.AutomaticCanvasSize = Enum.AutomaticSize.XY
			ScrollFrame.Parent = CoreGui:WaitForChild("RobloxGui")
			local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ entryKey = ContractEntryName, isEntryActive = Signal })
			table.insert(List, function()
				-- upvalues: ViewModelParentModule2 (copy), GetSeenLedgersModule (upval), ContractEntryName (copy), FakeRuntimeHostsWithDisplayModuleResultResult2 (copy), ScrollFrame (copy)
				ViewModelParentModule2()
				GetSeenLedgersModule.releaseSeenLedger(ContractEntryName)
				FakeRuntimeHostsWithDisplayModuleResultResult2.destroy()
				ScrollFrame:Destroy()
			end)
			p2.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
				Component = TypedReactModule.createElement(ComponentModule.react(), {
					viewModel = ViewModelParentModule.createChild(ComponentModule.definition, SignalsModule.createComputed(function(p5)
						-- upvalues: TryJsonDecodeResult (copy), Jest (upval), FnResult (copy), Signal1 (copy)
						local Copy = table.clone(TryJsonDecodeResult.inputs)
						
						for _, callback in TryJsonDecodeResult.callbacks do
							Copy[callback] = Jest.fn()
						end
						for _, ref in TryJsonDecodeResult.refs do
							Copy[ref] = { current = nil }
						end
						if TryJsonDecodeResult.send ~= nil then
							Copy[TryJsonDecodeResult.send] = FnResult
						end
						local DataVersion = TryJsonDecodeResult.dataVersion
						
						if DataVersion ~= nil then
							Copy[DataVersion] = Signal1(p5)
						end
						return Copy
					end))(false)
				})
			}), { container = ScrollFrame })
			p2.act(layoutSteps)
			p2.act(function()
				-- upvalues: FakeRuntimeHostsWithDisplayModuleResultResult (copy)
				FakeRuntimeHostsWithDisplayModuleResultResult.advance(1.5)
			end)
			p2.act(layoutSteps)
			
			return {
				sent = Tbl,
				sendInput = FnResult,
				setVersion = function(p6)
					-- upvalues: p2 (upval), Signal2 (copy), layoutSteps (upval), FakeRuntimeHostsWithDisplayModuleResultResult (copy)
					p2.act(function()
						-- upvalues: Signal2 (upval), p6 (copy)
						Signal2(p6)
					end)
					p2.act(layoutSteps)
					p2.act(function()
						-- upvalues: FakeRuntimeHostsWithDisplayModuleResultResult (upval)
						FakeRuntimeHostsWithDisplayModuleResultResult.advance(1.5)
					end)
					p2.act(layoutSteps)
				end
			}
		end
		
		DescribeFunction(`{p3.package}.{p3.component} impressions contract`, function()
			-- upvalues: ItFunction (upval), mount (copy), flatten (upval), ExpectFunction (upval), p3 (copy)
			ItFunction("sends every visible item once after layout, never twice", function()
				-- upvalues: mount (upval), flatten (upval), ExpectFunction (upval)
				local MountResult = mount({})
				local FlattenResult = flatten(MountResult.sent)
				ExpectFunction(#FlattenResult > 0).toBe(true)
				local t = {}
				local Flag = false
				
				for _, value in FlattenResult do
					if t[value] then
						Flag = true
						break
					else
						t[value] = true
						continue
					end
				end
				ExpectFunction(Flag).toBe(false)
				
				if MountResult.sendInput ~= nil then
					ExpectFunction(MountResult.sendInput).toHaveBeenCalledTimes(#MountResult.sent)
					
					for i, value1 in MountResult.sent do
						ExpectFunction(MountResult.sendInput).toHaveBeenNthCalledWith(i, value1)
					end
				end
			end)
			ItFunction("sends nothing while its entry is not active", function()
				-- upvalues: mount (upval), ExpectFunction (upval)
				ExpectFunction(mount({ active = false }).sent).toEqual({})
			end)
			
			if p3.dataVersion ~= "static" then
				ItFunction("sends nothing more while the data version stays the same", function()
					-- upvalues: mount (upval), flatten (upval), ExpectFunction (upval)
					local MountResult = mount({})
					local Count = #flatten(MountResult.sent)
					MountResult.setVersion(1)
					ExpectFunction(#flatten(MountResult.sent)).toBe(Count)
				end)
				ItFunction("sends every visible item again, once, after a data version change", function()
					-- upvalues: mount (upval), flatten (upval), ExpectFunction (upval)
					local MountResult = mount({})
					local Copy = table.clone((flatten(MountResult.sent)))
					table.sort(Copy)
					local CountSent = #MountResult.sent
					MountResult.setVersion(2)
					local Copy1 = table.clone((flatten((table.move(MountResult.sent, CountSent + 1, #MountResult.sent, 1, {})))))
					table.sort(Copy1)
					ExpectFunction(Copy1).toEqual(Copy)
				end)
				
				return
			end
		end)
	end
end