-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.3ms ]]

local CollectionService = game:GetService("CollectionService")
local RunService = game:GetService("RunService")
local CryoModule = require(script:FindFirstAncestor("Impressions").Parent.Cryo)
local ConstantsModule = require(script.Parent.Constants)
local DebugEnableImpressionsVisualizer = game:DefineFastFlag("DebugEnableImpressionsVisualizer", false)
local List = {
	Color3.new(0.941176, 0.941176, 0.015686),
	Color3.new(0.890196, 0.058823, 0.058823),
	Color3.new(0.031372, 0.870588, 0.031372),
	Color3.new(0.866666, 0.039215, 0.647058),
	Color3.new(0.035294, 0.631372, 0.866666),
	Color3.new(0.882352, 0.556862, 0.035294),
	Color3.new(0.729411, 0.043137, 0.835294)
}
local A = 1
local Properties = {
	BackgroundTransparency = 0,
	BorderSizePixel = 15,
	ZIndex = 100,
	BackgroundColor3 = Color3.new(1, 1, 1),
	BorderColor3 = Color3.new(1, 1, 1),
	BorderMode = Enum.BorderMode.Outline
}
local Properties1 = { BackgroundTransparency = 0.65, BorderSizePixel = 8 }
local Module = {}
Module.__index = Module

local function getTaggedInstances(Tag)
	-- upvalues: CollectionService (copy), ConstantsModule (copy)
	local Guis = {}
	
	for _, Gui in ipairs((CollectionService:GetTagged(Tag))) do
		local Attribute = Gui:GetAttribute(ConstantsModule.ItemIndex)
		
		if Attribute and Gui:IsA("GuiObject") then
			Guis[Attribute] = Gui
		end
	end
	return Guis
end

function Module.new(ImpressionsTag, p1)
	-- upvalues: List (copy), A (ref), Module (copy), DebugEnableImpressionsVisualizer (copy), RunService (copy)
	local Data = {
		impressionsTag = ImpressionsTag,
		highlightedInstances = {},
		originalInstances = {},
		highlightColor = List[A],
		customKeyMapper = p1 or function(p2)
			return p2
		end
	}
	setmetatable(Data, Module)
	
	if DebugEnableImpressionsVisualizer then
		A += 1
		
		if #List < A then
			A %= #List
		end
		if ImpressionsTag then
			local Connection = nil
			Connection = RunService.RenderStepped:Connect(function(DeltaTime)
				-- upvalues: Data (copy), Connection (ref)
				if Data then
					Data:_step(DeltaTime)
					
					return
				end
				if Connection then
					Connection:Disconnect()
				end
			end)
			Data.renderConnection = Connection
		end
	end
	return Data
end

function Module:destroy()
	if self.renderConnection then
		self.renderConnection:Disconnect()
	end
end

function Module:_startHighlightState(p1, HighlightState, Duration, List, DoLerp)
	local HighlightedInstance = self.highlightedInstances[p1]
	
	if HighlightedInstance == nil then
		self.highlightedInstances[p1] = { highlightState = HighlightState, currentFields = {} }
		HighlightedInstance = self.highlightedInstances[p1]
	else
		HighlightedInstance.highlightState = HighlightState
	end
	HighlightedInstance.totalDuration = Duration
	HighlightedInstance.duration = Duration
	HighlightedInstance.doLerp = DoLerp
	
	if DoLerp then
		local StartFields = {}
		local TargetFields = {}
		
		for i, Value in pairs(List) do
			StartFields[i] = HighlightedInstance.currentFields[i]
			TargetFields[i] = Value
		end
		HighlightedInstance.startFields = StartFields
		HighlightedInstance.targetFields = TargetFields
	else
		HighlightedInstance.startFields = nil
		HighlightedInstance.targetFields = nil
		
		for i1, Value1 in pairs(List) do
			HighlightedInstance.currentFields[i1] = Value1
		end
	end
	self.highlightedInstances[p1] = HighlightedInstance
end

function Module:_step(p2)
	-- upvalues: Properties1 (copy), getTaggedInstances (copy), Properties (copy)
	assert(self.impressionsTag, "impressionsTag is nil")
	
	for i, HighlightedInstance in pairs(self.highlightedInstances) do
		if HighlightedInstance.doLerp and HighlightedInstance.duration ~= nil and HighlightedInstance.totalDuration ~= nil then
			assert(HighlightedInstance.startFields, "startFields is nil")
			assert(HighlightedInstance.targetFields, "targetFields is nil")
			
			if HighlightedInstance.duration <= 0 then
				HighlightedInstance.doLerp = nil
				HighlightedInstance.duration = nil
				
				for i1, TargetField in pairs(HighlightedInstance.targetFields) do
					HighlightedInstance.currentFields[i1] = TargetField
				end
			else
				local ClampedTotalDuration = math.clamp((HighlightedInstance.totalDuration - HighlightedInstance.duration) / HighlightedInstance.totalDuration, 0, 1)
				
				for i2, TargetField1 in pairs(HighlightedInstance.targetFields) do
					local StartField = HighlightedInstance.startFields[i2]
					HighlightedInstance.currentFields[i2] = StartField + (TargetField1 - StartField) * ClampedTotalDuration
				end
			end
		end
		if HighlightedInstance.highlightState == "Highlight" then
			assert(HighlightedInstance.duration ~= nil, "duration is nil")
			
			if HighlightedInstance.duration <= 0 then
				self:_startHighlightState(i, "FadeOut", 2.5, Properties1, true)
			end
		end
		if HighlightedInstance.duration then
			HighlightedInstance.duration -= p2
		end
	end
	for i, Value in pairs((getTaggedInstances(self.impressionsTag))) do
		if Value ~= nil then
			if self.originalInstances[Value] == nil then
				self.originalInstances[Value] = {}
				
				for i3, _ in pairs(Properties) do
					self.originalInstances[Value][i3] = Value[i3]
				end
			end
			local CustomKeyMapperResult = self.customKeyMapper(i)
			local HighlightedInstance = self.highlightedInstances[CustomKeyMapperResult]
			
			if HighlightedInstance == nil then
				HighlightedInstance = { highlightState = "None", currentFields = {} }
				assert(self.originalInstances[Value], "self.originalInstances[instance] is nil")
				
				for i3, Value1 in pairs(self.originalInstances[Value]) do
					HighlightedInstance.currentFields[i3] = Value1
				end
				self.highlightedInstances[CustomKeyMapperResult] = HighlightedInstance
			end
			assert(HighlightedInstance ~= nil, "stateData is nil")
			
			if HighlightedInstance.currentFields then
				for i4, CurrentField in pairs(HighlightedInstance.currentFields) do
					Value[i4] = CurrentField
				end
			end
		end
	end
end

function Module:_highlightImpression(CustomKeyMapperResult)
	-- upvalues: CryoModule (copy), Properties (copy)
	if self.highlightedInstances[CustomKeyMapperResult] == nil or self.highlightedInstances[CustomKeyMapperResult].highlightState == "None" then
		self:_startHighlightState(CustomKeyMapperResult, "Highlight", 1, CryoModule.Dictionary.join(Properties, {
			BackgroundColor3 = self.highlightColor,
			BorderColor3 = self.highlightColor
		}), false)
	end
end

function Module:_clearImpression(CustomKeyMapperResult)
	self.highlightedInstances[CustomKeyMapperResult] = nil
end

function Module:onSendImpressions(List)
	-- upvalues: DebugEnableImpressionsVisualizer (copy)
	if not DebugEnableImpressionsVisualizer then return end
	if not self.impressionsTag or List == nil or #List <= 0 then return end
	for _, Value in ipairs(List) do
		self:_highlightImpression((self.customKeyMapper(Value)))
	end
end

function Module:onClearImpressions(List)
	-- upvalues: DebugEnableImpressionsVisualizer (copy)
	if not DebugEnableImpressionsVisualizer then return end
	if not self.impressionsTag or List == nil or #List <= 0 then return end
	for _, Value in ipairs(List) do
		self:_clearImpression((self.customKeyMapper(Value)))
	end
end

function Module:onClearAllImpressions()
	-- upvalues: DebugEnableImpressionsVisualizer (copy)
	if not DebugEnableImpressionsVisualizer then return end
	if not self.impressionsTag then return end
	for i, OriginalInstance in pairs(self.originalInstances) do
		for i1, Value in pairs(OriginalInstance) do
			i[i1] = Value
		end
	end
	self.highlightedInstances = {}
	self.originalInstances = {}
end

function Module:setCustomKeyMapper(p3)
	self.customKeyMapper = p3 or function(p4)
		return p4
	end
end

function Module:setImpressionsTag(ImpressionsTag)
	self.impressionsTag = ImpressionsTag
end

return Module