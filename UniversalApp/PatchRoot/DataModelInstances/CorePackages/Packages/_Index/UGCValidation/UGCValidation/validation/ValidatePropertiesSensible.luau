-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent
local AnalyticsModule = require(Parent.Analytics)
local Util = Parent.util
local FailureReasonsAccumulatorModule = require(Util.FailureReasonsAccumulator)
local _ = require(Util.Types)
local GetFIntUGCValidateMaxHSRDataLenModule = require(Parent.flags.getFIntUGCValidateMaxHSRDataLen)
local GetEngineFeatureEngineUGCValidatePropertiesSensibleModule = require(Parent.flags.getEngineFeatureEngineUGCValidatePropertiesSensible)
local Data = nil

local function createPropertyLengthRestrictions() --[[ Line: 23 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Data (ref), GetFIntUGCValidateMaxHSRDataLenModule (copy)
	if not Data then
		Data = {
			HiddenSurfaceRemovalAsset = { HSRData = GetFIntUGCValidateMaxHSRDataLenModule() }
		}
	end
end

local function validateIndividual(Object)
	-- upvalues: UGCValidationService (copy), Data (ref)
	local ValidatePropertiesSensibleResult, ValidatePropertiesSensibleResult2 = UGCValidationService:ValidatePropertiesSensible(Object, Data[Object.ClassName])
	
	if ValidatePropertiesSensibleResult then
		return true
	else
		return false, {
			string.format("%s %s has invalid properties: %s. These properties may be numeric values with NaNs or Infs, or strings/BinaryStrings longer than the max number of characters.", Object.ClassName, Object:GetFullName(), table.concat(ValidatePropertiesSensibleResult2, ", "))
		}
	end
end

return {
	resetPropertyLengthRestrictions = function()
		-- upvalues: Data (ref)
		Data = nil
	end,
	validate = function(Object, p1)
		-- upvalues: GetEngineFeatureEngineUGCValidatePropertiesSensibleModule (copy), Data (ref), GetFIntUGCValidateMaxHSRDataLenModule (copy), FailureReasonsAccumulatorModule (copy), validateIndividual (copy), AnalyticsModule (copy), createPropertyLengthRestrictions (copy)
		if not GetEngineFeatureEngineUGCValidatePropertiesSensibleModule() then
			return true
		end
		local CurrentTime = tick()
		createPropertyLengthRestrictions()
		local NewFailureReasonsAccumulator = FailureReasonsAccumulatorModule.new()
		local Descendants = Object:GetDescendants()
		table.insert(Descendants, Object)
		
		for _, Descendant in Descendants do
			NewFailureReasonsAccumulator:updateReasons(validateIndividual(Descendant))
		end
		if not NewFailureReasonsAccumulator:getFinalResults() then
			AnalyticsModule.reportFailure(AnalyticsModule.ErrorType.validatePropertiesSensible_IncorrectPropertiesFound, nil, p1)
		end
		AnalyticsModule.recordScriptTime(script.Name, CurrentTime, p1)
		
		return NewFailureReasonsAccumulator:getFinalResults()
	end
}