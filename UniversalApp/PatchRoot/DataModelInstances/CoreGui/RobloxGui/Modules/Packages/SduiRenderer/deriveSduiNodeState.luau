local Parent = script:FindFirstAncestor("SduiRenderer").Parent
local CreateSduiErrorLoggerModule = require(Parent.SduiBuilder.createSduiErrorLogger)
local DeriveFunction = require(Parent.SduiBuilder.sduiContextRouteInfo).derive
local ValidateInterfaceModule = require(Parent.SduiBuilder.validateInterface)
local SduiNodeComparatorsModule = require(script.Parent.sduiNodeComparators)
local SduiNodeConstantsModule = require(script.Parent.sduiNodeConstants)
local RequiresDataBindingModule = require(script.Parent.requiresDataBinding)
local SduiRendererErrorsModule = require(script.Parent.Generated.SduiRendererErrors)
local SduiRenderer = require(Parent.Host.createLogger)("SduiRenderer")

local function _(List)
	local List1 = {}
	
	for i in List do
		table.insert(List1, i)
	end
	table.sort(List1)
	
	return List1
end

local _ = function(List): boolean
	for _ in List do
		return true
	end
	return false
end

return table.freeze({
	createDerivedContext = function(p1, p2)
		-- upvalues: CreateSduiErrorLoggerModule (copy), DeriveFunction (copy)
		local Copy = table.clone(p1.dependencies)
		Copy.logger = CreateSduiErrorLoggerModule(p1.dependencies.logger, p2)
		
		return DeriveFunction(p1, { dependencies = table.freeze(Copy) })
	end,
	reportMissingSource = function(p1, p2)
		-- upvalues: RequiresDataBindingModule (copy), SduiRenderer (copy), SduiRendererErrorsModule (copy)
		if RequiresDataBindingModule(p1) and p1.propSignals == nil and p1.componentFilterSignal == nil and p2.extraLocalPropSignals == nil and p1.read == nil and p1.isFiltered == nil then
			SduiRenderer.warning("a data-binding signal needs a prop signal, a filter signal or extra local prop signals; built an empty one")
			SduiRendererErrorsModule.report("dataBinding", "a data-binding signal needs a prop signal, a filter signal or extra local prop signals; built an empty one", nil)
		end
	end,
	collectDataBound = function(p1, p2, p3, p4, p5)
		-- upvalues: RequiresDataBindingModule (copy), SduiNodeConstantsModule (copy)
		if not RequiresDataBindingModule(p1) and p2.extraLocalPropSignals == nil then
			return nil, false
		end
		local IsData = false
		local P8 = p3 or SduiNodeConstantsModule.NO_BINDINGS
		local ReadResults = {}
		local ResolvedPropNames = p1.resolvedPropNames
		
		if ResolvedPropNames ~= nil and p1.read ~= nil then
			for resolvedPropName in ResolvedPropNames do
				if P8[resolvedPropName] == nil then
					local ReadResult = p1:read(resolvedPropName, p4, p5)
					
					if ReadResult ~= nil then
						ReadResults[resolvedPropName] = ReadResult
					end
				end
			end
		end
		local PropSignals = p1.propSignals
		
		if PropSignals then
			for i, propSignal in PropSignals do
				if P8[i] == nil then
					ReadResults[i] = propSignal(p4)
				end
			end
		end
		local ExtraLocalPropSignals = p2.extraLocalPropSignals
		
		if ExtraLocalPropSignals then
			for i1, extraLocalPropSignal in ExtraLocalPropSignals do
				if P8[i1] == nil then
					ReadResults[i1] = { data = extraLocalPropSignal(p4) }
				end
			end
		end
		if p1.isFiltered == nil then
			if p1.componentFilterSignal ~= nil then
				IsData = p1.componentFilterSignal(p4).data == true
			end
		else
			IsData = p1:isFiltered(p4)
		end
		return ReadResults, IsData
	end,
	mergeProps = function(p6, p7, List, List1, p8, p9, p10)
		-- upvalues: SduiNodeConstantsModule (copy)
		local Copy = if p6.props then table.clone(p6.props) else {}
		local NestedComponentConfigListPropSignalNames = p6.nestedComponentConfigListPropSignalNames or SduiNodeConstantsModule.EMPTY_NAMES
		local NestedComponentConfigs = p6.nestedComponentConfigs
		local Flag = false
		local v1 = nil
		
		if List then
			for i, value in List do
				if not value.isNestedComponentConfig then
					if not NestedComponentConfigListPropSignalNames[i] then
						Copy[i] = value.data
						continue
					end
					continue
				end
				if not Flag then
					if NestedComponentConfigs then
						NestedComponentConfigs = table.clone(NestedComponentConfigs)
					else
						NestedComponentConfigs = {}
					end
					Flag = true
				end
				NestedComponentConfigs[i] = value.data
			end
			for nestedComponentConfigListPropSignalName in NestedComponentConfigListPropSignalNames do
				local Entry = List[nestedComponentConfigListPropSignalName]
				
				if Entry ~= nil and Entry.data then
					v1 = v1 or {}
					v1[nestedComponentConfigListPropSignalName] = Entry.data
				end
			end
		end
		if p7.extraLocalProps then
			for i1, extraLocalProp in p7.extraLocalProps do
				Copy[i1] = extraLocalProp
			end
		end
		if List1 and p8 then
			for i2 in List1 do
				Copy[i2] = if p8.present(i2, p9, p10) then p8.value(i2) else nil
			end
		end
		return Copy, NestedComponentConfigs, v1
	end,
	buildChildConfigs = function(List, List1, p11)
		-- upvalues: SduiNodeConstantsModule (copy), SduiNodeComparatorsModule (copy)
		repeat
			if List ~= nil then
				local Flag = false
				
				for _ in List do
					Flag = true
					break
				end
				if Flag then break end
			end
			if List1 ~= nil then
				local Flag = false
				
				for _ in List1 do
					Flag = true
					break
				end
				if Flag then continue end
			end
			return SduiNodeConstantsModule.NO_CHILD_CONFIGS
		until true
		local config = {
			nested = List or SduiNodeConstantsModule.NO_NESTED,
			lists = List1 or SduiNodeConstantsModule.NO_LISTS
		}
		local List2 = nil
		
		if List then
			List2 = {}
			
			for i in List do
				table.insert(List2, i)
			end
			table.sort(List2)
		else
			List2 = SduiNodeConstantsModule.NO_NAMES
		end
		config.nestedProps = List2
		local List3 = nil
		
		if List1 then
			List3 = {}
			
			for i1 in List1 do
				table.insert(List3, i1)
			end
			table.sort(List3)
		else
			List3 = SduiNodeConstantsModule.NO_NAMES
		end
		config.listProps = List3
		
		return if SduiNodeComparatorsModule.sameChildConfigs(p11, config) then p11 else config
	end,
	validatedStatus = function(Tbl, NOCHILDCONFIGS, p12): string
		-- upvalues: SduiNodeConstantsModule (copy), ValidateInterfaceModule (copy)
		local Tbl1 = Tbl
		
		if NOCHILDCONFIGS ~= SduiNodeConstantsModule.NO_CHILD_CONFIGS then
			local Copy = table.clone(Tbl)
			
			for i, value in NOCHILDCONFIGS.nested do
				Copy[i] = value
			end
			for i1, list in NOCHILDCONFIGS.lists do
				Copy[i1] = list
			end
			Tbl1 = Copy
		end
		return if ValidateInterfaceModule(Tbl1, p12) then "ready" else "invalid"
	end
})