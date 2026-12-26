-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.8ms ]]

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local FFlagSduiErrorPaths = require(Parent.SharedFlags).FFlagSduiErrorPaths
local LocalizationModule = require(Parent.Localization)
local SduiErrorsModule = require(SduiCoreSystem.SduiErrors)
local AddSduiErrorContextFieldsModule = require(SduiCoreSystem.addSduiErrorContextFields)
local SduiLoggerModule = require(SduiCoreSystem.SduiLogger)
local LocalizationService = game:GetService("LocalizationService")

local function coerceNumericArg(p1) --[[ Line: 32 | Recovered 3 calls inlined by the compiler ]]
	return if type(p1) == "number" then p1 elseif type(p1) == "string" then tonumber(p1) else nil
end

local function tryDateTimeFromIsoString(p1)
	local Success, Result = pcall(function()
		-- upvalues: p1 (copy)
		return DateTime.fromIsoDate(p1)
	end)
	
	return if Success and Result then Result else nil
end

local function resolveDateTimeForFormat(Seconds)
	-- upvalues: resolveDateTimeForFormat (copy), coerceNumericArg (copy)
	if type(Seconds) == "number" then
		return DateTime.fromUnixTimestamp(Seconds)
	elseif type(Seconds) == "string" then
		local CoerceNumericArgResult = coerceNumericArg(Seconds)
		
		if CoerceNumericArgResult == nil then
			local Success, Result = pcall(function()
				-- upvalues: Seconds (copy)
				return DateTime.fromIsoDate(Seconds)
			end)
			
			return if Success and Result then Result else nil
		else
			return DateTime.fromUnixTimestamp(CoerceNumericArgResult)
		end
	elseif type(Seconds) == "table" and Seconds.seconds ~= nil then
		return resolveDateTimeForFormat(Seconds.seconds)
	else
		return nil
	end
end

return {
	applyFormatArgFormatter = function(p1, p2, p3, p4)
		-- upvalues: FFlagSduiErrorPaths (copy), AddSduiErrorContextFieldsModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy), LocalizationModule (copy), LocalizationService (copy), resolveDateTimeForFormat (copy), coerceNumericArg (copy)
		if p2.type == "TYPE_INVALID" or p2.type == nil then
			local Config = { message = "Formatter specified without a type" }
			
			if FFlagSduiErrorPaths then
				AddSduiErrorContextFieldsModule(Config, p4)
			end
			SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, Config, p3)
			
			return nil
		elseif p2.type == "TYPE_NUMBER_ABBREVIATE" then
			local CoerceNumericArgResult = coerceNumericArg(p1)
			
			if CoerceNumericArgResult ~= nil then
				return LocalizationModule.NumberLocalization.abbreviate(CoerceNumericArgResult, LocalizationService.RobloxLocaleId)
			end
			local Data = {
				message = `Formatter TYPE_NUMBER_ABBREVIATE received incompatible type '{typeof(p3)}'`
			}
			
			if FFlagSduiErrorPaths then
				AddSduiErrorContextFieldsModule(Data, p4)
			end
			SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, Data, p3)
			
			return nil
		elseif p2.type == "TYPE_NUMBER_LOCALIZE" then
			local CoerceNumericArgResult = coerceNumericArg(p1)
			
			if CoerceNumericArgResult ~= nil then
				return LocalizationModule.NumberLocalization.localize(CoerceNumericArgResult, LocalizationService.RobloxLocaleId)
			end
			local Data = {
				message = `Formatter TYPE_NUMBER_LOCALIZE received incompatible type '{typeof(p3)}'`
			}
			
			if FFlagSduiErrorPaths then
				AddSduiErrorContextFieldsModule(Data, p4)
			end
			SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, Data, p3)
			
			return nil
		elseif p2.type == "TYPE_DATE_FORMAT" then
			local ResolveDateTimeForFormatResult = resolveDateTimeForFormat(p1)
			
			if ResolveDateTimeForFormatResult ~= nil then
				local Config = p2.config
				
				return ResolveDateTimeForFormatResult:FormatLocalTime(if Config and Config.type == "date_config" and Config.value.pattern and Config.value.pattern ~= "" then Config.value.pattern else "L", LocalizationService.RobloxLocaleId)
			end
			local Data1 = {
				message = `Formatter TYPE_DATE_FORMAT received incompatible type '{typeof(p3)}'`
			}
			
			if FFlagSduiErrorPaths then
				AddSduiErrorContextFieldsModule(Data1, p4)
			end
			SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, Data1, p3)
			
			return nil
		else
			local Data = { message = `Unknown formatter type '{p4.type}'` }
			
			if FFlagSduiErrorPaths then
				AddSduiErrorContextFieldsModule(Data, p4)
			end
			SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, Data, p3)
			
			return nil
		end
	end
}