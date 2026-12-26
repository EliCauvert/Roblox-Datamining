-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local IAPExperience = script:FindFirstAncestor("IAPExperience")
local Parent = IAPExperience.Parent
local GetEconomicRestrictionLocalizedLabelModule = require(IAPExperience.Utility.EconomicRestriction.getEconomicRestrictionLocalizedLabel)
local Default = require(Parent.LoggingProtocol).default
local EconomicRestrictionsPromptShownCounter = require(IAPExperience.Generic.Events.PurchaseErrorPromptCounter).EconomicRestrictionsPromptShownCounter
local LoggerModule = require(IAPExperience.Utility.logger)
local GetAppContextModule = require(IAPExperience.Utility.getAppContext)

return function(p1, p2, p3)
	-- upvalues: Default (copy), EconomicRestrictionsPromptShownCounter (copy), GetAppContextModule (copy), LoggerModule (copy), GetEconomicRestrictionLocalizedLabelModule (copy)
	local TimeoutMinutes = p2.timeoutMinutes or (p2.expirationTimeInMinutes or p2.ExpirationTimeInMinutes)
	local ViolationType = p2.violationType or (p2.failureReason or p2.FailureReason)
	Default:logRobloxTelemetryCounter(EconomicRestrictionsPromptShownCounter, 1, {
		violationType = tostring(ViolationType),
		appContext = GetAppContextModule()
	})
	
	if not TimeoutMinutes or not ViolationType then
		LoggerModule.error({
			error = "Timeout and violationType is required for economic restriction text. Showing unknown error.",
			timeoutMinutes = TimeoutMinutes,
			violationType = ViolationType
		})
		
		return p1.unknownText
	end
	local EconomicRestrictionLocalizedLabelModule = GetEconomicRestrictionLocalizedLabelModule(p1, ViolationType)
	local CeiledTimeoutMinutes = math.ceil(TimeoutMinutes / 60)
	
	if CeiledTimeoutMinutes >= 24 then
		return (if p3 then p1.economicRestrictionBaseTextDaysGeneral else p1.economicRestrictionBaseTextDays):gsub("{day}", (tostring((math.ceil(CeiledTimeoutMinutes / 24))))):gsub("{violation}", EconomicRestrictionLocalizedLabelModule)
	else
		return (if p3 then p1.economicRestrictionBaseTextHoursGeneral else p1.economicRestrictionBaseTextHours):gsub("{hour}", (tostring(CeiledTimeoutMinutes))):gsub("{violation}", EconomicRestrictionLocalizedLabelModule)
	end
end