local Parent = script:FindFirstAncestor("Impressions").Parent
local HostScopedModule = require(Parent.Host.hostScoped)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local ImpressionsConstantsModule = require(script.Parent.ImpressionsConstants)
local NoOpImpressionsVisualizerModule = require(script.Parent.noOpImpressionsVisualizer)
local GetVisualizerSwitchModule = require(script.Parent.getVisualizerSwitch)
local CollectionService = game:GetService("CollectionService")
local list = {
	Color3.new(0.941176, 0.941176, 0.015686),
	Color3.new(0.890196, 0.058823, 0.058823),
	Color3.new(0.031372, 0.870588, 0.031372),
	Color3.new(0.866666, 0.039215, 0.647058),
	Color3.new(0.035294, 0.631372, 0.866666),
	Color3.new(0.882352, 0.556862, 0.035294),
	Color3.new(0.729411, 0.043137, 0.835294)
}
local ImpressionsVisualizerColors = HostScopedModule("Impressions.visualizerColors", function(_)
	-- upvalues: list (copy)
	local Count = 1
	
	return {
		takeColor = function()
			-- upvalues: list (upval), Count (ref)
			local Entry = list[Count]
			Count += 1
			
			if #list < Count then
				Count %= #list
			end
			return Entry
		end,
		dispose = function() end
	}
end)

local function _(Frame: Frame)
	return {
		BackgroundColor3 = Frame.BackgroundColor3,
		BorderColor3 = Frame.BorderColor3,
		BackgroundTransparency = Frame.BackgroundTransparency,
		BorderMode = Frame.BorderMode,
		BorderSizePixel = Frame.BorderSizePixel
	}
end

local _ = function(Frame, Frame1: Frame)
	Frame.BackgroundColor3 = Frame1.BackgroundColor3
	Frame.BorderColor3 = Frame1.BorderColor3
	Frame.BackgroundTransparency = Frame1.BackgroundTransparency
	Frame.BorderMode = Frame1.BorderMode
	Frame.BorderSizePixel = Frame1.BorderSizePixel
end

local function createLiveVisualizer(p1)
	-- upvalues: GetRuntimeHostFunction (copy), ImpressionsVisualizerColors (copy), CollectionService (copy), ImpressionsConstantsModule (copy)
	local Clock = p1.clock or GetRuntimeHostFunction().clock
	local ImpressionsTag = p1.impressionsTag
	local CustomKeyMapper = p1.customKeyMapper or tostring
	local OwnsInstance = p1.ownsInstance or function(_): boolean
		return true
	end
	local IsOwnedByOther = p1.isOwnedByOther or function(_): boolean
		return false
	end
	local IsActive = p1.isActive or function(): boolean
		return true
	end
	local TakeColorResult = ImpressionsVisualizerColors.get().takeColor()
	local T = {}
	local Frames = {}
	local DelayResult = nil
	local NowResult = 0
	local Flag = false
	
	local function startHighlightState(Key, HighlightState, Duration, Tbl: Frame, ShouldLerp)
		-- upvalues: T (ref)
		local Entry = T[Key]
		
		if Entry == nil then
			local config = {
				shouldLerp = false,
				highlightState = HighlightState,
				totalDuration = Duration,
				duration = Duration,
				currentFields = {
					BackgroundTransparency = 0,
					BorderSizePixel = 15,
					BackgroundColor3 = Color3.new(1, 1, 1),
					BorderColor3 = Color3.new(1, 1, 1),
					BorderMode = Enum.BorderMode.Outline
				}
			}
			T[Key] = config
			Entry = config
		else
			Entry.highlightState = HighlightState
		end
		local Entry1 = Entry
		Entry1.totalDuration = Duration
		Entry1.duration = Duration
		Entry1.shouldLerp = ShouldLerp
		
		if ShouldLerp then
			Entry1.startFields = {
				BackgroundTransparency = Entry1.currentFields.BackgroundTransparency,
				BorderSizePixel = Entry1.currentFields.BorderSizePixel
			}
			Entry1.targetFields = {
				BackgroundTransparency = Tbl.BackgroundTransparency,
				BorderSizePixel = Tbl.BorderSizePixel
			}
			
			return
		else
			Entry1.startFields = nil
			Entry1.targetFields = nil
			Entry1.currentFields = table.clone(Tbl)
		end
	end
	
	local function getTaggedInstances(Tag)
		-- upvalues: CollectionService (upval), ImpressionsConstantsModule (upval), OwnsInstance (copy)
		local Guis = {}
		
		for _, Gui in CollectionService:GetTagged(Tag) do
			local Attribute = Gui:GetAttribute(ImpressionsConstantsModule.ItemIndex)
			
			if type(Attribute) == "number" and Gui:IsA("GuiObject") and OwnsInstance(Gui) then
				Guis[Attribute] = Gui
			end
		end
		return Guis
	end
	
	local function restoreOriginals()
		-- upvalues: Frames (ref), IsOwnedByOther (copy)
		for Frame, frame in Frames do
			if not IsOwnedByOther(Frame) then
				Frame.BackgroundColor3 = frame.BackgroundColor3
				Frame.BorderColor3 = frame.BorderColor3
				Frame.BackgroundTransparency = frame.BackgroundTransparency
				Frame.BorderMode = frame.BorderMode
				Frame.BorderSizePixel = frame.BorderSizePixel
			end
		end
	end
	
	local function step(p2)
		-- upvalues: ImpressionsTag (ref), IsActive (copy), T (ref), startHighlightState (copy), getTaggedInstances (copy), Frames (ref), CustomKeyMapper (ref)
		if ImpressionsTag == nil or not IsActive() then return end
		for i, value in T do
			local Duration: number = value.duration
			local TotalDuration: number = value.totalDuration
			local StartFields = value.startFields
			local TargetFields = value.targetFields
			
			if value.shouldLerp and Duration ~= nil and TotalDuration ~= nil and StartFields and TargetFields then
				if Duration <= 0 then
					value.shouldLerp = false
					value.duration = nil
					value.currentFields.BackgroundTransparency = TargetFields.BackgroundTransparency
					value.currentFields.BorderSizePixel = TargetFields.BorderSizePixel
				else
					local ClampedValue = math.clamp((TotalDuration - Duration) / TotalDuration, 0, 1)
					value.currentFields.BackgroundTransparency = StartFields.BackgroundTransparency + (TargetFields.BackgroundTransparency - StartFields.BackgroundTransparency) * ClampedValue
					value.currentFields.BorderSizePixel = StartFields.BorderSizePixel + (TargetFields.BorderSizePixel - StartFields.BorderSizePixel) * ClampedValue
				end
			end
			if value.highlightState == "Highlight" then
				local Duration1: number = value.duration
				
				if Duration1 ~= nil and Duration1 <= 0 then
					startHighlightState(i, "FadeOut", 2.5, { BackgroundTransparency = 0.65, BorderSizePixel = 8 }, true)
				end
			end
			if value.duration then
				value.duration -= p2
			end
		end
		for i1, Frame1 in getTaggedInstances(ImpressionsTag) do
			local Frame = Frames[Frame1]
			
			if Frame == nil then
				Frame = {
					BackgroundColor3 = Frame1.BackgroundColor3,
					BorderColor3 = Frame1.BorderColor3,
					BackgroundTransparency = Frame1.BackgroundTransparency,
					BorderMode = Frame1.BorderMode,
					BorderSizePixel = Frame1.BorderSizePixel
				}
				Frames[Frame1] = Frame
			end
			local CustomKeyMapperResult = CustomKeyMapper(i1)
			local Entry = T[CustomKeyMapperResult]
			
			if Entry == nil then
				local config = {
					highlightState = "None",
					shouldLerp = false,
					currentFields = table.clone(Frame)
				}
				T[CustomKeyMapperResult] = config
				Entry = config
			end
			local CurrentFields = Entry.currentFields
			Frame1.BackgroundColor3 = CurrentFields.BackgroundColor3
			Frame1.BorderColor3 = CurrentFields.BorderColor3
			Frame1.BackgroundTransparency = CurrentFields.BackgroundTransparency
			Frame1.BorderMode = CurrentFields.BorderMode
			Frame1.BorderSizePixel = CurrentFields.BorderSizePixel
		end
	end
	
	local function runStep()
		-- upvalues: DelayResult (ref), Flag (ref), Clock (copy), step (copy), NowResult (ref), runStep (copy)
		DelayResult = nil
		
		if not Flag then
			local NowResult1 = Clock.now()
			step(NowResult1 - NowResult)
			NowResult = NowResult1
			DelayResult = Clock.delay(0.016666666666666666, runStep)
			
			return
		end
	end
	
	if ImpressionsTag ~= nil then
		NowResult = Clock.now()
		DelayResult = Clock.delay(0.016666666666666666, runStep)
	end
	return {
		onSendImpressions = function(List)
			-- upvalues: ImpressionsTag (ref), TakeColorResult (copy), CustomKeyMapper (ref), T (ref), startHighlightState (copy)
			if ImpressionsTag == nil or #List <= 0 then return end
			local config = {
				BackgroundTransparency = 0,
				BorderSizePixel = 15,
				BackgroundColor3 = TakeColorResult,
				BorderColor3 = TakeColorResult,
				BorderMode = Enum.BorderMode.Outline
			}
			
			for _, value in List do
				local CustomKeyMapperResult = CustomKeyMapper(value)
				local Entry = T[CustomKeyMapperResult]
				
				if Entry == nil or Entry.highlightState == "None" then
					startHighlightState(CustomKeyMapperResult, "Highlight", 1, config, false)
				end
			end
		end,
		onClearImpressions = function(List)
			-- upvalues: ImpressionsTag (ref), T (ref), CustomKeyMapper (ref)
			if ImpressionsTag == nil or #List <= 0 then return end
			for _, value in List do
				T[CustomKeyMapper(value)] = nil
			end
		end,
		onClearAllImpressions = function()
			-- upvalues: ImpressionsTag (ref), restoreOriginals (copy), T (ref), Frames (ref)
			if ImpressionsTag ~= nil then
				restoreOriginals()
				T = {}
				Frames = {}
				
				return
			end
		end,
		setCustomKeyMapper = function(p3)
			-- upvalues: CustomKeyMapper (ref)
			CustomKeyMapper = p3 or tostring
		end,
		setImpressionsTag = function(Value)
			-- upvalues: ImpressionsTag (ref)
			ImpressionsTag = Value
		end,
		destroy = function()
			-- upvalues: Flag (ref), DelayResult (ref), restoreOriginals (copy), T (ref), Frames (ref)
			Flag = true
			
			if DelayResult then
				DelayResult()
				DelayResult = nil
			end
			restoreOriginals()
			T = {}
			Frames = {}
		end
	}
end

return function(p3)
	-- upvalues: GetVisualizerSwitchModule (copy), createLiveVisualizer (copy), NoOpImpressionsVisualizerModule (copy)
	return if GetVisualizerSwitchModule.get().getIsEnabled(false) then createLiveVisualizer(p3) else NoOpImpressionsVisualizerModule
end