local Parent = script:FindFirstAncestor("PageRuntime").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local BeforeAllFunction = JestGlobalsModule.beforeAll
local AfterAllFunction = JestGlobalsModule.afterAll
local AfterEach = JestGlobalsModule.afterEach
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local StepFramesModule = require(Parent.Dev.HostDev.stepFrames)
local CreateTetheredRevealModule = require(script.Parent.createTetheredReveal)
DescribeFunction("createTetheredReveal", function()
	-- upvalues: FakeRuntimeHostsModule (copy), AfterEach (copy), BeforeAllFunction (copy), Jest (copy), AfterAllFunction (copy), CreateTetheredRevealModule (copy), StepFramesModule (copy), ItFunction (copy), SignalsModule (copy), ExpectFunction (copy)
	FakeRuntimeHostsModule(AfterEach)
	local BindableEvent = Instance.new("BindableEvent")
	local GetServiceFunction = game.GetService
	BeforeAllFunction(function()
		-- upvalues: Jest (upval), BindableEvent (copy), GetServiceFunction (copy)
		Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
			-- upvalues: BindableEvent (upval), GetServiceFunction (upval)
			return if p1 == "RunService" then { PreRender = BindableEvent.Event } else GetServiceFunction(game, p1)
		end)
	end)
	AfterAllFunction(function()
		-- upvalues: Jest (upval)
		Jest.restoreAllMocks()
	end)
	
	local function setup()
		-- upvalues: CreateTetheredRevealModule (upval)
		local List = {}
		local Count = 0
		
		return CreateTetheredRevealModule({
			onDispose = function(p1)
				-- upvalues: List (copy)
				table.insert(List, p1)
			end
		}, {
			ref = function()
				-- upvalues: Count (ref)
				Count += 1
			end
		}), function()
			-- upvalues: List (copy)
			for _, value in List do
				value()
			end
		end, function()
			-- upvalues: Count (ref)
			return Count
		end
	end
	
	local function _()
		-- upvalues: StepFramesModule (upval), BindableEvent (copy)
		StepFramesModule(4, "the tethered reveal's frames", {
			step = function()
				-- upvalues: BindableEvent (upval)
				BindableEvent:Fire()
				task.wait()
			end
		})
	end
	
	ItFunction("builds no node until the content frame mounts, the first open hides it until measured", function()
		-- upvalues: SignalsModule (upval), setup (copy), ExpectFunction (upval), StepFramesModule (upval), BindableEvent (copy)
		local Count = 0
		local config = {
			createSignal = SignalsModule.createSignal,
			createComputed = SignalsModule.createComputed,
			createEffect = SignalsModule.createEffect
		}
		
		for i, value in config do
			SignalsModule[i] = function(...)
				-- upvalues: Count (ref), value (copy)
				Count += 1
				
				return value(...)
			end
		end
		local Success, Result = pcall(function()
			-- upvalues: setup (upval), ExpectFunction (upval), Count (ref), StepFramesModule (upval), BindableEvent (upval)
			local SetupResult: (any) -> () = setup()
			ExpectFunction(Count).toBe(0)
			local Frame = Instance.new("Frame")
			SetupResult(Frame)
			ExpectFunction(Count).toBeGreaterThan(0)
			ExpectFunction(Frame.Visible).toBe(false)
			StepFramesModule(4, "the tethered reveal's frames", {
				step = function()
					-- upvalues: BindableEvent (upval)
					BindableEvent:Fire()
					task.wait()
				end
			})
			ExpectFunction(Frame.Visible).toBe(true)
			SetupResult(nil)
			Frame:Destroy()
		end)
		
		for i1, value1 in config do
			SignalsModule[i1] = value1
		end
		if not Success then
			error(Result, 0)
		end
	end)
	ItFunction("a detach keeps a shown frame shown: the reveal builds and runs nothing on it", function()
		-- upvalues: setup (copy), StepFramesModule (upval), BindableEvent (copy), ExpectFunction (upval)
		local SetupResult: (any) -> () = setup()
		local Frame = Instance.new("Frame")
		Frame.Size = UDim2.fromOffset(200, 100)
		SetupResult(Frame)
		StepFramesModule(4, "the tethered reveal's frames", {
			step = function()
				-- upvalues: BindableEvent (upval)
				BindableEvent:Fire()
				task.wait()
			end
		})
		ExpectFunction(Frame.Visible).toBe(true)
		Frame.Size = UDim2.fromOffset(320, 140)
		task.wait()
		ExpectFunction(Frame.Visible).toBe(true)
		ExpectFunction(Frame.Size).toEqual(UDim2.fromOffset(320, 140))
		Frame:Destroy()
	end)
	ItFunction("a different content frame (the next open) hides it until it is measured", function()
		-- upvalues: setup (copy), StepFramesModule (upval), BindableEvent (copy), ExpectFunction (upval)
		local SetupResult: (any) -> () = setup()
		local Frame = Instance.new("Frame")
		SetupResult(Frame)
		StepFramesModule(4, "the tethered reveal's frames", {
			step = function()
				-- upvalues: BindableEvent (upval)
				BindableEvent:Fire()
				task.wait()
			end
		})
		ExpectFunction(Frame.Visible).toBe(true)
		SetupResult(nil)
		local Frame1 = Instance.new("Frame")
		SetupResult(Frame1)
		ExpectFunction(Frame1.Visible).toBe(false)
		StepFramesModule(4, "the tethered reveal's frames", {
			step = function()
				-- upvalues: BindableEvent (upval)
				BindableEvent:Fire()
				task.wait()
			end
		})
		ExpectFunction(Frame1.Visible).toBe(true)
		Frame:Destroy()
		Frame1:Destroy()
	end)
	ItFunction("the same frame again keeps its step, and passes every ref to the controller", function()
		-- upvalues: setup (copy), StepFramesModule (upval), BindableEvent (copy), ExpectFunction (upval)
		local SetupResult, _, SetupResult3 = setup()
		local Frame = Instance.new("Frame")
		SetupResult(Frame)
		StepFramesModule(4, "the tethered reveal's frames", {
			step = function()
				-- upvalues: BindableEvent (upval)
				BindableEvent:Fire()
				task.wait()
			end
		})
		SetupResult(Frame)
		ExpectFunction(Frame.Visible).toBe(true)
		ExpectFunction(SetupResult3()).toBe(2)
		Frame:Destroy()
	end)
	ItFunction("the final dispose releases the step: the frame is no longer driven", function()
		-- upvalues: setup (copy), ExpectFunction (upval), StepFramesModule (upval), BindableEvent (copy)
		local SetupResult, SetupResult2 = setup()
		local Frame = Instance.new("Frame")
		SetupResult(Frame)
		ExpectFunction(Frame.Visible).toBe(false)
		SetupResult2()
		StepFramesModule(4, "the tethered reveal's frames", {
			step = function()
				-- upvalues: BindableEvent (upval)
				BindableEvent:Fire()
				task.wait()
			end
		})
		ExpectFunction(Frame.Visible).toBe(false)
		Frame:Destroy()
	end)
end)