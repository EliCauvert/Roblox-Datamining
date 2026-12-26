-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.4ms ]]

local SignalModule = require(script.Parent.Parent.Parent.Signal)
local ChartHeaderNames = require(script.Parent.Parent.Parent.Constants).DebugVisualizationsFormatting.ChartHeaderNames
local DebugVisualizationsStaticContentModule = require(script.Parent.DebugVisualizationsStaticContent)
local SlimDevConsole2 = game:DefineFastFlag("SlimDevConsole2", false)
local SlimTintModeTelemetry = game:DefineFastFlag("SlimTintModeTelemetry", false)
local DebugVisualizationsTelemetryModule = require(script.Parent.DebugVisualizationsTelemetry)
local Methods = {
	[ChartHeaderNames[1]] = function(p1, p2): boolean
		return p1.name < p2.name
	end,
	[ChartHeaderNames[2]] = function(p1, p2)
		return if p1.settingInfo.Value == p2.settingInfo.Value then p1.name < p2.name else p1.settingInfo.Value
	end,
	[ChartHeaderNames[3]] = function(p1, p2): boolean
		return if p1.settingInfo.Type == p2.settingInfo.Type then p1.name < p2.name else p1.settingInfo.Type < p2.settingInfo.Type
	end,
	[ChartHeaderNames[4]] = function(p1, p2): boolean
		return p1.name < p2.name
	end
}
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy), SignalModule (copy), ChartHeaderNames (copy)
	local T = {}
	setmetatable(T, Module)
	T._visualizationsUpdated = SignalModule.new()
	T._visualizationsData = {}
	T._visualizationCounter = 0
	T._sortedVisualizationData = {}
	T._sortType = ChartHeaderNames[3]
	T._isRunning = false
	
	return T
end

function Module:setSortType(_sortType)
	-- upvalues: Methods (copy)
	if Methods[_sortType] then
		self._sortType = _sortType
		table.sort(self._sortedVisualizationData, Methods[self._sortType])
		self._visualizationsUpdated:Fire(self._sortedVisualizationData)
	else
		error(string.format("attempted to pass invalid sortType: %s", (tostring(_sortType))), 2)
	end
end

function Module:getSortType()
	return self._sortType
end

function Module:Signal()
	return self._visualizationsUpdated
end

function Module:getCurrentData()
	return self._sortedVisualizationData
end

function Module:updateDebugVisualizationDataEntry(Name, ConstructInfoResult)
	if ConstructInfoResult == nil then
		self._visualizationsData[Name] = nil
		
		for i, Value in pairs(self._sortedVisualizationData) do
			if Value.name == Name then
				table.remove(self._sortedVisualizationData, i)
				break
			end
		end
	elseif self._visualizationsData[Name] then
		self._visualizationsData[Name] = ConstructInfoResult
	else
		self._visualizationCounter += 1
		self._visualizationsData[Name] = ConstructInfoResult
		table.insert(self._sortedVisualizationData, {
			name = Name,
			settingInfo = self._visualizationsData[Name],
			valueChangeCallback = function(p1, p2)
				-- upvalues: self (copy)
				self:_toggleValue(p1, p2)
			end,
			counter = self._visualizationCounter
		})
	end
end

function Module:isRunning()
	return self._isRunning
end

function Module:_toggleValue(Key, Value)
	-- upvalues: SlimDevConsole2 (copy), SlimTintModeTelemetry (copy), DebugVisualizationsTelemetryModule (copy), Methods (copy)
	if SlimDevConsole2 then
		local Visualizations = self._visualizationsData[Key]
		
		if Visualizations and Visualizations.Kind == "Dropdown" then
			local Service = settings():GetService(Visualizations.Service)
			Service[Visualizations.Setter](Service, Value)
			Visualizations.Value = Value
			
			if SlimTintModeTelemetry and Key == "SlimTintMode" then
				DebugVisualizationsTelemetryModule.logSlimTintModeSelected(Value)
			end
			table.sort(self._sortedVisualizationData, Methods[self._sortType])
			self._visualizationsUpdated:Fire(self._sortedVisualizationData)
			
			return
		end
	end
	local Physics = settings().Physics
	
	if Physics[Key] ~= nil then
		if Value and self._visualizationsData[Key].Type == "Box" then
			for _, Value1 in pairs(self._visualizationsData) do
				if Value1.Type == "Box" and Physics[Value1.Name] ~= nil then
					Physics[Value1.Name] = false
					self._visualizationsData[Value1.Name].Value = false
				end
			end
		end
		Physics[Key] = Value
		self._visualizationsData[Key].Value = Value
		table.sort(self._sortedVisualizationData, Methods[self._sortType])
		self._visualizationsUpdated:Fire(self._sortedVisualizationData)
	end
end

function _constructInfo(p1, p2)
	-- upvalues: SlimDevConsole2 (copy)
	local Value = nil
	local DropDownList = nil
	local EnumItems = nil
	
	if SlimDevConsole2 and p2.kind == "Dropdown" then
		local Success, Result = pcall(function()
			-- upvalues: p2 (copy)
			return settings():GetService(p2.service)
		end)
		
		if Success and Result then
			Value = Result[p2.getter](Result)
			EnumItems = {}
			DropDownList = {}
			
			for i, AvailableTintMode in ipairs((Result:GetAvailableTintModes(Enum.SlimViewContext.Player, true))) do
				EnumItems[i] = Enum.SlimTintMode[AvailableTintMode]
				DropDownList[i] = AvailableTintMode
			end
		end
	else
		local Physics = settings().Physics
		Value = Physics[p1] ~= nil and Physics[p1]
	end
	local Tagstring = ""
	
	for i1, Tag in ipairs(p2.tags) do
		Tagstring = (Tagstring .. Tag) .. (if i1 == #p2.tags then "" else ", ")
	end
	local Data = {
		Name = p2.name,
		Value = Value,
		Type = p2.type,
		Kind = if SlimDevConsole2 then p2.kind else nil,
		Tags = p2.tags,
		Tagstring = Tagstring,
		Description = p2.description,
		LearnMoreUrl = if SlimDevConsole2 then p2.learnMoreUrl else nil
	}
	
	if SlimDevConsole2 and p2.kind == "Dropdown" then
		Data.DropDownList = DropDownList
		Data.EnumItems = EnumItems
		Data.Service = p2.service
		Data.Setter = p2.setter
	end
	return Data
end

function Module:start()
	-- upvalues: DebugVisualizationsStaticContentModule (copy), Methods (copy)
	for i, Value in pairs(DebugVisualizationsStaticContentModule) do
		self:updateDebugVisualizationDataEntry(i, _constructInfo(i, Value))
	end
	table.sort(self._sortedVisualizationData, Methods[self._sortType])
	self._isRunning = true
end

function Module:stop()
	self._isRunning = false
end

return Module