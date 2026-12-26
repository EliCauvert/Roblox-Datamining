-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local WhatsNew = script:FindFirstAncestor("WhatsNew")
local Parent = WhatsNew.Parent
local EnumsModule = require(WhatsNew.Enums)
local _ = require(WhatsNew.Types)
local Localization = require(Parent.InExperienceLocales).Localization
local _ = require(script.Parent.ScopeActions)
local ValidateRegistryModule = require(script.Parent.validateRegistry)
local BuildTourTipsModule = require(script.Parent.buildTourTips)
local LocalizationService = game:GetService("LocalizationService")

local function collectScreenScopeIds(ScopeTours)
	local List = {}
	
	for i, ScopeTour in ScopeTours do
		if ScopeTour.parentScopeId == nil then
			table.insert(List, i)
		end
	end
	table.sort(List)
	
	return List
end

local function getRegistryEntries(p1, TourType) --[[ Line: 37 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: EnumsModule (copy)
	return if TourType == EnumsModule.TourType.WhatsNew then p1.whatsNew else p1.onboarding
end

local function assertValidationPassed(p1, p2)
	-- upvalues: ValidateRegistryModule (copy)
	local ValidateRegistryModuleResult = ValidateRegistryModule(p1, { scopeActions = if p2 then p2.scopeActions else nil })
	assert(#ValidateRegistryModuleResult.errors == 0, `loadWhatsNewRegistry validation failed: {table.concat(ValidateRegistryModuleResult.errors, "; ")}`)
end

local function localizeOptional(p1, p2)
	if p2 == nil or p2 == "" then
		return p2
	else
		return p1:Format(p2)
	end
end

local function localizeRegistry(UpdatesModule)
	-- upvalues: Localization (copy), LocalizationService (copy)
	local NewLocalization = Localization.new(LocalizationService.RobloxLocaleId)
	local ScopeTours = {}
	
	for i, ScopeTour in UpdatesModule.scopeTours do
		local Copy = table.clone(ScopeTour)
		local OnboardingTitle = ScopeTour.onboardingTitle
		Copy.onboardingTitle = if OnboardingTitle == nil or OnboardingTitle == "" then OnboardingTitle else NewLocalization:Format(OnboardingTitle)
		local OnboardingText = ScopeTour.onboardingText
		Copy.onboardingText = if OnboardingText == nil or OnboardingText == "" then OnboardingText else NewLocalization:Format(OnboardingText)
		local UpdatesTitle = ScopeTour.updatesTitle
		Copy.updatesTitle = if UpdatesTitle == nil or UpdatesTitle == "" then UpdatesTitle else NewLocalization:Format(UpdatesTitle)
		local UpdatesText = ScopeTour.updatesText
		Copy.updatesText = if UpdatesText == nil or UpdatesText == "" then UpdatesText else NewLocalization:Format(UpdatesText)
		ScopeTours[i] = Copy
	end
	local function localizeEntries(Onboarding)
		-- upvalues: NewLocalization (copy)
		local T = {}
		
		for i, Value in Onboarding do
			local Copy = table.clone(Value)
			Copy.title = NewLocalization:Format(Value.title)
			Copy.text = NewLocalization:Format(Value.text)
			T[i] = Copy
		end
		return T
	end
	
	return {
		constants = UpdatesModule.constants,
		scopeTours = ScopeTours,
		whatsNew = localizeEntries(UpdatesModule.whatsNew),
		onboarding = localizeEntries(UpdatesModule.onboarding)
	}
end

local function loadWhatsNewRegistry(p1, p2, p3)
	-- upvalues: assertValidationPassed (copy), collectScreenScopeIds (copy), EnumsModule (copy), BuildTourTipsModule (copy), getRegistryEntries (copy)
	assertValidationPassed(p1, p3 or {})
	local T = {}
	
	for _, ScreenScopeId in collectScreenScopeIds(p1.scopeTours) do
		for _, TourType in EnumsModule.TourTypeList do
			local TourTipsModule = BuildTourTipsModule(p1, p2, ScreenScopeId, TourType, getRegistryEntries(p1, TourType), nil)
			T[`{ScreenScopeId}:{TourType}`] = {
				screenScopeId = ScreenScopeId,
				tourType = TourType,
				scopeTree = TourTipsModule.scope,
				globalTotalSteps = TourTipsModule.globalTotalSteps,
				truncated = TourTipsModule.truncated
			}
		end
	end
	return T
end

return {
	loadWhatsNewRegistry = loadWhatsNewRegistry,
	loadBundledRegistry = function(p4, p5)
		-- upvalues: loadWhatsNewRegistry (copy), localizeRegistry (copy)
		return (loadWhatsNewRegistry(localizeRegistry((require(script.Parent.Updates))), p4, p5))
	end,
	makeRootTourKey = function(p4, p5): string
		return `{p4}:{p5}`
	end
}