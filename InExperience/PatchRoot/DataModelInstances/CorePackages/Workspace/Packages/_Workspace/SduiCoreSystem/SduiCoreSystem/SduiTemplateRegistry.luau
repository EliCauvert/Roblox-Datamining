-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.3ms ]]

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local CryoModule = require(Parent.Cryo)
local TutilsModule = require(Parent.tutils)
local _ = require(SduiCoreSystem.SduiBuilderTypes)
local SduiConfigTypesModule = require(SduiCoreSystem.SduiConfigTypes)
local SduiErrorsModule = require(SduiCoreSystem.SduiErrors)
local ValidateInterfaceModule = require(SduiCoreSystem.validateInterface)
local SduiTemplateInterface = SduiConfigTypesModule.SduiTemplateInterface
local T = {}

local function deepJoinArrays(Children, Children1) --[[ Line: 26 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: TutilsModule (copy)
	local List = Children1 or {}
	
	for _, Value in TutilsModule.deepCopy(Children) do
		table.insert(List, Value)
	end
	return List
end

local function deepJoin(Props, Props1)
	-- upvalues: T (copy), TutilsModule (copy), deepJoin (copy)
	if not Props then
		return Props1
	end
	local DeepCopyResult = TutilsModule.deepCopy(Props)
	
	for i, Value in Props1 or T do
		if typeof(Value) == "table" then
			DeepCopyResult[i] = deepJoin(DeepCopyResult[i], Value)
		else
			DeepCopyResult[i] = Value
		end
	end
	return DeepCopyResult
end

local Module = {}
Module.__index = Module

function Module.new(p1)
	-- upvalues: Module (copy)
	local Data = { _registeredTemplates = p1 or {} }
	setmetatable(Data, Module)
	
	return Data
end

function Module:getTemplate(p1)
	return self._registeredTemplates[p1]
end

function Module:shouldResolveTemplate(p1): boolean
	return p1.templateKey ~= nil and p1.templateKey ~= "NONE"
end

function Module:resolveTemplateForConfig(RegisteredTemplate, p1, p2): boolean
	-- upvalues: SduiErrorsModule (copy), ValidateInterfaceModule (copy), SduiTemplateInterface (copy), Module (copy), CryoModule (copy), T (copy), deepJoin (copy), TutilsModule (copy), deepJoinArrays (copy)
	local TemplateKey = RegisteredTemplate.templateKey
	
	if not TemplateKey or TemplateKey == "NONE" then
		return true
	end
	assert(TemplateKey, "templateKey must exist")
	local p3 = p2 or {}
	assert(p3, "seen exists")
	
	if p3[RegisteredTemplate] then
		p1.dependencies.logger.reportError(SduiErrorsModule.SduiErrorType.DetectedCycleInTemplates, {
			componentType = RegisteredTemplate.componentType,
			value = TemplateKey,
			message = `Found cycle in template with key {TemplateKey}`
		}, p1.appPage)
		RegisteredTemplate.templateKey = "NONE"
		
		return false
	end
	p3[RegisteredTemplate] = true
	local RegisteredTemplate1 = self._registeredTemplates[TemplateKey]
	
	if RegisteredTemplate1 == nil then
		p1.dependencies.logger.reportError(SduiErrorsModule.SduiErrorType.FailedToFindTemplate, {
			componentType = RegisteredTemplate.componentType,
			value = TemplateKey,
			message = `Failed to find template for key {TemplateKey}`
		}, p1.appPage)
		RegisteredTemplate.templateKey = "NONE"
		
		return false
	end
	assert(RegisteredTemplate1, "template exists")
	local ValidateInterfaceModuleResult, ValidateInterfaceModuleResult2 = ValidateInterfaceModule(RegisteredTemplate1, SduiTemplateInterface, false)
	
	if not ValidateInterfaceModuleResult then
		p1.dependencies.logger.reportError(SduiErrorsModule.SduiErrorType.InvalidComponentConfig, {
			message = `Invalid Template for templateKey {TemplateKey}. err: {ValidateInterfaceModuleResult2}`,
			componentType = RegisteredTemplate.componentType or RegisteredTemplate1.componentType,
			name = TemplateKey
		}, p1.appPage)
	end
	Module.resolveTemplateForConfig(self, RegisteredTemplate1, p1, p3)
	RegisteredTemplate.templateKey = "NONE"
	
	if not RegisteredTemplate.componentType then
		RegisteredTemplate.componentType = RegisteredTemplate1.componentType
	elseif RegisteredTemplate.componentType and RegisteredTemplate1.componentType and RegisteredTemplate.componentType ~= RegisteredTemplate1.componentType then
		p1.dependencies.logger.reportError(SduiErrorsModule.SduiErrorType.ComponentTypeMismatchWithTemplate, {
			componentType = RegisteredTemplate.componentType,
			value = TemplateKey,
			message = `Mismatch in componentType for template {TemplateKey}. Component {RegisteredTemplate.componentType} and template {RegisteredTemplate1.componentType}`
		}, p1.appPage)
		
		return false
	end
	if RegisteredTemplate1.analyticsData then
		RegisteredTemplate.analyticsData = CryoModule.Dictionary.join(RegisteredTemplate1.analyticsData, RegisteredTemplate.analyticsData or T)
	end
	if RegisteredTemplate1.props then
		local Success, Result = pcall(function()
			-- upvalues: deepJoin (upval), RegisteredTemplate1 (copy), RegisteredTemplate (copy)
			return (deepJoin(RegisteredTemplate1.props, RegisteredTemplate.props))
		end)
		
		if Success then
			RegisteredTemplate.props = Result
		else
			p1.dependencies.logger.reportError(SduiErrorsModule.SduiErrorType.FailedToJoinTemplateProps, {
				componentType = RegisteredTemplate.componentType,
				value = TemplateKey,
				message = Result
			}, p1.appPage)
		end
	end
	if RegisteredTemplate1.children then
		RegisteredTemplate.children = deepJoinArrays(RegisteredTemplate1.children, RegisteredTemplate.children)
	end
	if RegisteredTemplate1.conditionalProps then
		RegisteredTemplate.conditionalProps = deepJoinArrays(RegisteredTemplate1.conditionalProps, RegisteredTemplate.conditionalProps)
	end
	return true
end

return Module