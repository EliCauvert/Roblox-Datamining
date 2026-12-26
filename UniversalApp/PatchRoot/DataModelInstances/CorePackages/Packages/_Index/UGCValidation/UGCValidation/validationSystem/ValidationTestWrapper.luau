-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.8ms ]]

local Parent = script.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ValidationModuleLoaderModule = require(Parent.validationSystem.ValidationModuleLoader)
local FetchAllDesiredDataModule = require(Parent.validationSystem.dataFetchModules.FetchAllDesiredData)
local ValidationReporterModule = require(Parent.validationSystem.ValidationReporter)
local GetFFlagDebugUGCValidationPrintNewStructureResultsModule = require(Parent.flags.getFFlagDebugUGCValidationPrintNewStructureResults)
local GetFFlagUGCValidationFetchErrorMethodModule = require(Parent.flags.getFFlagUGCValidationFetchErrorMethod)
local ValidationConstantsModule = require(Parent.validationSystem.ValidationConstants)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local TelemetryService = game:GetService("TelemetryService")
game:DefineFastInt("SingleValidationTelemetryThrottleHundrethsPercent", 10000)
local Data = {
	eventName = "UgcSingleValidationFinished",
	description = "Report single ugc validation result to EventIngest backend.",
	links = "https://create.roblox.com/docs/art/validation-errors",
	backends = { "EventIngest" },
	throttlingPercentage = game:GetFastInt("SingleValidationTelemetryThrottleHundrethsPercent"),
	lastUpdated = { 25, 9, 24 }
}

local function reportSingleResult(ValidationEnum, p1, Status, Additional_info, DurationMs)
	-- upvalues: TelemetryService (copy), Data (copy)
	TelemetryService:LogEvent(Data, {
		customFields = {
			validationJobId = p1.jobId,
			validationSource = p1.consumerConfig.source,
			validationEnum = ValidationEnum,
			status = Status,
			durationMs = DurationMs,
			additional_info = Additional_info
		}
	})
end

local function getMissingData(p1, ConditionalData)
	-- upvalues: FetchAllDesiredDataModule (copy)
	local List = {}
	
	for _, Value in ConditionalData do
		if p1[Value] == nil or p1[Value] == FetchAllDesiredDataModule.DATA_FETCH_FAILURE then
			table.insert(List, Value)
		end
	end
	return List
end

local function complete(ValidationEnum, p2, NewResult) --[[ Line: 72 | Recovered 7 calls inlined by the compiler ]]
	-- upvalues: reportSingleResult (copy)
	local CompleteResult = NewResult:complete()
	reportSingleResult(ValidationEnum, p2, CompleteResult.status, CompleteResult.telemetryContext, CompleteResult.duration)
	
	return CompleteResult
end

return function(p2, p3, p4)
	-- upvalues: ValidationModuleLoaderModule (copy), ValidationReporterModule (copy), ValidationEnumsModule (copy), reportSingleResult (copy), getMissingData (copy), ValidationConstantsModule (copy), ErrorSourceStringsModule (copy), GetFFlagUGCValidationFetchErrorMethodModule (copy), GetFFlagDebugUGCValidationPrintNewStructureResultsModule (copy), complete (copy)
	local ValidationModule = ValidationModuleLoaderModule.getValidationModule(p2)
	local NewValidationReporter = ValidationReporterModule.new(p2, p3)
	
	for _, PrereqTest in ValidationModule.prereqTests do
		if p4[PrereqTest] ~= ValidationEnumsModule.Status.PASS then
			return complete(p2, p3, NewValidationReporter)
		end
	end
	local MissingData = getMissingData(p3, ValidationModule.requiredData)
	
	if #MissingData > 0 then
		NewValidationReporter:err(`Missing required data: {table.concat(MissingData, ", ")}`)
		
		return complete(p2, p3, NewValidationReporter)
	end
	if ValidationModule.isAssetQualityModule then
		local AqsSummary = p3.aqsSummaryData[p2]
		
		if AqsSummary and AqsSummary.Error then
			local Enabled = false
			
			for _, Value in AqsSummary.Error do
				if ValidationModule.knownAqsUserErrors[Value] ~= nil then
					NewValidationReporter:fail(ValidationModule.knownAqsUserErrors[Value])
					continue
				end
				if table.find(ValidationConstantsModule.AQSInternalErrorEnum, Value) == nil or Enabled ~= false then
					NewValidationReporter:err(`Unexpected error enum {Value}`)
					
					return complete(p2, p3, NewValidationReporter)
				end
				NewValidationReporter:fail(ErrorSourceStringsModule.Keys.AQSInternalError)
				Enabled = true
			end
			return complete(p2, p3, NewValidationReporter)
		end
	end
	NewValidationReporter:begin()
	
	if #getMissingData(p3, ValidationModule.conditionalData) > 0 then
		return complete(p2, p3, NewValidationReporter)
	end
	local Success, Result = pcall(function()
		-- upvalues: ValidationModule (copy), NewValidationReporter (copy), p3 (copy)
		ValidationModule.run(NewValidationReporter, p3)
	end)
	
	if not Success then
		if type(Result) == "table" and Result.__forceError then
			error(Result.message, 0)
		end
		if GetFFlagUGCValidationFetchErrorMethodModule() and type(Result) == "table" and Result.__fetchError then
			local Inverted: boolean = ValidationModule.shadowFlag() and not ValidationModule.fflag()
			
			if p3.consumerConfig.consumerEnv == ValidationEnumsModule.ConsumerEnv.Backend and not Inverted then
				error(Result.message, 0)
			end
			NewValidationReporter:err(Result.message)
			
			return complete(p2, p3, NewValidationReporter)
		else
			if GetFFlagDebugUGCValidationPrintNewStructureResultsModule() then
				print("Validation error:", Result)
				print("As this is in debug mode, we will re-call the function for a full error trace: ")
				ValidationModule.run(NewValidationReporter, p3)
			end
			NewValidationReporter:err(Result)
		end
	end
	return complete(p2, p3, NewValidationReporter)
end