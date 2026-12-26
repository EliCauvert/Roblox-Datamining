-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 12.1ms ]]

local GuiService = game:GetService("GuiService")
local VRService = game:GetService("VRService")
local Parent = script:FindFirstAncestor("Responsive").Parent
local InputModeModule = require(script.Parent.InputMode)
local Signal = require(Parent.AppCommonLib).Signal
local FindFirstAncestorWithTagModule = require(script.Parent.FindFirstAncestorWithTag)
local Meta = setmetatable({}, { __mode = "k" })
local Module = {}
Module.__index = Module
local Rules = require(script.Parent.CommonConfigs.StandardBreakpoints).rules
local Module1 = {}
Module1.__index = Module1

function Module1.new(List)
	-- upvalues: Module1 (copy)
	local Data = {
		_hasSizeRules = false,
		_hasInputRules = false,
		_currentKey = "Default",
		_config = List or {},
		_currentRule = { Key = "Default" }
	}
	local _hasSizeRules = false
	local _hasInputRules = false
	
	for _, Value in List do
		_hasSizeRules = _hasSizeRules or (Value.minWidth ~= nil or (Value.maxWidth ~= nil or (Value.minHeight ~= nil or (Value.maxHeight ~= nil or Value.maxRatio ~= nil))) or Value.minRatio ~= nil)
		_hasInputRules = _hasInputRules or (Value.preferredInput ~= nil or Value.lastInput ~= nil)
	end
	Data._hasSizeRules = _hasSizeRules
	Data._hasInputRules = _hasInputRules
	
	return (setmetatable(Data, Module1))
end

function Module1:hasSizeRules()
	return self._hasSizeRules
end

function Module1:hasInputRules()
	return self._hasInputRules
end

function Module1:currentRule()
	return self._currentRule
end

function Module1:currentKey()
	return self._currentKey
end

function Module1:resolve(p1, p2, PreferredInput, LastInput, Spatial): boolean
	local Key = "Default"
	local _currentRule = {}
	local v1 = p1 / p2
	
	for _, Value in self._config do
		if if Value.minWidth == nil then if Value.maxWidth == nil then if Value.minHeight == nil then if Value.maxHeight == nil then if Value.minRatio == nil then if Value.maxRatio == nil then if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)) else v1 <= Value.maxRatio and (if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial))) else Value.minRatio <= v1 and (if Value.maxRatio == nil then if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)) else v1 <= Value.maxRatio and (if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)))) else p2 <= Value.maxHeight and (if Value.minRatio == nil then if Value.maxRatio == nil then if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)) else v1 <= Value.maxRatio and (if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial))) else Value.minRatio <= v1 and (if Value.maxRatio == nil then if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)) else v1 <= Value.maxRatio and (if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial))))) else Value.minHeight <= p2 and (if Value.maxHeight == nil then if Value.minRatio == nil then if Value.maxRatio == nil then if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)) else v1 <= Value.maxRatio and (if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial))) else Value.minRatio <= v1 and (if Value.maxRatio == nil then if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)) else v1 <= Value.maxRatio and (if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)))) else p2 <= Value.maxHeight and (if Value.minRatio == nil then if Value.maxRatio == nil then if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)) else v1 <= Value.maxRatio and (if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial))) else Value.minRatio <= v1 and (if Value.maxRatio == nil then if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)) else v1 <= Value.maxRatio and (if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)))))) else p1 <= Value.maxWidth and (if Value.minHeight == nil then if Value.maxHeight == nil then if Value.minRatio == nil then if Value.maxRatio == nil then if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)) else v1 <= Value.maxRatio and (if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial))) else Value.minRatio <= v1 and (if Value.maxRatio == nil then if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)) else v1 <= Value.maxRatio and (if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)))) else p2 <= Value.maxHeight and (if Value.minRatio == nil then if Value.maxRatio == nil then if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)) else v1 <= Value.maxRatio and (if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial))) else Value.minRatio <= v1 and (if Value.maxRatio == nil then if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)) else v1 <= Value.maxRatio and (if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial))))) else Value.minHeight <= p2 and (if Value.maxHeight == nil then if Value.minRatio == nil then if Value.maxRatio == nil then if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)) else v1 <= Value.maxRatio and (if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial))) else Value.minRatio <= v1 and (if Value.maxRatio == nil then if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)) else v1 <= Value.maxRatio and (if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)))) else p2 <= Value.maxHeight and (if Value.minRatio == nil then if Value.maxRatio == nil then if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)) else v1 <= Value.maxRatio and (if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial))) else Value.minRatio <= v1 and (if Value.maxRatio == nil then if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)) else v1 <= Value.maxRatio and (if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial))))))) else Value.minWidth <= p1 and (if Value.maxWidth == nil then if Value.minHeight == nil then if Value.maxHeight == nil then if Value.minRatio == nil then if Value.maxRatio == nil then if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)) else v1 <= Value.maxRatio and (if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial))) else Value.minRatio <= v1 and (if Value.maxRatio == nil then if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)) else v1 <= Value.maxRatio and (if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)))) else p2 <= Value.maxHeight and (if Value.minRatio == nil then if Value.maxRatio == nil then if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)) else v1 <= Value.maxRatio and (if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial))) else Value.minRatio <= v1 and (if Value.maxRatio == nil then if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)) else v1 <= Value.maxRatio and (if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial))))) else Value.minHeight <= p2 and (if Value.maxHeight == nil then if Value.minRatio == nil then if Value.maxRatio == nil then if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)) else v1 <= Value.maxRatio and (if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial))) else Value.minRatio <= v1 and (if Value.maxRatio == nil then if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)) else v1 <= Value.maxRatio and (if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)))) else p2 <= Value.maxHeight and (if Value.minRatio == nil then if Value.maxRatio == nil then if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)) else v1 <= Value.maxRatio and (if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial))) else Value.minRatio <= v1 and (if Value.maxRatio == nil then if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)) else v1 <= Value.maxRatio and (if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)))))) else p1 <= Value.maxWidth and (if Value.minHeight == nil then if Value.maxHeight == nil then if Value.minRatio == nil then if Value.maxRatio == nil then if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)) else v1 <= Value.maxRatio and (if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial))) else Value.minRatio <= v1 and (if Value.maxRatio == nil then if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)) else v1 <= Value.maxRatio and (if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)))) else p2 <= Value.maxHeight and (if Value.minRatio == nil then if Value.maxRatio == nil then if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)) else v1 <= Value.maxRatio and (if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial))) else Value.minRatio <= v1 and (if Value.maxRatio == nil then if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)) else v1 <= Value.maxRatio and (if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial))))) else Value.minHeight <= p2 and (if Value.maxHeight == nil then if Value.minRatio == nil then if Value.maxRatio == nil then if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)) else v1 <= Value.maxRatio and (if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial))) else Value.minRatio <= v1 and (if Value.maxRatio == nil then if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)) else v1 <= Value.maxRatio and (if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)))) else p2 <= Value.maxHeight and (if Value.minRatio == nil then if Value.maxRatio == nil then if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)) else v1 <= Value.maxRatio and (if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial))) else Value.minRatio <= v1 and (if Value.maxRatio == nil then if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)) else v1 <= Value.maxRatio and (if Value.preferredInput == nil then if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial) else PreferredInput == Value.preferredInput and (if Value.lastInput == nil then Value.spatial == nil or Spatial == Value.spatial else LastInput == Value.lastInput and (Value.spatial == nil or Spatial == Value.spatial)))))))) then
			_currentRule = Value
			Key = Value.Key
			break
		end
	end
	if Key == self._currentKey then
		return false
	else
		self._currentKey = Key
		self._currentRule = _currentRule
		
		return true
	end
end

function Module.new()
	-- upvalues: VRService (copy), Signal (copy), Module (copy), InputModeModule (copy)
	local Data = {
		_layerCollectorSizeConnection = nil,
		_inputModeConnection = nil,
		_vrEnabledConnection = nil,
		_hasInputRules = false,
		_hasSizeRules = false,
		_refCount = 1,
		_vrEnabled = VRService.VREnabled,
		_changed = Signal.new(),
		_absoluteSize = Vector2.zero,
		_configResolvers = { default = {} }
	}
	local Meta = setmetatable(Data, Module)
	Data._inputModeConnection = InputModeModule.connect(function()
		-- upvalues: Data (copy), Meta (copy)
		if Data._hasInputRules then
			Meta:resolve()
		end
	end)
	Data._vrEnabledConnection = VRService:GetPropertyChangedSignal("VREnabled"):Connect(function()
		-- upvalues: Data (copy), VRService (upval), Meta (copy)
		Data._vrEnabled = VRService.VREnabled
		Meta:resolve()
	end)
	
	return Meta
end

function Module:incRef()
	self._refCount += 1
end

function Module:destroy()
	-- upvalues: Meta (copy)
	if self._refCount > 1 then
		self._refCount -= 1
		
		return
	end
	if self._layerCollectorSizeConnection then
		self._layerCollectorSizeConnection:Disconnect()
		self._layerCollectorSizeConnection = nil
	end
	if self._inputModeConnection then
		self._inputModeConnection:disconnect()
		self._inputModeConnection = nil
	end
	if self._vrEnabledConnection then
		self._vrEnabledConnection:Disconnect()
		self._vrEnabledConnection = nil
	end
	self._changed = nil
	
	for i, Value in Meta do
		if Value == self then
			Meta[i] = nil
		end
	end
end

function Module:connect(p3)
	if self._changed == nil then
		error("Connecting to dead signal!")
	end
	return self._changed:connect(p3)
end

function Module:currentRule(p3)
	return self._configResolvers[p3 or "default"]:currentRule()
end

function Module:currentKey(p3)
	return self._configResolvers[p3 or "default"]:currentKey()
end

function Module:updateAbsoluteSize(LayerCollector)
	-- upvalues: GuiService (copy)
	local AbsoluteSize = LayerCollector.AbsoluteSize
	
	if LayerCollector:IsA("LayerCollector") then
		local Success, Result = pcall(function()
			-- upvalues: LayerCollector (copy)
			return LayerCollector.IgnoreGuiInset
		end)
		
		if Success and Result then
			local GuiInset, _ = GuiService:GetGuiInset()
			AbsoluteSize += GuiInset
		end
	end
	if AbsoluteSize.X ~= self._absoluteSize.X or AbsoluteSize.Y ~= self._absoluteSize.Y then
		self._absoluteSize = AbsoluteSize
		
		if self._hasSizeRules then
			self:resolve()
		end
	end
end

function Module:resolve()
	-- upvalues: InputModeModule (copy)
	if not self._configResolvers then return end
	local X = self._absoluteSize.X or 1
	local Y = self._absoluteSize.Y or 1
	local PreferredResult = InputModeModule.preferred()
	local LastResult = InputModeModule.last()
	local VrEnabled = self._vrEnabled
	local Flag = false
	
	for _, ConfigResolver in self._configResolvers do
		if ConfigResolver:resolve(X, Y, PreferredResult, LastResult, VrEnabled) then
			Flag = true
		end
	end
	if Flag then
		self._changed:fire()
	end
end

function is_array(Entry): boolean
	return type(Entry) == "table" and Entry[1] ~= nil
end

function Module:setConfig(Default)
	-- upvalues: Module1 (copy)
	if is_array(Default) then
		Default = { default = Default }
	end
	local _hasSizeRules = false
	local _hasInputRules = false
	local _configResolvers = {}
	
	if Default then
		for i, Value in Default do
			_configResolvers[i] = Module1.new(Value)
			_hasSizeRules = _hasSizeRules or _configResolvers[i]:hasSizeRules()
			_hasInputRules = _hasInputRules or _configResolvers[i]:hasInputRules()
		end
	end
	self._hasInputRules = _hasInputRules
	self._hasSizeRules = _hasSizeRules
	self._configResolvers = _configResolvers
	self:resolve()
end

function Module:setLocalInstance(Key: Instance, Key1)
	-- upvalues: FindFirstAncestorWithTagModule (copy)
	if typeof(Key) ~= "Instance" then
		error("setLocalInstance arg1 expects Instance")
		
		return
	end
	local FirstAncestorWithTagModule = nil
	FirstAncestorWithTagModule = if typeof(Key1) == "string" then FindFirstAncestorWithTagModule(Key, Key1) or Key elseif typeof(Key1) == "Instance" then Key1 else Key:FindFirstAncestorWhichIsA("LayerCollector")
	
	if FirstAncestorWithTagModule == nil then
		FirstAncestorWithTagModule = Key
	end
	if self._layerCollectorSizeConnection then
		self._layerCollectorSizeConnection:Disconnect()
		self._layerCollectorSizeConnection = nil
	end
	if FirstAncestorWithTagModule then
		self._layerCollectorSizeConnection = FirstAncestorWithTagModule:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
			-- upvalues: self (copy), FirstAncestorWithTagModule (ref)
			self:updateAbsoluteSize(FirstAncestorWithTagModule)
		end)
		self:updateAbsoluteSize(FirstAncestorWithTagModule)
	end
end

return {
	DefaultKey = "Default",
	bindContainer = function(Key, p3)
		-- upvalues: Meta (copy), Module (copy), Rules (copy)
		local Entry = Meta[Key]
		local Enabled = p3 == nil
		
		if Enabled and Entry then
			Entry:incRef()
			
			return Entry
		end
		local NewModule = Module.new()
		NewModule:setLocalInstance(Key, Key)
		NewModule:setConfig(p3 or Rules)
		
		if Enabled then
			Meta[Key] = NewModule
		end
		return NewModule
	end
}