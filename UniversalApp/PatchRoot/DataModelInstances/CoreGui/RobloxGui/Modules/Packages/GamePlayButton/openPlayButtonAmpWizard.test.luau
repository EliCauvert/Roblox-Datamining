local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local OpenPlayButtonAmpWizardModule = require(script.Parent.openPlayButtonAmpWizard)
local Callback = FakeRuntimeHostsModule(AfterEach)

local function open(p1, p2, FFlagLuaAppPlayButtonWizardCloseDelay)
	-- upvalues: DefaultHostFlagsModule (copy), Callback (copy), OpenPlayButtonAmpWizardModule (copy)
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FFlagLuaAppPlayButtonWizardCloseDelay = FFlagLuaAppPlayButtonWizardCloseDelay
	DefaultHostFlagsModuleResult.FIntLuaAppPlayButtonWizardCloseDelayMs = 250
	local CallbackResult = Callback({ flags = DefaultHostFlagsModuleResult })
	OpenPlayButtonAmpWizardModule(p1, "1", p2)
	
	for _, call in CallbackResult.calls do
		if call.method == "showDialog" then
			return call.arguments[4]
		end
	end
	return nil
end

DescribeFunction("openPlayButtonAmpWizard", function()
	-- upvalues: ItFunction (copy), DefaultHostFlagsModule (copy), open (copy), ExpectFunction (copy)
	ItFunction("SHOULD build the age check request from the flags, with the page in the entry context", function()
		-- upvalues: DefaultHostFlagsModule (upval), open (upval), ExpectFunction (upval)
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		local AgeCheck = open("ageCheck", "Charts", true)
		ExpectFunction(AgeCheck.featureName).toBe(DefaultHostFlagsModuleResult.FStringLuaAppPlayButtonAgeCheckAmpFeatureName)
		ExpectFunction(AgeCheck.nameSpace).toBe(DefaultHostFlagsModuleResult.FStringLuaAppPlayButtonAgeCheckAmpNameSpace)
		ExpectFunction(AgeCheck.entryPointEventContext).toBe("gameJoinAgeCheckRequired-Charts")
		ExpectFunction(AgeCheck.closeDelayMs).toBe(250)
		ExpectFunction(open("ageCheckFromParentalControls", nil, false).entryPointEventContext).toBe("gameJoinContentMaturityLock")
		ExpectFunction(open("ageCheck", nil, false).closeDelayMs).toBe(nil)
	end)
	ItFunction("SHOULD build the approve requests with the approve recourse data and their prologue body", function()
		-- upvalues: open (upval), ExpectFunction (upval)
		local Approve = open("approve", "Charts", true)
		ExpectFunction(Approve.featureName).toBe("CanApproveExperience")
		ExpectFunction(Approve.recourseData.universeId).toBe("1")
		ExpectFunction(Approve.recourseData.experienceManagementAction).toBe("Approve")
		ExpectFunction(Approve.odpEventUniverseId).toBe("1")
		ExpectFunction(Approve.closeDelayMs).toBe(nil)
		ExpectFunction(Approve.prologueBodyKey).toBe("Feature.ExperienceDetails.AskYourParentToAllowGameModal.Label.Body")
		ExpectFunction(open("approveFromParentalControls", nil, false).prologueBodyKey).toBe("Feature.ExperienceDetails.AskYourParentModal.Label.Body")
	end)
end)