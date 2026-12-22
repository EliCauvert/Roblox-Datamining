local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local _ = SduiBuilder.Parent
local SplitDottedPathModule = require(SduiBuilder.splitDottedPath)
local CompiledInputsModule = require(SduiBuilder.PropBuilder.compiledInputs)
local SduiLoggerModule = require(SduiBuilder.SduiLogger)
local SduiErrorsModule = require(SduiBuilder.SduiErrors)
local AddSduiErrorContextFieldsModule = require(SduiBuilder.addSduiErrorContextFields)

local function poolEntryConfigsOf(PoolConfig)
	if typeof(PoolConfig) ~= "table" then
		return nil
	end
	local Entries = PoolConfig.entries
	
	if typeof(Entries) ~= "table" then
		return nil
	end
	local t = {}
	local Flag = false
	
	for i, entry in Entries do
		if typeof(i) == "string" and typeof(entry) == "table" then
			local CollectionItemSize = entry.collection_item_size
			local CollectionItemSize1 = if typeof(CollectionItemSize) == "string" and CollectionItemSize ~= "" then CollectionItemSize else nil
			
			if CollectionItemSize1 ~= nil then
				t[i] = { collectionItemSize = CollectionItemSize1 }
				Flag = true
			end
		end
	end
	return if Flag then t else nil
end

local function _(p1)
	-- upvalues: CompiledInputsModule (copy)
	return if type(p1) == "table" then CompiledInputsModule.compile(p1) else nil
end

return {
	compile = function(Inputs, ComponentType, ParserName)
		-- upvalues: CompiledInputsModule (copy), SplitDottedPathModule (copy), poolEntryConfigsOf (copy)
		local Source = if Inputs then Inputs.source else nil
		local Type = if Source then Source.type else nil
		local Value = if Source then Source.value else nil
		local Value1 = if Type == "binding_path" and type(Value) == "string" then Value else nil
		local PoolConfig = if Inputs then Inputs.pool_config else nil
		local PoolPath = if PoolConfig then PoolConfig.pool_path else nil
		
		if PoolPath == "" then
			PoolPath = nil
		end
		local DefaultItem = if Inputs then Inputs.default_item else nil
		local Tbl = nil
		local ItemOverrides = if Inputs then Inputs.item_overrides else nil
		
		if type(ItemOverrides) == "table" then
			for i, itemOverride in ItemOverrides do
				local Inputs1 = itemOverride.inputs
				local CompileResult = if type(Inputs1) == "table" then CompiledInputsModule.compile(Inputs1) else nil
				
				if CompileResult ~= nil then
					local Tbl2 = Tbl or {}
					Tbl = Tbl2
					Tbl2[i] = CompileResult
				end
			end
		end
		local Tbl1 = nil
		local Items = if Type == "literal" and type(Value) == "table" then Value.items else nil
		
		if type(Items) == "table" then
			for i1, item in Items do
				local Inputs3 = item.inputs
				local CompileResult = if type(Inputs3) == "table" then CompiledInputsModule.compile(Inputs3) else nil
				
				if CompileResult ~= nil then
					local Tbl1_1 = Tbl1 or {}
					Tbl1 = Tbl1_1
					Tbl1_1[i1] = CompileResult
				end
			end
		end
		local Inputs2 = if DefaultItem then DefaultItem.inputs else nil
		
		return (table.freeze({
			sourceType = Type,
			bindingPath = Value1,
			bindingPathSegments = if Value1 then SplitDottedPathModule(Value1) else nil,
			poolPath = PoolPath,
			poolPathSegments = if PoolPath then SplitDottedPathModule(PoolPath) else nil,
			poolEntryConfigs = poolEntryConfigsOf(PoolConfig),
			defaultInputs = if type(Inputs2) == "table" then CompiledInputsModule.compile(Inputs2) else nil,
			overrideInputs = if Tbl then table.freeze(Tbl) else nil,
			itemInputs = if Tbl1 then table.freeze(Tbl1) else nil,
			errorContext = if ComponentType == nil and ParserName == nil then nil else table.freeze({ componentType = ComponentType, parserName = ParserName })
		}))
	end,
	poolEntryConfigsOf = poolEntryConfigsOf,
	captureErrorContext = function(p1, p2)
		local ErrorContext = if p2 then p2.errorContext else nil
		
		return if ErrorContext == nil or getmetatable(p1) == nil then {
			snapshot = true,
			name = p1.debugName,
			nodeContext = if getmetatable(p1) == nil then p1.errorContext else p1,
			componentType = p1.currentComponentType,
			parserName = p1.currentParserName,
			appPage = p1.appPage
		} else ErrorContext
	end,
	report = function(p1, p2, Message, p3)
		-- upvalues: AddSduiErrorContextFieldsModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy)
		local IsSnapshot = p1.snapshot == true
		local config = {
			message = Message,
			name = if IsSnapshot then p1.name else p2.debugName,
			componentType = p1.componentType,
			parserName = p1.parserName
		}
		AddSduiErrorContextFieldsModule(config, p3 or (if IsSnapshot then p1.nodeContext else p2))
		SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, config, if IsSnapshot then p1.appPage else p2.appPage)
	end
}