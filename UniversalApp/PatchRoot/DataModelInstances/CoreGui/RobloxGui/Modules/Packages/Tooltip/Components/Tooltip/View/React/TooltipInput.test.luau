local Parent = script:FindFirstAncestor("Components").Parent.Parent
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local WaitUntilModule = require(Parent.Dev.HostDev.waitUntil)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreatePageViewModelModule = require(Parent.PageRuntime.createPageViewModel)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local SignalsModule = require(Parent.Signals)
local TooltipModule = require(Parent.Tooltip.Components.Tooltip)
local ToggleModule = require(Parent.Tooltip.toggle)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local VirtualInputManager = game:GetService("VirtualInputManager")
local ShellTestStructureModuleResult = ShellTestStructureModule({
	bar = { "Home" },
	pages = { AppLayoutsModule.page("Details") }
})
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy), VirtualInputManager (copy)
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
	VirtualInputManager:SendMouseMoveEvent(0, 0, game)
end)

local function _(p1, p2)
	-- upvalues: WaitUntilModule (copy)
	WaitUntilModule(function(): boolean
		-- upvalues: p1 (copy), p2 (copy)
		return p1.GuiState == p2
	end, `anchor GuiState {p2.Name}`)
end

local _ = function(p1, p2)
	-- upvalues: WaitUntilModule (copy)
	WaitUntilModule(function(): boolean
		-- upvalues: p1 (copy), p2 (copy)
		return p1.isOpen(false) == p2
	end, `tooltip isOpen {p2}`)
end

local function hoverAnchor(Hover)
	local List = {}
	
	local function _(p1)
		-- upvalues: List (copy)
		return {
			Connect = function(_, Value)
				-- upvalues: p1 (copy), List (upval)
				if p1 then
					table.insert(List, Value)
				end
				return {
					Disconnect = function()
						-- upvalues: List (upval), Value (copy)
						local FoundIndex: number? = table.find(List, Value)
						
						if FoundIndex ~= nil then
							table.remove(List, FoundIndex)
						end
					end
				}
			end
		}
	end
	
	local v1 = false
	local v2 = false
	local config = {
		GuiState = Hover or Enum.GuiState.Idle,
		Destroying = {
			Connect = function(_, Value)
				-- upvalues: v1 (copy), List (copy)
				if v1 then
					table.insert(List, Value)
				end
				return {
					Disconnect = function()
						-- upvalues: List (upval), Value (copy)
						local FoundIndex: number? = table.find(List, Value)
						
						if FoundIndex ~= nil then
							table.remove(List, FoundIndex)
						end
					end
				}
			end
		},
		AncestryChanged = {
			Connect = function(_, Value)
				-- upvalues: v2 (copy), List (copy)
				if v2 then
					table.insert(List, Value)
				end
				return {
					Disconnect = function()
						-- upvalues: List (upval), Value (copy)
						local FoundIndex: number? = table.find(List, Value)
						
						if FoundIndex ~= nil then
							table.remove(List, FoundIndex)
						end
					end
				}
			end
		},
		GetPropertyChangedSignal = function(_, _)
			-- upvalues: List (copy)
			local v3 = true
			
			return {
				Connect = function(_, Value)
					-- upvalues: v3 (copy), List (upval)
					if v3 then
						table.insert(List, Value)
					end
					return {
						Disconnect = function()
							-- upvalues: List (upval), Value (copy)
							local FoundIndex: number? = table.find(List, Value)
							
							if FoundIndex ~= nil then
								table.remove(List, FoundIndex)
							end
						end
					}
				end
			}
		end
	}
	
	return config, function(GuiState)
		-- upvalues: config (copy), List (copy)
		config.GuiState = GuiState
		
		for _, value in table.clone(List) do
			value()
		end
	end, function(): number
		-- upvalues: List (copy)
		return #List
	end
end

local function setup(p1, FocusFrames, Attached)
	-- upvalues: Callback (copy), CreateAppShellModule (copy), ShellTestStructureModuleResult (copy), InstallTestEnvironmentModule (copy), List (copy), SignalsModule (copy), CreatePageViewModelModule (copy), TooltipModule (copy)
	local _, CallbackResult2 = Callback(nil)
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	InstallTestEnvironmentModule({})
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = game:GetService("CoreGui")
	local Button = Instance.new("TextButton")
	Button.Size = UDim2.fromOffset(100, 100)
	Button.Position = UDim2.fromOffset(200, 200)
	Button.Parent = ScreenGui
	table.insert(List, function()
		-- upvalues: ScreenGui (copy), AppShellModule (copy), CallbackResult2 (copy)
		ScreenGui:Destroy()
		AppShellModule.destroy()
		CallbackResult2.destroy()
	end)
	local Signal = SignalsModule.createSignal(p1 or { title = "Title", text = "Body" })
	local PageViewModelModule, PageViewModelModule2 = CreatePageViewModelModule({
		resource = { page = "Home", data = SignalsModule.createSignal(nil) },
		create = function(p2)
			-- upvalues: TooltipModule (upval), Signal (copy)
			return {
				tooltip = p2.createChild(TooltipModule.definition, Signal)
			}
		end,
		tethered = AppShellModule.tethered,
		focusFrames = FocusFrames,
		attached = Attached
	})
	table.insert(List, PageViewModelModule2)
	local Oltip = PageViewModelModule.tooltip(false)
	Oltip.onAnchorRef(Button)
	
	return Oltip, Button, AppShellModule, ScreenGui, PageViewModelModule2
end

local _ = function(p1)
	return (p1.content(false))
end

DescribeFunction("Tooltip input", function()
	-- upvalues: ItFunction (copy), setup (copy), VirtualInputManager (copy), WaitUntilModule (copy), ExpectFunction (copy), ToggleModule (copy), Callback (copy), CreateAppShellModule (copy), ShellTestStructureModuleResult (copy), InstallTestEnvironmentModule (copy), List (copy), SignalsModule (copy), CreatePageViewModelModule (copy), CountNodesModule (copy), TooltipModule (copy), hoverAnchor (copy), DescribeFunction (copy), GetRuntimeHostFunction (copy)
	ItFunction("opens on pointer enter and closes on leave", function()
		-- upvalues: setup (upval), VirtualInputManager (upval), WaitUntilModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		VirtualInputManager:SendMouseMoveEvent(250, 250, game)
		local v3 = true
		WaitUntilModule(function(): boolean
			-- upvalues: SetupResult (copy), v3 (copy)
			return SetupResult.isOpen(false) == v3
		end, `tooltip isOpen {true}`)
		ExpectFunction(SetupResult.isOpen(false)).toBe(true)
		VirtualInputManager:SendMouseMoveEvent(0, 0, game)
		local v4 = false
		WaitUntilModule(function(): boolean
			-- upvalues: SetupResult (copy), v4 (copy)
			return SetupResult.isOpen(false) == v4
		end, `tooltip isOpen {false}`)
		ExpectFunction(SetupResult.isOpen(false)).toBe(false)
	end)
	ItFunction("closes on a click while hover-open, stays closed until leave, then reopens on the next enter", function()
		-- upvalues: setup (upval), VirtualInputManager (upval), WaitUntilModule (upval), ExpectFunction (upval), ToggleModule (upval)
		local SetupResult, SetupResult2, _, SetupResult4 = setup()
		VirtualInputManager:SendMouseMoveEvent(250, 250, game)
		local v3 = true
		WaitUntilModule(function(): boolean
			-- upvalues: SetupResult (copy), v3 (copy)
			return SetupResult.isOpen(false) == v3
		end, `tooltip isOpen {true}`)
		ExpectFunction(SetupResult.isOpen(false)).toBe(true)
		VirtualInputManager:SendMouseButtonEvent(250, 250, 0, true, SetupResult4, 1)
		local Press = Enum.GuiState.Press
		WaitUntilModule(function(): boolean
			-- upvalues: SetupResult2 (copy), Press (copy)
			return SetupResult2.GuiState == Press
		end, `anchor GuiState {Press.Name}`)
		ExpectFunction(SetupResult.isOpen(false)).toBe(true)
		VirtualInputManager:SendMouseButtonEvent(250, 250, 0, false, SetupResult4, 1)
		local Hover = Enum.GuiState.Hover
		WaitUntilModule(function(): boolean
			-- upvalues: SetupResult2 (copy), Hover (copy)
			return SetupResult2.GuiState == Hover
		end, `anchor GuiState {Hover.Name}`)
		ExpectFunction(ToggleModule(SetupResult2, nil)).toBe(true)
		local v4 = false
		WaitUntilModule(function(): boolean
			-- upvalues: SetupResult (copy), v4 (copy)
			return SetupResult.isOpen(false) == v4
		end, `tooltip isOpen {false}`)
		ExpectFunction(SetupResult.isOpen(false)).toBe(false)
		VirtualInputManager:SendMouseMoveEvent(0, 0, game)
		local Idle = Enum.GuiState.Idle
		WaitUntilModule(function(): boolean
			-- upvalues: SetupResult2 (copy), Idle (copy)
			return SetupResult2.GuiState == Idle
		end, `anchor GuiState {Idle.Name}`)
		VirtualInputManager:SendMouseMoveEvent(250, 250, game)
		local v5 = true
		WaitUntilModule(function(): boolean
			-- upvalues: SetupResult (copy), v5 (copy)
			return SetupResult.isOpen(false) == v5
		end, `tooltip isOpen {true}`)
		ExpectFunction(SetupResult.isOpen(false)).toBe(true)
	end)
	ItFunction("opens pinned on a click after a click-close, and a click closes it again without a reopen", function()
		-- upvalues: setup (upval), VirtualInputManager (upval), WaitUntilModule (upval), ExpectFunction (upval), ToggleModule (upval)
		local SetupResult, SetupResult2 = setup()
		VirtualInputManager:SendMouseMoveEvent(250, 250, game)
		local v3 = true
		WaitUntilModule(function(): boolean
			-- upvalues: SetupResult (copy), v3 (copy)
			return SetupResult.isOpen(false) == v3
		end, `tooltip isOpen {true}`)
		ExpectFunction(ToggleModule(SetupResult2, nil)).toBe(true)
		ExpectFunction(SetupResult.isOpen(false)).toBe(false)
		ExpectFunction(ToggleModule(SetupResult2, nil)).toBe(true)
		ExpectFunction(SetupResult.isOpen(false)).toBe(true)
		ExpectFunction(SetupResult.content(false).mode(false)).toBe("pinned")
		ExpectFunction(ToggleModule(SetupResult2, nil)).toBe(true)
		local v4 = false
		WaitUntilModule(function(): boolean
			-- upvalues: SetupResult (copy), v4 (copy)
			return SetupResult.isOpen(false) == v4
		end, `tooltip isOpen {false}`)
		ExpectFunction(SetupResult.isOpen(false)).toBe(false)
	end)
	ItFunction("shows the toggle's title and text for that open and the Inputs after", function()
		-- upvalues: setup (upval), ToggleModule (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		ToggleModule(SetupResult2, { title = "Given", text = "Given text" })
		ExpectFunction(SetupResult.content(false).content(false).title).toBe("Given")
		ExpectFunction(SetupResult.content(false).content(false).text).toBe("Given text")
		ToggleModule(SetupResult2, nil)
		ExpectFunction(SetupResult.content(false)).toBeNil()
		ToggleModule(SetupResult2, nil)
		ExpectFunction(SetupResult.content(false).content(false).title).toBe("Title")
	end)
	local config = {
		childInputs = { signals = 0, computeds = 1, effects = 0 },
		anchorConnections = { signals = 0, computeds = 0, effects = 1 }
	}
	ItFunction("SHOULD hold fewer nodes closed than lua-apps' IconWithTooltip hooks; ours by group, recorded", function()
		-- upvalues: Callback (upval), CreateAppShellModule (upval), ShellTestStructureModuleResult (upval), InstallTestEnvironmentModule (upval), List (upval), SignalsModule (upval), CreatePageViewModelModule (upval), CountNodesModule (upval), TooltipModule (upval), config (copy), ExpectFunction (upval)
		local _, CallbackResult2 = Callback(nil)
		local AppShellModule = CreateAppShellModule({
			registry = ShellTestStructureModuleResult.registry,
			navigationStructure = ShellTestStructureModuleResult.structure,
			display = CallbackResult2
		})
		InstallTestEnvironmentModule({})
		table.insert(List, function()
			-- upvalues: AppShellModule (copy), CallbackResult2 (copy)
			AppShellModule.destroy()
			CallbackResult2.destroy()
		end)
		local Title = SignalsModule.createSignal({ title = "Title", text = "Body" })
		local config1 = { signals = 0, computeds = 0, effects = 0 }
		local _, PageViewModelModule2 = CreatePageViewModelModule({
			resource = { page = "Home", data = SignalsModule.createSignal(nil) },
			create = function(p1)
				-- upvalues: config1 (ref), CountNodesModule (upval), TooltipModule (upval), Title (copy)
				local Child = nil
				config1 = CountNodesModule(function()
					-- upvalues: Child (ref), p1 (copy), TooltipModule (upval), Title (upval)
					Child = p1.createChild(TooltipModule.definition, Title)
					Child(false)
				end)
				
				return { tooltip = Child }
			end,
			tethered = AppShellModule.tethered
		})
		table.insert(List, PageViewModelModule2)
		local config2 = { signals = 0, computeds = 0, effects = 0 }
		
		for _, value in config do
			config2.signals += value.signals
			config2.computeds += value.computeds
			config2.effects += value.effects
		end
		ExpectFunction(config1).toEqual(config2)
		local config3 = { signals = 3, computeds = 1, effects = 0 }
		ExpectFunction(config3).toEqual({ signals = 3, computeds = 1, effects = 0 })
		ExpectFunction(config1.signals).toBeLessThan(config3.signals + 1)
		ExpectFunction(config1.computeds).toBeLessThan(config3.computeds + 1)
		ExpectFunction(config1.effects).toBe(config3.effects + config.anchorConnections.effects)
	end)
	ItFunction("registers no tethered focus frame when it opens", function()
		-- upvalues: setup (upval), ToggleModule (upval), ExpectFunction (upval)
		local Count = 0
		local SetupResult, SetupResult2 = setup(nil, {
			setTethered = function(_, _)
				-- upvalues: Count (ref)
				Count += 1
				
				return function() end
			end
		})
		ToggleModule(SetupResult2, nil)
		SetupResult.content(false).onTetheredRef(Instance.new("Frame"))
		ExpectFunction(Count).toBe(0)
	end)
	ItFunction("disposes the content and its reveal when it closes", function()
		-- upvalues: setup (upval), SignalsModule (upval), ExpectFunction (upval), ToggleModule (upval)
		local SetupResult, SetupResult2 = setup()
		local Frame = Instance.new("Frame")
		local CreateEffectFunction = SignalsModule.createEffect
		local List = {}
		local ContentResult = nil
		
		function SignalsModule.createEffect(...)
			-- upvalues: List (copy), CreateEffectFunction (copy)
			local config = { disposed = false }
			table.insert(List, config)
			local Effect = CreateEffectFunction(...)
			
			return function()
				-- upvalues: config (copy), Effect (copy)
				config.disposed = true
				Effect()
			end
		end
		
		local Success, Result = pcall(function()
			-- upvalues: ExpectFunction (upval), SetupResult (copy), ToggleModule (upval), SetupResult2 (copy), ContentResult (ref), Frame (copy)
			ExpectFunction(SetupResult.content(false)).toBeNil()
			ToggleModule(SetupResult2, nil)
			ExpectFunction((SetupResult.content(false))).never.toBeNil()
			ContentResult = SetupResult.content(false)
			ContentResult.onTetheredRef(Frame)
		end)
		SignalsModule.createEffect = CreateEffectFunction
		
		if not Success then
			error(Result, 0)
		end
		ExpectFunction(#List).toBeGreaterThan(0)
		
		for _, value in List do
			ExpectFunction(value.disposed).toBe(false)
		end
		ToggleModule(SetupResult2, nil)
		ExpectFunction(SetupResult.content(false)).toBeNil()
		ContentResult.onTetheredRef(nil)
		
		for _, value1 in List do
			ExpectFunction(value1.disposed).toBe(true)
		end
		Frame:Destroy()
	end)
	ItFunction("releases the content child when its frame unmounts on close, and a reopen builds a new one", function()
		-- upvalues: setup (upval), ToggleModule (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		local Frame = Instance.new("Frame")
		ToggleModule(SetupResult2, nil)
		local ContentResult = SetupResult.content(false)
		ContentResult.onTetheredRef(Frame)
		ToggleModule(SetupResult2, nil)
		ExpectFunction(SetupResult.isOpen(false)).toBe(false)
		ContentResult.onTetheredRef(nil)
		ExpectFunction(SetupResult.content(false)).toBeNil()
		ToggleModule(SetupResult2, nil)
		ExpectFunction((SetupResult.content(false))).never.toBe(ContentResult)
		Frame:Destroy()
	end)
	ItFunction("toggles the nearest Tooltip around a nested guiObject", function()
		-- upvalues: setup (upval), ExpectFunction (upval), ToggleModule (upval)
		local SetupResult, SetupResult2 = setup()
		local Frame = Instance.new("Frame")
		Frame.Parent = SetupResult2
		local Frame1 = Instance.new("Frame")
		Frame1.Parent = Frame
		ExpectFunction(ToggleModule(Frame1, { title = "Given", text = "" })).toBe(true)
		ExpectFunction(SetupResult.isOpen(false)).toBe(true)
		ToggleModule(Frame1, nil)
		ExpectFunction(SetupResult.isOpen(false)).toBe(false)
	end)
	ItFunction("opens an empty tooltip on a press only, with the action's content", function()
		-- upvalues: setup (upval), VirtualInputManager (upval), WaitUntilModule (upval), ExpectFunction (upval), ToggleModule (upval)
		local SetupResult, SetupResult2 = setup({ title = "", text = "" })
		VirtualInputManager:SendMouseMoveEvent(250, 250, game)
		local v3 = false
		WaitUntilModule(function(): boolean
			-- upvalues: SetupResult (copy), v3 (copy)
			return SetupResult.isOpen(false) == v3
		end, `tooltip isOpen {false}`)
		ExpectFunction(SetupResult.isOpen(false)).toBe(false)
		ToggleModule(SetupResult2, { title = "Given", text = "Text" })
		ExpectFunction(SetupResult.isOpen(false)).toBe(true)
		ExpectFunction(SetupResult.content(false).content(false).text).toBe("Text")
	end)
	ItFunction("opens pinned on a tap with no Hover, closes on a second tap, and not on Idle", function()
		-- upvalues: setup (upval), VirtualInputManager (upval), WaitUntilModule (upval), ExpectFunction (upval), ToggleModule (upval)
		local SetupResult, SetupResult2 = setup()
		VirtualInputManager:SendTouchEvent(1, 0, 250, 250)
		local Press = Enum.GuiState.Press
		WaitUntilModule(function(): boolean
			-- upvalues: SetupResult2 (copy), Press (copy)
			return SetupResult2.GuiState == Press
		end, `anchor GuiState {Press.Name}`)
		VirtualInputManager:SendTouchEvent(1, 2, 250, 250)
		local Idle = Enum.GuiState.Idle
		WaitUntilModule(function(): boolean
			-- upvalues: SetupResult2 (copy), Idle (copy)
			return SetupResult2.GuiState == Idle
		end, `anchor GuiState {Idle.Name}`)
		ExpectFunction(ToggleModule(SetupResult2, nil)).toBe(true)
		ExpectFunction(SetupResult.isOpen(false)).toBe(true)
		ExpectFunction(SetupResult.content(false).mode(false)).toBe("pinned")
		local v3 = true
		WaitUntilModule(function(): boolean
			-- upvalues: SetupResult (copy), v3 (copy)
			return SetupResult.isOpen(false) == v3
		end, `tooltip isOpen {true}`)
		ExpectFunction(SetupResult.isOpen(false)).toBe(true)
		ExpectFunction(ToggleModule(SetupResult2, nil)).toBe(true)
		ExpectFunction(SetupResult.isOpen(false)).toBe(false)
	end)
	ItFunction("closes a pinned tooltip on Back, on a page change and when the anchor is destroyed", function()
		-- upvalues: setup (upval), ToggleModule (upval), ExpectFunction (upval), WaitUntilModule (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		ToggleModule(SetupResult2, nil)
		ExpectFunction(SetupResult.isOpen(false)).toBe(true)
		SetupResult3.commands.handleBackButton()
		ExpectFunction(SetupResult.isOpen(false)).toBe(false)
		ToggleModule(SetupResult2, nil)
		ExpectFunction(SetupResult.isOpen(false)).toBe(true)
		SetupResult3.navigation.navigate("Details")
		ExpectFunction(SetupResult.isOpen(false)).toBe(false)
		SetupResult2.Parent = nil
		ToggleModule(SetupResult2, nil)
		local v3 = false
		WaitUntilModule(function(): boolean
			-- upvalues: SetupResult (copy), v3 (copy)
			return SetupResult.isOpen(false) == v3
		end, `tooltip isOpen {false}`)
		ExpectFunction(SetupResult.isOpen(false)).toBe(false)
	end)
	ItFunction("gives a press on a descendant of its anchor to it, and nothing else", function()
		-- upvalues: setup (upval), ExpectFunction (upval), ToggleModule (upval)
		local SetupResult, SetupResult2 = setup()
		local Frame = Instance.new("Frame")
		Frame.Parent = SetupResult2
		ExpectFunction(ToggleModule(Frame, nil)).toBe(true)
		ExpectFunction(SetupResult.isOpen(false)).toBe(true)
		ExpectFunction(ToggleModule(Instance.new("Frame"), nil)).toBe(false)
	end)
	ItFunction("closes a pinned tooltip when its View releases the anchor", function()
		-- upvalues: setup (upval), ToggleModule (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		ToggleModule(SetupResult2, nil)
		ExpectFunction(SetupResult.isOpen(false)).toBe(true)
		SetupResult.onAnchorRef(nil)
		ExpectFunction(SetupResult.isOpen(false)).toBe(false)
	end)
	ItFunction("closes an open tooltip when its ViewModel detaches, and a detached one ignores the open action", function()
		-- upvalues: SignalsModule (upval), setup (upval), ExpectFunction (upval), ToggleModule (upval), WaitUntilModule (upval), VirtualInputManager (upval)
		local Signal, Signal2 = SignalsModule.createSignal(true)
		local SetupResult, SetupResult2 = setup(nil, nil, Signal)
		ExpectFunction(ToggleModule(SetupResult2, nil)).toBe(true)
		ExpectFunction(SetupResult.isOpen(false)).toBe(true)
		Signal2(false)
		local v3 = false
		WaitUntilModule(function(): boolean
			-- upvalues: SetupResult (copy), v3 (copy)
			return SetupResult.isOpen(false) == v3
		end, `tooltip isOpen {false}`)
		ToggleModule(SetupResult2, nil)
		VirtualInputManager:SendMouseMoveEvent(250, 250, game)
		local Hover = Enum.GuiState.Hover
		WaitUntilModule(function(): boolean
			-- upvalues: SetupResult2 (copy), Hover (copy)
			return SetupResult2.GuiState == Hover
		end, `anchor GuiState {Hover.Name}`)
		ExpectFunction(SetupResult.isOpen(false)).toBe(false)
		Signal2(true)
		ExpectFunction(ToggleModule(SetupResult2, nil)).toBe(true)
		ExpectFunction(SetupResult.isOpen(false)).toBe(true)
	end)
	ItFunction("stays closed when attached under a resting pointer, and opens on the next real Hover change", function()
		-- upvalues: SignalsModule (upval), setup (upval), hoverAnchor (upval), WaitUntilModule (upval), ExpectFunction (upval)
		local Signal, Signal2 = SignalsModule.createSignal(false)
		local SetupResult = setup(nil, nil, Signal)
		local HoverAnchorResult, HoverAnchorResult2, HoverAnchorResult3 = hoverAnchor(Enum.GuiState.Hover)
		SetupResult.onAnchorRef(HoverAnchorResult)
		Signal2(true)
		WaitUntilModule(function(): boolean
			-- upvalues: HoverAnchorResult3 (copy)
			return HoverAnchorResult3() == 1
		end, "GuiState listener connected")
		ExpectFunction(SetupResult.isOpen(false)).toBe(false)
		HoverAnchorResult2(Enum.GuiState.Idle)
		HoverAnchorResult2(Enum.GuiState.Hover)
		local v3 = true
		WaitUntilModule(function(): boolean
			-- upvalues: SetupResult (copy), v3 (copy)
			return SetupResult.isOpen(false) == v3
		end, `tooltip isOpen {true}`)
	end)
	ItFunction("a tooltip detached before its first open stays closed on the store's open action", function()
		-- upvalues: SignalsModule (upval), setup (upval), ToggleModule (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup(nil, nil, (SignalsModule.createSignal(false)))
		ToggleModule(SetupResult2, nil)
		ExpectFunction(SetupResult.isOpen(false)).toBe(false)
	end)
	ItFunction("leaves nothing in the anchors store once its ViewModel is disposed", function()
		-- upvalues: setup (upval), ExpectFunction (upval), ToggleModule (upval)
		local SetupResult, SetupResult2, _, _, SetupResult5 = setup()
		ExpectFunction(ToggleModule(SetupResult2, nil)).toBe(true)
		ExpectFunction(SetupResult.isOpen(false)).toBe(true)
		SetupResult5()
		ExpectFunction(ToggleModule(SetupResult2, nil)).toBe(false)
		SetupResult.onAnchorRef(nil)
	end)
	ItFunction("owns the anchor's engine connections: one set, moved with the anchor, gone with a detach and the ViewModel", function()
		-- upvalues: SignalsModule (upval), setup (upval), ExpectFunction (upval), WaitUntilModule (upval)
		local Signal, Signal2 = SignalsModule.createSignal(true)
		local SetupResult, _, _, _, SetupResult5 = setup(nil, nil, Signal)
		local Count = 0
		
		local function fakeAnchor()
			-- upvalues: Count (ref)
			local function _()
				-- upvalues: Count (upval)
				return {
					Connect = function(_, _)
						-- upvalues: Count (upval)
						Count += 1
						
						return {
							Disconnect = function()
								-- upvalues: Count (upval)
								Count -= 1
							end
						}
					end
				}
			end
			
			return {
				GuiState = Enum.GuiState.Idle,
				Destroying = {
					Connect = function(_, _)
						-- upvalues: Count (upval)
						Count += 1
						
						return {
							Disconnect = function()
								-- upvalues: Count (upval)
								Count -= 1
							end
						}
					end
				},
				AncestryChanged = {
					Connect = function(_, _)
						-- upvalues: Count (upval)
						Count += 1
						
						return {
							Disconnect = function()
								-- upvalues: Count (upval)
								Count -= 1
							end
						}
					end
				},
				GetPropertyChangedSignal = function(_, _)
					-- upvalues: Count (upval)
					return {
						Connect = function(_, _)
							-- upvalues: Count (upval)
							Count += 1
							
							return {
								Disconnect = function()
									-- upvalues: Count (upval)
									Count -= 1
								end
							}
						end
					}
				end
			}
		end
		
		SetupResult.onAnchorRef(nil)
		Count = 0
		SetupResult.onAnchorRef((fakeAnchor()))
		ExpectFunction(Count).toBe(3)
		SetupResult.onAnchorRef((fakeAnchor()))
		ExpectFunction(Count).toBe(3)
		Signal2(false)
		WaitUntilModule(function(): boolean
			-- upvalues: Count (ref)
			return Count == 0
		end, "connections released")
		Signal2(true)
		WaitUntilModule(function(): boolean
			-- upvalues: Count (ref)
			return Count == 3
		end, "connections made")
		SetupResult.onAnchorRef(nil)
		ExpectFunction(Count).toBe(0)
		SetupResult.onAnchorRef((fakeAnchor()))
		ExpectFunction(Count).toBe(3)
		SetupResult5()
		ExpectFunction(Count).toBe(0)
	end)
	ItFunction("closes a pinned tooltip when an ancestor of its anchor is unparented", function()
		-- upvalues: setup (upval), ToggleModule (upval), ExpectFunction (upval), WaitUntilModule (upval)
		local SetupResult, SetupResult2, _, SetupResult4 = setup()
		local Frame = Instance.new("Frame")
		Frame.Parent = SetupResult4
		SetupResult2.Parent = Frame
		ToggleModule(SetupResult2, nil)
		ExpectFunction(SetupResult.isOpen(false)).toBe(true)
		Frame.Parent = nil
		local v3 = false
		WaitUntilModule(function(): boolean
			-- upvalues: SetupResult (copy), v3 (copy)
			return SetupResult.isOpen(false) == v3
		end, `tooltip isOpen {false}`)
	end)
	ItFunction("closes a hover-open tooltip when its anchor becomes non-interactable", function()
		-- upvalues: setup (upval), VirtualInputManager (upval), WaitUntilModule (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		VirtualInputManager:SendMouseMoveEvent(250, 250, game)
		local v3 = true
		WaitUntilModule(function(): boolean
			-- upvalues: SetupResult (copy), v3 (copy)
			return SetupResult.isOpen(false) == v3
		end, `tooltip isOpen {true}`)
		SetupResult2.Interactable = false
		local IsOpen = false
		WaitUntilModule(function(): boolean
			-- upvalues: SetupResult (copy), IsOpen (copy)
			return SetupResult.isOpen(false) == IsOpen
		end, `tooltip isOpen {false}`)
		ExpectFunction(SetupResult.isOpen(false)).toBe(false)
	end)
	DescribeFunction("hover delay", function()
		-- upvalues: ItFunction (upval), setup (upval), GetRuntimeHostFunction (upval), hoverAnchor (upval), ExpectFunction (upval)
		ItFunction("opens at the delay and not before, and a leave before it opens nothing", function()
			-- upvalues: setup (upval), GetRuntimeHostFunction (upval), hoverAnchor (upval), ExpectFunction (upval)
			local Title = setup({ title = "Title", text = "Body", hoverDelay = 0.2 })
			local RuntimeHost = GetRuntimeHostFunction()
			local HoverAnchorResult, HoverAnchorResult2 = hoverAnchor()
			Title.onAnchorRef(HoverAnchorResult)
			HoverAnchorResult2(Enum.GuiState.Hover)
			RuntimeHost.advance(0.19)
			ExpectFunction(Title.isOpen(false)).toBe(false)
			RuntimeHost.advance(0.02)
			ExpectFunction(Title.isOpen(false)).toBe(true)
			HoverAnchorResult2(Enum.GuiState.Idle)
			ExpectFunction(Title.isOpen(false)).toBe(false)
			HoverAnchorResult2(Enum.GuiState.Hover)
			RuntimeHost.advance(0.1)
			HoverAnchorResult2(Enum.GuiState.Idle)
			RuntimeHost.advance(1)
			ExpectFunction(Title.isOpen(false)).toBe(false)
		end)
		ItFunction("opens a tooltip handed its first hover at the delay too", function()
			-- upvalues: setup (upval), GetRuntimeHostFunction (upval), hoverAnchor (upval), ExpectFunction (upval)
			local Title = setup({ title = "Title", text = "Body", hoverDelay = 0.2 })
			local RuntimeHost = GetRuntimeHostFunction()
			Title.onAnchorRef((hoverAnchor()))
			Title.onHover()
			RuntimeHost.advance(0.19)
			ExpectFunction(Title.isOpen(false)).toBe(false)
			RuntimeHost.advance(0.02)
			ExpectFunction(Title.isOpen(false)).toBe(true)
		end)
		ItFunction("a press during the delay cancels the pending hover open, so a dismiss is not reopened", function()
			-- upvalues: setup (upval), GetRuntimeHostFunction (upval), hoverAnchor (upval), ExpectFunction (upval)
			local Title = setup({ title = "Title", text = "Body", hoverDelay = 0.2 })
			local RuntimeHost = GetRuntimeHostFunction()
			local HoverAnchorResult, HoverAnchorResult2 = hoverAnchor()
			Title.onAnchorRef(HoverAnchorResult)
			HoverAnchorResult2(Enum.GuiState.Hover)
			RuntimeHost.advance(0.1)
			Title.onToggle()
			ExpectFunction(Title.isOpen(false)).toBe(true)
			Title.content(false).onClose()
			ExpectFunction(Title.isOpen(false)).toBe(false)
			RuntimeHost.advance(1)
			ExpectFunction(Title.isOpen(false)).toBe(false)
		end)
		ItFunction("opens at once without a delay", function()
			-- upvalues: setup (upval), hoverAnchor (upval), ExpectFunction (upval)
			local SetupResult = setup()
			local HoverAnchorResult, HoverAnchorResult2 = hoverAnchor()
			SetupResult.onAnchorRef(HoverAnchorResult)
			HoverAnchorResult2(Enum.GuiState.Hover)
			ExpectFunction(SetupResult.isOpen(false)).toBe(true)
		end)
	end)
end)