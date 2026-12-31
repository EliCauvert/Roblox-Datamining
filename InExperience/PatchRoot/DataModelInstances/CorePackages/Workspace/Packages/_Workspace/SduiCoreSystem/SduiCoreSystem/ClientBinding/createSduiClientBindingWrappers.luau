local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local DataStatus = require(Parent.DataHydration).DataHydrationTypes.DataStatus
local FFlagSduiErrorPaths = require(Parent.SharedFlags).FFlagSduiErrorPaths
local FFlagSduiGameTileLoadingPlaceholder = require(Parent.SharedFlags).FFlagSduiGameTileLoadingPlaceholder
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

local t = {}

local function isRequiredPropLoading(PropInterface, p1): boolean
	-- upvalues: DataStatus (copy)
	if not p1 then
		return false
	end
	for i in PropInterface do
		local v1 = p1[i]
		
		if v1 and v1.data == nil and v1.status == DataStatus.NotReady then
			return true
		end
	end
	return false
end

local function useComponentSduiContext(p2)
	-- upvalues: ReactModule (copy), CreateSduiErrorLoggerModule (copy), t (copy)
	local SduiContext = p2.sduiContext
	local ErrorContext = p2.componentConfig.errorContext
	
	return ReactModule.useMemo(function()
		-- upvalues: SduiContext (copy), CreateSduiErrorLoggerModule (upval), ErrorContext (copy), t (upval)
		local Copy = table.clone(SduiContext)
		Copy.dependencies = table.clone(SduiContext.dependencies)
		Copy.dependencies.logger = CreateSduiErrorLoggerModule(SduiContext.dependencies.logger, ErrorContext or t)
		
		return Copy
	end, { SduiContext, ErrorContext })
end

local function buildWrappedComponent(Callback, p2, SduiContext, List)
	-- upvalues: t (copy), ReactModule (copy), GetSduiComponentRegistryModule (copy), SduiErrorType (copy), SduiErrorComponent (copy), ValidateInterfaceModule (copy), FFlagSduiGameTileLoadingPlaceholder (copy), isRequiredPropLoading (copy)
	local ComponentType = p2.componentConfig.componentType
	
	if p2.localAnalyticsData then
		p2.componentConfig.analyticsContext.setLocalAnalyticsData(p2.localAnalyticsData)
	end
	local Copy = if p2.componentConfig.props then table.clone(p2.componentConfig.props) else {}
	local NestedComponentConfigListPropSignalNames = if p2.componentConfig.nestedComponentConfigListPropSignalNames then p2.componentConfig.nestedComponentConfigListPropSignalNames else t
	
	if List then
		for i, value in List do
			if not value.isNestedComponentConfig and not NestedComponentConfigListPropSignalNames[i] then
				Copy[i] = value.data
			end
		end
	end
	if p2.extraLocalProps then
		for i1, extraLocalProp in p2.extraLocalProps do
			Copy[i1] = extraLocalProp
		end
	end
	Copy.componentConfig = p2.componentConfig
	Copy.sduiContext = SduiContext
	Copy.debugName = p2.debugName
	Copy.analyticsContext = p2.componentConfig.analyticsContext
	local v2 = nil
	
	if List then
		for i2, value1 in List do
			if value1.isNestedComponentConfig then
				if v2 == nil then
					v2 = if p2.componentConfig.nestedComponentConfigs then table.clone(p2.componentConfig.nestedComponentConfigs) else {}
				end
				v2[i2] = value1.data
			end
		end
	end
	local V31 = v2 or p2.componentConfig.nestedComponentConfigs
	
	if V31 then
		for i3, ComponentConfig in V31 do
			Copy[i3] = ReactModule.createElement(Callback(ComponentConfig), {
				sduiContext = SduiContext,
				componentConfig = ComponentConfig,
				debugName = `{p2.debugName}.{i3}`
			})
		end
	end
	if List and next(NestedComponentConfigListPropSignalNames) then
		for nestedComponentConfigListPropSignalName in NestedComponentConfigListPropSignalNames do
			local Entry = List[nestedComponentConfigListPropSignalName]
			
			if Entry then
				local Data = Entry.data
				
				if Data then
					local Elements = {}
					
					for LayoutOrder, entry in Data do
						Elements[`{nestedComponentConfigListPropSignalName}_{LayoutOrder}_{entry.componentType}`] = ReactModule.createElement(Callback(entry), {
							sduiContext = SduiContext,
							componentConfig = entry,
							extraLocalProps = { layoutOrder = LayoutOrder },
							debugName = `{p2.debugName}.{nestedComponentConfigListPropSignalName}[{LayoutOrder}]`
						})
					end
					Copy[nestedComponentConfigListPropSignalName] = Elements
				end
			end
		end
	end
	local ComponentDefinition = GetSduiComponentRegistryModule().getComponentDefinition(ComponentType)
	local Component = ComponentDefinition and ComponentDefinition.component or nil
	
	if Component == nil then
		SduiContext.dependencies.logger.reportError(SduiErrorType.NoComponentRegistered, { componentType = ComponentType, name = p2.debugName }, SduiContext.appPage)
		
		return ReactModule.createElement(SduiErrorComponent)
	end
	local PropInterface = ComponentDefinition and ComponentDefinition.propInterface
	
	if not PropInterface or ValidateInterfaceModule(Copy, PropInterface) then
		return ReactModule.createElement(Component, Copy)
	end
	if FFlagSduiGameTileLoadingPlaceholder then
		local LoadingComponent = ComponentDefinition and ComponentDefinition.loadingComponent
		
		if LoadingComponent and isRequiredPropLoading(PropInterface, List) then
			return ReactModule.createElement(LoadingComponent, Copy)
		end
	end
	return nil
end

return function(p3)
	-- upvalues: ReactModule (copy), FFlagSduiErrorPaths (copy), useComponentSduiContext (copy), buildWrappedComponent (copy), CompareSduiPropsModule (copy), SignalsModule (copy), TutilsModule (copy), FFlagSduiSignalStateNoStaleRead (copy), UseCurrentSignalStateModule (copy), SignalsReactModule (copy)
	return {
		SduiClientBindingThinWrapper = ReactModule.memo(function(p4)
			-- upvalues: FFlagSduiErrorPaths (upval), useComponentSduiContext (upval), buildWrappedComponent (upval), p3 (copy)
			return buildWrappedComponent(p3, p4, if FFlagSduiErrorPaths then useComponentSduiContext(p4) else p4.sduiContext)
		end, CompareSduiPropsModule),
		SduiDataBindingWrapper = ReactModule.memo(function(p4)
			-- upvalues: FFlagSduiErrorPaths (upval), useComponentSduiContext (upval), ReactModule (upval), SignalsModule (upval), TutilsModule (upval), FFlagSduiSignalStateNoStaleRead (upval), UseCurrentSignalStateModule (upval), SignalsReactModule (upval), buildWrappedComponent (upval), p3 (copy)
			local UseComponentSduiContextResult = if FFlagSduiErrorPaths then useComponentSduiContext(p4) else p4.sduiContext
			local PropSignals = p4.componentConfig.propSignals
			local IsComponentFilteredSignalFunction = p4.componentConfig.isComponentFilteredSignal
			local ExtraLocalPropSignals = p4.extraLocalPropSignals
			local UseMemoResult = ReactModule.useMemo(function()
				-- upvalues: PropSignals (copy), IsComponentFilteredSignalFunction (copy), ExtraLocalPropSignals (copy), SignalsModule (upval), TutilsModule (upval)
				assert(PropSignals or (IsComponentFilteredSignalFunction or ExtraLocalPropSignals), "propSignals, isComponentFilteredSignal, or extraLocalPropSignals must exist")
				
				return SignalsModule.createComputed(function(p5)
					-- upvalues: PropSignals (upval), ExtraLocalPropSignals (upval), IsComponentFilteredSignalFunction (upval)
					local t = {}
					
					if PropSignals then
						for i, propSignal in PropSignals do
							t[i] = propSignal(p5)
						end
					end
					if ExtraLocalPropSignals then
						for i1, extraLocalPropSignal in ExtraLocalPropSignals do
							t[i1] = { data = extraLocalPropSignal(p5) }
						end
					end
					if IsComponentFilteredSignalFunction and IsComponentFilteredSignalFunction(p5).data == true then
						t.__isComponentFiltered = true
					end
					return t
				end, TutilsModule.shallowEqual)
			end, {
				PropSignals,
				IsComponentFilteredSignalFunction,
				ExtraLocalPropSignals,
				p4.componentConfig.componentType
			})
			local UseCurrentSignalStateModuleResult = if FFlagSduiSignalStateNoStaleRead then UseCurrentSignalStateModule(UseMemoResult) else SignalsReactModule.useSignalState(UseMemoResult)
			
			return if UseCurrentSignalStateModuleResult.__isComponentFiltered == true then nil else buildWrappedComponent(p3, p4, UseComponentSduiContextResult, UseCurrentSignalStateModuleResult)
		end, CompareSduiPropsModule)
	}
end