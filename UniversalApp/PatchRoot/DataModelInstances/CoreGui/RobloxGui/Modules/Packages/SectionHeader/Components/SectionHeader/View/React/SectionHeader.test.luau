local Parent = script:FindFirstAncestor("Components").Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local v1 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(JestGlobalsModule.afterEach)
JestGlobalsModule.jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (copy)
	return v1.getInputStore
end)
local Tbl = { SectionHeaderView = 0, InfoIconView = 0, TooltipView = 0 }

local function _(p1, p2)
	-- upvalues: JestGlobalsModule (copy), Parent (copy), Tbl (copy)
	JestGlobalsModule.jest.mock(p1, function()
		-- upvalues: JestGlobalsModule (upval), p1 (copy), Parent (upval), Tbl (upval), p2 (copy)
		local RequireActualResult = JestGlobalsModule.jest.requireActual(p1)
		
		if type(RequireActualResult) == "table" then
			local TypedReactModule = require(Parent.TypedReact.TypedReact)
			
			return TypedReactModule.memo(function(p3)
				-- upvalues: Tbl (upval), p2 (upval), TypedReactModule (copy), RequireActualResult (copy)
				Tbl[p2] += 1
				
				return TypedReactModule.createElement(RequireActualResult, p3)
			end)
		else
			return function(...)
				-- upvalues: Tbl (upval), p2 (upval), RequireActualResult (copy)
				Tbl[p2] += 1
				
				return RequireActualResult(...)
			end
		end
	end)
end

local SectionHeaderView = Parent.SectionHeader.Components.SectionHeader.View.React.SectionHeaderView
local v2 = "SectionHeaderView"
JestGlobalsModule.jest.mock(SectionHeaderView, function()
	-- upvalues: JestGlobalsModule (copy), SectionHeaderView (copy), Parent (copy), Tbl (copy), v2 (copy)
	local RequireActualResult = JestGlobalsModule.jest.requireActual(SectionHeaderView)
	
	if type(RequireActualResult) == "table" then
		local TypedReactModule = require(Parent.TypedReact.TypedReact)
		
		return TypedReactModule.memo(function(p1)
			-- upvalues: Tbl (upval), v2 (upval), TypedReactModule (copy), RequireActualResult (copy)
			Tbl[v2] += 1
			
			return TypedReactModule.createElement(RequireActualResult, p1)
		end)
	else
		return function(...)
			-- upvalues: Tbl (upval), v2 (upval), RequireActualResult (copy)
			Tbl[v2] += 1
			
			return RequireActualResult(...)
		end
	end
end)
local InfoIconView = Parent.SectionHeader.Components.InfoIcon.View.React.InfoIconView
local v3 = "InfoIconView"
JestGlobalsModule.jest.mock(InfoIconView, function()
	-- upvalues: JestGlobalsModule (copy), InfoIconView (copy), Parent (copy), Tbl (copy), v3 (copy)
	local RequireActualResult = JestGlobalsModule.jest.requireActual(InfoIconView)
	
	if type(RequireActualResult) == "table" then
		local TypedReactModule = require(Parent.TypedReact.TypedReact)
		
		return TypedReactModule.memo(function(p1)
			-- upvalues: Tbl (upval), v3 (upval), TypedReactModule (copy), RequireActualResult (copy)
			Tbl[v3] += 1
			
			return TypedReactModule.createElement(RequireActualResult, p1)
		end)
	else
		return function(...)
			-- upvalues: Tbl (upval), v3 (upval), RequireActualResult (copy)
			Tbl[v3] += 1
			
			return RequireActualResult(...)
		end
	end
end)
local TooltipView = Parent.Tooltip.Components.Tooltip.View.React.TooltipView
local v4 = "TooltipView"
JestGlobalsModule.jest.mock(TooltipView, function()
	-- upvalues: JestGlobalsModule (copy), TooltipView (copy), Parent (copy), Tbl (copy), v4 (copy)
	local RequireActualResult = JestGlobalsModule.jest.requireActual(TooltipView)
	
	if type(RequireActualResult) == "table" then
		local TypedReactModule = require(Parent.TypedReact.TypedReact)
		
		return TypedReactModule.memo(function(p1)
			-- upvalues: Tbl (upval), v4 (upval), TypedReactModule (copy), RequireActualResult (copy)
			Tbl[v4] += 1
			
			return TypedReactModule.createElement(RequireActualResult, p1)
		end)
	else
		return function(...)
			-- upvalues: Tbl (upval), v4 (upval), RequireActualResult (copy)
			Tbl[v4] += 1
			
			return RequireActualResult(...)
		end
	end
end)
local FindLayoutShiftModule = require(Parent.Dev.LayoutCoreDev.findLayoutShift)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local FoundationModule = require(Parent.Foundation)
local OverflowMenuModule = require(Parent.OverflowMenu.Components.OverflowMenu)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local CountOwnNodesModule = require(Parent.Dev.PageRuntimeDev.countOwnNodes)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback1 = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)(ReactTestingLibraryModule.fireEvent)
local SectionHeaderModule = require(Parent.SectionHeader.Components.SectionHeader)
local SignalsModule = require(Parent.Signals)
local ToggleModule = require(Parent.Tooltip.toggle)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local ActFunction = ReactTestingLibraryModule.act
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local InstallFunction = v1.install
local v5 = require(Parent.Dev.AppShellDev.shellTestStructure)({ bar = { "Home" } })
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)

local function mount(p1, Callback1, p2)
	-- upvalues: Callback (copy), InstallFunction (copy), CreateAppShellModule (copy), v5 (copy), ReactTestingLibraryModule (copy), CreateViewModelParentModule (copy), List (copy), SignalsModule (copy), SectionHeaderModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local _, CallbackResult2 = Callback(nil)
	local InstallResult = InstallFunction()
	
	if p2 then
		InstallResult.setPreferredInput(p2)
	end
	local AppShellModule = CreateAppShellModule({
		registry = v5.registry,
		navigationStructure = v5.structure,
		display = CallbackResult2
	})
	local Frame = Instance.new("Frame")
	Frame.Size = UDim2.fromOffset(800, 600)
	Frame.Parent = ReactTestingLibraryModule.document
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ tethered = AppShellModule.tethered })
	table.insert(List, function()
		-- upvalues: ViewModelParentModule2 (copy), AppShellModule (copy), CallbackResult2 (copy), Frame (copy)
		ViewModelParentModule2()
		AppShellModule.destroy()
		CallbackResult2.destroy()
		Frame:Destroy()
	end)
	local Signal, Signal2 = SignalsModule.createSignal(p1)
	local Child = ViewModelParentModule.createChild(SectionHeaderModule.definition, Signal)
	local CallbackResult = if Callback1 then Callback1(ViewModelParentModule) else {}
	CallbackResult.viewModel = Child(false)
	
	return {
		result = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, { overlayGui = Frame }, {
			Header = TypedReactModule.createElement(SectionHeaderModule.react(), CallbackResult)
		})),
		shell = AppShellModule,
		parent = ViewModelParentModule,
		viewModel = Child(false),
		setInputs = Signal2
	}
end

local function press() end

local function selectables(p1)
	-- upvalues: mount (copy)
	local Directional = mount(p1, nil, "Directional")
	local List = {}
	
	for _, value in {
		"--section-header-title-press",
		"--section-header-title",
		"--section-header-subtitle"
	} do
		for _, value1 in Directional.result.queryAllByTestId(value, {}) do
			if value1.Selectable then
				table.insert(List, value1)
			end
		end
	end
	return List
end

DescribeFunction("SectionHeader", function()
	-- upvalues: ItFunction (copy), mount (copy), ExpectFunction (copy), ActFunction (copy), ToggleModule (copy), Callback1 (copy), SignalsModule (copy), press (copy), Callback (copy), InstallFunction (copy), CreateViewModelParentModule (copy), List (copy), SectionHeaderModule (copy), TypedReactModule (copy), OverflowMenuModule (copy), FoundationModule (copy), selectables (copy), FindLayoutShiftModule (copy), ReactTestingLibraryModule (copy), CountOwnNodesModule (copy), Parent (copy), CreateAppShellModule (copy), v5 (copy), CountNodesModule (copy), Tbl (copy)
	ItFunction("draws the default info icon for an info text, its tooltip toggled by the button", function()
		-- upvalues: mount (upval), ExpectFunction (upval), ActFunction (upval), ToggleModule (upval)
		local MountResult = mount({ titleText = "Title", infoText = "Info" })
		local InfoIconButtonByTestId = MountResult.result.getByTestId("--info-icon-button")
		ExpectFunction(MountResult.viewModel.infoTooltip(false)).toBe(nil)
		ActFunction(function()
			-- upvalues: ExpectFunction (upval), ToggleModule (upval), InfoIconButtonByTestId (copy)
			ExpectFunction(ToggleModule(InfoIconButtonByTestId, nil)).toBe(true)
		end)
		local InfoTooltipResult = MountResult.viewModel.infoTooltip(false)
		ExpectFunction(InfoTooltipResult.isOpen(false)).toBe(true)
		ActFunction(function()
			-- upvalues: ExpectFunction (upval), ToggleModule (upval), InfoIconButtonByTestId (copy)
			ExpectFunction(ToggleModule(InfoIconButtonByTestId, nil)).toBe(true)
		end)
		ExpectFunction(InfoTooltipResult.isOpen(false)).toBe(false)
	end)
	ItFunction("opens the tooltip for an info text set later on a mounted header", function()
		-- upvalues: mount (upval), ExpectFunction (upval), ActFunction (upval), ToggleModule (upval)
		local MountResult = mount({ titleText = "Title" })
		ExpectFunction(MountResult.result.queryByTestId("--info-icon-button")).toBe(nil)
		ExpectFunction(MountResult.viewModel.infoTooltip(false)).toBe(nil)
		ActFunction(function()
			-- upvalues: MountResult (copy)
			MountResult.setInputs({ titleText = "Title", infoText = "Late info" })
		end)
		local InfoIconButtonByTestId = MountResult.result.getByTestId("--info-icon-button")
		ActFunction(function()
			-- upvalues: ExpectFunction (upval), ToggleModule (upval), InfoIconButtonByTestId (copy)
			ExpectFunction(ToggleModule(InfoIconButtonByTestId, nil)).toBe(true)
		end)
		ExpectFunction(MountResult.viewModel.infoTooltip(false).isOpen(false)).toBe(true)
	end)
	ItFunction("runs the caller's info handler on the icon button's press", function()
		-- upvalues: mount (upval), Callback1 (upval), ExpectFunction (upval)
		local Count = 0
		Callback1(mount({
			titleText = "Title",
			infoText = "Info",
			onInfoIconActivated = function()
				-- upvalues: Count (ref)
				Count += 1
			end
		}).result.getByTestId("--info-icon-button"))
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("hands the row Views the same callbacks, colors and icons on every read, so their memo skips", function()
		-- upvalues: SignalsModule (upval), press (upval), Callback (upval), InstallFunction (upval), CreateViewModelParentModule (upval), List (upval), SectionHeaderModule (upval), ExpectFunction (upval)
		local TitleIcon = { Image = "rbxassetid://1" }
		local Signal, Signal2 = SignalsModule.createSignal({
			titleText = "Title",
			subtitleText = "Subtitle",
			infoText = "Info",
			titleColor = Color3.new(1, 0, 0),
			titleIcon = TitleIcon,
			subtitleColor = Color3.new(0, 1, 0),
			onTitleActivated = press,
			onInfoIconActivated = press
		})
		Callback(nil)
		InstallFunction()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		table.insert(List, ViewModelParentModule2)
		local v6 = ViewModelParentModule.createChild(SectionHeaderModule.definition, Signal)(false)
		local TitleRowResult = v6.titleRow(false)
		local SubtitleRowResult = v6.subtitleRow(false)
		local OnInfoIconActivated = v6.onInfoIconActivated
		local Copy = table.clone(Signal(false))
		Copy.layoutOrder = 3
		Signal2(Copy)
		local TitleRowResult1 = v6.titleRow(false)
		local SubtitleRowResult1 = v6.subtitleRow(false)
		
		for _, value in {
			{ TitleRowResult, TitleRowResult1 },
			{ SubtitleRowResult, SubtitleRowResult1 }
		} do
			for i, value1 in value[1] do
				ExpectFunction(value[2][i]).toBe(value1)
			end
		end
		ExpectFunction(TitleRowResult1 and TitleRowResult1.textColor).toBe(TitleRowResult and TitleRowResult.textColor)
		ExpectFunction(TitleRowResult1 and TitleRowResult1.icon).toBe(TitleIcon)
		ExpectFunction(v6.onInfoIconActivated).toBe(OnInfoIconActivated)
		ExpectFunction(SubtitleRowResult1).never.toBeNil()
	end)
	ItFunction("draws no icon without an info text", function()
		-- upvalues: mount (upval), ExpectFunction (upval)
		ExpectFunction(mount({ titleText = "Title" }).result.queryByTestId("--info-icon")).toBeNil()
	end)
	ItFunction("replaces the default icon entirely with a filled icon slot", function()
		-- upvalues: mount (upval), TypedReactModule (upval), ExpectFunction (upval)
		ExpectFunction(mount({ titleText = "Title", infoText = "Info" }, function()
			-- upvalues: TypedReactModule (upval)
			return {
				icon = TypedReactModule.createElement("Frame", { Name = "Custom" })
			}
		end).result.queryByTestId("--info-icon")).toBeNil()
	end)
	ItFunction("takes an overflow menu in the icon slot, opening and closing as anywhere else", function()
		-- upvalues: mount (upval), OverflowMenuModule (upval), SignalsModule (upval), TypedReactModule (upval), ExpectFunction (upval), Callback1 (upval)
		local MountResult = mount({ titleText = "Title", infoText = "Info" }, function(p2)
			-- upvalues: OverflowMenuModule (upval), SignalsModule (upval), TypedReactModule (upval)
			return {
				icon = TypedReactModule.createElement(OverflowMenuModule.react(), {
					viewModel = p2.createChild(OverflowMenuModule.definition, (SignalsModule.createSignal({
						hasOverflowButton = true,
						shouldShowAnchor = true,
						menuItems = { { id = 1, text = "Share" } }
					})))(false)
				})
			}
		end)
		ExpectFunction(MountResult.result.queryByTestId("--info-icon")).toBeNil()
		
		local function _()
			-- upvalues: Callback1 (upval), MountResult (copy)
			Callback1(MountResult.result.getByTestId("--foundation-icon-button"))
		end
		
		Callback1(MountResult.result.getByTestId("--foundation-icon-button"))
		ExpectFunction(MountResult.shell.tethered.openKey(false)).never.toBeNil()
		Callback1(MountResult.result.getByTestId("--foundation-icon-button"))
		ExpectFunction(MountResult.shell.tethered.openKey(false)).toBeNil()
	end)
	ItFunction("draws a right slot after the icon area", function()
		-- upvalues: mount (upval), TypedReactModule (upval), FoundationModule (upval), ExpectFunction (upval)
		ExpectFunction(mount({ titleText = "Title" }, function()
			-- upvalues: TypedReactModule (upval), FoundationModule (upval)
			return {
				right = TypedReactModule.createElement(FoundationModule.View, { testId = "--right-content" })
			}
		end).result.getByTestId("--right-content")).toBeDefined()
	end)
	ItFunction("renders exactly one Selectable for a title-only header when Directional input is allowed", function()
		-- upvalues: ExpectFunction (upval), selectables (upval), press (upval)
		ExpectFunction(#selectables({
			titleText = "Title",
			allowInteractionForDirectionalInput = true,
			onTitleActivated = press
		})).toBe(1)
	end)
	ItFunction("gives a title and its own subtitle one Selectable each, neither inside the other", function()
		-- upvalues: selectables (upval), press (upval), ExpectFunction (upval)
		local SelectablesResult = selectables({
			titleText = "Title",
			subtitleText = "Subtitle",
			allowInteractionForDirectionalInput = true,
			onTitleActivated = press,
			onSubtitleActivated = press
		})
		ExpectFunction(#SelectablesResult).toBe(2)
		ExpectFunction(SelectablesResult[1]:IsDescendantOf(SelectablesResult[2])).toBe(false)
		ExpectFunction(SelectablesResult[2]:IsDescendantOf(SelectablesResult[1])).toBe(false)
	end)
	ItFunction("renders no Selectable, subtitle included, under Directional input the caller does not allow", function()
		-- upvalues: ExpectFunction (upval), selectables (upval), press (upval)
		ExpectFunction(#selectables({
			titleText = "Title",
			subtitleText = "Subtitle",
			onTitleActivated = press,
			onSubtitleActivated = press
		})).toBe(0)
	end)
	
	for _, value in {
		{
			name = "longTitle",
			text = "A section title that is long enough to be shortened beside the icon"
		},
		{ name = "shortTitle", text = "Top Revisited" }
	} do
		local Text = value.text
		ItFunction(`keeps the header's first frame its settled frame at every width ({value.name} with an info icon)`, function()
			-- upvalues: ExpectFunction (upval), FindLayoutShiftModule (upval), ReactTestingLibraryModule (upval), List (upval), Callback (upval), CreateViewModelParentModule (upval), SectionHeaderModule (upval), SignalsModule (upval), Text (copy), TypedReactModule (upval), FoundationModule (upval), ActFunction (upval)
			ExpectFunction(FindLayoutShiftModule(function(XOffset)
				-- upvalues: ReactTestingLibraryModule (upval), List (upval), Callback (upval), CreateViewModelParentModule (upval), SectionHeaderModule (upval), SignalsModule (upval), Text (upval), TypedReactModule (upval), FoundationModule (upval)
				local Frame = Instance.new("Frame")
				Frame.Size = UDim2.fromOffset(XOffset, 400)
				Frame.BackgroundTransparency = 1
				Frame.Parent = ReactTestingLibraryModule.document
				table.insert(List, function()
					-- upvalues: Frame (copy)
					Frame:Destroy()
				end)
				local _, CallbackResult2 = Callback({ viewport = Vector2.new(XOffset, 400) })
				local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
				table.insert(List, ViewModelParentModule2)
				table.insert(List, CallbackResult2.destroy)
				ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
					Header = TypedReactModule.createElement(SectionHeaderModule.react(), {
						viewModel = ViewModelParentModule.createChild(SectionHeaderModule.definition, (SignalsModule.createSignal({
							subtitleText = "Subtitle",
							infoText = "Info",
							titleText = Text
						})))(false)
					})
				}), { container = Frame })
				
				return Frame
			end, { widths = { 500, 1200 }, act = ActFunction })).toEqual({})
		end)
	end
	local config = { signals = 0, computeds = 0, effects = 0 }
	local config1 = {
		childPrimitives = { signals = 0, computeds = 0, effects = 0 },
		tooltip = { signals = 0, computeds = 0, effects = 0 }
	}
	ItFunction("SHOULD hold no reactive node of its own; ours by group against lua-apps' hooks, recorded over", function()
		-- upvalues: CountOwnNodesModule (upval), Callback (upval), InstallFunction (upval), CreateViewModelParentModule (upval), List (upval), SignalsModule (upval), Parent (upval), SectionHeaderModule (upval), config1 (copy), ExpectFunction (upval)
		local CountOwnNodesModuleResult = CountOwnNodesModule(function(p2)
			-- upvalues: Callback (upval), InstallFunction (upval), CreateViewModelParentModule (upval), List (upval), SignalsModule (upval), Parent (upval), SectionHeaderModule (upval)
			Callback(nil)
			InstallFunction()
			local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
			table.insert(List, ViewModelParentModule2)
			local Signal = SignalsModule.createSignal({
				titleText = "Title",
				subtitleText = "Subtitle",
				infoText = "Info"
			})
			require(Parent.DesignTokens.getStore)().getTokens(false)
			local Copy = table.clone(SectionHeaderModule.definition)
			
			if p2 then
				function Copy.viewModel()
					return {}
				end
			end
			return function()
				-- upvalues: ViewModelParentModule (copy), Copy (copy), Signal (copy), p2 (copy)
				local v7 = ViewModelParentModule.createChild(Copy, Signal)(false)
				
				if not p2 then
					v7.titleRow(false)
					v7.subtitleRow(false)
					v7.infoTooltip(false)
				end
			end
		end)
		local config = { signals = 0, computeds = 0, effects = 0 }
		
		for _, value in config1 do
			config.signals += value.signals
			config.computeds += value.computeds
			config.effects += value.effects
		end
		ExpectFunction(CountOwnNodesModuleResult).toEqual(config)
		local config1 = { signals = 3, computeds = 1, effects = 1 }
		ExpectFunction(config1).toEqual({ signals = 3, computeds = 1, effects = 1 })
		ExpectFunction(CountOwnNodesModuleResult.signals).toBeLessThanOrEqual(config1.signals)
	end)
	
	local function countWith(p2)
		-- upvalues: SignalsModule (upval), CountOwnNodesModule (upval), Callback (upval), InstallFunction (upval), CreateViewModelParentModule (upval), List (upval), Parent (upval), SectionHeaderModule (upval)
		local config = {
			titleText = "Title",
			subtitleText = "Subtitle",
			infoText = "Info"
		}
		local Signal, Signal2 = SignalsModule.createSignal(config)
		
		return CountOwnNodesModule(function(p3)
			-- upvalues: Callback (upval), InstallFunction (upval), CreateViewModelParentModule (upval), List (upval), Parent (upval), SectionHeaderModule (upval), p2 (copy), config (copy), Signal (copy), Signal2 (copy)
			Callback(nil)
			InstallFunction()
			local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
			table.insert(List, ViewModelParentModule2)
			require(Parent.DesignTokens.getStore)().getTokens(false)
			local Copy = table.clone(SectionHeaderModule.definition)
			
			if p3 then
				function Copy.viewModel()
					return {}
				end
			end
			return function()
				-- upvalues: ViewModelParentModule (copy), Copy (copy), p2 (upval), config (upval), Signal (upval), p3 (copy), Signal2 (upval)
				local v7 = ViewModelParentModule.createChild(Copy, if p2 then function()
					-- upvalues: config (upval)
					return config
				end else Signal)(false)
				
				if p3 then return end
				v7.titleRow(false)
				v7.subtitleRow(false)
				v7.infoTooltip(false)
				
				for i = 1, 3 do
					local Copy1 = table.clone(config)
					Copy1.titleText = `Title {i}`
					Signal2(Copy1)
					v7.titleRow(false)
				end
			end
		end)
	end
	
	local function tooltipNodes(InfoText)
		-- upvalues: CountOwnNodesModule (upval), Callback (upval), InstallFunction (upval), CreateViewModelParentModule (upval), List (upval), Parent (upval), SectionHeaderModule (upval)
		local config = {
			titleText = "Title",
			subtitleText = "Subtitle",
			infoText = InfoText
		}
		
		return CountOwnNodesModule(function(p3)
			-- upvalues: Callback (upval), InstallFunction (upval), CreateViewModelParentModule (upval), List (upval), Parent (upval), SectionHeaderModule (upval), config (copy)
			Callback(nil)
			InstallFunction()
			local v7, v8 = CreateViewModelParentModule()
			table.insert(List, v8)
			require(Parent.DesignTokens.getStore)().getTokens(false)
			local Copy = table.clone(SectionHeaderModule.definition)
			
			if p3 then
				function Copy.viewModel()
					return {}
				end
			end
			return function()
				-- upvalues: v7 (copy), Copy (copy), config (upval), p3 (copy)
				local v9 = v7.createChild(Copy, function()
					-- upvalues: config (upval)
					return config
				end)(false)
				
				if not p3 then
					v9.titleRow(false)
					v9.subtitleRow(false)
					v9.infoTooltip(false)
				end
			end
		end)
	end
	
	local config2 = {
		iconWithTooltip = { refHooks = 2, memoHooks = 1 },
		hoverController = {
			stateHooks = 1,
			refHooks = 1,
			effectHooks = 1,
			callbackHooks = 1
		},
		tooltipController = { stateHooks = 5, callbackHooks = 1, memoHooks = 1 }
	}
	ItFunction("SHOULD hold fewer nodes for an info tooltip never opened than lua-apps' tooltip hooks", function()
		-- upvalues: config2 (copy), ExpectFunction (upval), CountOwnNodesModule (upval), Callback (upval), InstallFunction (upval), CreateViewModelParentModule (upval), List (upval), Parent (upval), SectionHeaderModule (upval), config (copy)
		local config1 = { signals = 0, computeds = 0, effects = 0 }
		
		for _, value in config2 do
			config1.signals += (value.stateHooks or 0) + (value.refHooks or 0)
			config1.computeds += (value.memoHooks or 0) + (value.callbackHooks or 0)
			config1.effects += value.effectHooks or 0
		end
		ExpectFunction(config1).toEqual({ signals = 9, computeds = 4, effects = 1 })
		local config3 = {
			titleText = "Title",
			subtitleText = "Subtitle",
			infoText = "Info"
		}
		local CountOwnNodesModuleResult = CountOwnNodesModule(function(p3)
			-- upvalues: Callback (upval), InstallFunction (upval), CreateViewModelParentModule (upval), List (upval), Parent (upval), SectionHeaderModule (upval), config3 (copy)
			Callback(nil)
			InstallFunction()
			local v7, v8 = CreateViewModelParentModule()
			table.insert(List, v8)
			require(Parent.DesignTokens.getStore)().getTokens(false)
			local Copy = table.clone(SectionHeaderModule.definition)
			
			if p3 then
				function Copy.viewModel()
					return {}
				end
			end
			return function()
				-- upvalues: v7 (copy), Copy (copy), config3 (upval), p3 (copy)
				local v9 = v7.createChild(Copy, function()
					-- upvalues: config3 (upval)
					return config3
				end)(false)
				
				if not p3 then
					v9.titleRow(false)
					v9.subtitleRow(false)
					v9.infoTooltip(false)
				end
			end
		end)
		local config4 = {
			titleText = "Title",
			subtitleText = "Subtitle",
			infoText = nil
		}
		local CountOwnNodesModuleResult1 = CountOwnNodesModule(function(p3)
			-- upvalues: Callback (upval), InstallFunction (upval), CreateViewModelParentModule (upval), List (upval), Parent (upval), SectionHeaderModule (upval), config4 (copy)
			Callback(nil)
			InstallFunction()
			local v7, v8 = CreateViewModelParentModule()
			table.insert(List, v8)
			require(Parent.DesignTokens.getStore)().getTokens(false)
			local Copy = table.clone(SectionHeaderModule.definition)
			
			if p3 then
				function Copy.viewModel()
					return {}
				end
			end
			return function()
				-- upvalues: v7 (copy), Copy (copy), config4 (upval), p3 (copy)
				local v9 = v7.createChild(Copy, function()
					-- upvalues: config4 (upval)
					return config4
				end)(false)
				
				if not p3 then
					v9.titleRow(false)
					v9.subtitleRow(false)
					v9.infoTooltip(false)
				end
			end
		end)
		local config5 = {
			signals = CountOwnNodesModuleResult.signals - CountOwnNodesModuleResult1.signals,
			computeds = CountOwnNodesModuleResult.computeds - CountOwnNodesModuleResult1.computeds,
			effects = CountOwnNodesModuleResult.effects - CountOwnNodesModuleResult1.effects
		}
		ExpectFunction(config5).toEqual(config)
		ExpectFunction(config5.signals).toBeLessThanOrEqual(config1.signals)
		ExpectFunction(config5.computeds).toBeLessThanOrEqual(config1.computeds)
		ExpectFunction(config5.effects).toBeLessThanOrEqual(config1.effects)
	end)
	ItFunction("SHOULD hold no tooltip node with no info text and constant inputs", function()
		-- upvalues: ExpectFunction (upval), tooltipNodes (copy)
		ExpectFunction(tooltipNodes(nil)).toEqual({ signals = 0, computeds = 0, effects = 0 })
	end)
	
	local function measureMounted(InfoText, p3, p4)
		-- upvalues: Callback (upval), InstallFunction (upval), CreateAppShellModule (upval), v5 (upval), ReactTestingLibraryModule (upval), CreateViewModelParentModule (upval), List (upval), Parent (upval), SignalsModule (upval), CountNodesModule (upval), SectionHeaderModule (upval), TypedReactModule (upval), FoundationModule (upval), Tbl (upval), ActFunction (upval), ToggleModule (upval)
		Callback(nil)
		InstallFunction()
		local _, CallbackResult2 = Callback(nil)
		local AppShellModule = CreateAppShellModule({
			registry = v5.registry,
			navigationStructure = v5.structure,
			display = CallbackResult2
		})
		local Frame = Instance.new("Frame")
		Frame.Size = UDim2.fromOffset(800, 600)
		Frame.Parent = ReactTestingLibraryModule.document
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ tethered = AppShellModule.tethered })
		table.insert(List, function()
			-- upvalues: ViewModelParentModule2 (copy), AppShellModule (copy), CallbackResult2 (copy), Frame (copy)
			ViewModelParentModule2()
			AppShellModule.destroy()
			CallbackResult2.destroy()
			Frame:Destroy()
		end)
		require(Parent.DesignTokens.getStore)().getTokens(false)
		local config = {
			titleText = "Title",
			subtitleText = "Subtitle",
			infoText = InfoText
		}
		local Signal = SignalsModule.createSignal(config)
		local RenderResult = nil
		local t = {}
		
		return CountNodesModule(function()
			-- upvalues: ViewModelParentModule (copy), SectionHeaderModule (upval), p3 (copy), config (copy), Signal (copy), RenderResult (ref), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), Frame (copy), t (ref), Tbl (upval), p4 (copy), ActFunction (upval), ToggleModule (upval)
			RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, { overlayGui = Frame }, {
				Header = TypedReactModule.createElement(SectionHeaderModule.react(), {
					viewModel = ViewModelParentModule.createChild(SectionHeaderModule.definition, if p3 then function()
						-- upvalues: config (upval)
						return config
					end else Signal)(false)
				})
			}))
			t = table.clone(Tbl)
			
			if p4 == "open" or p4 == "closed" then
				local InfoIconButtonByTestId = RenderResult.getByTestId("--info-icon-button")
				ActFunction(function()
					-- upvalues: ToggleModule (upval), InfoIconButtonByTestId (copy)
					ToggleModule(InfoIconButtonByTestId, nil)
				end)
				
				if p4 == "closed" then
					ActFunction(function()
						-- upvalues: ToggleModule (upval), InfoIconButtonByTestId (copy)
						ToggleModule(InfoIconButtonByTestId, nil)
					end)
				end
			end
		end), t, table.clone(Tbl)
	end
	
	local config3 = {
		["changing none"] = "0/2/0",
		["changing idle"] = "2/2/2",
		["changing open"] = "6/6/5",
		["changing closed"] = "6/6/5",
		["constant none"] = "0/1/0",
		["constant idle"] = "2/1/2",
		["constant open"] = "6/4/5",
		["constant closed"] = "6/4/5"
	}
	ItFunction("MEASURE the mounted header's nodes and renders", function()
		-- upvalues: Tbl (upval), measureMounted (copy), ReactTestingLibraryModule (upval), ExpectFunction (upval), config3 (copy)
		local List = {}
		local t = {}
		
		for _, value in { false, true } do
			for _, value1 in { "none", "idle", "open", "closed" } do
				table.clear(Tbl)
				Tbl.SectionHeaderView = 0
				Tbl.InfoIconView = 0
				Tbl.TooltipView = 0
				local MeasureMountedResult, MeasureMountedResult2, MeasureMountedResult3 = measureMounted(if value1 == "none" then nil else "Info", value, value1)
				t[`{if value then "constant" else "changing"} {value1}`] = `{MeasureMountedResult.signals}/{MeasureMountedResult.computeds}/{MeasureMountedResult.effects}`
				table.insert(List, `MEASURE constant={value} {value1}: {MeasureMountedResult.signals}S/{MeasureMountedResult.computeds}C/{MeasureMountedResult.effects}E mountRenders H={MeasureMountedResult2.SectionHeaderView} I={MeasureMountedResult2.InfoIconView} T={MeasureMountedResult2.TooltipView} endRenders H={MeasureMountedResult3.SectionHeaderView} I={MeasureMountedResult3.InfoIconView} T={MeasureMountedResult3.TooltipView}`)
				ReactTestingLibraryModule.cleanup()
			end
		end
		print(table.concat(List, "\n"))
		ExpectFunction(t).toEqual(config3)
	end)
	ItFunction("SHOULD hold no node of its own with constant inputs or with inputs that change", function()
		-- upvalues: ExpectFunction (upval), countWith (copy)
		ExpectFunction(countWith(true)).toEqual({ signals = 0, computeds = 0, effects = 0 })
		ExpectFunction(countWith(false)).toEqual({ signals = 0, computeds = 0, effects = 0 })
	end)
end)
DescribeFunction("SectionHeader estimatedListHeight", function()
	-- upvalues: ItFunction (copy), mount (copy), ExpectFunction (copy)
	ItFunction("SHOULD be the title row, the subtitle row with its gap, and none when the header sets its own size", function()
		-- upvalues: mount (upval), ExpectFunction (upval)
		local MountResult = mount({ titleText = "Title" }, nil)
		local EstimatedListHeightResult = MountResult.viewModel.estimatedListHeight(false)
		ExpectFunction(EstimatedListHeightResult).toBe(MountResult.viewModel.titleRow(false).height)
		local MountResult1 = mount({ titleText = "Title", subtitleText = "Sub" }, nil)
		ExpectFunction(EstimatedListHeightResult + MountResult1.viewModel.subtitleRow(false).height - 1 < MountResult1.viewModel.estimatedListHeight(false)).toBe(true)
		ExpectFunction(mount({ titleText = "Title", size = UDim2.fromOffset(100, 40) }, nil).viewModel.estimatedListHeight(false)).toBeNil()
		ExpectFunction(mount({
			titleText = "Title",
			automaticSize = Enum.AutomaticSize.XY
		}, nil).viewModel.estimatedListHeight(false)).toBeNil()
	end)
end)
DescribeFunction("SectionHeader without a title", function()
	-- upvalues: ItFunction (copy), mount (copy), ExpectFunction (copy)
	ItFunction("SHOULD draw no title row, and be as tall as its subtitle row", function()
		-- upvalues: mount (upval), ExpectFunction (upval)
		local MountResult = mount({ subtitleText = "Sub" }, nil)
		ExpectFunction(MountResult.viewModel.titleRow(false)).toBeNil()
		ExpectFunction(MountResult.viewModel.estimatedListHeight(false)).toBe(MountResult.viewModel.subtitleRow(false).height)
		ExpectFunction(#MountResult.result.queryAllByTestId("--section-header-title", {})).toBe(0)
		ExpectFunction(#MountResult.result.queryAllByTestId("--section-header-subtitle", {})).toBe(1)
	end)
end)
DescribeFunction("SectionHeader with a title press but no title text", function()
	-- upvalues: ItFunction (copy), press (copy), mount (copy), ExpectFunction (copy)
	ItFunction("SHOULD draw no title wrapper and no selectable for it", function()
		-- upvalues: press (upval), mount (upval), ExpectFunction (upval)
		ExpectFunction(#mount({
			subtitleText = "Sub",
			allowInteractionForDirectionalInput = true,
			onTitleActivated = press
		}, nil, "Directional").result.queryAllByTestId("--section-header-title-press", {})).toBe(0)
	end)
end)
DescribeFunction("SectionHeader presses", function()
	-- upvalues: ItFunction (copy), mount (copy), ExpectFunction (copy)
	ItFunction("SHOULD hand the activating instance on to the caller's subtitle and title callbacks", function()
		-- upvalues: mount (upval), ExpectFunction (upval)
		local Frame = Instance.new("Frame")
		local t = {}
		local t1 = {}
		mount({
			subtitleText = "Sub",
			onSubtitleActivated = function(...)
				-- upvalues: t (ref)
				t = { ... }
			end
		}, nil).viewModel.subtitleRow(false).onActivated(Frame)
		ExpectFunction(t[1]).toBe(Frame)
		mount({
			titleText = "Title",
			subtitleText = "Sub",
			onTitleActivated = function(...)
				-- upvalues: t1 (ref)
				t1 = { ... }
			end
		}, nil).viewModel.subtitleRow(false).onActivated(Frame)
		ExpectFunction(t1[1]).toBe(Frame)
	end)
end)