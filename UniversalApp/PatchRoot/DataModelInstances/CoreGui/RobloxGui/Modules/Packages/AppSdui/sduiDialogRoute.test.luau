local AppSdui = script:FindFirstAncestor("AppSdui")
local Parent = AppSdui.Parent
local BuildActionPropModule = require(Parent.SduiBuilder.PropBuilder.buildActionProp)
local CreateBuilderConfigModule = require(Parent.SduiBuilder.createBuilderConfig)
local DialogContentModule = require(Parent.AppShell.dialogContent)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local FreezeFunction = require(Parent.SduiBuilder.sduiContextRouteInfo).freeze
local SduiMockUtilitiesModule = require(Parent.Dev.SduiBuilderDev.SduiMockUtilities)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local CreatePageViewModelModule = require(Parent.PageRuntime.createPageViewModel)
local JsonAdapterModule = require(Parent.PageRuntime.jsonAdapter)
local SduiComponentRegistrationsModule = require(AppSdui.Generated.SduiComponentRegistrations)
local SduiDialogRouteDefinitionModule = require(Parent.SduiDialogRoute.Generated.SduiDialogRouteDefinition)
local SduiDialogRoute = require(Parent.SduiFoundation.Generated.SduiFoundationSheetRoutes).SduiDialogRoute
local SduiDialogRouteViewModelModule = require(Parent.SduiDialogRoute.SduiDialogRouteViewModel)
local SduiTypeRegistrationsModule = require(AppSdui.Generated.SduiTypeRegistrations)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function _(SduiContext)
	-- upvalues: CreateBuilderConfigModule (copy), Jest (copy), BuildActionPropModule (copy), SduiMockUtilitiesModule (copy)
	return {
		sduiContext = SduiContext,
		build = function(GetSduiRouteInfo)
			-- upvalues: CreateBuilderConfigModule (upval), Jest (upval), BuildActionPropModule (upval), SduiMockUtilitiesModule (upval)
			return {
				componentType = "Dialog",
				props = {
					size = "Medium",
					titleText = "Welcome",
					bodyText = "Hello",
					primaryButtonText = "Done",
					primaryButtonAction = BuildActionPropModule("value", {
						kind = {
							value = {
								experimental_type = "DismissDialog",
								action_params = {
									dialogType = {
										descriptor = { name = "StringProp" },
										kind = SduiMockUtilitiesModule.createLiteralKind("centralOverlay")
									}
								}
							}
						}
					}, function()
						return {}
					end, function()
						return {}
					end, CreateBuilderConfigModule({
						appPage = "Home",
						debugName = "SduiDialogRouteTest",
						configKey = "Home",
						getTemplateForRobloxComponent = Jest.fn(),
						resolveTranslation = Jest.fn(),
						getSduiRouteInfo = GetSduiRouteInfo
					}), nil)
				},
				analyticsContext = {}
			}
		end
	}
end

local function dismissedKeys(p1)
	local Arguments = {}
	local Count = 0
	
	for _, call in p1.calls do
		if call.method == "dismiss" then
			table.insert(Arguments, call.arguments[1])
		elseif call.method == "goBack" then
			Count += 1
		end
	end
	return Arguments, Count
end

local function openAndPress(SduiContext)
	-- upvalues: SduiDialogRoute (copy), CreateBuilderConfigModule (copy), Jest (copy), BuildActionPropModule (copy), SduiMockUtilitiesModule (copy), CreatePageFunction (copy), SduiDialogRouteDefinitionModule (copy), JsonAdapterModule (copy), CreatePageViewModelModule (copy), SduiDialogRouteViewModelModule (copy), ExpectFunction (copy), DialogContentModule (copy)
	SduiDialogRoute.attach({
		sduiContext = SduiContext,
		build = function(GetSduiRouteInfo)
			-- upvalues: CreateBuilderConfigModule (upval), Jest (upval), BuildActionPropModule (upval), SduiMockUtilitiesModule (upval)
			return {
				componentType = "Dialog",
				props = {
					size = "Medium",
					titleText = "Welcome",
					bodyText = "Hello",
					primaryButtonText = "Done",
					primaryButtonAction = BuildActionPropModule("value", {
						kind = {
							value = {
								experimental_type = "DismissDialog",
								action_params = {
									dialogType = {
										descriptor = { name = "StringProp" },
										kind = SduiMockUtilitiesModule.createLiteralKind("centralOverlay")
									}
								}
							}
						}
					}, function()
						return {}
					end, function()
						return {}
					end, CreateBuilderConfigModule({
						appPage = "Home",
						debugName = "SduiDialogRouteTest",
						configKey = "Home",
						getTemplateForRobloxComponent = Jest.fn(),
						resolveTranslation = Jest.fn(),
						getSduiRouteInfo = GetSduiRouteInfo
					}), nil)
				},
				analyticsContext = {}
			}
		end
	})("entry-sdui-dialog-e2e")
	local RootResult = CreatePageViewModelModule({
		entryKey = "entry-sdui-dialog-e2e",
		resource = CreatePageFunction({
			definition = SduiDialogRouteDefinitionModule,
			adapter = JsonAdapterModule
		}),
		create = SduiDialogRouteViewModelModule,
		routeParameters = {},
		entry = {
			key = "entry-sdui-dialog-e2e",
			name = "SduiDialogRoute",
			scope = { onDispose = function() end }
		}
	}).root(false)
	ExpectFunction(RootResult).never.toBeNil()
	ExpectFunction(RootResult.componentType).toBe("Dialog")
	ExpectFunction(RootResult.component(false)).never.toBeNil()
	local EntrySduiDialogE2e = DialogContentModule.contentOf("entry-sdui-dialog-e2e", false)
	ExpectFunction(EntrySduiDialogE2e).never.toBeNil()
	ExpectFunction(EntrySduiDialogE2e.size).toBe("Medium")
	ExpectFunction(EntrySduiDialogE2e.title).toBe("Welcome")
	ExpectFunction(#EntrySduiDialogE2e.actions).toBe(1)
	ExpectFunction(EntrySduiDialogE2e.actions[1].text).toBe("Done")
	EntrySduiDialogE2e.actions[1].onActivated()
end

DescribeFunction("SDUI Dialog route end to end", function()
	-- upvalues: Callback (copy), InstallTestEnvironmentModule (copy), SduiTypeRegistrationsModule (copy), SduiComponentRegistrationsModule (copy), ItFunction (copy), openAndPress (copy), FreezeFunction (copy), dismissedKeys (copy), ExpectFunction (copy)
	local v1 = nil
	
	local function setup()
		-- upvalues: v1 (ref), Callback (upval), InstallTestEnvironmentModule (upval), SduiTypeRegistrationsModule (upval), SduiComponentRegistrationsModule (upval)
		v1 = Callback()
		InstallTestEnvironmentModule({
			getDependencies = function(_)
				return {
					logger = { reportError = function() end }
				}
			end
		})
		SduiTypeRegistrationsModule()
		SduiComponentRegistrationsModule()
	end
	
	ItFunction("SHOULD close its own entry from DismissDialog when the opener was a page", function()
		-- upvalues: setup (copy), openAndPress (upval), FreezeFunction (upval), dismissedKeys (upval), v1 (ref), ExpectFunction (upval)
		setup()
		openAndPress(FreezeFunction({
			appPage = "Home",
			dependencies = {
				logger = { reportError = function() end }
			}
		}, {
			route = { appPage = "Home" },
			pageData = {},
			entry = {
				key = "entry-opener-page",
				name = "Home",
				scope = { onDispose = function() end }
			}
		}))
		local DismissedKeysResult, DismissedKeysResult2 = dismissedKeys(v1)
		ExpectFunction(DismissedKeysResult).toEqual({ "entry-sdui-dialog-e2e" })
		ExpectFunction(DismissedKeysResult2).toBe(0)
	end)
	ItFunction("SHOULD close its own entry from DismissDialog when the opener had no owners", function()
		-- upvalues: setup (copy), openAndPress (upval), FreezeFunction (upval), dismissedKeys (upval), v1 (ref), ExpectFunction (upval)
		setup()
		openAndPress(FreezeFunction({
			appPage = "Home",
			dependencies = {
				logger = { reportError = function() end }
			}
		}, nil))
		local DismissedKeysResult, DismissedKeysResult2 = dismissedKeys(v1)
		ExpectFunction(DismissedKeysResult).toEqual({ "entry-sdui-dialog-e2e" })
		ExpectFunction(DismissedKeysResult2).toBe(0)
	end)
end)