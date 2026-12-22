local Parent = script:FindFirstAncestor("AppSdui").Parent
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreatePageViewModelModule = require(Parent.PageRuntime.createPageViewModel)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback2 = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)(ReactTestingLibraryModule.fireEvent)
local BuildConfigForComponentFunction = require(Parent.SduiBuilder.SduiClientBindingBuilder).buildConfigForComponent
local CreateBuilderConfigModule = require(Parent.SduiBuilder.createBuilderConfig)
local ChildNodeFunction = require(Parent.SduiRenderer.createSduiNode).childNode
local SduiNodeModule = require(Parent.SduiRenderer.View.React.SduiNode)
local SignalsModule = require(Parent.Signals)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Callback1 = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local Callback = nil
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), Callback (ref)
	ReactTestingLibraryModule.cleanup()
	
	if Callback then
		Callback()
		Callback = nil
	end
end)

local function prop(Name, p1, Value)
	return {
		descriptor = { name = Name },
		kind = { type = p1, value = Value }
	}
end

ItFunction("SHOULD open the tooltip on a click of the info icon through the OpenTooltip action, and close it on the next", function()
	-- upvalues: Callback1 (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), Parent (copy), prop (copy), BuildConfigForComponentFunction (copy), CreateBuilderConfigModule (copy), ShellTestStructureModule (copy), CreateAppShellModule (copy), CreatePageViewModelModule (copy), SignalsModule (copy), ChildNodeFunction (copy), Callback (ref), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), SduiNodeModule (copy), ExpectFunction (copy), Callback2 (copy)
	local _, CallbackResult2 = Callback1(nil, { flags = AllOnHostFlagsModule(DefaultHostFlagsModule()) })
	require(Parent.AppSdui.View.React.registerAppSdui)()
	require(Parent.AppSdui.installAppSdui)()
	local ConfigForComponent = BuildConfigForComponentFunction({
		kind = {
			type = "experimental_component",
			value = {
				experimental_type = "SectionHeader",
				shared = {
					component_type = "UI_COMPONENT_TYPE_EXPERIMENTAL",
					data = {}
				},
				props = {
					titleText = prop("StringProp", "literal", "Title"),
					infoText = prop("StringProp", "literal", "Info"),
					onInfoIconActivated = prop("ActionProp", "value", {
						kind = {
							value = {
								action_type = "ACTION_TYPE_OPEN_TOOLTIP",
								action_params = { tooltipInfoText = prop("StringProp", "literal", "Info") }
							}
						}
					})
				}
			}
		}
	}, function()
		return {}
	end, CreateBuilderConfigModule({
		appPage = "Home",
		debugName = "Home",
		configKey = "Home",
		getTemplateForRobloxComponent = function()
			return nil
		end,
		resolveTranslation = function()
			return nil
		end
	}))
	local ShellTestStructureModuleResult = ShellTestStructureModule({ bar = { "Home" } })
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	local Callback3 = nil
	local _, PageViewModelModule2 = CreatePageViewModelModule({
		resource = { page = "Home", data = SignalsModule.createSignal(nil) },
		create = function(p1)
			-- upvalues: Callback3 (ref), ChildNodeFunction (upval), SignalsModule (upval), ConfigForComponent (copy)
			Callback3 = ChildNodeFunction(p1, (SignalsModule.createSignal({
				debugName = "header",
				config = ConfigForComponent,
				sduiContext = {
					appPage = "Home",
					dependencies = {
						logger = { reportError = function() end }
					}
				}
			})))
			
			return {}
		end,
		tethered = AppShellModule.tethered
	})
	
	Callback = function()
		-- upvalues: PageViewModelModule2 (copy), AppShellModule (copy)
		PageViewModelModule2()
		AppShellModule.destroy()
	end
	
	local InfoIconButtonByTestId = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
		Header = TypedReactModule.createElement(SduiNodeModule, { node = Callback3(false) })
	})).getByTestId("--info-icon-button")
	
	local function _(): boolean
		-- upvalues: AppShellModule (copy)
		return AppShellModule.tethered.openKey(false) ~= nil
	end
	
	ExpectFunction(AppShellModule.tethered.openKey(false) ~= nil).toBe(false)
	Callback2(InfoIconButtonByTestId)
	ExpectFunction(AppShellModule.tethered.openKey(false) ~= nil).toBe(true)
	Callback2(InfoIconButtonByTestId)
	ExpectFunction(AppShellModule.tethered.openKey(false) ~= nil).toBe(false)
end)