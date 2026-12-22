local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local SduiErrorsModule = require(SduiBuilder.SduiErrors)
local AddSduiErrorContextFieldsModule = require(SduiBuilder.addSduiErrorContextFields)
local SduiLoggerModule = require(SduiBuilder.SduiLogger)
local LocalizationService = game:GetService("LocalizationService")

local function _(p1)
	return if type(p1) == "number" then p1 elseif type(p1) == "string" then tonumber(p1) else nil
end

local _ = function(p1)
	local Success, Result = pcall(function()
		-- upvalues: p1 (copy)
		return DateTime.fromIsoDate(p1)
	end)
	
	return if Success and Result then Result else nil
end

local function resolveDateTimeForFormat(Seconds)
	-- upvalues: resolveDateTimeForFormat (copy)
	if type(Seconds) == "number" then
		return DateTime.fromUnixTimestamp(Seconds)
	end
	if type(Seconds) == "string" then
		local Seconds1 = if type(Seconds) == "number" then Seconds elseif type(Seconds) == "string" then tonumber(Seconds) else nil
		
		if Seconds1 == nil then
			local Success, Result = pcall(function()
				-- upvalues: Seconds (copy)
				return DateTime.fromIsoDate(Seconds)
			end)
			
			return if Success and Result then Result else nil
		else
			return DateTime.fromUnixTimestamp(Seconds1)
		end
	else
		if type(Seconds) == "table" then
			local Seconds2 = Seconds.seconds
			
			if Seconds2 ~= nil then
				return resolveDateTimeForFormat(Seconds2)
			end
		end
		return nil
	end
end

return {
	applyFormatArgumentFormatter = function(p1, p2, p3, p4)
		-- upvalues: Parent (copy), AddSduiErrorContextFieldsModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy), LocalizationService (copy), resolveDateTimeForFormat (copy)
		local NumberLocalizationModule = require(Parent.Localization.NumberLocalization)
		
		if p2.type == "TYPE_INVALID" or p2.type == nil then
			local config = { message = "Formatter specified without a type" }
			AddSduiErrorContextFieldsModule(config, p4)
			SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, config, p3)
			
			return nil
		elseif p2.type == "TYPE_NUMBER_ABBREVIATE" then
			local Number = if type(p1) == "number" then p1 elseif type(p1) == "string" then tonumber(p1) else nil
			
			if Number == nil then
				local config = {
					message = `Formatter TYPE_NUMBER_ABBREVIATE received incompatible type '{typeof(p3)}'`
				}
				AddSduiErrorContextFieldsModule(config, p4)
				SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, config, p3)
				
				return nil
			else
				return NumberLocalizationModule.abbreviate(Number, LocalizationService.RobloxLocaleId)
			end
		elseif p2.type == "TYPE_NUMBER_LOCALIZE" then
			local Number = if type(p1) == "number" then p1 elseif type(p1) == "string" then tonumber(p1) else nil
			
			if Number == nil then
				local config = {
					message = `Formatter TYPE_NUMBER_LOCALIZE received incompatible type '{typeof(p3)}'`
				}
				AddSduiErrorContextFieldsModule(config, p4)
				SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, config, p3)
				
				return nil
			else
				return NumberLocalizationModule.localize(Number, LocalizationService.RobloxLocaleId)
			end
		elseif p2.type ~= "TYPE_DATE_FORMAT" then
			local config = { message = `Unknown formatter type '{p4.type}'` }
			AddSduiErrorContextFieldsModule(config, p4)
			SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, config, p3)
			
			return nil
		else
			local ResolveDateTimeForFormatResult = resolveDateTimeForFormat(p1)
			
			if ResolveDateTimeForFormatResult == nil then
				local config = {
					message = `Formatter TYPE_DATE_FORMAT received incompatible type '{typeof(p3)}'`
				}
				AddSduiErrorContextFieldsModule(config, p4)
				SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, config, p3)
				
				return nil
			else
				local Config = p2.config
				
				return ResolveDateTimeForFormatResult:FormatLocalTime(if Config and Config.type == "date_config" and Config.value.pattern and Config.value.pattern ~= "" then Config.value.pattern else "L", LocalizationService.RobloxLocaleId)
			end
		end
	end
}