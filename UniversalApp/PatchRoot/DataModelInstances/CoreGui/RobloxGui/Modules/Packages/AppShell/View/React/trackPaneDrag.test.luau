local JestGlobalsModule = require(script:FindFirstAncestor("AppShell").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local TrackPaneDragModule = require(script.Parent.trackPaneDrag)

local function fakeSignal()
	local List = {}
	
	return {
		Connect = function(_, Value)
			-- upvalues: List (copy)
			table.insert(List, Value)
			
			return {
				Disconnect = function()
					-- upvalues: List (upval), Value (copy)
					table.remove(List, table.find(List, Value))
				end
			}
		end
	}, function(...)
		-- upvalues: List (copy)
		for _, value in table.clone(List) do
			value(...)
		end
	end, function(): number
		-- upvalues: List (copy)
		return #List
	end
end

local function setup()
	-- upvalues: fakeSignal (copy), TrackPaneDragModule (copy)
	local FakeSignalResult, FakeSignalResult2, FakeSignalResult3 = fakeSignal()
	local FakeSignalResult1, FakeSignalResult2_1, FakeSignalResult3_1 = fakeSignal()
	local Input = {
		Position = vector.create(10, 10, 0),
		UserInputType = Enum.UserInputType.Touch,
		UserInputState = Enum.UserInputState.Begin,
		Changed = FakeSignalResult
	}
	local Log = { ends = 0, drags = {} }
	
	return {
		input = Input,
		log = Log,
		finish = TrackPaneDragModule(Input, FakeSignalResult1, {
			onDrag = function(p1)
				-- upvalues: Log (copy)
				table.insert(Log.drags, p1)
			end,
			onEnd = function()
				-- upvalues: Log (copy)
				Log.ends += 1
			end
		}),
		move = function(Position, Keyboard)
			-- upvalues: FakeSignalResult2_1 (copy)
			FakeSignalResult2_1({
				UserInputType = Keyboard or Enum.UserInputType.Touch,
				Position = Position
			})
		end,
		setState = function(UserInputState)
			-- upvalues: Input (copy), FakeSignalResult2 (copy)
			Input.UserInputState = UserInputState
			FakeSignalResult2("UserInputState")
		end,
		listeners = function()
			-- upvalues: FakeSignalResult3 (copy), FakeSignalResult3_1 (copy)
			return FakeSignalResult3() + FakeSignalResult3_1()
		end
	}
end

DescribeFunction("trackPaneDrag", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy)
	ItFunction("reports each move as a delta from the last position", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.move(vector.create(15, 12, 0))
		SetupResult.move(vector.create(14, 12, 0))
		ExpectFunction(SetupResult.log.drags).toEqual({ Vector2.new(5, 2), Vector2.new(-1, 0) })
	end)
	ItFunction("ignores a move of another input type", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.move(vector.create(15, 12, 0), Enum.UserInputType.Keyboard)
		ExpectFunction(#SetupResult.log.drags).toBe(0)
	end)
	
	for _, UserInputState in { Enum.UserInputState.End, Enum.UserInputState.Cancel } do
		ItFunction(`ends when its input {UserInputState.Name}s, once, with no listener left`, function()
			-- upvalues: setup (upval), ExpectFunction (upval), UserInputState (copy)
			local SetupResult = setup()
			ExpectFunction(SetupResult.listeners()).toBe(2)
			SetupResult.setState(UserInputState)
			ExpectFunction(SetupResult.log.ends).toBe(1)
			ExpectFunction(SetupResult.listeners()).toBe(0)
			SetupResult.setState(UserInputState)
			SetupResult.finish()
			ExpectFunction(SetupResult.log.ends).toBe(1)
		end)
	end
	ItFunction("ends early when asked, once, with no listener left", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.finish()
		ExpectFunction(SetupResult.log.ends).toBe(1)
		ExpectFunction(SetupResult.listeners()).toBe(0)
		SetupResult.setState(Enum.UserInputState.End)
		ExpectFunction(SetupResult.log.ends).toBe(1)
	end)
end)