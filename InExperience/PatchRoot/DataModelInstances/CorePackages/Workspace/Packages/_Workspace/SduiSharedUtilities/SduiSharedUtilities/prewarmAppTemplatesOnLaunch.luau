-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SharedFlagsModule = require(Parent.SharedFlags)
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local SduiErrors = SduiCoreSystemModule.SduiErrors
local SduiLogger = SduiCoreSystemModule.SduiLogger
local SduiParseHelpers = SduiCoreSystemModule.SduiParseHelpers
local SduiLoadTimerModule = require(SduiSharedUtilities.SduiLoadTimer)
local FetchSduiTemplatesModule = require(SduiSharedUtilities.fetchSduiTemplates)

local function makePrewarmTimerKey(ExperienceDetail): string --[[ Line: 23 | Recovered 1 call inlined by the compiler ]]
	return `{ExperienceDetail}Prewarm`
end

local List = {
	{
		surfaceKeys = { AppPage.ExperienceDetail },
		timerKey = makePrewarmTimerKey(AppPage.ExperienceDetail),
		isEnabled = function()
			-- upvalues: SharedFlagsModule (copy)
			return SharedFlagsModule.FFlagSduiEdpTemplatePrewarm
		end
	}
}

local function prewarmSurface(p1)
	-- upvalues: SduiLoadTimerModule (copy), FetchSduiTemplatesModule (copy), SduiLogger (copy), SduiErrors (copy), SduiParseHelpers (copy)
	local LoadTimer = SduiLoadTimerModule.createLoadTimer(p1.timerKey)
	LoadTimer.start("preload")
	local SduiTemplatesModule = FetchSduiTemplatesModule({ surfaceKeys = p1.surfaceKeys, loadTimer = LoadTimer })
	local Joined = table.concat(p1.surfaceKeys, ",")
	SduiTemplatesModule:catch(function(Err)
		-- upvalues: SduiLogger (upval), SduiErrors (upval), SduiParseHelpers (upval), Joined (copy)
		SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToPrewarmTemplates, {
			message = SduiParseHelpers.stringifyValue(Err),
			name = Joined
		}, Joined)
	end)
	
	return SduiTemplatesModule
end

return function()
	-- upvalues: List (copy), prewarmSurface (copy)
	local List1 = {}
	
	for _, Value in List do
		if Value.isEnabled() then
			table.insert(List1, (prewarmSurface(Value)))
		end
	end
	return List1
end