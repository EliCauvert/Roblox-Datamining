local Parent = script:FindFirstAncestor("HostDev").Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local CreateSettleModule = require(script.Parent.Parent.Parent.createSettle)
local RunService = game:GetService("RunService")
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)

local function LateText()
	-- upvalues: TypedReactModule (copy), RunService (copy)
	local Before, Before2 = TypedReactModule.useState("before")
	TypedReactModule.useEffect(function()
		-- upvalues: RunService (upval), Before2 (copy)
		local Count = 0
		local HeartbeatConnection = RunService.Heartbeat:Connect(function()
			-- upvalues: Count (ref), Before2 (upval)
			Count += 1
			
			if Count == 3 then
				Before2("after")
			end
		end)
		
		return function()
			-- upvalues: HeartbeatConnection (copy)
			HeartbeatConnection:Disconnect()
		end
	end, {})
	
	return TypedReactModule.createElement("TextLabel", { Text = Before })
end

ItFunction("returns once the assertion stops throwing", function()
	-- upvalues: CreateSettleModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), LateText (copy), ExpectFunction (copy)
	local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(LateText))
	CreateSettleModule(ReactTestingLibraryModule.waitFor)(function()
		-- upvalues: ExpectFunction (upval), RenderResult (copy)
		ExpectFunction(RenderResult.getByText("after")).toBeDefined()
	end)
end)
ItFunction("a wait left polling by a finished test lets the next test's updates flush", function()
	-- upvalues: CreateSettleModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), LateText (copy), ExpectFunction (copy)
	local SettleModule = CreateSettleModule(ReactTestingLibraryModule.waitFor)
	local Count = 0
	local Returned = "pending"
	task.spawn(function()
		-- upvalues: SettleModule (copy), Count (ref), Returned (ref)
		Returned = if pcall(function()
			-- upvalues: SettleModule (upval), Count (upval)
			SettleModule(function()
				-- upvalues: Count (upval)
				Count += 1
				error("never settles")
			end)
		end) then "returned" else "raised"
	end)
	local Count1: number = Count
	local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(LateText))
	CreateSettleModule(ReactTestingLibraryModule.waitFor)(function()
		-- upvalues: ExpectFunction (upval), RenderResult (copy)
		ExpectFunction(RenderResult.getByText("after")).toBeDefined()
	end)
	ExpectFunction(Count).toBe(Count1)
	task.wait()
	ExpectFunction(Returned).toBe("raised")
end)
ItFunction("a wait that never settles raises both bounds and the assertion's last error", function()
	-- upvalues: CreateSettleModule (copy), ReactTestingLibraryModule (copy), ExpectFunction (copy)
	local SettleModule = CreateSettleModule(ReactTestingLibraryModule.waitFor, 5, 2)
	local Success, Result = pcall(function()
		-- upvalues: SettleModule (copy)
		SettleModule(function()
			error("still loading", 0)
		end)
	end)
	ExpectFunction(Success).toBe(false)
	ExpectFunction(Result).toBe("settle timed out after 5 frames and 2 checks: still loading")
end)
ItFunction("a wait that never settles with the default bounds raises them in its message", function()
	-- upvalues: CreateSettleModule (copy), ReactTestingLibraryModule (copy), ExpectFunction (copy)
	local SettleModule = CreateSettleModule(ReactTestingLibraryModule.waitFor)
	local Success, Result = pcall(function()
		-- upvalues: SettleModule (copy)
		SettleModule(function()
			error("still loading", 0)
		end)
	end)
	ExpectFunction(Success).toBe(false)
	ExpectFunction(string.find(tostring(Result), "settle timed out after 8000 frames and 14 checks: still loading", 1, true) ~= nil).toBe(true)
end)
ItFunction("a wait that passes after many frames but few checks passes", function()
	-- upvalues: CreateSettleModule (copy), ReactTestingLibraryModule (copy), ExpectFunction (copy)
	local SettleModule: (any) -> () = CreateSettleModule(ReactTestingLibraryModule.waitFor, 3, 5)
	local Count = 0
	SettleModule(function()
		-- upvalues: Count (ref)
		Count += 1
		
		if Count < 3 then
			error("not yet", 0)
		end
	end)
	ExpectFunction(Count).toBe(3)
end)
ItFunction("a wait that passes after many checks but few frames passes", function()
	-- upvalues: CreateSettleModule (copy), ReactTestingLibraryModule (copy), ExpectFunction (copy)
	local SettleModule: (any) -> () = CreateSettleModule(ReactTestingLibraryModule.waitFor, 1000000, 2)
	local Count = 0
	SettleModule(function()
		-- upvalues: Count (ref)
		Count += 1
		
		if Count < 6 then
			error("not yet", 0)
		end
	end)
	ExpectFunction(Count).toBe(6)
end)
ItFunction("a failing expect that reaches the bound keeps its matcher text in the message", function()
	-- upvalues: CreateSettleModule (copy), ReactTestingLibraryModule (copy), ExpectFunction (copy)
	local SettleModule = CreateSettleModule(ReactTestingLibraryModule.waitFor, 5, 2)
	local Success, Result = pcall(function()
		-- upvalues: SettleModule (copy), ExpectFunction (upval)
		SettleModule(function()
			-- upvalues: ExpectFunction (upval)
			ExpectFunction(1).toBe(2)
		end)
	end)
	ExpectFunction(Success).toBe(false)
	ExpectFunction(string.find(tostring(Result), "settle timed out after 5 frames and 2 checks: ", 1, true) ~= nil).toBe(true)
	ExpectFunction(string.find(tostring(Result), "toBe", 1, true) ~= nil).toBe(true)
end)
ItFunction("a wait that settles before the bound passes", function()
	-- upvalues: CreateSettleModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), LateText (copy), ExpectFunction (copy)
	local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(LateText))
	CreateSettleModule(ReactTestingLibraryModule.waitFor, 5000)(function()
		-- upvalues: ExpectFunction (upval), RenderResult (copy)
		ExpectFunction(RenderResult.getByText("after")).toBeDefined()
	end)
end)
ItFunction("a timed-out wait stops polling and leaves the next wait free to start", function()
	-- upvalues: CreateSettleModule (copy), ReactTestingLibraryModule (copy), ExpectFunction (copy)
	local SettleModule = CreateSettleModule(ReactTestingLibraryModule.waitFor, 3, 2)
	local Count = 0
	pcall(function()
		-- upvalues: SettleModule (copy), Count (ref)
		SettleModule(function()
			-- upvalues: Count (upval)
			Count += 1
			error("never", 0)
		end)
	end)
	local Count1: number = Count
	local Count2 = 0
	CreateSettleModule(ReactTestingLibraryModule.waitFor)(function()
		-- upvalues: Count2 (ref)
		Count2 += 1
		
		if Count2 < 3 then
			error("check again", 0)
		end
	end)
	ExpectFunction(Count).toBe(Count1)
	local SettleModule1: (any) -> () = CreateSettleModule(ReactTestingLibraryModule.waitFor)
	local Flag = false
	SettleModule1(function()
		-- upvalues: Flag (ref)
		Flag = true
	end)
	ExpectFunction(Flag).toBe(true)
end)