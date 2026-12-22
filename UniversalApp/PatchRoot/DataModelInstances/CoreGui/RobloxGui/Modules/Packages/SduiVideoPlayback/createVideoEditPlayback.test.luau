local Parent = script:FindFirstAncestor("SduiVideoPlayback").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateFakeVideoFrameModule = require(Parent.Dev.HostDev.createFakeVideoFrame)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local BindableEvent = Instance.new("BindableEvent")

local function v5(_)
	return nil
end

Jest.mock(script.Parent.createVideoEditMusic, function()
	-- upvalues: v5 (ref)
	return function(p1)
		-- upvalues: v5 (upval)
		return v5(p1)
	end
end)
local GetServiceFunction = game.GetService
local GetService = Jest.spyOn(game, "GetService")
GetService.mockImplementation(function(_, p1)
	-- upvalues: BindableEvent (ref), GetServiceFunction (copy)
	return if p1 == "RunService" then { RenderStepped = BindableEvent.Event } else GetServiceFunction(game, p1)
end)
local CreateVideoEditPlaybackModule = require(script.Parent.createVideoEditPlayback)
local List = {}

local function setup(p1, p2)
	-- upvalues: CreateFakeVideoFrameModule (copy), BindableEvent (ref), Jest (copy), v5 (ref), CreateVideoEditPlaybackModule (copy), List (copy)
	local FakeVideoFrameModule = CreateFakeVideoFrameModule(10)
	local BindableEvent1 = Instance.new("BindableEvent")
	BindableEvent = BindableEvent1
	local FnResult = Jest.fn()
	local FnResult1 = Jest.fn()
	local FnResult2 = Jest.fn(function(_)
		-- upvalues: Jest (upval), FnResult (copy), FnResult1 (copy)
		return {
			setPosition = Jest.fn(),
			setPlaying = FnResult,
			destroy = FnResult1
		}
	end)
	v5 = FnResult2
	local FnResult3 = Jest.fn()
	local FnResult4 = Jest.fn()
	local VideoEditPlaybackModule = CreateVideoEditPlaybackModule(FakeVideoFrameModule, p1, function()
		-- upvalues: p2 (copy)
		return p2
	end, function()
		-- upvalues: FnResult3 (copy), FnResult4 (copy)
		return { onEnded = FnResult3, onLooped = FnResult4 }
	end)
	table.insert(List, VideoEditPlaybackModule)
	
	return {
		frame = FakeVideoFrameModule,
		playback = VideoEditPlaybackModule,
		step = BindableEvent1,
		createMusic = FnResult2,
		setPlaying = FnResult,
		destroyMusic = FnResult1,
		onEnded = FnResult3,
		onLooped = FnResult4
	}
end

AfterAllFunction(function()
	-- upvalues: GetService (copy)
	GetService.mockRestore()
end)
AfterEachFunction(function()
	-- upvalues: List (copy)
	for _, value in List do
		value.destroy()
	end
	table.clear(List)
end)
ItFunction("seeks to the trim start, then plays", function()
	-- upvalues: setup (copy), ExpectFunction (copy)
	local SetupResult = setup({ trim = { startTime = 2, endTime = 6 } }, false)
	ExpectFunction(SetupResult.frame.Playing).toBe(false)
	SetupResult.frame:load()
	task.wait()
	ExpectFunction(SetupResult.frame.TimePosition).toBe(2)
	ExpectFunction(SetupResult.frame.Playing).toBe(true)
end)
ItFunction("ends once at the trim end", function()
	-- upvalues: setup (copy), ExpectFunction (copy)
	local SetupResult = setup({ trim = { startTime = 2, endTime = 6 } }, false)
	SetupResult.frame:load()
	task.wait()
	SetupResult.frame.TimePosition = 6.1
	SetupResult.step:Fire()
	task.wait()
	SetupResult.step:Fire()
	task.wait()
	ExpectFunction(SetupResult.frame.TimePosition).toBe(6)
	ExpectFunction(SetupResult.frame.Playing).toBe(false)
	ExpectFunction(SetupResult.onEnded).toHaveBeenCalledTimes(1)
end)
ItFunction("restarts a trimmed loop when the physical video ends", function()
	-- upvalues: setup (copy), ExpectFunction (copy)
	local SetupResult = setup({ trim = { startTime = 2, endTime = 20 } }, true)
	SetupResult.frame:load()
	task.wait()
	SetupResult.frame.TimePosition = 10
	SetupResult.frame:finish()
	task.wait()
	ExpectFunction(SetupResult.frame.TimePosition).toBe(2)
	ExpectFunction(SetupResult.frame.Playing).toBe(true)
	ExpectFunction(SetupResult.onLooped).toHaveBeenCalledTimes(1)
	ExpectFunction(SetupResult.onEnded).never.toHaveBeenCalled()
end)
ItFunction("plays music only while unmuted and destroys it with the playback", function()
	-- upvalues: setup (copy), ExpectFunction (copy)
	local SetupResult = setup({ music = { assetId = "123", startTime = 4 } }, false)
	SetupResult.frame:load()
	task.wait()
	ExpectFunction(SetupResult.createMusic).never.toHaveBeenCalled()
	SetupResult.playback.setMuted(false)
	ExpectFunction(SetupResult.createMusic).toHaveBeenCalledTimes(1)
	ExpectFunction(SetupResult.setPlaying).toHaveBeenLastCalledWith(true)
	SetupResult.playback.setMuted(true)
	ExpectFunction(SetupResult.setPlaying).toHaveBeenLastCalledWith(false)
	SetupResult.playback.destroy()
	ExpectFunction(SetupResult.destroyMusic).toHaveBeenCalledTimes(1)
end)