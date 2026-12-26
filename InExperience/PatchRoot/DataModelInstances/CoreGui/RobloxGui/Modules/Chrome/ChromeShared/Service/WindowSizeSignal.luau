-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local ChromeShared = script:FindFirstAncestor("ChromeShared")
local CorePackages = game:GetService("CorePackages")
local Signal = require(CorePackages.Workspace.Packages.AppCommonLib).Signal
local _ = require(CorePackages.Workspace.Packages.Chrome)
local ViewportUtilModule = require(ChromeShared.Service.ViewportUtil)
local ConstantsModule = require(ChromeShared.Unibar.Constants)
local SharedFlagsModule = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagChromeWindowSignalConstraintsToggle = SharedFlagsModule.FFlagChromeWindowSignalConstraintsToggle
local FFlagKeepSideSheetOpenBesideMenu = SharedFlagsModule.FFlagKeepSideSheetOpenBesideMenu

local function getConstrainedWindowSize(XOffset1: number, YOffset1: number, IgnoreConstraints): UDim2
	-- upvalues: ViewportUtilModule (copy), FFlagChromeWindowSignalConstraintsToggle (copy), ConstantsModule (copy)
	local GetResult = ViewportUtilModule.mobileDevice:get()
	local GetResult1 = ViewportUtilModule.screenSize:get()
	local IsXBelow = GetResult1.X < GetResult1.Y
	local XOffset: number = XOffset1
	local YOffset: number = YOffset1
	
	if GetResult and (not FFlagChromeWindowSignalConstraintsToggle or not IgnoreConstraints) then
		if IsXBelow then
			YOffset = math.min(YOffset1, ConstantsModule.MAX_HEIGHT_PORTRAIT)
			XOffset = math.min(XOffset1, ConstantsModule.MAX_WIDTH_PORTRAIT)
		else
			YOffset = math.min(YOffset1, ConstantsModule.MAX_HEIGHT_LANDSCAPE)
			XOffset = math.min(XOffset1, ConstantsModule.MAX_WIDTH_LANDSCAPE)
		end
	end
	return UDim2.new(0, XOffset, 0, YOffset)
end

local Module = {}
Module.__index = Module

function Module.new(p1, p2, p3, p4)
	-- upvalues: FFlagChromeWindowSignalConstraintsToggle (copy), getConstrainedWindowSize (copy), ConstantsModule (copy), Signal (copy), Module (copy)
	return (setmetatable({
		_state = if FFlagChromeWindowSignalConstraintsToggle then getConstrainedWindowSize(p1 or ConstantsModule.DEFAULT_WIDTH, p2 or ConstantsModule.DEFAULT_HEIGHT, p4 or false) else getConstrainedWindowSize(p1 or ConstantsModule.DEFAULT_WIDTH, p2 or ConstantsModule.DEFAULT_HEIGHT),
		_isLarge = p3 or false,
		_ignoreConstraints = if FFlagChromeWindowSignalConstraintsToggle then p4 or false else nil,
		_changeSignal = Signal.new()
	}, Module))
end

function Module:connect(p1)
	return self._changeSignal:connect(p1)
end

function Module:requestSize(XOffset, YOffset, Enabled)
	-- upvalues: FFlagKeepSideSheetOpenBesideMenu (copy), FFlagChromeWindowSignalConstraintsToggle (copy), getConstrainedWindowSize (copy)
	if FFlagKeepSideSheetOpenBesideMenu then
		self._requestIgnoreConstraints = Enabled == true
	end
	local _UDim2 = if FFlagKeepSideSheetOpenBesideMenu and Enabled == true then UDim2.new(0, XOffset, 0, YOffset) elseif FFlagChromeWindowSignalConstraintsToggle then getConstrainedWindowSize(XOffset, YOffset, self._ignoreConstraints) else getConstrainedWindowSize(XOffset, YOffset)
	
	if self._state ~= _UDim2 then
		self._state = _UDim2
		self._changeSignal:fire(_UDim2)
	end
end

function Module:toggleIsLarge()
	local NoIsLarge = not self._isLarge
	self._isLarge = NoIsLarge
	self._changeSignal:fire(NoIsLarge)
end

function Module:get()
	return self._state
end

function Module:getIsLarge()
	return self._isLarge
end

function Module:updateConstraints()
	-- upvalues: FFlagKeepSideSheetOpenBesideMenu (copy)
	self:requestSize(self._state.Width.Offset, self._state.Height.Offset, if FFlagKeepSideSheetOpenBesideMenu then self._requestIgnoreConstraints else nil)
end

return Module