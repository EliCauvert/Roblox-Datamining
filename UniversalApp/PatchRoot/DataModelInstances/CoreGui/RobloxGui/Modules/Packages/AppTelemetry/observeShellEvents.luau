local Parent = script:FindFirstAncestor("AppTelemetry").Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local SignalsModule = require(Parent.Signals)
local ShellEventsAnalyticsModule = require(script.Parent.ShellEventsAnalytics)

return function(p1)
	-- upvalues: ShellEventsAnalyticsModule (copy), HostFlagsModule (copy), SignalsModule (copy), GetRuntimeHostFunction (copy)
	local UserInputService = game:GetService("UserInputService")
	local StatusBarTappedConnection = UserInputService.StatusBarTapped:Connect(function()
		-- upvalues: ShellEventsAnalyticsModule (upval), p1 (copy)
		ShellEventsAnalyticsModule.sendUiShellStatusBarTapped("StatusBar", { page = p1.currentPage(false) or "Unknown" })
	end)
	local v1 = nil
	
	local function logInputType()
		-- upvalues: p1 (copy), HostFlagsModule (upval), v1 (ref), ShellEventsAnalyticsModule (upval)
		local LastInputGroup = p1.inputStore.getLastInputGroup(false)
		local AnyFullGamepadConnected: boolean? = nil
		local Joined: string? = nil
		local IsTvRemote = nil
		local IsGamepadConnected = p1.inputStore.getIsGamepadConnected()
		
		if HostFlagsModule().FFlagLogInputTypeChangedTvRemote1 then
			local ConnectedGamepadKinds = p1.inputStore.getConnectedGamepadKinds()
			local v2 = false
			
			for _, connectedGamepadKind in ConnectedGamepadKinds do
				v2 = v2 or connectedGamepadKind == "full_gamepad"
			end
			AnyFullGamepadConnected = v2
			Joined = table.concat(ConnectedGamepadKinds, ",")
			IsTvRemote = p1.inputStore.getIsTvRemote(false)
		end
		local config = {
			inputType = LastInputGroup,
			gamepadConnected = IsGamepadConnected,
			anyFullGamepadConnected = AnyFullGamepadConnected,
			connectedGamepads = Joined,
			isTvRemote = IsTvRemote
		}
		local Text: string = `{LastInputGroup}|{Joined or ""}`
		
		if Text ~= v1 then
			v1 = Text
			ShellEventsAnalyticsModule.sendInputTypeChanged("inputTypeChanged", config)
			
			return
		end
	end
	
	local Effect = SignalsModule.createEffect(function(p2)
		-- upvalues: p1 (copy), logInputType (copy)
		p1.inputStore.getLastInputGroup(p2)
		logInputType()
	end)
	local OnIsTvRemoteCheckedResult = p1.inputStore.onIsTvRemoteChecked(logInputType)
	local GamepadDisconnectedConnection = UserInputService.GamepadDisconnected:Connect(logInputType)
	local Landscape = nil
	local Effect1 = SignalsModule.createEffect(function(p2)
		-- upvalues: p1 (copy), Landscape (ref), GetRuntimeHostFunction (upval), ShellEventsAnalyticsModule (upval)
		local ViewportSize = p1.display.getViewportSize(p2)
		local Landscape1 = if ViewportSize.X > 1 and ViewportSize.Y > 1 then if ViewportSize.X > ViewportSize.Y then "Landscape" else "Portrait" else nil
		
		if Landscape1 == Landscape then return end
		Landscape = Landscape1
		
		if Landscape1 ~= nil then
			local Text = tostring(game.GameId)
			local Session = GetRuntimeHostFunction().session
			local Level2aSession = Session.getSession("level2a")
			local Level2bSession = Session.getSession("level2b")
			ShellEventsAnalyticsModule.sendUiShellOrientationChanged(if Text == "0" then "app" else "experience", {
				deviceOrientation = Landscape1,
				page = p1.currentPage(false),
				viewportX = math.floor(ViewportSize.X),
				viewportY = math.floor(ViewportSize.Y),
				universeId = Text,
				l2a_session_id = if Level2aSession then Level2aSession.id else nil,
				l2b_session_id = if Level2bSession then Level2bSession.id else nil,
				l2a_session_tag = if Level2aSession then Level2aSession.tag else nil,
				l2b_session_tag = if Level2bSession then Level2bSession.tag else nil
			})
			
			return
		end
	end)
	
	return function()
		-- upvalues: StatusBarTappedConnection (copy), OnIsTvRemoteCheckedResult (copy), GamepadDisconnectedConnection (copy), Effect (copy), Effect1 (copy)
		StatusBarTappedConnection:Disconnect()
		OnIsTvRemoteCheckedResult()
		GamepadDisconnectedConnection:Disconnect()
		Effect()
		Effect1()
	end
end