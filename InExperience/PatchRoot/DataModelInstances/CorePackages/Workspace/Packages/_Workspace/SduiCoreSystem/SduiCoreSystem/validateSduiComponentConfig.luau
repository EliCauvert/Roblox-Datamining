-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local SduiComponentTypeModule = require(SduiCoreSystem.SduiComponentType)
local SduiConfigTypesModule = require(SduiCoreSystem.SduiConfigTypes)
local SduiErrorType = require(SduiCoreSystem.SduiErrors).SduiErrorType
local UiComponentInterface = SduiConfigTypesModule.UiComponentInterface
local ValidateInterfaceModule = require(SduiCoreSystem.validateInterface)

return function(p1, p2)
	-- upvalues: SduiErrorType (copy), ValidateInterfaceModule (copy), UiComponentInterface (copy), SduiComponentTypeModule (copy)
	if p1 == nil then
		return false, { errorType = SduiErrorType.NilComponentConfig }
	end
	assert(p1, "componentConfig must exist")
	local ValidateInterfaceModuleResult, ValidateInterfaceModuleResult2 = ValidateInterfaceModule(p1, UiComponentInterface, p2)
	
	if not ValidateInterfaceModuleResult then
		return false, {
			errorType = SduiErrorType.InvalidComponentConfig,
			message = ValidateInterfaceModuleResult2
		}
	elseif SduiComponentTypeModule[p1.componentType] ~= nil then
		return true
	else
		return false, { errorType = SduiErrorType.ComponentTypeNotRecognized }
	end
end