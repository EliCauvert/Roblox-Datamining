-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 10.0ms ]]

local ChromeShared = script:FindFirstAncestor("ChromeShared")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local RbxAnalyticsServiceExposePlaySessionIdEngineFeature = game:GetEngineFeature("RbxAnalyticsServiceExposePlaySessionId")
local PlayerGui = game:GetService("Players").LocalPlayer:FindFirstChildOfClass("PlayerGui")
local CryoModule = require(CorePackages.Packages.Cryo)
local ServiceModule = require(ChromeShared.Service)
local ConstantsModule = require(ChromeShared.Unibar.Constants)
local _ = require(CorePackages.Workspace.Packages.Chrome)
local IsSideSheetEnabledModule = require(CorePackages.Workspace.Packages.InExperienceSideSheetUtils.isSideSheetEnabled)
local FFlagIntegrationsChromeShortcutTelemetryModule = require(ChromeShared.Parent.Flags.FFlagIntegrationsChromeShortcutTelemetry)
local TrackerModule = require(ChromeShared.Analytics.Tracker)
local Module = {}
Module.__index = Module

local function getDynamicEventProps()
	-- upvalues: PlayerGui (copy), ConstantsModule (copy), UserInputService (copy)
	return {
		screen_orientation = if PlayerGui then ConstantsModule.ANALYTICS.SCREEN_ORIENTATION_MAP[PlayerGui.CurrentScreenOrientation] or tostring(PlayerGui.CurrentScreenOrientation) else "Unknown",
		last_input_device = ConstantsModule.ANALYTICS.INPUT_TYPE_MAP[UserInputService:GetLastInputType()] or tostring(UserInputService:GetLastInputType())
	}
end

local function getTrackerName(Text, Text1): string
	return Text .. Text1
end

local function getIntegration(Integration_id) --[[ Line: 115 | Recovered 9 calls inlined by the compiler ]]
	-- upvalues: ServiceModule (copy)
	return ServiceModule:integrations()[Integration_id]
end

local function getInteractionSource(Integration_id) --[[ Line: 119 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: IsSideSheetEnabledModule (copy), ServiceModule (copy)
	return if IsSideSheetEnabledModule and ServiceModule:withinOpenSideSheet(Integration_id) then "sidesheet" elseif ServiceModule:withinCurrentSubmenu(Integration_id) then ServiceModule:currentSubMenu():get() elseif ServiceModule:withinCurrentTopLevelMenu(Integration_id) then "unibar" else "unknown"
end

function Module.new()
	-- upvalues: RbxAnalyticsService (copy), TrackerModule (copy), Module (copy), RbxAnalyticsServiceExposePlaySessionIdEngineFeature (copy), ServiceModule (copy), CryoModule (copy), getDynamicEventProps (copy), GuiService (copy), FFlagIntegrationsChromeShortcutTelemetryModule (copy), getIntegration (copy)
	local Meta = setmetatable({
		_target = "client",
		_context = "chrome",
		_defaultProps = {
			screen_width = 0,
			screen_height = 0,
			is_game_menu_opened = false,
			universeid = tostring(game.GameId),
			placeid = tostring(game.PlaceId),
			sessionid = RbxAnalyticsService:GetSessionId()
		},
		_tracker = TrackerModule.new()
	}, Module)
	
	if RbxAnalyticsServiceExposePlaySessionIdEngineFeature then
		Meta._defaultProps.playsessionid = RbxAnalyticsService:GetPlaySessionId()
	end
	function Meta._observeIntegration(Id)
		-- upvalues: ServiceModule (upval), Meta (copy), getIntegration (upval)
		local Integration = getIntegration(Id)
		
		if Integration and Integration.windowSize then
			Meta._tracker:set("window_size_" .. Id, Integration.windowSize:get())
			Integration.windowSize:connect(function(p1)
				-- upvalues: Integration (copy), Meta (upval), Id (copy)
				if typeof(p1) ~= "UDim2" then return end
				local GetResult = Integration.windowSize:get()
				local Text = "window_size_" .. Id
				
				if Meta._tracker:get("window_status_" .. Id) == 1 then
					if Meta._tracker:get(Text) then
						Meta:onWindowResize(Id, GetResult)
					end
					Meta._tracker:set(Text, GetResult)
				end
			end)
		end
	end
	
	function Meta._resetWindowTrackers(Text)
		-- upvalues: Meta (copy)
		Meta._tracker:reset("window_dposition_" .. Text)
		Meta._tracker:reset("window_position_" .. Text)
		Meta._tracker:reset("window_size_" .. Text)
		Meta._tracker:reset("window_drag_" .. Text)
		Meta._tracker:reset("window_status_" .. Text)
	end
	
	function Meta._defaultWindowTrackers(Text)
		-- upvalues: Meta (copy)
		Meta._resetWindowTrackers(Text)
		Meta._tracker:startTime("window_time_" .. Text)
		Meta._tracker:set("window_status_" .. Text, 1)
	end
	
	function Meta._sendEvent(IconActivated, p1)
		-- upvalues: CryoModule (upval), getDynamicEventProps (upval), Meta (copy), RbxAnalyticsService (upval)
		local JoinResult = CryoModule.Dictionary.join(getDynamicEventProps(), Meta._defaultProps, p1 or {})
		RbxAnalyticsService:SendEventDeferred(Meta._target, Meta._context, IconActivated, JoinResult)
	end
	
	function Meta._calculateWindowAbsolutePosition(Vector, GetResult): Vector2
		-- upvalues: Meta (copy)
		return Vector2.new(Vector.X.Scale * Meta._defaultProps.screen_width + Vector.X.Offset - GetResult.Width.Offset / 2, Vector.Y.Scale * Meta._defaultProps.screen_height + Vector.Y.Offset - GetResult.Height.Offset / 2)
	end
	
	function Meta._setWindowLastPosition(Integration_id, Vector)
		-- upvalues: Meta (copy)
		Meta._tracker:set("window_position_" .. Integration_id, Vector)
	end
	
	GuiService.MenuOpened:Connect(function()
		-- upvalues: Meta (copy)
		Meta._defaultProps.is_game_menu_opened = not Meta._defaultProps.is_game_menu_opened
	end)
	
	for _, Value in ServiceModule:integrations() do
		Meta._observeIntegration(Value.id)
	end
	ServiceModule:onIntegrationRegistered():connect(function(p1)
		-- upvalues: Meta (copy)
		Meta._observeIntegration(p1)
	end)
	ServiceModule:onIntegrationActivated():connect(function(Integration_id, p1)
		-- upvalues: FFlagIntegrationsChromeShortcutTelemetryModule (upval), Meta (copy)
		if FFlagIntegrationsChromeShortcutTelemetryModule then
			Meta:onIconActivated(Integration_id, p1)
		else
			Meta:onIconActivated(Integration_id)
		end
	end)
	ServiceModule:onIntegrationStatusChanged():connect(function(Integration_id, Window)
		-- upvalues: ServiceModule (upval), Meta (copy), getIntegration (upval)
		local Integration = getIntegration(Integration_id)
		
		if Integration and Integration.components.Window then
			if Window == ServiceModule.IntegrationStatus.Window then
				Meta:onWindowOpened(Integration_id)
				
				return
			end
			Meta:onWindowClosed(Integration_id)
		end
	end)
	
	return Meta
end

function Module:setScreenSize(Vector)
	self._defaultProps.screen_width = Vector.X
	self._defaultProps.screen_height = Vector.Y
	
	return nil
end

function Module:onIconActivated(Integration_id, p1)
	-- upvalues: ServiceModule (copy), ConstantsModule (copy), IsSideSheetEnabledModule (copy), FFlagIntegrationsChromeShortcutTelemetryModule (copy), getIntegration (copy), getInteractionSource (copy)
	local Integration = getIntegration(Integration_id)
	
	if Integration then
		local GetResult = Integration.notification:get()
		self._sendEvent(ConstantsModule.ANALYTICS.ICON_ACTIVATED, {
			integration_id = Integration_id,
			source = getInteractionSource(Integration_id),
			notification_count = GetResult.type == "count" and tonumber(GetResult.value) or 0,
			is_toggle_on = if Integration.isActivated then not Integration.isActivated:get() else nil,
			used_shortcut = if FFlagIntegrationsChromeShortcutTelemetryModule and p1 then p1.fromShortcut or false else nil
		})
	end
	return nil
end

function Module:onIconTouchBegan(Text)
	self._tracker:set("icon_drag_" .. Text, 1)
	
	return nil
end

function Module:onIconDrag(Integration_id)
	-- upvalues: ConstantsModule (copy), IsSideSheetEnabledModule (copy), ServiceModule (copy), getInteractionSource (copy)
	local Text = "icon_drag_" .. Integration_id
	
	if self._tracker:get(Text) == 1 then
		self._tracker:set(Text, 2)
		self._sendEvent(ConstantsModule.ANALYTICS.ICON_DRAG_START, {
			integration_id = Integration_id,
			source = getInteractionSource(Integration_id)
		})
	end
	return nil
end

function Module:onIconTouchEnded(Integration_id, Vector, Will_reposition)
	-- upvalues: ServiceModule (copy), ConstantsModule (copy), IsSideSheetEnabledModule (copy), getIntegration (copy), getInteractionSource (copy)
	local Text = "icon_drag_" .. Integration_id
	local GetResult = self._tracker:get(Text)
	local Integration = getIntegration(Integration_id)
	
	if Integration and Integration.windowSize and GetResult == 2 then
		self._tracker:reset(Text)
		self._setWindowLastPosition(Integration_id, Vector)
		local GetResult1 = Integration.windowSize:get()
		self._sendEvent(ConstantsModule.ANALYTICS.ICON_DRAG_END, {
			integration_id = Integration_id,
			source = getInteractionSource(Integration_id),
			window_position_x = Vector.X,
			window_position_y = Vector.Y,
			window_width = GetResult1.Width.Offset,
			window_height = GetResult1.Height.Offset,
			will_reposition = Will_reposition
		})
	end
	return nil
end

function Module:onWindowOpened(Integration_id)
	-- upvalues: ServiceModule (copy), ConstantsModule (copy), getIntegration (copy)
	local Integration = getIntegration(Integration_id)
	local GetResult = self._tracker:get("window_status_" .. Integration_id)
	
	if Integration and GetResult ~= 1 then
		self._defaultWindowTrackers(Integration_id)
		
		if not self._tracker:get("window_dposition_" .. Integration_id) and Integration.windowSize then
			local GetResult1 = Integration.windowSize:get()
			
			if GetResult1 then
				local WindowPositionResult = ServiceModule:windowPosition(Integration.id) or (Integration.startingWindowPosition or UDim2.fromOffset(0, 0))
				self:setWindowDefaultPosition(Integration_id, (self._calculateWindowAbsolutePosition(WindowPositionResult, GetResult1)))
			end
		end
		self._sendEvent(ConstantsModule.ANALYTICS.WINDOW_OPENED, { integration_id = Integration_id })
	end
	return nil
end

function Module:onWindowClosed(Integration_id)
	-- upvalues: ConstantsModule (copy)
	if self._tracker:get("window_status_" .. Integration_id) == 1 then
		self._sendEvent(ConstantsModule.ANALYTICS.WINDOW_CLOSED, {
			integration_id = Integration_id,
			total_open_time = self._tracker:finishTime("window_time_" .. Integration_id)
		})
		self._resetWindowTrackers(Integration_id)
	end
	return nil
end

function Module:onWindowTouchBegan(Text, _)
	-- upvalues: ServiceModule (copy), getIntegration (copy)
	local Integration = getIntegration(Text)
	
	if Integration and Integration.windowSize then
		self._tracker:set("window_drag_" .. Text, 1)
	end
	return nil
end

function Module:onWindowDrag(Text, Vector)
	-- upvalues: ServiceModule (copy), ConstantsModule (copy), getIntegration (copy)
	local Text1 = "window_drag_" .. Text
	local GetResult = self._tracker:get(Text1)
	local Integration = getIntegration(Text)
	
	if Integration and Integration.windowSize and GetResult == 1 then
		local GetResult1 = self._tracker:get("window_position_" .. Text)
		
		if GetResult1 then
			local _Vector2 = Vector2.new(Vector.X - GetResult1.X, Vector.Y - GetResult1.Y)
			
			if _Vector2.X ~= 0 or _Vector2.Y ~= 0 then
				self._tracker:set(Text1, 2)
				local GetResult11 = Integration.windowSize:get()
				self._sendEvent(ConstantsModule.ANALYTICS.WINDOW_DRAG_START, {
					integration_id = Text,
					position_x = GetResult1.X,
					position_y = GetResult1.Y,
					width = GetResult11.Width.Offset,
					height = GetResult11.Height.Offset,
					is_starting_position = self._tracker:get("window_dposition_" .. Text) == GetResult1
				})
			end
		end
	end
	return nil
end

function Module:onWindowTouchEnded(Integration_id, Vector, Will_autoposition)
	-- upvalues: ServiceModule (copy), ConstantsModule (copy), getIntegration (copy)
	local GetResult = self._tracker:get("icon_drag_" .. Integration_id)
	local Integration = getIntegration(Integration_id)
	
	if GetResult == 2 then
		return self:onIconTouchEnded(Integration_id, Vector, Will_autoposition)
	end
	local Text = "window_drag_" .. Integration_id
	local GetResult1 = self._tracker:get(Text)
	
	if Integration and Integration.windowSize and GetResult1 == 2 then
		local GetResult2 = Integration.windowSize:get()
		self._tracker:reset(Text)
		self._setWindowLastPosition(Integration_id, Vector)
		self._sendEvent(ConstantsModule.ANALYTICS.WINDOW_DRAG_END, {
			integration_id = Integration_id,
			position_x = Vector.X,
			position_y = Vector.Y,
			width = GetResult2.Width.Offset,
			height = GetResult2.Height.Offset,
			will_autoposition = Will_autoposition
		})
	end
	return nil
end

function Module:setWindowDefaultPosition(Integration_id, WindowAbsolutePosition)
	self._tracker:set("window_dposition_" .. Integration_id, WindowAbsolutePosition)
	self._setWindowLastPosition(Integration_id, WindowAbsolutePosition)
	
	return nil
end

function Module:onWindowResize(Integration_id, GetResult)
	-- upvalues: ServiceModule (copy), ConstantsModule (copy), getIntegration (copy)
	local Integration = getIntegration(Integration_id)
	
	if Integration and Integration.windowSize then
		local Text = "window_size_" .. Integration_id
		local GetResult1 = self._tracker:get(Text)
		local GetResult2 = self._tracker:get("window_position_" .. Integration_id)
		local _Vector2 = if GetResult2 then Vector2.new(GetResult2.X + (GetResult1.Width.Offset - GetResult.Width.Offset) / 2, GetResult2.Y + (GetResult1.Height.Offset - GetResult.Height.Offset) / 2) else nil
		
		if _Vector2 then
			self._setWindowLastPosition(Integration_id, _Vector2)
		end
		self._tracker:set(Text, GetResult)
		self._sendEvent(ConstantsModule.ANALYTICS.WINDOW_RESIZE, {
			integration_id = Integration_id,
			previous_position_x = GetResult2 and GetResult2.X or nil,
			previous_position_y = GetResult2 and GetResult2.Y or nil,
			previous_width = GetResult1 and GetResult1.Width.Offset or nil,
			previous_height = GetResult1 and GetResult1.Height.Offset or nil,
			current_position_x = _Vector2 and _Vector2.X or nil,
			current_position_y = _Vector2 and _Vector2.Y or nil,
			current_width = GetResult.Width.Offset,
			current_height = GetResult.Height.Offset
		})
	end
	return nil
end

Module.default = Module.new()

return Module