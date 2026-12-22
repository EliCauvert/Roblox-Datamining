local Parent = script:FindFirstAncestor("AppSdui").Parent
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreatePageViewModelModule = require(Parent.PageRuntime.createPageViewModel)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local BuildConfigForComponentFunction = require(Parent.SduiBuilder.SduiClientBindingBuilder).buildConfigForComponent
local CreateBuilderConfigModule = require(Parent.SduiBuilder.createBuilderConfig)
local ChildNodeFunction = require(Parent.SduiRenderer.createSduiNode).childNode
local SduiNodeModule = require(Parent.SduiRenderer.View.React.SduiNode)
local SignalsModule = require(Parent.Signals)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local ParityCostsModule = require(Parent.Dev.PageRuntimeDev.Generated.ParityCosts)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ItFunction = JestGlobalsModule.it
local Callback1 = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local Callback: (() -> ())? = nil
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

local function template(Props, Experimental_type)
	return {
		kind = {
			type = "experimental_component",
			value = {
				shared = {
					component_type = "UI_COMPONENT_TYPE_EXPERIMENTAL",
					data = {}
				},
				experimental_type = Experimental_type,
				props = Props
			}
		}
	}
end

local function renderNode(Props, Experimental_type)
	-- upvalues: Callback1 (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), Parent (copy), BuildConfigForComponentFunction (copy), template (copy), CreateBuilderConfigModule (copy), ShellTestStructureModule (copy), CreateAppShellModule (copy), CreatePageViewModelModule (copy), SignalsModule (copy), ChildNodeFunction (copy), Callback (ref), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), SduiNodeModule (copy)
	local _, CallbackResult2 = Callback1(nil, { flags = AllOnHostFlagsModule(DefaultHostFlagsModule()) })
	require(Parent.AppSdui.View.React.registerAppSdui)()
	require(Parent.AppSdui.installAppSdui)()
	local ConfigForComponent = BuildConfigForComponentFunction(template(Props, Experimental_type), function()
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
	local Callback2 = nil
	local _, PageViewModelModule2 = CreatePageViewModelModule({
		resource = { page = "Home", data = SignalsModule.createSignal(nil) },
		create = function(p1)
			-- upvalues: Callback2 (ref), ChildNodeFunction (upval), SignalsModule (upval), ConfigForComponent (copy)
			Callback2 = ChildNodeFunction(p1, (SignalsModule.createSignal({
				debugName = "label",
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
	
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = game:GetService("CoreGui")
	local Frame = Instance.new("Frame")
	Frame.Size = UDim2.fromOffset(800, 600)
	Frame.BackgroundTransparency = 1
	Frame.Parent = ScreenGui
	local Callback3 = Callback
	
	Callback = function()
		-- upvalues: ScreenGui (copy), Callback3 (copy)
		ScreenGui:Destroy()
		
		if Callback3 then
			Callback3()
		end
	end
	
	local CallbackResult = Callback2(false)
	
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, { overlayGui = Frame }, {
		Label = TypedReactModule.createElement(SduiNodeModule, { node = CallbackResult })
	}), { container = Frame }), CallbackResult
end

DescribeFunction("SDUI ContentRatingLabel node", function()
	-- upvalues: ItFunction (copy), CountNodesModule (copy), renderNode (copy), ReactTestingLibraryModule (copy), Callback (ref), prop (copy), ParityCostsModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD add the reactive nodes the parity row states over a plain node, no more", function()
		-- upvalues: CountNodesModule (upval), renderNode (upval), ReactTestingLibraryModule (upval), Callback (upval), prop (upval), ParityCostsModule (upval), ExpectFunction (upval)
		local function _(p1, p2)
			-- upvalues: CountNodesModule (upval), renderNode (upval), ReactTestingLibraryModule (upval), Callback (upval)
			local CountNodesModuleResult = CountNodesModule(function()
				-- upvalues: renderNode (upval), p1 (copy), p2 (copy)
				renderNode(p1, p2)
			end)
			ReactTestingLibraryModule.cleanup()
			
			if Callback then
				Callback()
				Callback = nil
			end
			return CountNodesModuleResult
		end
		
		local config = { iconName = prop("StringProp", "literal", "home") }
		local v1 = "CircleIcon"
		local _ = CountNodesModule(function()
			-- upvalues: renderNode (upval), config (copy), v1 (copy)
			renderNode(config, v1)
		end)
		ReactTestingLibraryModule.cleanup()
		
		if Callback then
			Callback()
			Callback = nil
		end
		local v2 = "CircleIcon"
		local CountNodesModuleResult = CountNodesModule(function()
			-- upvalues: renderNode (upval), config (copy), v2 (copy)
			renderNode(config, v2)
		end)
		ReactTestingLibraryModule.cleanup()
		
		if Callback then
			Callback()
			Callback = nil
		end
		local config1 = { title = prop("StringProp", "literal", "Ages 13+") }
		local v3 = "ContentRatingLabel"
		local CountNodesModuleResult1 = CountNodesModule(function()
			-- upvalues: renderNode (upval), config1 (copy), v3 (copy)
			renderNode(config1, v3)
		end)
		ReactTestingLibraryModule.cleanup()
		
		if Callback then
			Callback()
			Callback = nil
		end
		local Ours = ParityCostsModule["sdui-shared-content:modules/server-driven-ui/sdui-shared-content/src/Components/SduiContentRatingLabel.lua"].mount.ours
		ExpectFunction({
			signals = CountNodesModuleResult1.signals - CountNodesModuleResult.signals,
			computeds = CountNodesModuleResult1.computeds - CountNodesModuleResult.computeds,
			effects = CountNodesModuleResult1.effects - CountNodesModuleResult.effects
		}).toEqual({
			signals = Ours.signals,
			computeds = Ours.computeds,
			effects = Ours.effects
		})
	end)
end)