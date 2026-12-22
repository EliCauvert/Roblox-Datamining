local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local _ = SduiBuilder.Parent
local SduiUsageRecorderModule = require(SduiBuilder.Analytics.SduiUsageRecorder)
local Callback = nil

local function _(p1, p2)
	return if typeof(p1) == "table" then p1[p2] else nil
end

local _ = function(p1)
	local OneofProp = if typeof(p1) == "table" then p1.oneof_prop else nil
	
	return (if typeof(OneofProp) == "table" then OneofProp.value else nil) or p1
end

local _ = function(p1)
	if typeof(p1) == "table" then
		local Kind = if typeof(p1) == "table" then p1.kind else nil
		local Value = if typeof(Kind) == "table" then Kind.value else nil
		
		return if typeof(Value) == "table" then Value elseif typeof(if typeof(p1) == "table" then p1.action_type else nil) == "string" then p1 else nil
	else
		return nil
	end
end

local function recordV2ActionConfig(p1, p2)
	-- upvalues: SduiBuilder (copy), SduiUsageRecorderModule (copy), Callback (ref)
	local ActionType = p2.action_type
	
	if typeof(ActionType) ~= "string" then return end
	local MapActionTypeToLuaResult = require(SduiBuilder.ProtoVariableMapper).mapActionTypeToLua(ActionType)
	
	if not MapActionTypeToLuaResult then return end
	if SduiUsageRecorderModule.isTypeSamplingEnabled() then
		SduiUsageRecorderModule.recordActionType(p1, "v2", MapActionTypeToLuaResult)
	end
	local ActionParams = p2.action_params
	
	if typeof(ActionParams) ~= "table" then return end
	local IsParameterSamplingEnabled = SduiUsageRecorderModule.isParameterSamplingEnabled()
	
	for i, actionParam in ActionParams do
		if typeof(i) == "string" and IsParameterSamplingEnabled then
			SduiUsageRecorderModule.recordActionParameter(p1, "v2", MapActionTypeToLuaResult, i)
		end
		local OneofProp = if typeof(actionParam) == "table" then actionParam.oneof_prop else nil
		local Value = (if typeof(OneofProp) == "table" then OneofProp.value else nil) or actionParam
		local Descriptor = if typeof(Value) == "table" then Value.descriptor else nil
		
		if (if typeof(Descriptor) == "table" then Descriptor.name else nil) == "ActionProp" then
			local Kind = if typeof(Value) == "table" then Value.kind else nil
			Callback(p1, if typeof(Kind) == "table" then Kind.type else nil, if typeof(Kind) == "table" then Kind.value else nil)
		end
	end
end

Callback = function(p3, Type, p4)
	-- upvalues: recordV2ActionConfig (copy)
	if not p4 then return end
	if Type == "conditional" then
		local Options = if typeof(p4) == "table" then p4.options else nil
		
		if typeof(Options) ~= "table" then return end
		for _, option in Options do
			local Kind = if typeof(option) == "table" then option.kind else nil
			local Value = if typeof(Kind) == "table" then Kind.value else nil
			local v1 = nil
			
			if typeof(Value) == "table" then
				local Kind1 = if typeof(Value) == "table" then Value.kind else nil
				local Value1 = if typeof(Kind1) == "table" then Kind1.value else nil
				
				if typeof(Value1) == "table" then
					v1 = Value1
				else
					local ActionType = if typeof(Value) == "table" then Value.action_type else nil
					v1 = if typeof(ActionType) == "string" then Value else nil
				end
			else
				v1 = nil
			end
			if v1 then
				recordV2ActionConfig(p3, v1)
			end
		end
		return
	else
		local v2 = nil
		if typeof(p4) == "table" then
			local Kind = if typeof(p4) == "table" then p4.kind else nil
			local Value = if typeof(Kind) == "table" then Kind.value else nil
			
			if typeof(Value) == "table" then
				v2 = Value
			else
				local ActionType = if typeof(p4) == "table" then p4.action_type else nil
				v2 = if typeof(ActionType) == "string" then p4 else nil
			end
		else
			v2 = nil
		end
		if v2 then
			recordV2ActionConfig(p3, v2)
		end
	end
end

return function(p5, p6)
	-- upvalues: SduiUsageRecorderModule (copy), SduiBuilder (copy), Callback (ref)
	if not p6 then return end
	local IsTypeSamplingEnabled = SduiUsageRecorderModule.isTypeSamplingEnabled()
	local IsParameterSamplingEnabled = SduiUsageRecorderModule.isParameterSamplingEnabled()
	
	if not IsTypeSamplingEnabled and not IsParameterSamplingEnabled then return end
	local Value = p6.kind and p6.kind.value
	
	if not Value then return end
	local ComponentType = Value.shared and Value.shared.component_type
	
	if not ComponentType then return end
	local MapUiComponentTypeToLuaResult = require(SduiBuilder.ProtoVariableMapper).mapUiComponentTypeToLua(ComponentType)
	
	if not MapUiComponentTypeToLuaResult then return end
	if IsTypeSamplingEnabled then
		SduiUsageRecorderModule.recordComponentType(p5, "v2", MapUiComponentTypeToLuaResult)
	end
	local Props = Value.props
	
	if not Props then return end
	for i, prop in Props do
		if typeof(i) == "string" then
			if IsParameterSamplingEnabled then
				SduiUsageRecorderModule.recordProp(p5, "v2", MapUiComponentTypeToLuaResult, i)
			end
			local Value1 = prop.oneof_prop and prop.oneof_prop.value or prop
			local Descriptor = Value1.descriptor
			
			if Descriptor and Descriptor.name == "ActionProp" then
				local Kind = Value1.kind
				
				if Kind then
					Callback(p5, Kind.type, Kind.value)
				end
			end
		end
	end
end