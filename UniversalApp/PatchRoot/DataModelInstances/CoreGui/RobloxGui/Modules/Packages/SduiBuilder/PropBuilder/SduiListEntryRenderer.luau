local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local CompiledInputsModule = require(SduiBuilder.PropBuilder.compiledInputs)
local CompileComponentListModule = require(SduiBuilder.PropBuilder.compileComponentList)
local SduiClientBindingBuilderModule = require(SduiBuilder.SduiClientBindingBuilder)
local SduiPropUtilitiesModule = require(SduiBuilder.PropBuilder.SduiPropUtilities)
local SduiParseHelpersModule = require(SduiBuilder.SduiParseHelpers)
local SduiDeferredItemStubModule = require(SduiBuilder.PropBuilder.SduiDeferredItemStub)
local JoinFunction = require(SduiBuilder.Parent.TypedCryo.TypedCryo).Dictionary.join
local BuildConfigForComponentFunction = SduiClientBindingBuilderModule.buildConfigForComponent
local t = {}

local function _(p1, Key, p2)
	p1[Key] = p2
end

local function unwrapEntryData(Value)
	-- upvalues: CompiledInputsModule (copy)
	if typeof(Value) ~= "table" then
		return { value = Value }
	end
	local InputData = Value.input_data
	
	if InputData and InputData.kind and InputData.kind.value then
		local Value1 = InputData.kind.value
		
		return CompiledInputsModule.draftOf(if typeof(Value1) == "table" then Value1 else {})
	else
		return CompiledInputsModule.draftOf(Value)
	end
end

local function fillInputs(p1, CompiledInputs, p2, p3, p4, p5, p6)
	-- upvalues: CompiledInputsModule (copy), CompileComponentListModule (copy), SduiParseHelpersModule (copy)
	if CompiledInputs == nil then return end
	local Success, Result = pcall(CompiledInputsModule.resolve, CompiledInputs, p2, p3, p4, p1, p5)
	
	if not Success then
		CompileComponentListModule.report(p6, p5, `Failed to build inputs for ComponentList item: {SduiParseHelpersModule.stringifyValue(Result)}`)
	end
end

return {
	captureErrorContext = CompileComponentListModule.captureErrorContext,
	createInputSlicer = function(Callback, p7, p8, p9, Callback1)
		-- upvalues: CompiledInputsModule (copy), fillInputs (copy), JoinFunction (copy), t (copy), unwrapEntryData (copy)
		local function rawSlice(p10, p11)
			-- upvalues: Callback (copy), CompiledInputsModule (upval), fillInputs (upval), p7 (copy), p8 (copy), p9 (copy), JoinFunction (upval), t (upval), unwrapEntryData (upval)
			if p10.sourceMode ~= "literal" then
				local Item = p10.item
				
				if p11 then
					return function(p12)
						-- upvalues: JoinFunction (upval), Callback (upval), Item (copy), t (upval)
						return JoinFunction(Callback(p12), if typeof(Item) == "table" then Item else t)
					end
				else
					local CompiledInputs1 = p10.compiledInputs or CompiledInputsModule.compile(p10.inputs)
					
					return function(p12)
						-- upvalues: unwrapEntryData (upval), Item (copy), fillInputs (upval), CompiledInputs1 (copy), Callback (upval), p7 (upval), p8 (upval), p9 (upval)
						local UnwrapEntryDataResult = unwrapEntryData(Item)
						fillInputs(UnwrapEntryDataResult, CompiledInputs1, Callback, p7, p12, p8, p9)
						
						return UnwrapEntryDataResult
					end
				end
			elseif p11 then
				return Callback
			else
				local CompiledInputs = p10.compiledInputs or CompiledInputsModule.compile(p10.inputs)
				
				return function(p12)
					-- upvalues: fillInputs (upval), CompiledInputs (copy), Callback (upval), p7 (upval), p8 (upval), p9 (upval)
					local t = {}
					fillInputs(t, CompiledInputs, Callback, p7, p12, p8, p9)
					
					return t
				end
			end
		end
		
		return if Callback1 == nil then rawSlice else function(p10, p11)
			-- upvalues: rawSlice (copy), Callback1 (copy), JoinFunction (upval)
			local RawSliceResult = rawSlice(p10, p11)
			
			return function(p12)
				-- upvalues: Callback1 (upval), p10 (copy), RawSliceResult (copy), JoinFunction (upval)
				local CallbackResult = Callback1(p10)
				
				return if CallbackResult == nil then RawSliceResult(p12) else JoinFunction(RawSliceResult(p12), CallbackResult)
			end
		end
	end,
	buildEntryConfigs = function(List, Callback, p7, p8, p9, p10, p11, p12, p13, Callback1)
		-- upvalues: SduiPropUtilitiesModule (copy), CompileComponentListModule (copy), SduiDeferredItemStubModule (copy), SduiClientBindingBuilderModule (copy), BuildConfigForComponentFunction (copy)
		local List1 = {}
		local List2 = {}
		local HasCallback = Callback1 ~= nil
		for i, value in List do
			if p7 and p7[i] and not p7[i].isPlaceholder then
				local v1 = p7[i]
				
				if SduiPropUtilitiesModule.isComponentVisible(v1, p12) then
					if HasCallback then
						local CallbackResult = Callback1(value, p12)
						
						if CallbackResult ~= nil then
							for i1, value1 in CallbackResult do
								v1[i1] = value1
							end
						end
					end
					table.insert(List1, v1)
					table.insert(List2, i)
					continue
				end
			elseif value.template == nil then
				CompileComponentListModule.report(p9, p8, `No template found for ComponentList item (identifier: {value.identifier or tostring(i)})`)
			else
				local CallbackResult = Callback(value, value.isInline)
				local v2 = if value.isInline then p11 else nil
				
				if p13 and (not value.template or (not value.template.kind or (not value.template.kind.value or (not value.template.kind.value.shared or value.template.kind.value.shared.is_component_filtered == nil)))) then
					local Stub = SduiDeferredItemStubModule.makeStub(value.template, CallbackResult, p8, p10, v2, p9, value.robloxComponent, value.identifier)
					Stub.isPlaceholder = SduiClientBindingBuilderModule.isPlaceholderTemplate(value.template, CallbackResult, p8, p10, v2)
					
					if HasCallback then
						local CallbackResult1 = Callback1(value, p12)
						
						if CallbackResult1 ~= nil then
							for i2, value2 in CallbackResult1 do
								Stub[i2] = value2
							end
						end
					end
					table.insert(List1, Stub)
					table.insert(List2, i)
					continue
				else
					local ConfigForComponent = BuildConfigForComponentFunction(value.template, CallbackResult, p8, p10, nil, v2, nil, value.robloxComponent, value.identifier)
					
					if ConfigForComponent and SduiPropUtilitiesModule.isComponentVisible(ConfigForComponent, p12) then
						ConfigForComponent.isPlaceholder = SduiClientBindingBuilderModule.isPlaceholderTemplate(value.template, CallbackResult, p8, p10, v2)
						
						if HasCallback then
							local CallbackResult2 = Callback1(value, p12)
							
							if CallbackResult2 ~= nil then
								for i3, value3 in CallbackResult2 do
									ConfigForComponent[i3] = value3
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