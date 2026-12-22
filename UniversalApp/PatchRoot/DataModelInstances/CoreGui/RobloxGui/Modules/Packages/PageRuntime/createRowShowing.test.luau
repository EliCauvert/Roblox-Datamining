local Parent = script:FindFirstAncestor("PageRuntime").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateMountedKeysModule = require(Parent.PageRuntime.createMountedKeys)
local CreateRowShowingFunction = require(Parent.PageRuntime.createRowShowing).createRowShowing
local HoldWhileShowingFunction = require(Parent.PageRuntime.createRowShowing).holdWhileShowing
local SignalsModule = require(Parent.Signals)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it

local function isAttached(p1, p2)
	-- upvalues: SignalsModule (copy)
	return SignalsModule.createComputed(function(p3)
		-- upvalues: p1 (copy), p2 (copy)
		return p1.attached(p2, p3)
	end)(false)
end

local function rowKeyOf(p1)
	return p1.key
end

ItFunction("SHOULD keep the row attached through a same-key reassignment and let go at a reassignment to another row", function()
	-- upvalues: CreateMountedKeysModule (copy), SignalsModule (copy), CreateRowShowingFunction (copy), HoldWhileShowingFunction (copy), rowKeyOf (copy), ExpectFunction (copy), isAttached (copy)
	local MountedKeysModule = CreateMountedKeysModule()
	local config = { key = "a" }
	local Signal, Signal2 = SignalsModule.createSignal({ value = config })
	local RowShowing = CreateRowShowingFunction(Signal)
	local HoldWhileShowingResult: () -> () = HoldWhileShowingFunction(MountedKeysModule, RowShowing, rowKeyOf)
	RowShowing.setCommitted(config)
	ExpectFunction(isAttached(MountedKeysModule, "a")).toBe(true)
	local config1 = { key = "a" }
	Signal2({ value = config1 })
	ExpectFunction(RowShowing.showing(false)).toBe(false)
	ExpectFunction(isAttached(MountedKeysModule, "a")).toBe(true)
	RowShowing.setCommitted(config1)
	ExpectFunction(isAttached(MountedKeysModule, "a")).toBe(true)
	local config2 = { key = "b" }
	Signal2({ value = config2 })
	ExpectFunction(isAttached(MountedKeysModule, "a")).toBe(false)
	RowShowing.setCommitted(config2)
	ExpectFunction(isAttached(MountedKeysModule, "b")).toBe(true)
	Signal2(nil)
	ExpectFunction(isAttached(MountedKeysModule, "b")).toBe(false)
	HoldWhileShowingResult()
end)