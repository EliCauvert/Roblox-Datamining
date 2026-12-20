local Parent = script:FindFirstAncestor("Impressions").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local AfterEach = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local Jest = JestGlobalsModule.jest
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local MaxFramesModule = require(Parent.LayoutCore.MeasureBeforeShow.maxFrames)
local CreateVisibilityScanModule = require(script.Parent.createVisibilityScan)
local Callback = FakeRuntimeHostsModule(AfterEach)
local config = { min = Vector2.zero, max = Vector2.new(1000, 800) }

local function _(Y)
	return {
		AbsolutePosition = Vector2.new(0, Y),
		AbsoluteSize = Vector2.new(100, 100)
	}
end

local function targetsAt(...)
	local List = {}
	
	for _, value in { ... } do
		table.insert(List, {
			AbsolutePosition = Vector2.new(0, value),
			AbsoluteSize = Vector2.new(100, 100)
		})
	end
	return List
end

ItFunction("runs one throttled scan per window for 200 moving targets, however many requests come", function()
	-- upvalues: Callback (copy), CreateVisibilityScanModule (copy), SignalsModule (copy), config (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	local Frames = {}
	
	for i = 1, 200 do
		Frames[i] = {
			AbsolutePosition = Vector2.new(0, i * 10),
			AbsoluteSize = Vector2.new(100, 100)
		}
	end
	local Count = 0
	local VisibilityScanModule = CreateVisibilityScanModule({
		getBounds = SignalsModule.createSignal(config),
		timing = { intervalSec = 1 }
	})
	VisibilityScanModule.register({
		collect = function()
			-- upvalues: Count (ref), Frames (copy)
			Count += 1
			
			return Frames
		end,
		onScanned = function() end
	})
	ExpectFunction(Count).toBe(1)
	
	for _ = 1, 600 do
		for _, frame in Frames do
			frame.AbsolutePosition += Vector2.new(0, 1)
		end
		VisibilityScanModule.request()
		CallbackResult.advance(0.016666666666666666)
	end
	ExpectFunction(Count).toBe(11)
	VisibilityScanModule.destroy()
end)
ItFunction("scans at once when the bounds first get an area: a scan over none does not start the one-second wait", function()
	-- upvalues: Callback (copy), SignalsModule (copy), CreateVisibilityScanModule (copy), targetsAt (copy), ExpectFunction (copy), config (copy)
	Callback()
	local Signal, Signal2 = SignalsModule.createSignal({ min = Vector2.zero, max = Vector2.zero })
	local List = {}
	local VisibilityScanModule = CreateVisibilityScanModule({ getBounds = Signal, timing = { intervalSec = 1 } })
	VisibilityScanModule.register({
		collect = function()
			-- upvalues: targetsAt (upval)
			return targetsAt(100)
		end,
		onScanned = function(p1)
			-- upvalues: List (copy)
			table.insert(List, #p1)
		end
	})
	ExpectFunction(List).toEqual({ 0 })
	Signal2(config)
	ExpectFunction(List).toEqual({ 0, 1 })
	VisibilityScanModule.destroy()
end)
ItFunction("hands every batch of every scan the same visible array", function()
	-- upvalues: Callback (copy), CreateVisibilityScanModule (copy), SignalsModule (copy), config (copy), targetsAt (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	local List = {}
	local VisibilityScanModule = CreateVisibilityScanModule({
		getBounds = SignalsModule.createSignal(config),
		timing = { intervalSec = 1 }
	})
	
	local function batch()
		-- upvalues: targetsAt (upval), List (copy), ExpectFunction (upval)
		return {
			collect = function()
				-- upvalues: targetsAt (upval)
				return targetsAt(100, 2000)
			end,
			onScanned = function(p1)
				-- upvalues: List (upval), ExpectFunction (upval)
				table.insert(List, p1)
				ExpectFunction(#p1).toBe(1)
			end
		}
	end
	
	VisibilityScanModule.register((batch()))
	VisibilityScanModule.register((batch()))
	CallbackResult.advance(2)
	VisibilityScanModule.request()
	ExpectFunction(#List).toBeGreaterThanOrEqual(4)
	
	for _, value in List do
		ExpectFunction((rawequal(value, List[1]))).toBe(true)
	end
	VisibilityScanModule.destroy()
end)
ItFunction("visits every later batch when an earlier one unregisters during the scan, and skips none", function()
	-- upvalues: Callback (copy), CreateVisibilityScanModule (copy), SignalsModule (copy), config (copy), targetsAt (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	local VisibilityScanModule = CreateVisibilityScanModule({
		getBounds = SignalsModule.createSignal(config),
		timing = { intervalSec = 1 }
	})
	local List = {}
	local Callback1 = nil
	
	local function batch(p1, p2)
		-- upvalues: targetsAt (upval), List (ref), Callback1 (ref)
		return {
			collect = function()
				-- upvalues: targetsAt (upval)
				return targetsAt(100)
			end,
			onScanned = function()
				-- upvalues: List (upval), p1 (copy), p2 (copy), Callback1 (upval)
				table.insert(List, p1)
				
				if p2 and Callback1 then
					Callback1()
				end
			end
		}
	end
	
	Callback1 = VisibilityScanModule.register((batch("once", true)))
	VisibilityScanModule.register((batch("second", false)))
	VisibilityScanModule.register((batch("third", false)))
	List = {}
	CallbackResult.advance(2)
	ExpectFunction(List).toEqual({ "once", "second", "third" })
	List = {}
	VisibilityScanModule.request()
	CallbackResult.advance(2)
	ExpectFunction(List).toEqual({ "second", "third" })
	VisibilityScanModule.destroy()
end)
ItFunction("lets a batch destroy the scan during onScanned: the batches after it are not visited", function()
	-- upvalues: Callback (copy), CreateVisibilityScanModule (copy), SignalsModule (copy), config (copy), targetsAt (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	local VisibilityScanModule = CreateVisibilityScanModule({
		getBounds = SignalsModule.createSignal(config),
		timing = { intervalSec = 1 }
	})
	local List = {}
	VisibilityScanModule.register({
		collect = function()
			-- upvalues: targetsAt (upval)
			return targetsAt(100)
		end,
		onScanned = function()
			-- upvalues: List (copy), VisibilityScanModule (copy)
			table.insert(List, "first")
			VisibilityScanModule.destroy()
		end
	})
	VisibilityScanModule.register({
		collect = function()
			-- upvalues: targetsAt (upval)
			return targetsAt(100)
		end,
		onScanned = function()
			-- upvalues: List (copy)
			table.insert(List, "second")
		end
	})
	CallbackResult.advance(2)
	ExpectFunction(List).toEqual({ "first" })
end)

local _ = function()
	game:GetService("RunService").PreRender:Wait()
end

local function countingScan()
	-- upvalues: CreateVisibilityScanModule (copy), SignalsModule (copy), config (copy), targetsAt (copy)
	local VisibilityScanModule = CreateVisibilityScanModule({
		getBounds = SignalsModule.createSignal(config),
		timing = { intervalSec = 1 }
	})
	local Count = 0
	VisibilityScanModule.register({
		collect = function()
			-- upvalues: Count (ref), targetsAt (upval)
			Count += 1
			
			return targetsAt(100)
		end,
		onScanned = function() end
	})
	
	return VisibilityScanModule, function()
		-- upvalues: Count (ref)
		return Count
	end
end

ItFunction("requests one scan after the layout step, however many requests come in the same frame", function()
	-- upvalues: Callback (copy), countingScan (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	local CountingScanResult, CountingScanResult2 = countingScan()
	CallbackResult.advance(1)
	ExpectFunction(CountingScanResult2()).toBe(1)
	
	for _ = 1, 20 do
		CountingScanResult.requestAfterLayout()
	end
	game:GetService("RunService").PreRender:Wait()
	CallbackResult.advance(1)
	ExpectFunction(CountingScanResult2()).toBe(1)
	game:GetService("RunService").PreRender:Wait()
	game:GetService("RunService").PreRender:Wait()
	CallbackResult.advance(1)
	ExpectFunction(CountingScanResult2()).toBe(2)
	game:GetService("RunService").PreRender:Wait()
	game:GetService("RunService").PreRender:Wait()
	CallbackResult.advance(2)
	ExpectFunction(CountingScanResult2()).toBe(2)
	CountingScanResult.destroy()
end)
ItFunction("restarts the wait on each request and checks at the shared frame cap when requests never stop", function()
	-- upvalues: Callback (copy), countingScan (copy), MaxFramesModule (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	local CountingScanResult, CountingScanResult2 = countingScan()
	CallbackResult.advance(1)
	local PreRenderConnection = game:GetService("RunService").PreRender:Connect(function()
		-- upvalues: CountingScanResult (copy)
		CountingScanResult.requestAfterLayout()
	end)
	CountingScanResult.requestAfterLayout()
	
	for _ = 1, MaxFramesModule - 1 do
		game:GetService("RunService").PreRender:Wait()
		CallbackResult.advance(1)
	end
	ExpectFunction(CountingScanResult2()).toBe(1)
	game:GetService("RunService").PreRender:Wait()
	game:GetService("RunService").PreRender:Wait()
	CallbackResult.advance(1)
	PreRenderConnection:Disconnect()
	ExpectFunction(CountingScanResult2()).toBe(2)
	CountingScanResult.destroy()
end)

local function trackPreRenderConnections()
	-- upvalues: Jest (copy)
	local GetServiceFunction = game.GetService
	local RunService = game:GetService("RunService")
	local PreRender = RunService.PreRender
	local Count = 0
	local GetService = Jest.spyOn(game, "GetService")
	GetService.mockImplementation(function(_, p1)
		-- upvalues: GetServiceFunction (copy), Count (ref), PreRender (copy), RunService (copy)
		return if p1 == "RunService" then setmetatable({
			PreRender = {
				Connect = function(_, Callback)
					-- upvalues: Count (upval), PreRender (upval)
					Count += 1
					local Connection = PreRender:Connect(Callback)
					local Flag = true
					
					return {
						Disconnect = function()
							-- upvalues: Flag (ref), Count (upval), Connection (copy)
							if Flag then
								Flag = false
								Count -= 1
							end
							Connection:Disconnect()
						end
					}
				end,
				Wait = function(_)
					-- upvalues: PreRender (upval)
					return PreRender:Wait()
				end
			}
		}, { __index = RunService }) else GetServiceFunction(game, p1)
	end)
	
	return function()
		-- upvalues: Count (ref)
		return Count
	end, function()
		-- upvalues: GetService (copy)
		GetService.mockRestore()
	end
end

ItFunction("holds one layout connection per scan however many asks come, and none after a settle or a destroy", function()
	-- upvalues: Callback (copy), countingScan (copy), trackPreRenderConnections (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	local CountingScanResult, CountingScanResult2 = countingScan()
	CallbackResult.advance(1)
	local TrackPreRenderConnectionsResult, TrackPreRenderConnectionsResult2 = trackPreRenderConnections()
	
	for _ = 1, 20 do
		CountingScanResult.requestAfterLayout()
	end
	ExpectFunction(TrackPreRenderConnectionsResult()).toBe(1)
	game:GetService("RunService").PreRender:Wait()
	game:GetService("RunService").PreRender:Wait()
	game:GetService("RunService").PreRender:Wait()
	ExpectFunction(TrackPreRenderConnectionsResult()).toBe(0)
	CallbackResult.advance(1)
	ExpectFunction(CountingScanResult2()).toBe(2)
	CountingScanResult.requestAfterLayout()
	ExpectFunction(TrackPreRenderConnectionsResult()).toBe(1)
	CountingScanResult.destroy()
	ExpectFunction(TrackPreRenderConnectionsResult()).toBe(0)
	TrackPreRenderConnectionsResult2()
end)
ItFunction("checks again when the cap ends a wait that a target change one fire earlier is still inside", function()
	-- upvalues: Callback (copy), CreateVisibilityScanModule (copy), SignalsModule (copy), config (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	local Frame = {
		AbsolutePosition = Vector2.new(0, 100),
		AbsoluteSize = Vector2.new(100, 100)
	}
	Frame.AbsoluteSize = Vector2.zero
	local VisibilityScanModule = CreateVisibilityScanModule({
		getBounds = SignalsModule.createSignal(config),
		timing = { intervalSec = 1 }
	})
	local Count = 0
	VisibilityScanModule.register({
		collect = function()
			-- upvalues: Frame (copy)
			return if Frame.AbsoluteSize.X == 0 then {} else { Frame }
		end,
		onScanned = function(p1)
			-- upvalues: Count (ref)
			Count = #p1
		end
	})
	CallbackResult.advance(1)
	VisibilityScanModule.requestAfterLayout()
	local Count1 = 0
	local PreRenderConnection = game:GetService("RunService").PreRender:Connect(function()
		-- upvalues: Count1 (ref), VisibilityScanModule (copy), Frame (copy)
		Count1 += 1
		
		if Count1 <= 12 then
			VisibilityScanModule.requestAfterLayout()
			
			return
		end
		if Count1 == 15 then
			Frame.AbsoluteSize = Vector2.new(100, 100)
		end
	end)
	
	for _ = 1, 18 do
		game:GetService("RunService").PreRender:Wait()
	end
	PreRenderConnection:Disconnect()
	CallbackResult.advance(1)
	ExpectFunction(Count).toBe(1)
	VisibilityScanModule.destroy()
end)