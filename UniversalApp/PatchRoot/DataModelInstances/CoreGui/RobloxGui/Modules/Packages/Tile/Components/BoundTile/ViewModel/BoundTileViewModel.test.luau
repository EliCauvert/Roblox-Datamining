local Parent = script:FindFirstAncestor("Components").Parent.Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local SignalsModule = require(Parent.Signals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Config = nil
Jest.mock(Parent.AppFocus.createFocusManager, function()
	-- upvalues: Jest (copy), Parent (copy), Config (ref)
	local Copy = table.clone((Jest.requireActual(Parent.AppFocus.createFocusManager)))
	
	function Copy.getFocusManager()
		-- upvalues: Config (upval)
		return Config
	end
	
	return Copy
end)
local Count = 0
Jest.mock(Parent.AppFocus.createHoldGesture, function()
	-- upvalues: Jest (copy), Parent (copy), Count (ref)
	local RequireActualResult = Jest.requireActual(Parent.AppFocus.createHoldGesture)
	
	return function(p1)
		-- upvalues: Count (upval), RequireActualResult (copy)
		Count += 1
		
		return RequireActualResult(p1)
	end
end)
local BoundTileViewModelModule = require(script.Parent.BoundTileViewModel)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local List = {}

local function createScope()
	-- upvalues: List (copy), SignalsModule (copy)
	return {
		effect = function(p1)
			-- upvalues: List (upval), SignalsModule (upval)
			table.insert(List, SignalsModule.createEffect(p1))
		end,
		onDispose = function(p1)
			-- upvalues: List (upval)
			table.insert(List, p1)
		end
	}
end

AfterEachFunction(function()
	-- upvalues: Count (ref), List (copy)
	Count = 0
	
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)
DescribeFunction("Tile ViewModel hold action", function()
	-- upvalues: ItFunction (copy), Callback (copy), Config (ref), Jest (copy), SignalsModule (copy), BoundTileViewModelModule (copy), createScope (copy), ExpectFunction (copy), CountNodesModule (copy), Count (ref)
	ItFunction("SHOULD run onHoldCompleted once with the tile and swallow the release's press", function()
		-- upvalues: Callback (upval), Config (upval), Jest (upval), SignalsModule (upval), BoundTileViewModelModule (upval), createScope (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local v1 = nil
		Config = {
			holdOnTarget = function(p1)
				-- upvalues: v1 (ref)
				v1 = p1
				
				return function()
					-- upvalues: v1 (upval)
					v1 = nil
				end
			end
		}
		local FnResult = Jest.fn()
		local FnResult1 = Jest.fn()
		local Signal = SignalsModule.createSignal({
			onActivated = FnResult1,
			onHoldCompleted = FnResult,
			holdActionConfig = {
				focusNavigationEventName = "HoldToPlay",
				keyCode = Enum.KeyCode.ButtonA
			}
		})
		local TileResult = BoundTileViewModelModule({
			scope = createScope(),
			inputs = Signal,
			defaultFocusRef = function()
				return nil
			end,
			peekInputs = function()
				-- upvalues: Signal (copy)
				return Signal(false)
			end,
			whileAttached = function(Callback: (any) -> ())
				-- upvalues: createScope (upval)
				Callback((createScope()))
			end
		}).tile(false)
		local Frame = Instance.new("Frame")
		TileResult.onSelectionGained()
		ExpectFunction(v1).toBeNil()
		TileResult.onGuiObjectChanged(Frame)
		ExpectFunction(v1).never.toBeNil()
		v1.onComplete()
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		ExpectFunction(FnResult).toHaveBeenCalledWith(Frame)
		TileResult.onActivated()
		ExpectFunction(FnResult1).never.toHaveBeenCalled()
		v1.onHoldChanged(nil)
		TileResult.onActivated()
		ExpectFunction(FnResult1).never.toHaveBeenCalled()
		CallbackResult.advance(0)
		TileResult.onActivated()
		ExpectFunction(FnResult1).toHaveBeenCalledTimes(1)
		TileResult.onSelectionLost()
		ExpectFunction(v1).toBeNil()
	end)
	ItFunction("SHOULD arm a key hold for any event name the server declares, on its declared key", function()
		-- upvalues: Callback (upval), Config (upval), Jest (upval), SignalsModule (upval), BoundTileViewModelModule (upval), createScope (upval), ExpectFunction (upval)
		Callback()
		local v1 = nil
		Config = {
			holdOnTarget = function(p1)
				-- upvalues: v1 (ref)
				v1 = p1
				
				return function()
					-- upvalues: v1 (upval)
					v1 = nil
				end
			end
		}
		local FnResult = Jest.fn()
		local Signal = SignalsModule.createSignal({
			onHoldCompleted = FnResult,
			holdActionConfig = {
				focusNavigationEventName = "HoldToAddFriend",
				keyCode = Enum.KeyCode.ButtonX
			}
		})
		local TileResult = BoundTileViewModelModule({
			scope = createScope(),
			inputs = Signal,
			defaultFocusRef = function()
				return nil
			end,
			peekInputs = function()
				-- upvalues: Signal (copy)
				return Signal(false)
			end,
			whileAttached = function(Callback: (any) -> ())
				-- upvalues: createScope (upval)
				Callback((createScope()))
			end
		}).tile(false)
		local Frame = Instance.new("Frame")
		TileResult.onSelectionGained()
		TileResult.onGuiObjectChanged(Frame)
		ExpectFunction(v1).never.toBeNil()
		ExpectFunction(v1.keyCodes).toEqual({ Enum.KeyCode.ButtonX })
		ExpectFunction(v1.action).toBe("HoldToPlay")
		ExpectFunction(v1.eventName).toBe("HoldToAddFriend")
		v1.onComplete()
		ExpectFunction(FnResult).toHaveBeenCalledWith(Frame)
	end)
	ItFunction("SHOULD log a hold config that has an event name but no key", function()
		-- upvalues: Callback (upval), Config (upval), SignalsModule (upval), Jest (upval), BoundTileViewModelModule (upval), createScope (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		Config = {
			holdOnTarget = function()
				return function() end
			end
		}
		local Signal = SignalsModule.createSignal({
			onHoldCompleted = Jest.fn(),
			holdActionConfig = { focusNavigationEventName = "HoldToAddFriend" }
		})
		local TileResult = BoundTileViewModelModule({
			scope = createScope(),
			inputs = Signal,
			defaultFocusRef = function()
				return nil
			end,
			peekInputs = function()
				-- upvalues: Signal (copy)
				return Signal(false)
			end,
			whileAttached = function(Callback: (any) -> ())
				-- upvalues: createScope (upval)
				Callback((createScope()))
			end
		}).tile(false)
		TileResult.onSelectionGained()
		TileResult.onGuiObjectChanged(Instance.new("Frame"))
		ExpectFunction(#CallbackResult.recorded.logs).toBeGreaterThan(0)
		ExpectFunction(CallbackResult.recorded.logs[1].level).toBe("Warning")
	end)
	ItFunction("SHOULD log an unusable hold config once, not on each selection change", function()
		-- upvalues: Callback (upval), Config (upval), SignalsModule (upval), Jest (upval), BoundTileViewModelModule (upval), createScope (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		Config = {
			holdOnTarget = function()
				return function() end
			end
		}
		local Signal = SignalsModule.createSignal({
			onHoldCompleted = Jest.fn(),
			holdActionConfig = { focusNavigationEventName = "HoldToAddFriend" }
		})
		local TileResult = BoundTileViewModelModule({
			scope = createScope(),
			inputs = Signal,
			defaultFocusRef = function()
				return nil
			end,
			peekInputs = function()
				-- upvalues: Signal (copy)
				return Signal(false)
			end,
			whileAttached = function(Callback: (any) -> ())
				-- upvalues: createScope (upval)
				Callback((createScope()))
			end
		}).tile(false)
		TileResult.onGuiObjectChanged(Instance.new("Frame"))
		TileResult.onSelectionGained()
		TileResult.onSelectionLost()
		TileResult.onSelectionGained()
		ExpectFunction(#CallbackResult.recorded.logs).toBe(1)
	end)
	ItFunction("SHOULD mount with at most one subscription and one effect and register one hold per selection", function()
		-- upvalues: Callback (upval), Config (upval), SignalsModule (upval), Jest (upval), CountNodesModule (upval), BoundTileViewModelModule (upval), createScope (upval), ExpectFunction (upval), Count (upval)
		Callback()
		local Count1 = 0
		Config = {
			holdOnTarget = function()
				-- upvalues: Count1 (ref)
				Count1 += 1
				
				return function() end
			end
		}
		local Signal = SignalsModule.createSignal({
			onHoldCompleted = Jest.fn(),
			holdActionConfig = {
				focusNavigationEventName = "HoldToPlay",
				keyCode = Enum.KeyCode.ButtonA
			}
		})
		local TileResult = nil
		local CountNodesModuleResult = CountNodesModule(function()
			-- upvalues: BoundTileViewModelModule (upval), createScope (upval), Signal (copy), TileResult (ref)
			local BoundTileViewModelModuleResult = BoundTileViewModelModule({
				scope = createScope(),
				inputs = Signal,
				defaultFocusRef = function()
					return nil
				end,
				peekInputs = function()
					-- upvalues: Signal (upval)
					return Signal(false)
				end,
				whileAttached = function(Callback: (any) -> ())
					-- upvalues: createScope (upval)
					Callback((createScope()))
				end
			})
			BoundTileViewModelModuleResult.tile(false).onGuiObjectChanged(Instance.new("Frame"))
			TileResult = BoundTileViewModelModuleResult.tile(false)
		end)
		ExpectFunction(CountNodesModuleResult.effects).toBeLessThanOrEqual(1)
		ExpectFunction(CountNodesModuleResult.computeds).toBeLessThanOrEqual(0)
		ExpectFunction(Count1).toBeLessThanOrEqual(1)
		ExpectFunction(Count).toBe(0)
		Count1 = 0
		TileResult.onSelectionGained()
		ExpectFunction(Count).toBe(1)
		ExpectFunction(Count1).toBeLessThanOrEqual(1)
	end)
end)
DescribeFunction("Tile ViewModel state", function()
	-- upvalues: BoundTileViewModelModule (copy), createScope (copy), ItFunction (copy), Callback (copy), SignalsModule (copy), List (copy), ExpectFunction (copy), Config (ref), Count (ref), Jest (copy)
	local function create(Callback, AttachNow)
		-- upvalues: BoundTileViewModelModule (upval), createScope (upval)
		return BoundTileViewModelModule({
			scope = createScope(),
			inputs = Callback,
			defaultFocusRef = function()
				return nil
			end,
			peekInputs = function()
				-- upvalues: Callback (copy)
				return Callback(false)
			end,
			whileAttached = AttachNow
		}).tile
	end
	
	local function attachNow(Callback: (any) -> ())
		-- upvalues: createScope (upval)
		Callback((createScope()))
	end
	
	ItFunction("SHOULD tell a reader of isHovered about the first pointer hover", function()
		-- upvalues: Callback (upval), SignalsModule (upval), create (copy), attachNow (copy), List (upval), ExpectFunction (upval)
		Callback()
		local CreateResult = create(SignalsModule.createSignal({}), attachNow)
		local List1 = {}
		table.insert(List, SignalsModule.createEffect(function(p1)
			-- upvalues: List1 (copy), CreateResult (copy)
			table.insert(List1, CreateResult(p1).isHovered)
		end))
		ExpectFunction(List1).toEqual({ false })
		CreateResult(false).onMouseEnter()
		ExpectFunction(List1).toEqual({ false, true })
		CreateResult(false).onMouseLeave()
		ExpectFunction(List1).toEqual({ false, true, false })
	end)
	ItFunction("SHOULD arm a touch long press the inputs gain after mount", function()
		-- upvalues: Callback (upval), Config (upval), SignalsModule (upval), create (copy), attachNow (copy), ExpectFunction (upval), Count (upval), Jest (upval)
		Callback()
		Config = {
			holdOnTarget = function()
				return function() end
			end
		}
		local Signal, Signal2 = SignalsModule.createSignal({})
		create(Signal, attachNow)(false).onGuiObjectChanged(Instance.new("Frame"))
		ExpectFunction(Count).toBe(0)
		Signal2({ onTouchLongPress = Jest.fn() })
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("SHOULD make no gesture while detached", function()
		-- upvalues: Callback (upval), Config (upval), SignalsModule (upval), Jest (upval), create (copy), ExpectFunction (upval), Count (upval)
		Callback()
		Config = {
			holdOnTarget = function()
				return function() end
			end
		}
		local List = {}
		local CreateResult = create(SignalsModule.createSignal({ onTouchLongPress = Jest.fn() }), function(Callback: (any) -> ())
			-- upvalues: List (copy), SignalsModule (upval)
			Callback({
				effect = function(p1)
					-- upvalues: List (upval), SignalsModule (upval)
					table.insert(List, SignalsModule.createEffect(p1))
				end,
				onDispose = function(p1)
					-- upvalues: List (upval)
					table.insert(List, p1)
				end
			})
		end)
		CreateResult(false).onGuiObjectChanged(Instance.new("Frame"))
		ExpectFunction(Count).toBe(1)
		
		for _, value in List do
			value()
		end
		CreateResult(false).onGuiObjectChanged(Instance.new("Frame"))
		CreateResult(false).onSelectionLost()
		ExpectFunction(Count).toBe(1)
	end)
end)