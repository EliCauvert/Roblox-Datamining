local Parent = script:FindFirstAncestor("AppFocus").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local CreateButtonHoldStoreFunction = require(script.Parent.createButtonHoldStore).createButtonHoldStore
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it

local function fakeFrames()
	local List = {}
	local v1 = nil
	v1 = {
		connections = 0,
		Connect = function(_, Value)
			-- upvalues: List (copy), v1 (ref)
			table.insert(List, Value)
			local v2 = v1
			v2.connections += 1
			
			return {
				Disconnect = function()
					-- upvalues: List (upval), Value (copy), v1 (upval)
					table.remove(List, table.find(List, Value))
					local v3 = v1
					v3.connections -= 1
				end
			}
		end,
		Fire = function(_)
			-- upvalues: List (copy)
			for _, value in table.clone(List) do
				value()
			end
		end
	}
	
	return v1
end

local function setup()
	-- upvalues: fakeFrames (copy), CreateButtonHoldStoreFunction (copy)
	local Total = 0
	local FakeFramesResult = fakeFrames()
	
	return CreateButtonHoldStoreFunction({
		clock = {
			now = function()
				-- upvalues: Total (ref)
				return Total
			end,
			delay = function()
				return function() end
			end,
			wallTimeMillis = function(): number
				return 0
			end
		},
		frames = function()
			-- upvalues: FakeFramesResult (copy)
			return FakeFramesResult
		end
	}), FakeFramesResult, function(Amount)
		-- upvalues: Total (ref), FakeFramesResult (copy)
		Total += Amount
		FakeFramesResult:Fire()
	end
end

ItFunction("SHOULD list a held event with progress over its seconds and drop it when the hold ends", function()
	-- upvalues: setup (copy), ExpectFunction (copy)
	local SetupResult, SetupResult2, SetupResult3 = setup()
	ExpectFunction(SetupResult.getHolds(false)).toEqual({})
	ExpectFunction(SetupResult2.connections).toBe(0)
	SetupResult.start("HoldToPlay", 0.75)
	local Holds = SetupResult.getHolds(false)
	ExpectFunction(Holds.HoldToPlay(false)).toBe(0)
	ExpectFunction(SetupResult2.connections).toBe(1)
	SetupResult3(0.375)
	ExpectFunction(Holds.HoldToPlay(false)).toBe(0.5)
	SetupResult3(2)
	ExpectFunction(Holds.HoldToPlay(false)).toBe(1)
	SetupResult.stop("HoldToPlay")
	ExpectFunction(SetupResult.getHolds(false)).toEqual({})
	ExpectFunction(SetupResult2.connections).toBe(0)
end)
ItFunction("SHOULD copy the list only when a hold starts or ends, never on a frame", function()
	-- upvalues: setup (copy), SignalsModule (copy), ExpectFunction (copy)
	local SetupResult, _, SetupResult3 = setup()
	local Count = 0
	local Effect: () -> () = SignalsModule.createEffect(function(p1)
		-- upvalues: SetupResult (copy), Count (ref)
		SetupResult.getHolds(p1)
		Count += 1
	end)
	ExpectFunction(Count).toBe(1)
	SetupResult.start("HoldToPlay", 1)
	SetupResult.start("HoldToPlay", 1)
	ExpectFunction(Count).toBe(2)
	SetupResult3(0.25)
	SetupResult3(0.25)
	ExpectFunction(Count).toBe(2)
	SetupResult.start("HoldToAddFriend", 1)
	ExpectFunction(Count).toBe(3)
	SetupResult.stop("HoldToPlay")
	SetupResult.stop("HoldToPlay")
	ExpectFunction(Count).toBe(4)
	ExpectFunction(SetupResult.getHolds(false).HoldToAddFriend).never.toBe(nil)
	SetupResult.dispose()
	Effect()
end)
ItFunction("SHOULD stop advancing and release the frame signal on dispose", function()
	-- upvalues: setup (copy), ExpectFunction (copy)
	local SetupResult, SetupResult2, SetupResult3 = setup()
	SetupResult.start("HoldToPlay", 1)
	local HoldToPlayFunction = SetupResult.getHolds(false).HoldToPlay
	SetupResult.dispose()
	ExpectFunction(SetupResult2.connections).toBe(0)
	SetupResult3(1)
	ExpectFunction(HoldToPlayFunction(false)).toBe(0)
end)