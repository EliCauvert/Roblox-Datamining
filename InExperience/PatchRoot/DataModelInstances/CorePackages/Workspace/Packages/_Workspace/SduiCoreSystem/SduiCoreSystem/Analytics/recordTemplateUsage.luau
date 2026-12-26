-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.1ms ]]

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local SduiUsageRecorderModule = require(SduiCoreSystem.Analytics.SduiUsageRecorder)

local function unwrapOneofProp(p1) --[[ Line: 23 | Recovered 2 calls inlined by the compiler ]]
	return if p1 and p1.oneof_prop and p1.oneof_prop.value then p1.oneof_prop.value else p1
end

local Callback = nil

local function unwrapInnerActionConfig(p1) --[[ Line: 37 | Recovered 2 calls inlined by the compiler ]]
	if typeof(p1) == "table" then
		local Kind = p1.kind
		
		return if typeof(Kind) == "table" and typeof(Kind.value) == "table" then Kind.value elseif typeof(p1.action_type) == "string" then p1 else nil
	else
		return nil
	end
end

local function recordV2ActionConfig(p1, p2)
	-- upvalues: SduiCoreSystem (copy), SduiUsageRecorderModule (copy), Callback (ref), unwrapOneofProp (copy)
	if typeof(p2) ~= "table" then return end
	local ActionType = p2.action_type
	
	if typeof(ActionType) ~= "string" then return end
	local MapActionTypeToLuaResult = require(SduiCoreSystem.ClientBinding.ProtoVariableMapper).mapActionTypeToLua(ActionType)
	
	if not MapActionTypeToLuaResult then return end
	if SduiUsageRecorderModule.isTypeSamplingEnabled() then
		SduiUsageRecorderModule.recordActionType(p1, "v2", MapActionTypeToLuaResult)
	end
	local ActionParams = p2.action_params
	
	if typeof(ActionParams) ~= "table" then return end
	local IsParamSamplingEnabled = SduiUsageRecorderModule.isParamSamplingEnabled()
	
	for i, ActionParam in ActionParams do
		if typeof(i) == "string" and IsParamSamplingEnabled then
			SduiUsageRecorderModule.recordActionParam(p1, "v2", MapActionTypeToLuaResult, i)
		end
		local UnwrapOneofPropResult = unwrapOneofProp(ActionParam)
		local Descriptor = UnwrapOneofPropResult and UnwrapOneofPropResult.descriptor
		
		if Descriptor and Descriptor.name == "ActionProp" then
			Callback(p1, UnwrapOneofPropResult)
		end
	end
end

Callback = function(p3, p4)
	-- upvalues: recordV2ActionConfig (copy), unwrapInnerActionConfig (copy)
	local Kind = p4 and p4.kind
	local Value = Kind and Kind.value
	
	if not Value then return end
	if Kind.type == "conditional" then
		local Options = Value.options
		
		if typeof(Options) ~= "table" then return end
		for _, Option in Options do
			local Value1 = Option and (Option.kind and Option.kind.value)
			local UnwrapInnerActionConfigResult1 = unwrapInnerActionConfig(Value1)
			if UnwrapInnerActionConfigResult1 then
				recordV2ActionConfig(p3, UnwrapInnerActionConfigResult1)
			end
		end
	else
		local UnwrapInnerActionConfigResult = unwrapInnerActionConfig(Value)
		if UnwrapInnerActionConfigResult then
			recordV2ActionConfig(p3, UnwrapInnerActionConfigResult)
		end
	end
end

return function(p5, p6)
	-- upvalues: SduiUsageRecorderModule (copy), SduiCoreSystem (copy), Callback (ref), unwrapOneofProp (copy)
	if not p6 then return end
	local IsTypeSamplingEnabled = SduiUsageRecorderModule.isTypeSamplingEnabled()
	local IsParamSamplingEnabled = SduiUsageRecorderModule.isParamSamplingEnabled()
	
	if not IsTypeSamplingEnabled and not IsParamSamplingEnabled then return end
	local Value = p6.kind and p6.kind.value
	
	if not Value then return end
	local ComponentType = Value.shared and Value.shared.component_type
	
	if not ComponentType then return end
	local MapUiComponentTypeToLuaResult = require(SduiCoreSystem.ClientBinding.ProtoVariableMapper).mapUiComponentTypeToLua(ComponentType)
	
	if not MapUiComponentTypeToLuaResult then return end
	if IsTypeSamplingEnabled then
		SduiUsageRecorderModule.recordComponentType(p5, "v2", MapUiComponentTypeToLuaResult)
	end
	local Props = Value.props
	
	if not Props then return end
	for i, Prop in Props do
		if typeof(i) == "string" then
			if IsParamSamplingEnabled then
				SduiUsageRecorderModule.recordProp(p5, "v2", MapUiComponentTypeToLuaResult, i)
			end
			local UnwrapOneofPropResult = unwrapOneofProp(Prop)
			local Descriptor = UnwrapOneofPropResult and UnwrapOneofPropResult.descriptor
			
			if Descriptor and Descriptor.name == "ActionProp" then
				Callback(p5, UnwrapOneofPropResult)
			end
		end
	end
end