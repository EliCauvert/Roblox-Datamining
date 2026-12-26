-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.1ms ]]

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local FFlagSduiErrorPaths = require(Parent.SharedFlags).FFlagSduiErrorPaths
local CryoModule = require(Parent.Cryo)
local _ = require(Parent.Signals)
local BuildInputsForNestedComponentModule = require(SduiCoreSystem.ClientBinding.PropBuilder.buildInputsForNestedComponent)
local _ = require(SduiCoreSystem.SduiBuilderTypes)
local _ = require(SduiCoreSystem.ClientBinding.SduiClientBindingTypes)
local SduiClientBindingBuilderModule = require(SduiCoreSystem.ClientBinding.SduiClientBindingBuilder)
local SduiPropUtilsModule = require(SduiCoreSystem.ClientBinding.PropBuilder.SduiPropUtils)
local SduiLoggerModule = require(SduiCoreSystem.SduiLogger)
local SduiErrorsModule = require(SduiCoreSystem.SduiErrors)
local AddSduiErrorContextFieldsModule = require(SduiCoreSystem.addSduiErrorContextFields)
local _ = require(SduiCoreSystem.SduiComponentType)
local SduiParseHelpersModule = require(SduiCoreSystem.SduiParseHelpers)
local _ = require(SduiCoreSystem.ClientBinding.PropBuilder.SduiListEntryNormalizer)
local BuildConfigForComponentFunction = SduiClientBindingBuilderModule.buildConfigForComponent
local SduiDeferredItemStubModule = require(SduiCoreSystem.ClientBinding.PropBuilder.SduiDeferredItemStub)
local T = {}

local function unwrapEntryData(Tbl)
	if typeof(Tbl) ~= "table" then
		return { value = Tbl }
	end
	local InputData = Tbl.input_data
	
	if not InputData or not InputData.kind or not InputData.kind.value then
		return table.clone(Tbl)
	end
	local T = {}
	
	if typeof(InputData.kind.value) == "table" then
		for i, Value in InputData.kind.value do
			T[i] = Value
		end
	end
	return T
end

local function fillInputs(p1, Inputs, p2, p3, p4, p5, p6)
	-- upvalues: BuildInputsForNestedComponentModule (copy), SduiParseHelpersModule (copy), FFlagSduiErrorPaths (copy), AddSduiErrorContextFieldsModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy)
	if Inputs == nil then return end
	local Success, Result = pcall(function()
		-- upvalues: BuildInputsForNestedComponentModule (upval), p2 (copy), Inputs (copy), p3 (copy), p4 (copy), p1 (copy), p5 (copy)
		BuildInputsForNestedComponentModule(p2, Inputs, p3, p4, p1, p5)
	end)
	
	if not Success then
		local Data = {
			message = `Failed to build inputs for ComponentList item: {SduiParseHelpersModule.stringifyValue(Result)}`,
			name = p6.name,
			componentType = p6.componentType,
			parserName = p6.parserName
		}
		
		if FFlagSduiErrorPaths then
			AddSduiErrorContextFieldsModule(Data, p6.nodeContext)
		end
		SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, Data, p6.appPage)
	end
end

return {
	captureErrorContext = function(p7)
		-- upvalues: FFlagSduiErrorPaths (copy)
		return {
			name = p7.debugName,
			nodeContext = if FFlagSduiErrorPaths then p7.errorContext else nil,
			componentType = p7.currentComponentType,
			parserName = p7.currentParserName,
			appPage = p7.appPage
		}
	end,
	createInputSlicer = function(Callback, p7, p8, p9, Callback1)
		-- upvalues: fillInputs (copy), CryoModule (copy), T (copy), unwrapEntryData (copy)
		local function rawSlice(p10, p11)
			-- upvalues: Callback (copy), fillInputs (upval), p7 (copy), p8 (copy), p9 (copy), CryoModule (upval), T (upval), unwrapEntryData (upval)
			if p10.sourceMode == "literal" then
				return if p11 then Callback else function(p12)
					-- upvalues: fillInputs (upval), p10 (copy), Callback (upval), p7 (upval), p8 (upval), p9 (upval)
					local T = {}
					fillInputs(T, p10.inputs, Callback, p7, p12, p8, p9)
					
					return T
				end
			else
				local Item = p10.item
				
				return if p11 then function(p12)
					-- upvalues: CryoModule (upval), Callback (upval), Item (copy), T (upval)
					return CryoModule.Dictionary.join(Callback(p12), if typeof(Item) == "table" then Item else T)
				end else function(p12)
					-- upvalues: unwrapEntryData (upval), Item (copy), fillInputs (upval), p10 (copy), Callback (upval), p7 (upval), p8 (upval), p9 (upval)
					local UnwrapEntryDataResult = unwrapEntryData(Item)
					fillInputs(UnwrapEntryDataResult, p10.inputs, Callback, p7, p12, p8, p9)
					
					return UnwrapEntryDataResult
				end
			end
		end
		
		return if Callback1 == nil then rawSlice else function(p10, p11)
			-- upvalues: rawSlice (copy), Callback1 (copy), CryoModule (upval)
			local RawSliceResult = rawSlice(p10, p11)
			
			return function(p12)
				-- upvalues: Callback1 (upval), p10 (copy), RawSliceResult (copy), CryoModule (upval)
				local CallbackResult = Callback1(p10)
				
				if CallbackResult == nil then
					return RawSliceResult(p12)
				else
					return CryoModule.Dictionary.join(RawSliceResult(p12), CallbackResult)
				end
			end
		end
	end,
	buildEntryConfigs = function(List, Callback, p7, p8, p9, p10, p11, p12, p13, Callback1)
		-- upvalues: SduiPropUtilsModule (copy), FFlagSduiErrorPaths (copy), AddSduiErrorContextFieldsModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy), SduiDeferredItemStubModule (copy), BuildConfigForComponentFunction (copy)
		local List1 = {}
		local List2 = {}
		local HasCallback = Callback1 ~= nil
		
		for i, Value in List do
			if p7 and p7[i] then
				local v1 = p7[i]
				
				if SduiPropUtilsModule.isComponentVisible(v1, p12) then
					if HasCallback then
						local CallbackResult = Callback1(Value, p12)
						
						if CallbackResult ~= nil then
							for i1, Value1 in CallbackResult do
								v1[i1] = Value1
							end
						end
					end
					table.insert(List1, v1)
					table.insert(List2, i)
				end
				continue
			end
			if Value.template == nil then
				local Data = {
					message = `No template found for ComponentList item (identifier: {Value.identifier or tostring(i)})`,
					name = p9.name,
					componentType = p9.componentType,
					parserName = p9.parserName
				}
				
				if FFlagSduiErrorPaths then
					AddSduiErrorContextFieldsModule(Data, p9.nodeContext)
				end
				SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, Data, p9.appPage)
			else
				local CallbackResult = Callback(Value, Value.isInline)
				local v2 = if Value.isInline then p11 else nil
				
				if p13 and (not Value.template or (not Value.template.kind or (not Value.template.kind.value or (not Value.template.kind.value.shared or Value.template.kind.value.shared.is_component_filtered == nil)))) then
					local Stub = SduiDeferredItemStubModule.makeStub(Value.template, CallbackResult, p8, p10, v2, p9, if FFlagSduiErrorPaths then Value.robloxComponent else nil, if FFlagSduiErrorPaths then Value.identifier else nil)
					
					if HasCallback then
						local CallbackResult1 = Callback1(Value, p12)
						
						if CallbackResult1 ~= nil then
							for i2, Value2 in CallbackResult1 do
								Stub[i2] = Value2
							end
						end
					end
					table.insert(List1, Stub)
					table.insert(List2, i)
				else
					local ConfigForComponent = BuildConfigForComponentFunction(Value.template, CallbackResult, p8, p10, nil, v2, nil, if FFlagSduiErrorPaths then Value.robloxComponent else nil, if FFlagSduiErrorPaths then Value.identifier else nil)
					
					if ConfigForComponent and SduiPropUtilsModule.isComponentVisible(ConfigForComponent, p12) then
						if HasCallback then
							local CallbackResult2 = Callback1(Value, p12)
							
							if CallbackResult2 ~= nil then
								for i3, Value3 in CallbackResult2 do
									ConfigForComponent[i3] = Value3
								end
							end
						end
						table.insert(List1, ConfigForComponent)
						table.insert(List2, i)
					end
				end
			end
		end
		return List1, List2
	end
}