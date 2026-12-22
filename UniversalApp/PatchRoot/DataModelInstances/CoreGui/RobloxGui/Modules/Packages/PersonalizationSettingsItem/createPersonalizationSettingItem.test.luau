local Parent = script:FindFirstAncestor("PersonalizationSettingsItem").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local CreatePersonalizationSettingItemModule = require(script.Parent.createPersonalizationSettingItem)
local PersonalizationSurfaceKeysModule = require(script.Parent.personalizationSurfaceKeys)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
local SettingsPolicy = PersonalizationSurfaceKeysModule.settingsPolicy
local SurfacePolicy = PersonalizationSurfaceKeysModule.surfacePolicies[PersonalizationSurfaceKeysModule.Home_PeopleYouMayKnow]

local function install(Policies)
	-- upvalues: Callback (copy)
	return Callback({
		policies = Policies,
		localeTables = {
			["en-us"] = {
				["Feature.AccountSettings.Heading.Tab.PersonalizedRecommendations"] = "Personalized recommendations"
			}
		}
	})
end

local function _(p1)
	-- upvalues: CreatePersonalizationSettingItemModule (copy)
	return CreatePersonalizationSettingItemModule(p1)
end

DescribeFunction("createPersonalizationSettingItem", function()
	-- upvalues: ItFunction (copy), install (copy), SettingsPolicy (copy), PersonalizationSurfaceKeysModule (copy), CreatePersonalizationSettingItemModule (copy), ExpectFunction (copy), SurfacePolicy (copy)
	ItFunction("SHOULD be nil unless both the settings policy and the surface's policy are true", function()
		-- upvalues: install (upval), SettingsPolicy (upval), PersonalizationSurfaceKeysModule (upval), CreatePersonalizationSettingItemModule (upval), ExpectFunction (upval), SurfacePolicy (upval)
		local InstallResult = install({ [SettingsPolicy] = true })
		local PersonalizationSettingItemModule = CreatePersonalizationSettingItemModule(PersonalizationSurfaceKeysModule.Home_PeopleYouMayKnow)
		ExpectFunction(PersonalizationSettingItemModule(false)).toBeNil()
		InstallResult.set.policies({ [SurfacePolicy] = true })
		ExpectFunction(PersonalizationSettingItemModule(false)).toBeNil()
		InstallResult.set.policies({ [SettingsPolicy] = true, [SurfacePolicy] = true })
		ExpectFunction(PersonalizationSettingItemModule(false).id).toBe("personalizationSettings")
	end)
	ItFunction("SHOULD follow each surface's own policy", function()
		-- upvalues: install (upval), SettingsPolicy (upval), SurfacePolicy (upval), ExpectFunction (upval), PersonalizationSurfaceKeysModule (upval), CreatePersonalizationSettingItemModule (upval)
		install({ [SettingsPolicy] = true, [SurfacePolicy] = true })
		ExpectFunction(CreatePersonalizationSettingItemModule(PersonalizationSurfaceKeysModule.Home_PeopleYouMayKnow)(false)).never.toBeNil()
		ExpectFunction(CreatePersonalizationSettingItemModule(PersonalizationSurfaceKeysModule.Search_Omnisearch_People)(false)).toBeNil()
	end)
	ItFunction("SHOULD be nil for a surface key with no policy", function()
		-- upvalues: install (upval), SettingsPolicy (upval), SurfacePolicy (upval), ExpectFunction (upval), CreatePersonalizationSettingItemModule (upval)
		install({ [SettingsPolicy] = true, [SurfacePolicy] = true })
		ExpectFunction(CreatePersonalizationSettingItemModule("Unknown_Surface")(false)).toBeNil()
	end)
	ItFunction("SHOULD hold the localized label and no framework props", function()
		-- upvalues: install (upval), SettingsPolicy (upval), SurfacePolicy (upval), PersonalizationSurfaceKeysModule (upval), CreatePersonalizationSettingItemModule (upval), ExpectFunction (upval)
		install({ [SettingsPolicy] = true, [SurfacePolicy] = true })
		local v1 = CreatePersonalizationSettingItemModule(PersonalizationSurfaceKeysModule.Home_PeopleYouMayKnow)(false)
		ExpectFunction(v1.text).toBe("Personalized recommendations")
		ExpectFunction(v1.icon).toBeNil()
	end)
	ItFunction("SHOULD keep one table until a policy it reads changes its answer", function()
		-- upvalues: install (upval), SettingsPolicy (upval), SurfacePolicy (upval), PersonalizationSurfaceKeysModule (upval), CreatePersonalizationSettingItemModule (upval), ExpectFunction (upval)
		local InstallResult = install({ [SettingsPolicy] = true, [SurfacePolicy] = true })
		local PersonalizationSettingItemModule = CreatePersonalizationSettingItemModule(PersonalizationSurfaceKeysModule.Home_PeopleYouMayKnow)
		local PersonalizationSettingItemModuleResult = PersonalizationSettingItemModule(false)
		InstallResult.set.policies({
			[SettingsPolicy] = true,
			[SurfacePolicy] = true,
			SomethingElse = true
		})
		ExpectFunction(PersonalizationSettingItemModule(false)).toBe(PersonalizationSettingItemModuleResult)
		InstallResult.set.policies({ [SettingsPolicy] = true })
		ExpectFunction(PersonalizationSettingItemModule(false)).toBeNil()
	end)
	ItFunction("SHOULD open the PortPlaceholder Dialog for AccountSettings when activated", function()
		-- upvalues: install (upval), SettingsPolicy (upval), SurfacePolicy (upval), PersonalizationSurfaceKeysModule (upval), CreatePersonalizationSettingItemModule (upval), ExpectFunction (upval)
		local InstallResult = install({ [SettingsPolicy] = true, [SurfacePolicy] = true })
		CreatePersonalizationSettingItemModule(PersonalizationSurfaceKeysModule.Home_PeopleYouMayKnow)(false).onActivated()
		local List = {}
		
		for _, call in InstallResult.calls do
			if call.method == "showDialog" then
				table.insert(List, call)
			end
		end
		ExpectFunction(#List).toBe(1)
		ExpectFunction(List[1].arguments[1].route).toBe("PortPlaceholder")
		ExpectFunction(List[1].arguments[1].routeParameters).toEqual({ surface = "AccountSettings" })
	end)
end)