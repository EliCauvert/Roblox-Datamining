local BuildUI = script:FindFirstAncestor("BuildUI")
local SignalsModule = require(BuildUI.Parent.Signals)
local _ = require(script.Parent.Types.acpSession)
local FlagsModule = require(BuildUI.CASDataHydration.Flags)
local FFlagDebugMyStatsExperienceAgentSpec = FlagsModule.FFlagDebugMyStatsExperienceAgentSpec
local FFlagBuildExperienceModelPickerData = FlagsModule.FFlagBuildExperienceModelPickerData
local FFlagBuildExperienceAdvancedPreviewSpecs = FlagsModule.FFlagBuildExperienceAdvancedPreviewSpecs
local CreateSignalFunction = SignalsModule.createSignal
local Signal, Signal2 = CreateSignalFunction({})
local Signal1, Signal2_1 = CreateSignalFunction({})
local t = {}

local function v12(_)
	-- upvalues: t (copy)
	return t
end

local function v13(_) end

if FFlagBuildExperienceModelPickerData and FFlagDebugMyStatsExperienceAgentSpec then
	v12, v13 = CreateSignalFunction({})
end
local function getState(Key, p1)
	-- upvalues: Signal (copy), FFlagBuildExperienceAdvancedPreviewSpecs (copy)
	local SignalResultEntry = if Key == nil then nil else Signal(p1 or false)[Key]
	
	return {
		isSet = SignalResultEntry ~= nil,
		specVersion = if SignalResultEntry == nil or SignalResultEntry.specVersion == "" then nil else SignalResultEntry.specVersion,
		specName = if FFlagBuildExperienceAdvancedPreviewSpecs and SignalResultEntry ~= nil then SignalResultEntry.specName else nil
	}
end

local function writeDisplay(Key, p1, p2, SpecName)
	-- upvalues: Signal (copy), FFlagBuildExperienceAdvancedPreviewSpecs (copy), Signal2 (copy)
	local Copy = table.clone(Signal(false))
	local Copy1 = table.clone(p2 or (Copy[Key] or { clientToolConfig = { mode = "exclude", tools = {} } }))
	Copy1.specVersion = if p1 == nil or p1 == "" or p1 == "latest" then "" else p1
	
	if FFlagBuildExperienceAdvancedPreviewSpecs and p2 == nil then
		Copy1.specName = SpecName
	end
	Copy[Key] = Copy1
	Signal2(Copy)
end

local function _(Key, p1)
	-- upvalues: Signal1 (copy), Signal2_1 (copy)
	if (Key ~= nil and Signal1(false)[Key] == true) == p1 then return end
	local Copy = table.clone(Signal1(false))
	
	if p1 then
		Copy[Key] = true
	else
		Copy[Key] = nil
	end
	Signal2_1(Copy)
end

local Count = 0

local function buildPromptPayload(p1)
	-- upvalues: Signal (copy), v12 (ref), FFlagBuildExperienceAdvancedPreviewSpecs (copy)
	local Copy = table.clone(Signal(false)[p1])
	
	if v12(false)[p1] == false then
		Copy.specVersion = ""
		
		if FFlagBuildExperienceAdvancedPreviewSpecs then
			Copy.specName = nil
		end
	end
	if FFlagBuildExperienceAdvancedPreviewSpecs and Copy.specName == "build-on-mobile-advanced" and Copy.specVersion == "" then
		Copy.specVersion = "latest"
	end
	return Copy
end

return {
	isEnabled = function()
		-- upvalues: FFlagDebugMyStatsExperienceAgentSpec (copy)
		return FFlagDebugMyStatsExperienceAgentSpec
	end,
	getKey = function(p1)
		return if p1 == nil or p1 == "" then nil else `session:{p1}`
	end,
	selectInternal = function(Key, p1)
		-- upvalues: getState (copy), writeDisplay (copy), v12 (ref), v13 (ref), Signal1 (copy), Signal2_1 (copy)
		if not getState(Key).isSet then
			writeDisplay(Key, nil)
		end
		local Copy = table.clone(v12(false))
		Copy[Key] = p1
		v13(Copy)
		
		if Key == nil or Signal1(false)[Key] ~= true then
			local Copy1 = table.clone(Signal1(false))
			Copy1[Key] = true
			Signal2_1(Copy1)
			
			return
		end
	end,
	getInternalSelection = function(p1, p2)
		-- upvalues: v12 (ref), getState (copy)
		local v1 = v12(p2)[p1]
		local State = getState(p1, p2)
		
		return {
			isSelected = if v1 == nil then State.specVersion ~= nil or State.specName == "build-on-mobile-advanced" else v1,
			previewHash = State.specVersion,
			previewSpecName = State.specName
		}
	end,
	hasInternalEdit = function(p1): boolean
		-- upvalues: v12 (ref)
		return p1 ~= nil and v12(false)[p1] ~= nil
	end,
	normalize = function(p1)
		return if p1 == nil or p1 == "" or p1 == "latest" then "" else p1
	end,
	createPendingKey = function(): string
		-- upvalues: Count (ref)
		Count += 1
		
		return `pending:{Count}`
	end,
	getState = getState,
	getStateSignal = function(p1)
		-- upvalues: SignalsModule (copy), getState (copy)
		return SignalsModule.createComputed(function(p2)
			-- upvalues: getState (upval), p1 (copy)
			return (getState(p1, p2))
		end)
	end,
	get = function(p1)
		-- upvalues: getState (copy)
		return getState(p1, nil).specVersion
	end,
	has = function(p1)
		-- upvalues: getState (copy)
		return getState(p1, nil).isSet
	end,
	isPending = function(p1): boolean
		-- upvalues: Signal1 (copy)
		return p1 ~= nil and Signal1(false)[p1] == true
	end,
	set = function(Key, p1, SpecName)
		-- upvalues: writeDisplay (copy), Signal1 (copy), Signal2_1 (copy)
		if Key == nil then return end
		writeDisplay(Key, p1, nil, SpecName)
		
		if Key == nil or Signal1(false)[Key] ~= true then
			local Copy = table.clone(Signal1(false))
			Copy[Key] = true
			Signal2_1(Copy)
			
			return
		end
	end,
	hydrate = function(p1, p2, p3)
		-- upvalues: Signal1 (copy), v12 (ref), writeDisplay (copy)
		if p1 ~= nil and ((p1 == nil or Signal1(false)[p1] ~= true) and v12(false)[p1] == nil) then
			writeDisplay(p1, p2, p3)
			
			return
		end
	end,
	clear = function(Key)
		-- upvalues: Signal (copy), Signal2 (copy), Signal1 (copy), Signal2_1 (copy), v12 (ref), v13 (ref)
		if Key == nil then return end
		local Copy = table.clone(Signal(false))
		Copy[Key] = nil
		Signal2(Copy)
		
		if Key ~= nil and Signal1(false)[Key] == true then
			local Copy1 = table.clone(Signal1(false))
			Copy1[Key] = nil
			Signal2_1(Copy1)
		end
		local Copy2 = table.clone(v12(false))
		Copy2[Key] = nil
		v13(Copy2)
	end,
	consumePending = function(Key)
		-- upvalues: Signal1 (copy), Signal2_1 (copy)
		if Key == nil or (Key == nil or Signal1(false)[Key] ~= true) then return end
		if Key ~= nil and Signal1(false)[Key] == true then
			local Copy = table.clone(Signal1(false))
			Copy[Key] = nil
			Signal2_1(Copy)
			
			return
		end
	end,
	move = function(Key, Key1)
		-- upvalues: Signal (copy), Signal2 (copy), v12 (ref), v13 (ref), Signal1 (copy), Signal2_1 (copy)
		local SignalResult = Signal(false)
		
		if Key == nil or Key1 == nil or SignalResult[Key] == nil or Key == Key1 then return end
		local Copy = table.clone(SignalResult)
		Copy[Key1] = Copy[Key]
		Copy[Key] = nil
		Signal2(Copy)
		local Copy1 = table.clone(v12(false))
		Copy1[Key1] = Copy1[Key]
		Copy1[Key] = nil
		v13(Copy1)
		local IsSignalResultEntry: boolean = Key ~= nil and Signal1(false)[Key] == true
		
		if Key ~= nil and Signal1(false)[Key] == true then
			local Copy2 = table.clone(Signal1(false))
			Copy2[Key] = nil
			Signal2_1(Copy2)
		end
		if (Key1 ~= nil and Signal1(false)[Key1] == true) == IsSignalResultEntry then return end
		local Copy3 = table.clone(Signal1(false))
		
		if IsSignalResultEntry then
			Copy3[Key1] = true
		else
			Copy3[Key1] = nil
		end
		Signal2_1(Copy3)
	end,
	getExperiment = function(p1)
		-- upvalues: getState (copy), FFlagBuildExperienceAdvancedPreviewSpecs (copy), v12 (ref), FFlagDebugMyStatsExperienceAgentSpec (copy), buildPromptPayload (copy)
		local State = getState(p1, nil)
		local v1: boolean = FFlagBuildExperienceAdvancedPreviewSpecs and (State.specName == "build-on-mobile-advanced" and v12(false)[p1] ~= false)
		
		return if FFlagDebugMyStatsExperienceAgentSpec and (State.specVersion ~= nil or v1) then buildPromptPayload(p1) else nil
	end,
	getPromptExperiment = function(p1)
		-- upvalues: getState (copy), FFlagDebugMyStatsExperienceAgentSpec (copy), Signal1 (copy), buildPromptPayload (copy)
		local State = getState(p1, nil)
		
		if FFlagDebugMyStatsExperienceAgentSpec and (p1 ~= nil and Signal1(false)[p1] == true and State.isSet) then
			return (buildPromptPayload(p1))
		else
			return nil
		end
	end
}