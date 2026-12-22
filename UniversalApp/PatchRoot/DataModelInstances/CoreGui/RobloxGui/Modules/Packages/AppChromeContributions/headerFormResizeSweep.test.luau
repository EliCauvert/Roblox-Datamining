local Parent = script:FindFirstAncestor("AppChromeContributions").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ActiveValueSetModule = require(Parent.AppComposition.ActiveValueSet)
local CreateFunction = require(Parent.AppChromeContributions.headerWidgets).create
local CreateAppChromeModule = require(Parent.AppChrome.createAppChrome)
local CreateFoundationChromeMetricsModule = require(Parent.FoundationChrome.createFoundationChromeMetrics)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local CreateVisibleTabsModule = require(Parent.AppShell.createVisibleTabs)
local FakeInputStoreMockModule = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local SetTestPreferredTextSizeModule = require(Parent.Dev.AdaptivityDev.setTestPreferredTextSize)
local TokenScaleAtPreferenceModule = require(Parent.Dev.AdaptivityDev.tokenScaleAtPreference)
local CreateChromePolicyModule = require(Parent.AppPolicy.createChromePolicy)
local PagesRootModule = require(Parent.Pages.PagesRoot)
local SignalsModule = require(Parent.Signals)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local FakeInputStoreMockModuleResult = FakeInputStoreMockModule(AfterEach)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEach)
local NewPagesRoot = PagesRootModule.create()

local function _(p1)
	-- upvalues: NewPagesRoot (copy)
	return NewPagesRoot.get(p1).options.header
end

local function build(p1, p2, Repeated)
	-- upvalues: Callback (copy), ShellTestStructureModule (copy), NewPagesRoot (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), CreateRootLayoutModule (copy), CreateChromeLayoutStoreModule (copy), SignalsModule (copy), CreateChromePolicyModule (copy), CreateFunction (copy), CreateAppChromeModule (copy), CreateFoundationChromeMetricsModule (copy), CreateVisibleTabsModule (copy), FakeInputStoreMockModuleResult (copy)
	local CallbackResult, CallbackResult2 = Callback({ viewport = Vector2.new(800, 800) }, {
		policies = { SearchBar = true, UseGridPageLayout = true },
		localeTables = {
			["en-us"] = {
				["CommonUI.Features.Label.Charts"] = Repeated or "Charts"
			}
		}
	})
	CallbackResult.set.userId(1)
	local ShellTestStructureModuleResult = if p1 == "home" then ShellTestStructureModule({
		defaultSupport = "Support",
		bar = { { route = "HomeContainer", labelKey = "Nav.Home" } },
		containers = { HomeContainer = { views = { "Home", "Games" } } },
		pageOptions = {
			HomeContainer = {
				header = NewPagesRoot.get("HomeContainer").options.header
			},
			Home = { header = NewPagesRoot.get("Home").options.header },
			Games = { header = NewPagesRoot.get("Games").options.header }
		}
	}) else ShellTestStructureModule({
		defaultSupport = "Support",
		bar = { { route = "Games", labelKey = "Nav.Games" } },
		pageOptions = {
			Games = { header = NewPagesRoot.get("Games").options.header }
		},
		pages = {
			AppLayoutsModule.page("GamesList", { header = NewPagesRoot.get("GamesList").options.header })
		}
	})
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	
	if p1 == "sortDetail" then
		AppShellModule.navigation.navigate("GamesList", {})
	end
	local RootLayoutModule = CreateRootLayoutModule({
		shell = AppShellModule,
		display = CallbackResult2,
		chromeLayout = CreateChromeLayoutStoreModule(),
		safeArea = function()
			return {
				left = 0,
				top = 0,
				right = 0,
				bottom = 0,
				coreUiTop = 0
			}
		end,
		overscanMargin = function()
			return { left = 0, top = 0, right = 0, bottom = 0 }
		end
	})
	local Signal, Signal2 = SignalsModule.createSignal({})
	local Copy = table.clone(CreateChromePolicyModule(CallbackResult.experiments))
	
	function Copy.isActionAvailable(p3, _, p4): boolean
		-- upvalues: Signal (copy)
		return not Signal(p4)[p3]
	end
	
	local CreateResult = CreateFunction({ display = CallbackResult2 })
	local AppChromeModule = CreateAppChromeModule({
		metrics = CreateFoundationChromeMetricsModule(CallbackResult2),
		shell = AppShellModule,
		visibleTabs = CreateVisibleTabsModule(AppShellModule.navigationStructure.structure, function(): boolean
			return true
		end),
		display = CallbackResult2,
		input = FakeInputStoreMockModuleResult.install(),
		chromeLayout = RootLayoutModule.chromeLayout,
		chromeLayoutOf = RootLayoutModule.chromeLayoutOf,
		entryWidthOf = RootLayoutModule.entryWidthOf,
		closingSpotlights = RootLayoutModule.closingSpotlights,
		headerWidgetsOf = function()
			-- upvalues: CreateResult (copy)
			return CreateResult
		end,
		policy = Copy,
		definition = { hasNavBar = true }
	})
	CallbackResult2.setTokenScale(p2)
	local HeaderFitOfResult = AppChromeModule.headerFitOf(AppChromeModule.activeHeaderKey(false))
	HeaderFitOfResult.setActionFrame("search", Instance.new("Frame"))
	
	return {
		fit = HeaderFitOfResult,
		display = CallbackResult2,
		host = CallbackResult,
		shell = AppShellModule,
		hide = Signal2,
		roomOf = function()
			-- upvalues: HeaderFitOfResult (copy)
			local Search = HeaderFitOfResult.actionAnchor("search", false)
			
			return if Search then Search.room else 0
		end,
		floorOf = function()
			-- upvalues: CreateResult (copy)
			return CreateResult.formsOf("search", false)[1].min
		end,
		destroy = function()
			-- upvalues: AppChromeModule (copy), RootLayoutModule (copy), AppShellModule (copy), CallbackResult2 (copy)
			AppChromeModule.destroy()
			RootLayoutModule.destroy()
			AppShellModule.destroy()
			CallbackResult2.destroy()
		end
	}
end

local list = { "userInfo", "buyRobux", "notifications", "splitPane" }
local DisplayNames = { "Al", string.rep("W", 40) }

local function formsAt(p1)
	-- upvalues: list (copy), DisplayNames (copy)
	local t = {}
	
	for i = 0, 2 ^ #list - 1 do
		local BtestResults = {}
		
		for i1, value in list do
			BtestResults[value] = bit32.btest(i, 2 ^ (i1 - 1))
		end
		p1.hide(BtestResults)
		local Searches = {}
		
		for _, displayName in DisplayNames do
			p1.host.set.localUser({
				isVerified = false,
				hasRobloxSubscription = false,
				displayName = displayName,
				username = displayName
			})
			Searches[displayName] = p1.fit.formOf("search", false)
		end
		t[i] = Searches
	end
	p1.hide({})
	
	return t
end

local function sampleWidths(Callback)
	local t = {}
	local t1 = {}
	
	local function _(p2)
		-- upvalues: t1 (copy), t (copy), Callback (copy)
		if t1[p2] == nil then
			t1[p2], t[p2] = Callback(p2)
		end
	end
	
	local List = {}
	
	for i = 400, 2400, 100 do
		if t1[i] == nil then
			t1[i], t[i] = Callback(i)
		end
	end
	for i1 = 400, 2300, 100 do
		local Text: string = t1[i1]
		
		if Text ~= t1[i1 + 100] or string.find(Text, "inline", 1, true) ~= nil then
			for i2 = i1 + 20, i1 + 100 - 20, 20 do
				if t1[i2] == nil then
					t1[i2], t[i2] = Callback(i2)
				end
			end
		end
	end
	for i3 in t1 do
		table.insert(List, i3)
	end
	table.sort(List)
	
	return List, t
end

local function sweep(Home)
	-- upvalues: sampleWidths (copy), formsAt (copy), list (copy), DisplayNames (copy)
	local v1 = nil
	local t = {}
	local List = {}
	local List1 = {}
	local SampleWidthsResult, SampleWidthsResult2 = sampleWidths(function(X)
		-- upvalues: Home (copy), formsAt (upval), list (upval), DisplayNames (upval)
		Home.display.setViewportSize(Vector2.new(X, 800))
		local FormsAtResult = formsAt(Home)
		local List = {}
		
		for i = 0, 2 ^ #list - 1 do
			for _, displayName in DisplayNames do
				table.insert(List, FormsAtResult[i][displayName])
			end
		end
		return table.concat(List, ","), FormsAtResult
	end)
	
	for _, value in SampleWidthsResult do
		local Flag = false
		local Flag1 = false
		
		for i, value1 in SampleWidthsResult2[value] do
			if value1[DisplayNames[2]] == "inline" and value1[DisplayNames[1]] ~= "inline" then
				Flag1 = true
			end
			for i1, value2 in value1 do
				local Text: string = `{i}:{i1}`
				
				if value2 == "inline" then
					t[Text] = true
				elseif t[Text] then
					Flag = true
				end
			end
			if i == 0 and value1[DisplayNames[1]] == "inline" and v1 == nil then
				v1 = value
			end
		end
		if Flag then
			table.insert(List, value)
		end
		if Flag1 then
			table.insert(List1, value)
		end
	end
	return v1, List, List1, #SampleWidthsResult
end

local config = { home = 960, charts = 960, sortDetail = 820 }
DescribeFunction("the sampled widths of a sweep", function()
	-- upvalues: sampleWidths (copy), ItFunction (copy), ExpectFunction (copy)
	local function _(p2, p3)
		-- upvalues: sampleWidths (upval)
		return (sampleWidths(function(p4)
			-- upvalues: p2 (copy), p3 (copy)
			local v2: boolean = p2 <= p4 and p4 ~= p3
			
			return if v2 then "inline" else "icon", p4
		end))
	end
	
	local _ = function(List, Value): boolean
		return table.find(List, Value) ~= nil
	end
	
	ItFunction("reads a threshold and the step either side of it, and fewer widths than every step", function()
		-- upvalues: sampleWidths (upval), ExpectFunction (upval)
		local v2 = 960
		local v3 = nil
		local SampleWidthsResult = sampleWidths(function(p2)
			-- upvalues: v2 (copy), v3 (copy)
			local v4: boolean = v2 <= p2 and p2 ~= v3
			
			return if v4 then "inline" else "icon", p2
		end)
		ExpectFunction(table.find(SampleWidthsResult, 940) ~= nil and (table.find(SampleWidthsResult, 960) ~= nil and table.find(SampleWidthsResult, 980) ~= nil)).toBe(true)
		ExpectFunction(#SampleWidthsResult).toBe(81)
	end)
	ItFunction("reads no fine widths where no form is ever inline", function()
		-- upvalues: ExpectFunction (upval), sampleWidths (upval)
		local v2 = 1e999
		local v3 = nil
		ExpectFunction(#sampleWidths(function(p2)
			-- upvalues: v2 (copy), v3 (copy)
			local v4: boolean = v2 <= p2 and p2 ~= v3
			
			return if v4 then "inline" else "icon", p2
		end)).toBe(21)
	end)
	ItFunction("reads a planted fault one step past a threshold", function()
		-- upvalues: ExpectFunction (upval), sampleWidths (upval)
		local v2 = 960
		local v3 = 980
		ExpectFunction(table.find(sampleWidths(function(p2)
			-- upvalues: v2 (copy), v3 (copy)
			local v4: boolean = v2 <= p2 and p2 ~= v3
			
			return if v4 then "inline" else "icon", p2
		end), 980) ~= nil).toBe(true)
		local v4 = 960
		local v5 = 1000
		ExpectFunction(table.find(sampleWidths(function(p2)
			-- upvalues: v4 (copy), v5 (copy)
			local v6: boolean = v4 <= p2 and p2 ~= v5
			
			return if v6 then "inline" else "icon", p2
		end), 1000) ~= nil).toBe(true)
	end)
	ItFunction("reads a planted icon band inside a span whose two ends are both inline", function()
		-- upvalues: ExpectFunction (upval), sampleWidths (upval)
		local v2 = 960
		local v3 = 1040
		ExpectFunction(table.find(sampleWidths(function(p2)
			-- upvalues: v2 (copy), v3 (copy)
			local v4: boolean = v2 <= p2 and p2 ~= v3
			
			return if v4 then "inline" else "icon", p2
		end), 1040) ~= nil).toBe(true)
		local v4 = 960
		local v5 = 2080
		ExpectFunction(table.find(sampleWidths(function(p2)
			-- upvalues: v4 (copy), v5 (copy)
			local v6: boolean = v4 <= p2 and p2 ~= v5
			
			return if v6 then "inline" else "icon", p2
		end), 2080) ~= nil).toBe(true)
	end)
end)
DescribeFunction("header form across a widening viewport", function()
	-- upvalues: ItFunction (copy), SetTestPreferredTextSizeModule (copy), build (copy), sweep (copy), ExpectFunction (copy), config (copy), DisplayNames (copy)
	for _, value in { "home", "charts", "sortDetail" } do
		for _, value1 in { 1, 1.25, 1.5 } do
			for _, value2 in {
				Enum.PreferredTextSize.Medium,
				Enum.PreferredTextSize.Largest
			} do
				ItFunction(`gives one form per width, inline from its own threshold on: {value}, scale {value1}, {value2.Name}`, function()
					-- upvalues: SetTestPreferredTextSizeModule (upval), value2 (copy), build (upval), value (copy), value1 (copy), sweep (upval), ExpectFunction (upval), config (upval)
					local SetTestPreferredTextSizeModuleResult: () -> () = SetTestPreferredTextSizeModule(value2)
					local BuildResult = build(value, value1)
					local SweepResult, SweepResult2, SweepResult3 = sweep(BuildResult)
					BuildResult.destroy()
					SetTestPreferredTextSizeModuleResult()
					ExpectFunction(SweepResult3).toEqual({})
					ExpectFunction(SweepResult2).toEqual({})
					ExpectFunction(SweepResult).never.toBeNil()
					
					if value1 == 1 and value2 == Enum.PreferredTextSize.Medium then
						ExpectFunction(SweepResult).toBe(config[value])
					end
				end)
			end
		end
	end
	ItFunction("keeps the search inline when the text size grows at a width that fits it, the search measuring nothing", function()
		-- upvalues: SetTestPreferredTextSizeModule (upval), build (upval), sweep (upval), ExpectFunction (upval), DisplayNames (upval)
		local SetTestPreferredTextSizeModuleResult: () -> () = SetTestPreferredTextSizeModule(Enum.PreferredTextSize.Largest)
		local Home = build("home", 1)
		local Selected = select(1, sweep(Home))
		Home.destroy()
		SetTestPreferredTextSizeModuleResult()
		ExpectFunction(Selected >= 960).toBe(true)
		local Home1 = build("home", 1)
		Home1.host.set.localUser({
			isVerified = false,
			hasRobloxSubscription = false,
			displayName = DisplayNames[1],
			username = DisplayNames[1]
		})
		Home1.display.setViewportSize(Vector2.new(Selected, 800))
		ExpectFunction(Home1.fit.formOf("search", false)).toBe("inline")
		local SetTestPreferredTextSizeModuleResult1: () -> () = SetTestPreferredTextSizeModule(Enum.PreferredTextSize.Largest)
		Home1.display.setTextSizeOffset(8)
		ExpectFunction(Home1.fit.formOf("search", false)).toBe("inline")
		Home1.destroy()
		SetTestPreferredTextSizeModuleResult1()
	end)
end)
DescribeFunction("header form across every breakpoint boundary", function()
	-- upvalues: ItFunction (copy), ActiveValueSetModule (copy), build (copy), ExpectFunction (copy)
	for _, value in { "normal", "collapsed" } do
		ItFunction(`never goes back to the icon as the viewport widens, support pane {value}`, function()
			-- upvalues: ActiveValueSetModule (upval), build (upval), value (copy), ExpectFunction (upval)
			local t = {}
			
			for i = 400, 2400, 20 do
				t[i] = true
			end
			for _, breakpointStart in ActiveValueSetModule.breakpointStarts do
				t[breakpointStart.width + -2] = true
				t[breakpointStart.width + -1] = true
				t[breakpointStart.width + 0] = true
				t[breakpointStart.width + 1] = true
				t[breakpointStart.width + 2] = true
			end
			local List = {}
			
			for i1 in t do
				table.insert(List, i1)
			end
			table.sort(List)
			local List1 = {}
			local Count = 0
			
			for i2 = 1, 70 do
				local Charts = build("charts", 1, string.rep("W", i2))
				Charts.hide({
					userInfo = true,
					buyRobux = true,
					notifications = true,
					splitPane = true
				})
				Charts.shell.layoutMode.setSupportPaneMode(value)
				local v2 = nil
				
				for _, value1 in List do
					Charts.display.setViewportSize(Vector2.new(value1, 800))
					
					if Charts.fit.formOf("search", false) == "inline" then
						Count += 1
						v2 = v2 or value1
					elseif v2 ~= nil then
						table.insert(List1, `{i2} W: inline from {v2}, icon again at {value1}`)
					end
				end
				Charts.destroy()
			end
			ExpectFunction(Count > 0).toBe(true)
			ExpectFunction(List1).toEqual({})
		end)
	end
end)
DescribeFunction("header form just under lua-apps' fixed 1180 width", function()
	-- upvalues: ItFunction (copy), build (copy), ExpectFunction (copy)
	ItFunction("draws search inline at 1150..1170 with the support pane in normal mode and the user badge hidden", function()
		-- upvalues: build (upval), ExpectFunction (upval)
		local Home = build("home", 1)
		Home.hide({ userInfo = true })
		Home.shell.layoutMode.setSupportPaneMode("normal")
		local Searches = {}
		
		for _, value in { 1150, 1160, 1170 } do
			Home.display.setViewportSize(Vector2.new(value, 800))
			Searches[value] = Home.fit.formOf("search", false)
		end
		Home.destroy()
		ExpectFunction(Searches).toEqual({ [1150] = "inline", [1160] = "inline", [1170] = "inline" })
	end)
end)
DescribeFunction("header form with the split pane", function()
	-- upvalues: ItFunction (copy), build (copy), ExpectFunction (copy)
	ItFunction("switches the main pane's header against its own row, the same form each time the pane toggles back", function()
		-- upvalues: build (upval), ExpectFunction (upval)
		local Home = build("home", 1)
		Home.hide({
			userInfo = true,
			buyRobux = true,
			notifications = true,
			splitPane = true
		})
		local List = {}
		local v3: number? = nil
		
		for i = 400, 2400, 20 do
			Home.display.setViewportSize(Vector2.new(i, 800))
			Home.shell.layoutMode.setSupportPaneMode("normal")
			local Search = Home.fit.formOf("search", false)
			
			if Search == "inline" and Home.roomOf() < Home.floorOf() then
				table.insert(List, `{i}: inline with the pane open while its row is under the threshold`)
			end
			Home.shell.layoutMode.setSupportPaneMode("collapsed")
			local Search1 = Home.fit.formOf("search", false)
			
			if Search1 == "inline" and Home.roomOf() < Home.floorOf() then
				table.insert(List, `{i}: inline with the pane collapsed while its row is under the threshold`)
			end
			Home.shell.layoutMode.setSupportPaneMode("normal")
			local Search2 = Home.fit.formOf("search", false)
			
			if Search2 ~= Search then
				table.insert(List, `{i}: {Search} then {Search2} with the pane open`)
			end
			if Search == "inline" and v3 == nil then
				v3 = i
			elseif Search == "icon" and v3 ~= nil then
				table.insert(List, `{i}: back to the icon with the pane open`)
			end
			if Search == "inline" and Search1 == "icon" then
				table.insert(List, `{i}: inline only with the pane open`)
			end
			if Search == "inline" and Home.fit.inlineWidth(false) < Home.floorOf() then
				table.insert(List, `{i}: under the fixed width with the pane open`)
			end
		end
		Home.destroy()
		ExpectFunction(List).toEqual({})
		ExpectFunction(v3).never.toBeNil()
	end)
end)
DescribeFunction("header inline form in a narrow row", function()
	-- upvalues: ItFunction (copy), build (copy), TokenScaleAtPreferenceModule (copy), ExpectFunction (copy)
	for _, value in { 1, 1.25, 1.5 } do
		ItFunction(`is one fixed width, 400 design pixels, inside its room and never shrunk, at token scale {value}`, function()
			-- upvalues: build (upval), value (copy), TokenScaleAtPreferenceModule (upval), ExpectFunction (upval)
			local Charts = build("charts", value)
			local List = {}
			local Count = 0
			
			for i = 400, 2400, 20 do
				Charts.display.setViewportSize(Vector2.new(i, 800))
				
				if Charts.fit.formOf("search", false) == "inline" then
					Count += 1
					local InlineWidthResult: number = Charts.fit.inlineWidth(false)
					local Search = Charts.fit.actionAnchor("search", false)
					local Room = if Search then Search.room else 0
					
					if InlineWidthResult < 0 or math.max(Room, 0) < InlineWidthResult or Search == nil then
						table.insert(List, `{i}: width {InlineWidthResult}, room {Room}`)
					end
					if InlineWidthResult ~= 400 * TokenScaleAtPreferenceModule(value) then
						table.insert(List, `{i}: width {InlineWidthResult}, not the fixed {400 * TokenScaleAtPreferenceModule(value)}`)
					end
				end
			end
			Charts.destroy()
			ExpectFunction(Count > 0).toBe(true)
			ExpectFunction(List).toEqual({})
		end)
	end
end)