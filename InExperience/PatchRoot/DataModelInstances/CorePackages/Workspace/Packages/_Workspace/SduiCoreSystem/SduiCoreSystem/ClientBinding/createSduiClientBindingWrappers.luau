-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.9ms ]]

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local FFlagSduiErrorPaths = require(Parent.SharedFlags).FFlagSduiErrorPaths
local FFlagSduiSignalStateNoStaleRead = require(Parent.SharedFlags).FFlagSduiSignalStateNoStaleRead
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local TutilsModule = require(Parent.tutils)
local CompareSduiPropsModule = require(SduiCoreSystem.compareSduiProps)
local SduiErrorType = require(SduiCoreSystem.SduiErrors).SduiErrorType
local _ = require(SduiCoreSystem.SduiBuilderTypes)
local _ = require(SduiCoreSystem.SduiConfigTypes)
local _ = require(SduiCoreSystem.SduiComponentType)
local GetSduiComponentRegistryModule = require(SduiCoreSystem.getSduiComponentRegistry)
local ValidateInterfaceModule = require(SduiCoreSystem.validateInterface)
local UseCurrentSignalStateModule = require(SduiCoreSystem.useCurrentSignalState)
local CreateSduiErrorLoggerModule = require(SduiCoreSystem.createSduiErrorLogger)

local function SduiErrorComponent(_)
	-- upvalues: ReactModule (copy)
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.new(0, 100, 0, 100)
	})
end

local T = {}

local function useComponentSduiContext(p1)
	-- upvalues: ReactModule (copy), CreateSduiErrorLoggerModule (copy), T (copy)
	local SduiContext = p1.sduiContext
	local ErrorContext = p1.componentConfig.errorContext
	
	return ReactModule.useMemo(function()
		-- upvalues: SduiContext (copy), CreateSduiErrorLoggerModule (upval), ErrorContext (copy), T (upval)
		local Copy = table.clone(SduiContext)
		Copy.dependencies = table.clone(SduiContext.dependencies)
		Copy.dependencies.logger = CreateSduiErrorLoggerModule(SduiContext.dependencies.logger, ErrorContext or T)
		
		return Copy
	end, { SduiContext, ErrorContext })
end

local function buildWrappedComponent(Callback, p1, SduiContext, List)
	-- upvalues: T (copy), ReactModule (copy), GetSduiComponentRegistryModule (copy), SduiErrorType (copy), SduiErrorComponent (copy), ValidateInterfaceModule (copy)
	local ComponentType = p1.componentConfig.componentType
	
	if p1.localAnalyticsData then
		p1.componentConfig.analyticsContext.setLocalAnalyticsData(p1.localAnalyticsData)
	end
	local Copy = if p1.componentConfig.props then table.clone(p1.componentConfig.props) else {}
	local NestedComponentConfigListPropSignalNames = if p1.componentConfig.nestedComponentConfigListPropSignalNames then p1.componentConfig.nestedComponentConfigListPropSignalNames else T
	
	if List then
		for i, Value in List do
			if not Value.isNestedComponentConfig and not NestedComponentConfigListPropSignalNames[i] then
				Copy[i] = Value.data
			end
		end
	end
	if p1.extraLocalProps then
		for i, ExtraLocalProp in p1.extraLocalProps do
			Copy[i] = ExtraLocalProp
		end
	end
	Copy.componentConfig = p1.componentConfig
	Copy.sduiContext = SduiContext
	Copy.debugName = p1.debugName
	Copy.analyticsContext = p1.componentConfig.analyticsContext
	local v1 = nil
	
	if List then
		for i1, Value in List do
			if Value.isNestedComponentConfig then
				if v1 == nil then
					v1 = if p1.componentConfig.nestedComponentConfigs then table.clone(p1.componentConfig.nestedComponentConfigs) else {}
				end
				v1[i1] = Value.data
			end
		end
	end
	local v2 = v1 or p1.componentConfig.nestedComponentConfigs
	
	if v2 then
		for i2, ComponentConfig in v2 do
			Copy[i2] = ReactModule.createElement(Callback(ComponentConfig), {
				sduiContext = SduiContext,
				componentConfig = ComponentConfig,
				debugName = `{p1.debugName}.{i2}`
			})
		end
	end
	if List and next(NestedComponentConfigListPropSignalNames) then
		for NestedComponentConfigListPropSignalName in NestedComponentConfigListPropSignalNames do
			local Item = List[NestedComponentConfigListPropSignalName]
			
			if Item then
				local Data = Item.data
				
				if Data then
					local Elements = {}
					
					for LayoutOrder, Entry in Data do
						local CallbackResult = Callback(Entry)
						Elements[`{NestedComponentConfigListPropSignalName}_{LayoutOrder}_{Entry.componentType}`] = ReactModule.createElement(CallbackResult, {
							sduiContext = SduiContext,
							componentConfig = Entry,
							extraLocalProps = { layoutOrder = LayoutOrder },
							debugName = `{p1.debugName}.{NestedComponentConfigListPropSignalName}[{LayoutOrder}]`
						})
					end
					Copy[NestedComponentConfigListPropSignalName] = Elements
				end
			end
		end
	end
	local ComponentDefinition = GetSduiComponentRegistryModule().getComponentDefinition(ComponentType)
	local Component = ComponentDefinition and ComponentDefinition.component or nil
	
	if Component == nil then
		SduiContext.dependencies.logger.reportError(SduiErrorType.NoComponentRegistered, { componentType = ComponentType, name = p1.debugName }, SduiContext.appPage)
		
		return ReactModule.createElement(SduiErrorComponent)
	end
	local PropInterface = ComponentDefinition and ComponentDefinition.propInterface
	
	if PropInterface and not ValidateInterfaceModule(Copy, PropInterface) then
		return nil
	else
		return ReactModule.createElement(Component, Copy)
	end
end

return function(p2)
	-- upvalues: ReactModule (copy), FFlagSduiErrorPaths (copy), useComponentSduiContext (copy), buildWrappedComponent (copy), CompareSduiPropsModule (copy), SignalsModule (copy), TutilsModule (copy), FFlagSduiSignalStateNoStaleRead (copy), UseCurrentSignalStateModule (copy), SignalsReactModule (copy)
	return {
		SduiClientBindingThinWrapper = ReactModule.memo(function(p3)
			-- upvalues: FFlagSduiErrorPaths (upval), useComponentSduiContext (upval), buildWrappedComponent (upval), p2 (copy)
			return buildWrappedComponent(p2, p3, if FFlagSduiErrorPaths then useComponentSduiContext(p3) else p3.sduiContext)
		end, CompareSduiPropsModule),
		SduiDataBindingWrapper = ReactModule.memo(function(p3)
			-- upvalues: FFlagSduiErrorPaths (upval), useComponentSduiContext (upval), ReactModule (upval), SignalsModule (upval), TutilsModule (upval), FFlagSduiSignalStateNoStaleRead (upval), UseCurrentSignalStateModule (upval), SignalsReactModule (upval), buildWrappedComponent (upval), p2 (copy)
			local UseComponentSduiContextResult = if FFlagSduiErrorPaths then useComponentSduiContext(p3) else p3.sduiContext
			local PropSignals = p3.componentConfig.propSignals
			local IsComponentFilteredSignalFunction = p3.componentConfig.isComponentFilteredSignal
			local ExtraLocalPropSignals = p3.extraLocalPropSignals
			local UseMemoResult = ReactModule.useMemo(function()
				-- upvalues: PropSignals (copy), IsComponentFilteredSignalFunction (copy), ExtraLocalPropSignals (copy), SignalsModule (upval), TutilsModule (upval)
				assert(PropSignals or (IsComponentFilteredSignalFunction or ExtraLocalPropSignals), "propSignals, isComponentFilteredSignal, or extraLocalPropSignals must exist")
				
				return SignalsModule.createComputed(function(p4)
					-- upvalues: PropSignals (upval), ExtraLocalPropSignals (upval), IsComponentFilteredSignalFunction (upval)
					local T = {}
					
					if PropSignals then
						for i, PropSignal in PropSignals do
							T[i] = PropSignal(p4)
						end
					end
					if ExtraLocalPropSignals then
						for i1, ExtraLocalPropSignal in ExtraLocalPropSignals do
							T[i1] = { data = ExtraLocalPropSignal(p4) }
						end
					end
					if IsComponentFilteredSignalFunction and IsComponentFilteredSignalFunction(p4).data == true then
						T.__isComponentFiltered = true
					end
					return T
				end, TutilsModule.shallowEqual)
			end, {
				PropSignals,
				IsComponentFilteredSignalFunction,
				ExtraLocalPropSignals,
				p3.componentConfig.componentType
			})
			local UseCurrentSignalStateModuleResult = if FFlagSduiSignalStateNoStaleRead then UseCurrentSignalStateModule(UseMemoResult) else SignalsReactModule.useSignalState(UseMemoResult)
			
			if UseCurrentSignalStateModuleResult.__isComponentFiltered == true then
				return nil
			else
				return buildWrappedComponent(p2, p3, UseComponentSduiContextResult, UseCurrentSignalStateModuleResult)
			end
		end, CompareSduiPropsModule)
	}
end