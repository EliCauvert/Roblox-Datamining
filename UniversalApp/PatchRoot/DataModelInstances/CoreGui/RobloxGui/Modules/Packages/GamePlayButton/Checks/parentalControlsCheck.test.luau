local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
local Parent = GamePlayButton.Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local PromiseModule = require(Parent.Promise)
local GamePlayButtonTelemetryModule = require(script.Parent.Parent.Generated.GamePlayButtonTelemetry)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEach = JestGlobalsModule.afterEach
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local SelfUpdateSetting = nil
local v1 = nil
Jest.mock(GamePlayButton.Generated.GamePlayButtonRequests, function()
	-- upvalues: SelfUpdateSetting (ref), PromiseModule (copy)
	return {
		GetUserSettingsAndOptions = function()
			-- upvalues: SelfUpdateSetting (upval), PromiseModule (upval)
			return if SelfUpdateSetting == nil then PromiseModule.reject("offline") else PromiseModule.resolve(SelfUpdateSetting)
		end
	}
end)
Jest.mock(GamePlayButton.playButtonData, function()
	-- upvalues: v1 (ref)
	return {
		contentMaturity = function()
			-- upvalues: v1 (upval)
			return v1
		end
	}
end)
local Flag = false
local GetServiceFunction = game.GetService
BeforeAllFunction(function()
	-- upvalues: Jest (copy), Flag (ref), GetServiceFunction (copy)
	Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
		-- upvalues: Flag (upval), GetServiceFunction (upval)
		return if p1 == "RunService" then {
			IsStudio = function()
				-- upvalues: Flag (upval)
				return Flag
			end
		} else GetServiceFunction(game, p1)
	end)
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)
local ParentalControlsCheckModule = require(script.Parent.parentalControlsCheck)
local Callback = FakeRuntimeHostsModule(AfterEach)
local config = {
	universeId = "1",
	state = "Playable",
	eventContext = "PlayButton",
	source = "button"
}
local config1 = {
	playabilityStatus = "ContextualPlayabilityAgeRecommendationParentalControls",
	pageName = "Charts"
}

local function withOption(Requirement)
	return {
		contentAgeRestriction = {
			currentValue = "NinePlus",
			options = {
				{
					option = { optionValue = "SeventeenPlus" },
					requirement = Requirement
				}
			}
		}
	}
end

local function install(p1, p2, p3)
	-- upvalues: DefaultHostFlagsModule (copy), Callback (copy)
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FStringLuaAppUpsellMaturityRatingToSettingMapping = "mild=NinePlus,restricted=SeventeenPlus"
	local P4 = p2 or {}
	for i, value in P4 do
		DefaultHostFlagsModuleResult[i] = value
	end
	local Policies = { shouldShowVpcPlayButtonUpsells = true }
	local P3 = p1 or {}
	for i1, value1 in P3 do
		Policies[i1] = value1
	end
	local P5 = p3 or {}
	for _, value2 in P5 do
		Policies[value2] = nil
	end
	return Callback({
		policies = Policies,
		flags = DefaultHostFlagsModuleResult
	})
end

local function calls(p4, Method)
	local List = {}
	
	for _, call in p4.calls do
		if call.method == Method then
			table.insert(List, call)
		end
	end
	return List
end

local function upsellNames(p5)
	-- upvalues: GamePlayButtonTelemetryModule (copy)
	local List = {}
	
	for _, value in p5.recorded.telemetry do
		if value.config.eventName == GamePlayButtonTelemetryModule.eventNames.unlockPlayIntent then
			table.insert(List, value.data.customFields.upsellName)
		end
	end
	return List
end

local function _(p6)
	local EventNames = {}
	
	for _, value in p6.recorded.telemetry do
		table.insert(EventNames, value.config.eventName)
	end
	return EventNames
end

local function run()
	-- upvalues: ParentalControlsCheckModule (copy), config (copy), config1 (copy)
	return ParentalControlsCheckModule.runParentalControls(config, config1, nil):expect()
end

DescribeFunction("parentalControlsCheck", function()
	-- upvalues: ItFunction (copy), SelfUpdateSetting (ref), withOption (copy), v1 (ref), install (copy), ExpectFunction (copy), run (copy), upsellNames (copy), calls (copy), GamePlayButtonTelemetryModule (copy), config (copy), Flag (ref), Jest (copy), Parent (copy), PromiseModule (copy), ParentalControlsCheckModule (copy), config1 (copy)
	ItFunction("SHOULD send GameLaunch and continue with the policy off or a failed settings request", function()
		-- upvalues: SelfUpdateSetting (upval), withOption (upval), v1 (upval), install (upval), ExpectFunction (upval), run (upval), upsellNames (upval), calls (upval)
		SelfUpdateSetting = withOption("SelfUpdateSetting")
		v1 = "restricted"
		local InstallResult = install({ shouldShowVpcPlayButtonUpsells = false })
		ExpectFunction(run()).toBe("continue")
		ExpectFunction((upsellNames(InstallResult))).toEqual({ "GameLaunch" })
		ExpectFunction(#calls(InstallResult, "showDialog")).toBe(0)
		SelfUpdateSetting = nil
		local InstallResult1 = install()
		ExpectFunction(run()).toBe("continue")
		ExpectFunction((upsellNames(InstallResult1))).toEqual({ "GameLaunch" })
	end)
	ItFunction("policy default: shouldShowVpcPlayButtonUpsells (unset is off)", function()
		-- upvalues: SelfUpdateSetting (upval), withOption (upval), v1 (upval), install (upval), ExpectFunction (upval), run (upval), upsellNames (upval), calls (upval)
		SelfUpdateSetting = withOption("SelfUpdateSetting")
		v1 = "restricted"
		local InstallResult = install(nil, nil, { "shouldShowVpcPlayButtonUpsells" })
		ExpectFunction(run()).toBe("continue")
		ExpectFunction((upsellNames(InstallResult))).toEqual({ "GameLaunch" })
		ExpectFunction(#calls(InstallResult, "showDialog")).toBe(0)
	end)
	ItFunction("SHOULD report a muted error and continue for an unknown maturity or setting", function()
		-- upvalues: SelfUpdateSetting (upval), withOption (upval), v1 (upval), install (upval), ExpectFunction (upval), run (upval), upsellNames (upval)
		SelfUpdateSetting = withOption("SelfUpdateSetting")
		v1 = nil
		local InstallResult = install()
		ExpectFunction(run()).toBe("continue")
		ExpectFunction(#InstallResult.takeReportedErrors()).toBe(1)
		ExpectFunction((upsellNames(InstallResult))).toEqual({ "GameLaunch" })
		SelfUpdateSetting = {}
		v1 = "restricted"
		local InstallResult1 = install()
		ExpectFunction(run()).toBe("continue")
		ExpectFunction(#InstallResult1.takeReportedErrors()).toBe(1)
	end)
	ItFunction("SHOULD send the unexpected maturity event and continue for a maturity outside the mapping", function()
		-- upvalues: SelfUpdateSetting (upval), withOption (upval), v1 (upval), install (upval), ExpectFunction (upval), run (upval), GamePlayButtonTelemetryModule (upval), config (upval), upsellNames (upval)
		SelfUpdateSetting = withOption("SelfUpdateSetting")
		v1 = "unheardOf"
		local InstallResult = install()
		ExpectFunction(run()).toBe("continue")
		local EventNames = {}
		
		for _, value in InstallResult.recorded.telemetry do
			table.insert(EventNames, value.config.eventName)
		end
		ExpectFunction(EventNames).toEqual({
			GamePlayButtonTelemetryModule.eventNames.ExperienceParentalControlsUpsellUnexpectedContentMaturityRating,
			GamePlayButtonTelemetryModule.eventNames.unlockPlayIntent
		})
		local Data = InstallResult.recorded.telemetry[1].data
		ExpectFunction(Data.eventContext).toBe(nil)
		ExpectFunction(Data.standardizedFields).toEqual({ Enum.TelemetryStandardizedField.AddOsInfo })
		ExpectFunction(Data.customFields).toEqual({
			contentMaturityRating = "unheardOf",
			eventName = GamePlayButtonTelemetryModule.eventNames.ExperienceParentalControlsUpsellUnexpectedContentMaturityRating,
			universeId = config.universeId
		})
		ExpectFunction((upsellNames(InstallResult))).toEqual({ "GameLaunch" })
	end)
	ItFunction("SHOULD show the close-only alert for a self update without web views, else the account settings page", function()
		-- upvalues: SelfUpdateSetting (upval), withOption (upval), v1 (upval), Flag (upval), install (upval), ExpectFunction (upval), run (upval), calls (upval), upsellNames (upval)
		SelfUpdateSetting = withOption("SelfUpdateSetting")
		v1 = "restricted"
		Flag = false
		local InstallResult = install({ EnableWebViewSupport = false })
		ExpectFunction(run()).toBe("stop")
		ExpectFunction(#calls(InstallResult, "showDialog")[1].arguments[1].actions).toBe(1)
		ExpectFunction((upsellNames(InstallResult))).toEqual({ "SelfUpdateSetting" })
		local InstallResult1 = install({ EnableWebViewSupport = true })
		ExpectFunction(run()).toBe("stop")
		ExpectFunction(calls(InstallResult1, "showDialog")[1].arguments[1].routeParameters.surface).toBe("AccountSettingsUpsell")
	end)
	ItFunction("SHOULD refetch the playability when the account settings page closes", function()
		-- upvalues: SelfUpdateSetting (upval), withOption (upval), v1 (upval), Flag (upval), install (upval), Jest (upval), Parent (upval), PromiseModule (upval), ParentalControlsCheckModule (upval), config (upval), config1 (upval), calls (upval), ExpectFunction (upval)
		SelfUpdateSetting = withOption("SelfUpdateSetting")
		v1 = "restricted"
		Flag = false
		local InstallResult = install({ EnableWebViewSupport = true })
		local Refetch = Jest.spyOn(require(Parent.Games.Generated.DataStores.PlayabilityDataStore).get(), "refetch")
		Refetch.mockImplementation(function()
			-- upvalues: PromiseModule (upval)
			return PromiseModule.resolve({})
		end)
		local _ = ParentalControlsCheckModule.runParentalControls(config, config1, nil):expect()
		calls(InstallResult, "showDialog")[1].arguments[1].onDismissed("user")
		ExpectFunction(Refetch).toHaveBeenCalledWith("1")
	end)
	ItFunction("SHOULD decide web views by the Studio flag in Studio and the policy elsewhere", function()
		-- upvalues: SelfUpdateSetting (upval), withOption (upval), v1 (upval), Flag (upval), install (upval), ParentalControlsCheckModule (upval), config (upval), config1 (upval), ExpectFunction (upval), calls (upval)
		SelfUpdateSetting = withOption("SelfUpdateSetting")
		v1 = "restricted"
		Flag = true
		local _ = ParentalControlsCheckModule.runParentalControls(config, config1, nil):expect()
		ExpectFunction(calls(install({ EnableWebViewSupport = false }, { FFlagDisableWebViewSupportInStudio = false }), "showDialog")[1].arguments[1].routeParameters.surface).toBe("AccountSettingsUpsell")
		local _ = ParentalControlsCheckModule.runParentalControls(config, config1, nil):expect()
		ExpectFunction(calls(install({ EnableWebViewSupport = true }, { FFlagDisableWebViewSupportInStudio = true }), "showDialog")[1].arguments[1].showCloseButton).toBe(true)
		Flag = false
	end)
	ItFunction("SHOULD open the wizard for parental consent and age verification and stop", function()
		-- upvalues: v1 (upval), SelfUpdateSetting (upval), withOption (upval), install (upval), ExpectFunction (upval), run (upval), calls (upval), upsellNames (upval)
		v1 = "restricted"
		SelfUpdateSetting = withOption("ParentalConsent")
		local InstallResult = install()
		ExpectFunction(run()).toBe("stop")
		ExpectFunction(calls(InstallResult, "showDialog")[1].arguments[4].featureName).toBe("CanApproveExperience")
		ExpectFunction((upsellNames(InstallResult))).toEqual({ "ParentalConsent" })
		SelfUpdateSetting = withOption("ContentAgeRestrictionVerification")
		local InstallResult1 = install()
		ExpectFunction(run()).toBe("stop")
		ExpectFunction(calls(InstallResult1, "showDialog")[1].arguments[4].entryPointEventContext).toBe("gameJoinContentMaturityLock-Charts")
		ExpectFunction((upsellNames(InstallResult1))).toEqual({ "ContentAgeRestrictionVerification" })
	end)
	ItFunction("SHOULD report a muted error, send the requirement and continue for an unknown requirement", function()
		-- upvalues: v1 (upval), SelfUpdateSetting (upval), withOption (upval), install (upval), ExpectFunction (upval), run (upval), upsellNames (upval)
		v1 = "restricted"
		SelfUpdateSetting = withOption("SomethingNew")
		local InstallResult = install()
		ExpectFunction(run()).toBe("continue")
		ExpectFunction(#InstallResult.takeReportedErrors()).toBe(1)
		ExpectFunction((upsellNames(InstallResult))).toEqual({ "SomethingNew" })
	end)
	ItFunction("SHOULD show the unplayable alert and stop when the option is missing", function()
		-- upvalues: v1 (upval), SelfUpdateSetting (upval), withOption (upval), install (upval), ExpectFunction (upval), run (upval), calls (upval), upsellNames (upval)
		v1 = "mild"
		SelfUpdateSetting = withOption("SelfUpdateSetting")
		local InstallResult = install()
		ExpectFunction(run()).toBe("stop")
		ExpectFunction(calls(InstallResult, "showDialog")[1].arguments[1].showCloseButton).toBe(true)
		ExpectFunction((upsellNames(InstallResult))).toEqual({ "RestrictedUnplayableOptionNotFound" })
	end)
	ItFunction("SHOULD open the approval wizard and stop, or launch with the policy off", function()
		-- upvalues: install (upval), ExpectFunction (upval), ParentalControlsCheckModule (upval), config (upval), config1 (upval), calls (upval), upsellNames (upval)
		local InstallResult = install()
		ExpectFunction(ParentalControlsCheckModule.runApproval(config, config1, nil):expect()).toBe("stop")
		ExpectFunction(calls(InstallResult, "showDialog")[1].arguments[4].prologueBodyKey).toBe("Feature.ExperienceDetails.AskYourParentToAllowGameModal.Label.Body")
		ExpectFunction((upsellNames(InstallResult))).toEqual({ "ParentApprovedExperience" })
		local InstallResult1 = install({ shouldShowVpcPlayButtonUpsells = false })
		ExpectFunction(ParentalControlsCheckModule.runApproval(config, config1, nil):expect()).toBe("continue")
		ExpectFunction((upsellNames(InstallResult1))).toEqual({ "GameLaunch" })
		ExpectFunction(#calls(InstallResult1, "showDialog")).toBe(0)
	end)
end)