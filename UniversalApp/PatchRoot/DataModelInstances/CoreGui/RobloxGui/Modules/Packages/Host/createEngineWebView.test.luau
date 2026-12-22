local Parent = script:FindFirstAncestor("Host").Parent
local CreateEngineWebViewModule = require(script.Parent.createEngineWebView)
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local List = {}
local BindableEvent = nil
local BindableEvent1 = nil
local v1 = 0

local function now()
	-- upvalues: v1 (ref)
	return v1
end

local List1 = {}
local List2 = {}

local function reportError(p1)
	-- upvalues: List1 (copy)
	table.insert(List1, (tostring(p1)))
end

local Tbl = {}
local Config = nil
local Config1 = nil
local Flag = true
local Flag1 = false
BeforeEachFunction(function()
	-- upvalues: v1 (ref), Flag1 (ref), List (copy), List1 (copy), List2 (copy), Tbl (copy), Flag (ref), BindableEvent (ref), BindableEvent1 (ref), Config (ref), Config1 (ref)
	v1 = 0
	Flag1 = false
	table.clear(List)
	table.clear(List1)
	table.clear(List2)
	table.clear(Tbl)
	Flag = true
	BindableEvent = Instance.new("BindableEvent")
	BindableEvent1 = Instance.new("BindableEvent")
	Config = { CoreGuiNavigationEnabled = true }
	Config1 = {
		OpenWindow = function(_, p1, p2, p3, p4, p5, p6)
			-- upvalues: List (upval), List2 (upval)
			table.insert(List, `open {p1}`)
			table.insert(List2, {
				p1, p2, p3, p4, p5, p6
			})
		end,
		OpenWindowV2 = function(_, p1, p2)
			-- upvalues: List (upval), Tbl (upval)
			table.insert(List, `open2 {p1}`)
			table.insert(Tbl, p2)
		end,
		MutateWindow = function(_, p1, p2, p3, p4, p5, p6)
			-- upvalues: List (upval), List2 (upval)
			table.insert(List, `mutate {p1} {p3}`)
			table.insert(List2, {
				p1, p2, p3, p4, p5, p6
			})
		end,
		CloseWindow = function()
			-- upvalues: List (upval), Flag1 (upval), BindableEvent (upval), BindableEvent1 (upval)
			table.insert(List, "close")
			
			if Flag1 then
				BindableEvent:Fire()
				BindableEvent1:Fire("late")
			end
		end,
		OnWindowClosed = BindableEvent.Event,
		OnJavaScriptCall = BindableEvent1.Event
	}
end)
BeforeAllFunction(function()
	-- upvalues: Jest (copy), Config1 (ref), Config (ref)
	local GetServiceFunction = game.GetService
	Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
		-- upvalues: Config1 (upval), Config (upval), GetServiceFunction (copy)
		return if p1 == "WebViewService" then Config1 elseif p1 == "GuiService" then Config else GetServiceFunction(game, p1)
	end)
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)
DescribeFunction("createEngineWebView", function()
	-- upvalues: ItFunction (copy), CreateEngineWebViewModule (copy), Flag (ref), now (copy), reportError (copy), ExpectFunction (copy), List (copy), Config (ref), BindableEvent (ref), DeliverSignalsModule (copy), Flag1 (ref), Tbl (copy), BindableEvent1 (ref), Config1 (ref), List2 (copy), v1 (ref), List1 (copy)
	ItFunction("queues a second window until the user closes the first, calling only the first's onClosed", function()
		-- upvalues: CreateEngineWebViewModule (upval), Flag (upval), now (upval), reportError (upval), ExpectFunction (upval), List (upval), Config (upval), BindableEvent (upval), DeliverSignalsModule (upval)
		local EngineWebViewModule = CreateEngineWebViewModule(function()
			-- upvalues: Flag (upval)
			return Flag
		end, now, reportError)
		local Count = 0
		local Count1 = 0
		local OpenResult = EngineWebViewModule.open({
			url = "https://a",
			onClosed = function()
				-- upvalues: Count (ref)
				Count += 1
			end
		})
		local OpenResult1 = EngineWebViewModule.open({
			url = "https://b",
			onClosed = function()
				-- upvalues: Count1 (ref)
				Count1 += 1
			end
		})
		ExpectFunction(List).toEqual({ "open2 https://a" })
		ExpectFunction(OpenResult1.state()).toBe("waiting")
		ExpectFunction(Config.CoreGuiNavigationEnabled).toBe(false)
		BindableEvent:Fire()
		DeliverSignalsModule()
		ExpectFunction(OpenResult.state()).toBe("closed")
		ExpectFunction(Count).toBe(1)
		ExpectFunction(Count1).toBe(0)
		ExpectFunction(List).toEqual({ "open2 https://a", "close", "open2 https://b" })
		ExpectFunction(EngineWebViewModule.status().isOpen).toBe(true)
	end)
	
	for _, value in { true, false } do
		ItFunction(`hands the window on after a CloseWindow echo could land ({if value then "the user's close" else "close()"})`, function()
			-- upvalues: Flag1 (upval), CreateEngineWebViewModule (upval), Flag (upval), now (upval), reportError (upval), value (copy), BindableEvent (upval), DeliverSignalsModule (upval), ExpectFunction (upval), List (upval), Config (upval)
			Flag1 = true
			local EngineWebViewModule = CreateEngineWebViewModule(function()
				-- upvalues: Flag (upval)
				return Flag
			end, now, reportError)
			local List1 = {}
			local Count = 0
			local OpenResult = EngineWebViewModule.open({ url = "https://a" })
			local OpenResult1 = EngineWebViewModule.open({
				url = "https://b",
				onClosed = function()
					-- upvalues: Count (ref)
					Count += 1
				end,
				onMessage = function(p1)
					-- upvalues: List1 (copy)
					table.insert(List1, p1)
				end
			})
			
			if value then
				BindableEvent:Fire()
			else
				OpenResult.close()
			end
			DeliverSignalsModule()
			DeliverSignalsModule()
			ExpectFunction(OpenResult.state()).toBe("closed")
			ExpectFunction(OpenResult1.state()).toBe("open")
			ExpectFunction(Count).toBe(0)
			ExpectFunction(List1).toEqual({})
			ExpectFunction(List).toEqual({ "open2 https://a", "close", "open2 https://b" })
			ExpectFunction(Config.CoreGuiNavigationEnabled).toBe(false)
		end)
	end
	ItFunction("ignores the echo of our own CloseWindow when a waiting session's close opens the next one in the gap", function()
		-- upvalues: Flag1 (upval), CreateEngineWebViewModule (upval), Flag (upval), now (upval), reportError (upval), DeliverSignalsModule (upval), ExpectFunction (upval), List (upval)
		Flag1 = true
		local EngineWebViewModule = CreateEngineWebViewModule(function()
			-- upvalues: Flag (upval)
			return Flag
		end, now, reportError)
		local Count = 0
		local OpenResult = EngineWebViewModule.open({
			url = "https://b",
			onClosed = function()
				-- upvalues: Count (ref)
				Count += 1
			end
		})
		local OpenResult1 = EngineWebViewModule.open({ url = "https://c" })
		EngineWebViewModule.open({ url = "https://a" }).close()
		OpenResult1.close()
		DeliverSignalsModule()
		DeliverSignalsModule()
		ExpectFunction(OpenResult.state()).toBe("open")
		ExpectFunction(Count).toBe(0)
		ExpectFunction(List[3]).toBe("open2 https://b")
	end)
	ItFunction("ignores both echoes when two sessions close back to back with a third waiting", function()
		-- upvalues: Flag1 (upval), CreateEngineWebViewModule (upval), Flag (upval), now (upval), reportError (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		Flag1 = true
		local EngineWebViewModule = CreateEngineWebViewModule(function()
			-- upvalues: Flag (upval)
			return Flag
		end, now, reportError)
		local Count = 0
		local OpenResult = EngineWebViewModule.open({ url = "https://b" })
		local OpenResult1 = EngineWebViewModule.open({
			url = "https://c",
			onClosed = function()
				-- upvalues: Count (ref)
				Count += 1
			end
		})
		EngineWebViewModule.open({ url = "https://a" }).close()
		OpenResult.close()
		DeliverSignalsModule()
		DeliverSignalsModule()
		ExpectFunction(OpenResult1.state()).toBe("open")
		ExpectFunction(Count).toBe(0)
	end)
	ItFunction("ignores the echo when the user's onClosed opens a new session", function()
		-- upvalues: Flag1 (upval), CreateEngineWebViewModule (upval), Flag (upval), now (upval), reportError (upval), BindableEvent (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		Flag1 = true
		local EngineWebViewModule = CreateEngineWebViewModule(function()
			-- upvalues: Flag (upval)
			return Flag
		end, now, reportError)
		local OpenResult = nil
		EngineWebViewModule.open({
			url = "https://a",
			onClosed = function()
				-- upvalues: OpenResult (ref), EngineWebViewModule (copy)
				OpenResult = EngineWebViewModule.open({ url = "https://d" })
			end
		})
		local OpenResult1 = EngineWebViewModule.open({ url = "https://b" })
		BindableEvent:Fire()
		DeliverSignalsModule()
		DeliverSignalsModule()
		ExpectFunction(OpenResult1.state()).toBe("open")
		ExpectFunction(OpenResult.state()).toBe("waiting")
	end)
	ItFunction("passes every window option to OpenWindowV2", function()
		-- upvalues: CreateEngineWebViewModule (upval), now (upval), reportError (upval), ExpectFunction (upval), Tbl (upval)
		CreateEngineWebViewModule(function(): boolean
			return true
		end, now, reportError).open({
			url = "https://a",
			title = "Title",
			isVisible = false,
			transitionAnimation = "Slide",
			hasBackButton = true,
			hideHeader = false,
			showDomainAsTitle = true
		})
		ExpectFunction(Tbl).toEqual({
			{
				Title = "Title",
				IsVisible = false,
				TransitionAnimation = "Slide",
				BackButtonVisible = true,
				HideHeader = false,
				ShowDomainAsTitle = true
			}
		})
	end)
	ItFunction("maps each boolean window option to its own engine field (one true at a time)", function()
		-- upvalues: Tbl (upval), CreateEngineWebViewModule (upval), now (upval), reportError (upval), ExpectFunction (upval), BindableEvent (upval), DeliverSignalsModule (upval)
		local list = {
			{ request = "isVisible", option = "IsVisible" },
			{ request = "hasBackButton", option = "BackButtonVisible" },
			{ request = "hideHeader", option = "HideHeader" },
			{
				request = "showDomainAsTitle",
				option = "ShowDomainAsTitle"
			}
		}
		
		for _, value in list do
			table.clear(Tbl)
			CreateEngineWebViewModule(function(): boolean
				return true
			end, now, reportError).open({
				url = "https://a",
				isVisible = false,
				hasBackButton = false,
				hideHeader = false,
				showDomainAsTitle = false,
				[value.request] = true
			})
			
			for _, value1 in list do
				ExpectFunction(Tbl[1][value1.option]).toBe(value1 == value)
			end
			BindableEvent:Fire()
			DeliverSignalsModule()
		end
	end)
	ItFunction("delivers the old page's echoed message to onAnyMessage listeners (app-wide receivers are not gated)", function()
		-- upvalues: Flag1 (upval), CreateEngineWebViewModule (upval), Flag (upval), now (upval), reportError (upval), DeliverSignalsModule (upval), BindableEvent1 (upval), ExpectFunction (upval)
		Flag1 = true
		local EngineWebViewModule = CreateEngineWebViewModule(function()
			-- upvalues: Flag (upval)
			return Flag
		end, now, reportError)
		local List = {}
		EngineWebViewModule.onAnyMessage(function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
		end)
		local OpenResult = EngineWebViewModule.open({ url = "https://a" })
		EngineWebViewModule.open({ url = "https://b" })
		OpenResult.close()
		DeliverSignalsModule()
		BindableEvent1:Fire("fresh")
		DeliverSignalsModule()
		ExpectFunction(List).toEqual({ "late", "fresh" })
	end)
	ItFunction("does not deliver the old page's echoed message to the next session's onMessage", function()
		-- upvalues: Flag1 (upval), CreateEngineWebViewModule (upval), Flag (upval), now (upval), reportError (upval), DeliverSignalsModule (upval), BindableEvent1 (upval), ExpectFunction (upval)
		Flag1 = true
		local EngineWebViewModule = CreateEngineWebViewModule(function()
			-- upvalues: Flag (upval)
			return Flag
		end, now, reportError)
		local List = {}
		local OpenResult = EngineWebViewModule.open({ url = "https://a" })
		EngineWebViewModule.open({
			url = "https://b",
			onMessage = function(p1)
				-- upvalues: List (copy)
				table.insert(List, p1)
			end
		})
		OpenResult.close()
		DeliverSignalsModule()
		BindableEvent1:Fire("fresh")
		DeliverSignalsModule()
		ExpectFunction(List).toEqual({ "fresh" })
	end)
	ItFunction("gives core gui navigation back when the handed-on session closes in the same step", function()
		-- upvalues: CreateEngineWebViewModule (upval), Flag (upval), now (upval), reportError (upval), DeliverSignalsModule (upval), ExpectFunction (upval), List (upval), Config (upval)
		local EngineWebViewModule = CreateEngineWebViewModule(function()
			-- upvalues: Flag (upval)
			return Flag
		end, now, reportError)
		local OpenResult = EngineWebViewModule.open({ url = "https://b" })
		EngineWebViewModule.open({ url = "https://a" }).close()
		OpenResult.close()
		DeliverSignalsModule()
		ExpectFunction(List).toEqual({ "open2 https://a", "close", "open2 https://b", "close" })
		ExpectFunction(OpenResult.state()).toBe("closed")
		ExpectFunction(Config.CoreGuiNavigationEnabled).toBe(true)
	end)
	ItFunction("gives core gui navigation back when the handed-on window fails to open", function()
		-- upvalues: CreateEngineWebViewModule (upval), Flag (upval), now (upval), reportError (upval), Config1 (upval), DeliverSignalsModule (upval), ExpectFunction (upval), Config (upval)
		local EngineWebViewModule = CreateEngineWebViewModule(function()
			-- upvalues: Flag (upval)
			return Flag
		end, now, reportError)
		local OpenResult = EngineWebViewModule.open({ url = "https://a" })
		local OpenResult1 = EngineWebViewModule.open({ url = "https://b" })
		
		function Config1.OpenWindowV2()
			error("no window")
		end
		
		OpenResult.close()
		DeliverSignalsModule()
		ExpectFunction(OpenResult1.state()).toBe("closed")
		ExpectFunction(EngineWebViewModule.status().isOpen).toBe(true)
		ExpectFunction(Config.CoreGuiNavigationEnabled).toBe(true)
	end)
	ItFunction("closes without onClosed, and a session closed before its turn never opens", function()
		-- upvalues: CreateEngineWebViewModule (upval), Flag (upval), now (upval), reportError (upval), ExpectFunction (upval), List (upval), Config (upval)
		local EngineWebViewModule = CreateEngineWebViewModule(function()
			-- upvalues: Flag (upval)
			return Flag
		end, now, reportError)
		local Count = 0
		
		local function OnClosed()
			-- upvalues: Count (ref)
			Count += 1
		end
		
		local OpenResult = EngineWebViewModule.open({ url = "https://a", onClosed = OnClosed })
		EngineWebViewModule.open({ url = "https://b", onClosed = OnClosed }).close()
		OpenResult.close()
		OpenResult.close()
		ExpectFunction(List).toEqual({ "open2 https://a", "close" })
		ExpectFunction(Count).toBe(0)
		ExpectFunction(Config.CoreGuiNavigationEnabled).toBe(true)
	end)
	ItFunction("delivers the page's messages to the open session and every app-wide listener", function()
		-- upvalues: CreateEngineWebViewModule (upval), Flag (upval), now (upval), reportError (upval), BindableEvent1 (upval), DeliverSignalsModule (upval), ExpectFunction (upval), List (upval)
		local EngineWebViewModule = CreateEngineWebViewModule(function()
			-- upvalues: Flag (upval)
			return Flag
		end, now, reportError)
		local List1 = {}
		EngineWebViewModule.onAnyMessage(function(p1)
			-- upvalues: List1 (copy)
			table.insert(List1, `any {p1}`)
		end)
		EngineWebViewModule.open({
			url = "https://a",
			isVisible = false,
			onMessage = function(p1)
				-- upvalues: List1 (copy)
				table.insert(List1, `session {p1}`)
			end
		}).setVisible(true)
		BindableEvent1:Fire("ready")
		DeliverSignalsModule()
		ExpectFunction(List1).toEqual({ "session ready", "any ready" })
		ExpectFunction(List).toEqual({ "open2 https://a", "mutate https://a true" })
	end)
	ItFunction("passes the plain open and the mutate in lua-apps' argument order: an empty fourth, then animation, then domain title", function()
		-- upvalues: Flag (upval), CreateEngineWebViewModule (upval), now (upval), reportError (upval), ExpectFunction (upval), List2 (upval)
		Flag = false
		CreateEngineWebViewModule(function()
			-- upvalues: Flag (upval)
			return Flag
		end, now, reportError).open({
			url = "https://a",
			title = "T",
			transitionAnimation = "Fade",
			showDomainAsTitle = true
		}).setVisible(false)
		ExpectFunction(List2).toEqual({
			{
				"https://a", "T", true, "", "Fade", true
			},
			{
				"https://a", "T", false, "", "Fade", true
			}
		})
	end)
	ItFunction("opens with the plain window call where the engine lacks the V2 call", function()
		-- upvalues: Flag (upval), CreateEngineWebViewModule (upval), now (upval), reportError (upval), ExpectFunction (upval), List (upval)
		Flag = false
		CreateEngineWebViewModule(function()
			-- upvalues: Flag (upval)
			return Flag
		end, now, reportError).open({ url = "https://a" })
		ExpectFunction(List).toEqual({ "open https://a" })
	end)
	ItFunction("answers closed without onClosed when the engine throws on open, and hands the window on", function()
		-- upvalues: CreateEngineWebViewModule (upval), Flag (upval), now (upval), reportError (upval), Config1 (upval), ExpectFunction (upval), Config (upval)
		local EngineWebViewModule = CreateEngineWebViewModule(function()
			-- upvalues: Flag (upval)
			return Flag
		end, now, reportError)
		local Count = 0
		
		function Config1.OpenWindowV2()
			error("engine down")
		end
		
		ExpectFunction(EngineWebViewModule.open({
			url = "https://a",
			onClosed = function()
				-- upvalues: Count (ref)
				Count += 1
			end
		}).state()).toBe("closed")
		ExpectFunction(Count).toBe(0)
		ExpectFunction(EngineWebViewModule.status().isOpen).toBe(false)
		ExpectFunction(Config.CoreGuiNavigationEnabled).toBe(true)
	end)
	ItFunction("leaves the status on the last real window when a later open fails", function()
		-- upvalues: CreateEngineWebViewModule (upval), Flag (upval), now (upval), reportError (upval), v1 (upval), BindableEvent (upval), DeliverSignalsModule (upval), Config1 (upval), ExpectFunction (upval)
		local EngineWebViewModule = CreateEngineWebViewModule(function()
			-- upvalues: Flag (upval)
			return Flag
		end, now, reportError)
		v1 = 10
		EngineWebViewModule.open({ url = "https://a" })
		BindableEvent:Fire()
		DeliverSignalsModule()
		local StatusResult = EngineWebViewModule.status()
		v1 = 20
		
		function Config1.OpenWindowV2()
			error("engine down")
		end
		
		EngineWebViewModule.open({ url = "https://b" })
		ExpectFunction(EngineWebViewModule.status().isOpen).toBe(false)
		ExpectFunction(EngineWebViewModule.status().url).toBe("https://a")
		ExpectFunction(EngineWebViewModule.status().openedAt).toBe(StatusResult.openedAt)
		ExpectFunction(EngineWebViewModule.status().closedAt).toBe(10)
	end)
	ItFunction("marks the status closed only on the engine's close event and keeps the first open time while open", function()
		-- upvalues: CreateEngineWebViewModule (upval), Flag (upval), now (upval), reportError (upval), v1 (upval), ExpectFunction (upval), BindableEvent (upval), DeliverSignalsModule (upval)
		local EngineWebViewModule = CreateEngineWebViewModule(function()
			-- upvalues: Flag (upval)
			return Flag
		end, now, reportError)
		v1 = 5
		v1 = 6
		EngineWebViewModule.open({ url = "https://a" }).close()
		ExpectFunction(EngineWebViewModule.status().isOpen).toBe(true)
		ExpectFunction(EngineWebViewModule.status().closedAt).toBe(nil)
		v1 = 7
		EngineWebViewModule.open({ url = "https://b" })
		ExpectFunction(EngineWebViewModule.status().url).toBe("https://b")
		ExpectFunction(EngineWebViewModule.status().openedAt).toBe(5)
		v1 = 8
		BindableEvent:Fire()
		DeliverSignalsModule()
		ExpectFunction(EngineWebViewModule.status().isOpen).toBe(false)
		ExpectFunction(EngineWebViewModule.status().closedAt).toBe(8)
		v1 = 9
		EngineWebViewModule.open({ url = "https://c" })
		ExpectFunction(EngineWebViewModule.status().openedAt).toBe(9)
		ExpectFunction(EngineWebViewModule.status().closedAt).toBe(8)
	end)
	ItFunction("an open with no window option sends nil options", function()
		-- upvalues: CreateEngineWebViewModule (upval), now (upval), reportError (upval), Config1 (upval), List (upval), ExpectFunction (upval)
		local EngineWebViewModule = CreateEngineWebViewModule(function(): boolean
			return true
		end, now, reportError)
		local v2 = false
		
		function Config1:OpenWindowV2(p1, p2)
			-- upvalues: List (upval), v2 (ref)
			table.insert(List, `open2 {p1}`)
			v2 = p2 == nil
		end
		
		EngineWebViewModule.open({ url = "https://a" })
		ExpectFunction(v2).toBe(true)
	end)
	ItFunction("hands the window on when onClosed throws, and a throwing listener does not stop the others", function()
		-- upvalues: CreateEngineWebViewModule (upval), Flag (upval), now (upval), reportError (upval), BindableEvent1 (upval), BindableEvent (upval), DeliverSignalsModule (upval), ExpectFunction (upval), List1 (upval), List (upval)
		local EngineWebViewModule = CreateEngineWebViewModule(function()
			-- upvalues: Flag (upval)
			return Flag
		end, now, reportError)
		local List2 = {}
		EngineWebViewModule.onAnyMessage(function()
			error("listener broke")
		end)
		EngineWebViewModule.onAnyMessage(function(p1)
			-- upvalues: List2 (copy)
			table.insert(List2, p1)
		end)
		EngineWebViewModule.open({
			url = "https://a",
			onClosed = function()
				error("closed broke")
			end,
			onMessage = function()
				error("message broke")
			end
		})
		local OpenResult = EngineWebViewModule.open({ url = "https://b" })
		BindableEvent1:Fire("ready")
		BindableEvent:Fire()
		DeliverSignalsModule()
		ExpectFunction(List2).toEqual({ "ready" })
		ExpectFunction(#List1).toBe(3)
		ExpectFunction(OpenResult.state()).toBe("open")
		ExpectFunction(List).toEqual({ "open2 https://a", "close", "open2 https://b" })
	end)
	ItFunction("connects the engine's events again on the next open after a connect failed", function()
		-- upvalues: CreateEngineWebViewModule (upval), Flag (upval), now (upval), reportError (upval), Config1 (upval), ExpectFunction (upval), List (upval), BindableEvent1 (upval), DeliverSignalsModule (upval)
		local EngineWebViewModule = CreateEngineWebViewModule(function()
			-- upvalues: Flag (upval)
			return Flag
		end, now, reportError)
		local OnJavaScriptCall = Config1.OnJavaScriptCall
		local Count = 1
		Config1.OnJavaScriptCall = {
			Connect = function(_, Callback)
				-- upvalues: Count (ref), OnJavaScriptCall (copy)
				if Count > 0 then
					Count -= 1
					error("no connect")
				end
				return OnJavaScriptCall:Connect(Callback)
			end
		}
		local List1 = {}
		ExpectFunction(EngineWebViewModule.open({ url = "https://a" }).state()).toBe("closed")
		ExpectFunction(List).toEqual({})
		EngineWebViewModule.onAnyMessage(function(p1)
			-- upvalues: List1 (copy)
			table.insert(List1, p1)
		end)
		BindableEvent1:Fire("late")
		DeliverSignalsModule()
		ExpectFunction(List1).toEqual({ "late" })
	end)
	ItFunction("hands the window on when reportError itself throws", function()
		-- upvalues: CreateEngineWebViewModule (upval), Flag (upval), now (upval), BindableEvent (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local EngineWebViewModule = CreateEngineWebViewModule(function()
			-- upvalues: Flag (upval)
			return Flag
		end, now, function()
			error("debug unmute")
		end)
		EngineWebViewModule.open({
			url = "https://a",
			onClosed = function()
				error("closed broke")
			end
		})
		local OpenResult = EngineWebViewModule.open({ url = "https://b" })
		BindableEvent:Fire()
		DeliverSignalsModule()
		ExpectFunction(OpenResult.state()).toBe("open")
	end)
	ItFunction("disconnects the engine's events when the only open fails", function()
		-- upvalues: CreateEngineWebViewModule (upval), Flag (upval), now (upval), reportError (upval), Config1 (upval), ExpectFunction (upval)
		local EngineWebViewModule = CreateEngineWebViewModule(function()
			-- upvalues: Flag (upval)
			return Flag
		end, now, reportError)
		local OnJavaScriptCall = Config1.OnJavaScriptCall
		local Count = 0
		Config1.OnJavaScriptCall = {
			Connect = function(_, Callback)
				-- upvalues: Count (ref), OnJavaScriptCall (copy)
				Count += 1
				local Connection = OnJavaScriptCall:Connect(Callback)
				
				return {
					Disconnect = function()
						-- upvalues: Count (upval), Connection (copy)
						Count -= 1
						Connection:Disconnect()
					end
				}
			end
		}
		
		function Config1.OpenWindowV2()
			error("engine down")
		end
		
		EngineWebViewModule.open({ url = "https://a" })
		ExpectFunction(Count).toBe(0)
	end)
	ItFunction("keeps core gui navigation off across the handoff to the next session", function()
		-- upvalues: CreateEngineWebViewModule (upval), Flag (upval), now (upval), reportError (upval), Config (upval), BindableEvent (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local EngineWebViewModule = CreateEngineWebViewModule(function()
			-- upvalues: Flag (upval)
			return Flag
		end, now, reportError)
		local List = {}
		local v2 = true
		Config = setmetatable({}, {
			__index = function()
				-- upvalues: v2 (ref)
				return v2
			end,
			__newindex = function(_, _, p1)
				-- upvalues: List (copy), v2 (ref)
				table.insert(List, p1)
				v2 = p1
			end
		})
		EngineWebViewModule.open({ url = "https://a" })
		EngineWebViewModule.open({ url = "https://b" })
		BindableEvent:Fire()
		DeliverSignalsModule()
		BindableEvent:Fire()
		DeliverSignalsModule()
		ExpectFunction(List).toEqual({ false, true })
	end)
end)