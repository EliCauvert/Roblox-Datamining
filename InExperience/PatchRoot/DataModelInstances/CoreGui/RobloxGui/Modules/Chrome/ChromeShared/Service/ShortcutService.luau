-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.7ms ]]

local ChromeUtilsModule = require(script:FindFirstAncestor("ChromeShared").Service.ChromeUtils)
local CorePackages = game:GetService("CorePackages")
local ContextActionService = game:GetService("ContextActionService")
local UserInputService = game:GetService("UserInputService")
local NewResult = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization.new(game:GetService("LocalizationService").RobloxLocaleId)
local AppCommonLibModule = require(CorePackages.Workspace.Packages.AppCommonLib)
local _ = require(CorePackages.Workspace.Packages.Chrome)
local Signal = AppCommonLibModule.Signal
local AvailabilitySignal = ChromeUtilsModule.AvailabilitySignal
local AvailabilitySignalState = ChromeUtilsModule.AvailabilitySignalState
local FFlagGamepadIconSupportCheck = require(CorePackages.Workspace.Packages.SharedFlags).FFlagGamepadIconSupportCheck
local Module = {}
Module.__index = Module

local function _handleShortcutEvent(p1)
	return function(ActionName, UserInputState, _)
		-- upvalues: p1 (copy)
		if UserInputState ~= Enum.UserInputState.Begin then
			return Enum.ContextActionResult.Pass
		end
		for i, Shortcut in p1._shortcuts do
			if Shortcut.actionName and Shortcut.actionName == ActionName then
				return p1:activateShortcut(i) or Enum.ContextActionResult.Sink
			end
		end
		return Enum.ContextActionResult.Pass
	end
end

function Module.new()
	-- upvalues: Signal (copy), Module (copy)
	return (setmetatable({
		_shortcuts = {},
		_shortcutBarList = {},
		_shortcutBarHiddenOverrides = {},
		onShortcutBarChanged = Signal.new(),
		_boundShortcuts = {}
	}, Module))
end

function Module:registerShortcut(p2)
	-- upvalues: NewResult (copy), AvailabilitySignal (copy), AvailabilitySignalState (copy), UserInputService (copy)
	if self._shortcuts[p2.id] then
		warn(string.format("shortcut " .. p2.id .. " already registered", debug.traceback()))
	end
	if p2.label then
		p2.label = NewResult:Format(p2.label)
	end
	p2.displayPriority = p2.displayPriority or 0
	
	if p2.availability == nil then
		p2.availability = AvailabilitySignal.new(AvailabilitySignalState.Available)
	end
	p2.availability:connect(function()
		-- upvalues: self (copy), p2 (copy)
		self:shortcutChanged(p2)
	end)
	p2.icon = UserInputService:GetImageForKeyCode(p2.keyCode)
	self._shortcuts[p2.id] = p2
end

function Module:activateShortcut(p2)
	if self._shortcuts[p2] then
		local Shortcut = self._shortcuts[p2]
		
		if Shortcut.activated then
			return Shortcut.activated()
		end
	end
	return nil
end

function Module:shortcutChanged(_)
	self:updateShortcutBar(self:getCurrentShortcutBar())
end

function Module:updateShortcutBar(CurrentShortcutBar)
	self:_unbindAllShortcuts()
	self._currentShortcutBar = CurrentShortcutBar
	
	if self._shortcutBarHidden then
		self.onShortcutBarChanged:fire(nil)
		
		return
	end
	self.onShortcutBarChanged:fire(CurrentShortcutBar)
	
	if CurrentShortcutBar and self._shortcutBarList[CurrentShortcutBar] then
		self:_bindShortcutBar(CurrentShortcutBar)
	end
end

function Module:configureShortcutBar(p2, p3)
	self._shortcutBarList[p2] = p3
end

function Module:setShortcutBar(CurrentShortcutBar)
	if self._currentShortcutBar ~= CurrentShortcutBar then
		self:updateShortcutBar(CurrentShortcutBar)
	end
end

function Module:setHideShortcutBar(p2, ShortcutBarHiddenOverride)
	if self._shortcutBarHiddenOverrides[p2] ~= ShortcutBarHiddenOverride then
		if ShortcutBarHiddenOverride then
			self._shortcutBarHiddenOverrides[p2] = ShortcutBarHiddenOverride
		else
			self._shortcutBarHiddenOverrides[p2] = nil
		end
		local _shortcutBarHidden = false
		
		for _, ShortcutBarHiddenOverride1 in pairs(self._shortcutBarHiddenOverrides) do
			if ShortcutBarHiddenOverride1 then
				_shortcutBarHidden = true
				break
			end
		end
		self._shortcutBarHidden = _shortcutBarHidden
		self:updateShortcutBar(self._currentShortcutBar)
	end
end

function Module:getHideShortcutBar()
	return self._shortcutBarHidden
end

function Module:getShortcut(p3)
	return self._shortcuts[p3]
end

function Module:getShortcutsFromBar(p3, _)
	-- upvalues: AvailabilitySignalState (copy), FFlagGamepadIconSupportCheck (copy), UserInputService (copy)
	if not p3 then
		return {}
	end
	local Shortcuts = {}
	
	for _, Value in self._shortcutBarList[p3] do
		if self._shortcuts[Value] then
			local Shortcut = self._shortcuts[Value]
			
			if Shortcut.availability:get() ~= AvailabilitySignalState.Unavailable and (not FFlagGamepadIconSupportCheck or UserInputService:GamepadSupports(UserInputService:GetLastInputType(), Shortcut.keyCode)) then
				table.insert(Shortcuts, Shortcut)
			end
		else
			warn(string.format("shortcut " .. Value .. " not found", debug.traceback()))
		end
	end
	return Shortcuts
end

function Module:getCurrentShortcutBar()
	return self._currentShortcutBar
end

function Module:_bindShortcutBar(_currentShortcutBar)
	-- upvalues: AvailabilitySignalState (copy)
	for _, Value in self._shortcutBarList[_currentShortcutBar] do
		local Shortcut = self._shortcuts[Value]
		
		if Shortcut and Shortcut.actionName then
			self:_unbindShortcut(Value)
			
			if Shortcut.availability:get() ~= AvailabilitySignalState.Unavailable then
				self:_bindShortcut(Value)
			end
		end
	end
end

function Module:_unbindShortcutBar(p4)
	if p4 then
		for _, Value in self._shortcutBarList[p4] do
			local Shortcut = self._shortcuts[Value]
			
			if Shortcut and Shortcut.actionName then
				self:_unbindShortcut(Value)
			end
		end
	end
end

function Module:_bindShortcut(p5)
	-- upvalues: ContextActionService (copy)
	local Shortcut = self._shortcuts[p5]
	
	if Shortcut and Shortcut.actionName then
		ContextActionService:BindCoreAction(Shortcut.actionName, function(ActionName, UserInputState, _)
			-- upvalues: self (copy)
			if UserInputState ~= Enum.UserInputState.Begin then
				return Enum.ContextActionResult.Pass
			end
			for i, Shortcut in self._shortcuts do
				if Shortcut.actionName and Shortcut.actionName == ActionName then
					return self:activateShortcut(i) or Enum.ContextActionResult.Sink
				end
			end
			return Enum.ContextActionResult.Pass
		end, false, Shortcut.keyCode)
		self._boundShortcuts[Shortcut.actionName] = true
	end
end

function Module:_unbindShortcut(p6)
	-- upvalues: ContextActionService (copy)
	local Shortcut = self._shortcuts[p6]
	
	if Shortcut and Shortcut.actionName then
		ContextActionService:UnbindCoreAction(Shortcut.actionName)
		self._boundShortcuts[Shortcut.actionName] = false
	end
end

function Module:_unbindAllShortcuts()
	-- upvalues: ContextActionService (copy)
	for i, BoundShortcut in self._boundShortcuts do
		if BoundShortcut then
			ContextActionService:UnbindCoreAction(i)
			self._boundShortcuts[i] = false
		end
	end
end

return Module