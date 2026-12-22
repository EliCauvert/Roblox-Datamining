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
local ToggleModule = require(Parent.Tooltip.toggle)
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

local function template(Props, p1, FilteredBy)
	-- upvalues: prop (copy)
	return {
		kind = {
			type = "experimental_component",
			value = {
				shared = {
					component_type = "UI_COMPONENT_TYPE_EXPERIMENTAL",
					data = {},
					is_component_filtered = if FilteredBy == nil then nil else prop("BoolProp", "binding_path", FilteredBy)
				},
				experimental_type = p1 or "Tooltip",
				props = Props
			}
		}
	}
end

local function anchorTemplate()
	-- upvalues: prop (copy)
	return {
		kind = {
			type = "experimental_component",
			value = {
				experimental_type = "CircleIcon",
				shared = {
					component_type = "UI_COMPONENT_TYPE_EXPERIMENTAL",
					data = {}
				},
				props = { iconName = prop("StringProp", "literal", "home") }
			}
		}
	}
end

local function v19() end

local function renderTooltip(Props, p1, p2, p3)
	-- upvalues: Callback1 (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), Parent (copy), BuildConfigForComponentFunction (copy), template (copy), CreateBuilderConfigModule (copy), anchorTemplate (copy), ShellTestStructureModule (copy), CreateAppShellModule (copy), CreatePageViewModelModule (copy), SignalsModule (copy), v19 (ref), ChildNodeFunction (copy), Callback (ref), TypedReactModule (copy), SduiNodeModule (copy), ReactTestingLibraryModule (copy), FoundationModule (copy)
	local _, CallbackResult2 = Callback1(nil, { flags = AllOnHostFlagsModule(DefaultHostFlagsModule()) })
	require(Parent.AppSdui.View.React.registerAppSdui)()
	require(Parent.AppSdui.installAppSdui)()
	local ConfigForComponent = BuildConfigForComponentFunction(template(Props, p1, if p3 == nil then nil else p3.filteredBy), if p3 == nil or p3.data == nil then function()
		return {}
	end else p3.data, CreateBuilderConfigModule({
		appPage = "Home",
		debugName = "Home",
		configKey = "Home",
		getTemplateForRobloxComponent = function(p4)
			-- upvalues: anchorTemplate (upval)
			return if p4 == "AnchorIcon" then anchorTemplate() else nil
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
	local t = {}
	local _, PageViewModelModule2 = CreatePageViewModelModule({
		resource = { page = "Home", data = SignalsModule.createSignal(nil) },
		create = function(p4)
			-- upvalues: p2 (copy), SignalsModule (upval), ConfigForComponent (copy), v19 (upval), t (copy), ChildNodeFunction (upval)
			for i = 1, p2 or 1 do
				local Signal, Signal2 = SignalsModule.createSignal({
					config = ConfigForComponent,
					sduiContext = {
						appPage = "Home",
						dependencies = {
							logger = { reportError = function() end }
						}
					},
					debugName = `tooltip{i}`
				})
				
				if i == 1 then
					v19 = function(p5)
						-- upvalues: Signal (copy), Signal2 (copy)
						local SignalResult = Signal(false)
						Signal2({
							config = SignalResult.config,
							sduiContext = p5 or SignalResult.sduiContext,
							debugName = SignalResult.debugName
						})
					end
				end
				t[i] = ChildNodeFunction(p4, Signal)
			end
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
	local Callback2 = Callback
	
	Callback = function()
		-- upvalues: ScreenGui (copy), Callback2 (copy)
		ScreenGui:Destroy()
		
		if Callback2 then
			Callback2()
		end
	end
	
	if p3 ~= nil and p3.mount == false then
		return nil, t[1](false)
	end
	local Elements = {}
	local v1 = nil
	
	for i, value in t do
		local Node = value(false)
		v1 = v1 or Node
		Elements[`Tooltip{i}`] = TypedReactModule.createElement(SduiNodeModule, { node = Node })
	end
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, { overlayGui = Frame }, Elements), { container = Frame }), v1
end

local function _(p5, p6)
	return {
		signals = p5.signals - p6.signals,
		computeds = p5.computeds - p6.computeds,
		effects = p5.effects - p6.effects
	}
end

local _ = function(p5, p6)
	return {
		signals = p5.signals + p6.signals,
		computeds = p5.computeds + p6.computeds,
		effects = p5.effects + p6.effects
	}
end

local _ = function(p5, p6, p7, p8)
	-- upvalues: CountNodesModule (copy), renderTooltip (copy), ReactTestingLibraryModule (copy), Callback (ref)
	local CountNodesModuleResult = CountNodesModule(function()
		-- upvalues: renderTooltip (upval), p5 (copy), p6 (copy), p7 (copy), p8 (copy)
		renderTooltip(p5, p6, p7, p8)
	end)
	ReactTestingLibraryModule.cleanup()
	
	if Callback then
		Callback()
		Callback = nil
	end
	return CountNodesModuleResult
end

local config = { iconName = prop("StringProp", "literal", "home") }
local config1 = {
	title = prop("StringProp", "literal", "Early access"),
	text = prop("StringProp", "literal", "Join before everybody else."),
	anchor = prop("NestedComponentProp", "literal", { roblox_component = "AnchorIcon" })
}
local Mount = ParityCostsModule["sdui-shared-content:modules/server-driven-ui/sdui-shared-content/src/Components/SduiTooltip.lua"].mount
local config2 = {
	signals = Mount.luaApps.signals or 0,
	computeds = Mount.luaApps.computeds or 0,
	effects = Mount.luaApps.effects or 0
}
local config3 = { signals = 0, computeds = 1, effects = 0 }
local config4 = { signals = 0, computeds = 0, effects = 1 }
local config5 = { signals = 1, computeds = 0, effects = 1 }
DescribeFunction("SDUI Tooltip", function()
	-- upvalues: ItFunction (copy), config (copy), CountNodesModule (copy), renderTooltip (copy), ReactTestingLibraryModule (copy), Callback (ref), config1 (copy), ExpectFunction (copy), config2 (copy), config4 (copy), config3 (copy), config5 (copy), Mount (copy), ToggleModule (copy), Parent (copy), v19 (ref), prop (copy), SignalsModule (copy)
	ItFunction("SHOULD build no reactive node per tooltip beyond lua-apps' count and the tooltip package's, the anchor included", function()
		-- upvalues: config (upval), CountNodesModule (upval), renderTooltip (upval), ReactTestingLibraryModule (upval), Callback (upval), config1 (upval), ExpectFunction (upval), config2 (upval), config4 (upval)
		local config3 = { mount = false }
		local v2 = "CircleIcon"
		local v3 = 1
		local _ = CountNodesModule(function()
			-- upvalues: renderTooltip (upval), config (copy), v2 (copy), v3 (copy), config3 (copy)
			renderTooltip(config, v2, v3, config3)
		end)
		ReactTestingLibraryModule.cleanup()
		
		if Callback then
			Callback()
			Callback = nil
		end
		local v4 = "CircleIcon"
		local v5 = 1
		local CountNodesModuleResult = CountNodesModule(function()
			-- upvalues: renderTooltip (upval), config (copy), v4 (copy), v5 (copy), config3 (copy)
			renderTooltip(config, v4, v5, config3)
		end)
		ReactTestingLibraryModule.cleanup()
		
		if Callback then
			Callback()
			Callback = nil
		end
		local v6 = nil
		local v7 = 1
		local CountNodesModuleResult1 = CountNodesModule(function()
			-- upvalues: renderTooltip (upval), config1 (copy), v6 (copy), v7 (copy), config3 (copy)
			renderTooltip(config1, v6, v7, config3)
		end)
		ReactTestingLibraryModule.cleanup()
		
		if Callback then
			Callback()
			Callback = nil
		end
		local v8 = nil
		local v9 = 2
		local CountNodesModuleResult2 = CountNodesModule(function()
			-- upvalues: renderTooltip (upval), config1 (copy), v8 (copy), v9 (copy), config3 (copy)
			renderTooltip(config1, v8, v9, config3)
		end)
		ReactTestingLibraryModule.cleanup()
		
		if Callback then
			Callback()
			Callback = nil
		end
		local v10 = "CircleIcon"
		local v11 = 2
		local CountNodesModuleResult3 = CountNodesModule(function()
			-- upvalues: renderTooltip (upval), config (copy), v10 (copy), v11 (copy), config3 (copy)
			renderTooltip(config, v10, v11, config3)
		end)
		ReactTestingLibraryModule.cleanup()
		
		if Callback then
			Callback()
			Callback = nil
		end
		local config5 = {
			signals = CountNodesModuleResult2.signals - CountNodesModuleResult1.signals,
			computeds = CountNodesModuleResult2.computeds - CountNodesModuleResult1.computeds,
			effects = CountNodesModuleResult2.effects - CountNodesModuleResult1.effects
		}
		local config6 = {
			signals = CountNodesModuleResult3.signals - CountNodesModuleResult.signals,
			computeds = CountNodesModuleResult3.computeds - CountNodesModuleResult.computeds,
			effects = CountNodesModuleResult3.effects - CountNodesModuleResult.effects
		}
		ExpectFunction({
			signals = config5.signals - config6.signals,
			computeds = config5.computeds - config6.computeds,
			effects = config5.effects - config6.effects
		}).toEqual({
			signals = config2.signals + config4.signals,
			computeds = config2.computeds + config4.computeds,
			effects = config2.effects + config4.effects
		})
	end)
	ItFunction("SHOULD add only the View binding once mounted, as the parity row states", function()
		-- upvalues: config (upval), CountNodesModule (upval), renderTooltip (upval), ReactTestingLibraryModule (upval), Callback (upval), config1 (upval), config2 (upval), config4 (upval), config3 (upval), ExpectFunction (upval), config5 (upval), Mount (upval), ToggleModule (upval)
		local v2 = "CircleIcon"
		local v3 = nil
		local v4 = nil
		local _ = CountNodesModule(function()
			-- upvalues: renderTooltip (upval), config (copy), v2 (copy), v3 (copy), v4 (copy)
			renderTooltip(config, v2, v3, v4)
		end)
		ReactTestingLibraryModule.cleanup()
		
		if Callback then
			Callback()
			Callback = nil
		end
		local v5 = "CircleIcon"
		local v6 = nil
		local v7 = nil
		local CountNodesModuleResult = CountNodesModule(function()
			-- upvalues: renderTooltip (upval), config (copy), v5 (copy), v6 (copy), v7 (copy)
			renderTooltip(config, v5, v6, v7)
		end)
		ReactTestingLibraryModule.cleanup()
		
		if Callback then
			Callback()
			Callback = nil
		end
		local v8 = nil
		local v9 = nil
		local v10 = nil
		local CountNodesModuleResult1 = CountNodesModule(function()
			-- upvalues: renderTooltip (upval), config1 (copy), v8 (copy), v9 (copy), v10 (copy)
			renderTooltip(config1, v8, v9, v10)
		end)
		ReactTestingLibraryModule.cleanup()
		
		if Callback then
			Callback()
			Callback = nil
		end
		local v11 = nil
		local v12 = 2
		local v13 = nil
		local CountNodesModuleResult2 = CountNodesModule(function()
			-- upvalues: renderTooltip (upval), config1 (copy), v11 (copy), v12 (copy), v13 (copy)
			renderTooltip(config1, v11, v12, v13)
		end)
		ReactTestingLibraryModule.cleanup()
		
		if Callback then
			Callback()
			Callback = nil
		end
		local v14 = "CircleIcon"
		local v15 = 2
		local v16 = nil
		local CountNodesModuleResult3 = CountNodesModule(function()
			-- upvalues: renderTooltip (upval), config (copy), v14 (copy), v15 (copy), v16 (copy)
			renderTooltip(config, v14, v15, v16)
		end)
		ReactTestingLibraryModule.cleanup()
		
		if Callback then
			Callback()
			Callback = nil
		end
		local config6 = {
			signals = config2.signals + config4.signals,
			computeds = config2.computeds + config4.computeds,
			effects = config2.effects + config4.effects
		}
		local config7 = {
			signals = config6.signals + config3.signals,
			computeds = config6.computeds + config3.computeds,
			effects = config6.effects + config3.effects
		}
		local config8 = {
			signals = CountNodesModuleResult2.signals - CountNodesModuleResult1.signals,
			computeds = CountNodesModuleResult2.computeds - CountNodesModuleResult1.computeds,
			effects = CountNodesModuleResult2.effects - CountNodesModuleResult1.effects
		}
		local config9 = {
			signals = CountNodesModuleResult3.signals - CountNodesModuleResult.signals,
			computeds = CountNodesModuleResult3.computeds - CountNodesModuleResult.computeds,
			effects = CountNodesModuleResult3.effects - CountNodesModuleResult.effects
		}
		ExpectFunction({
			signals = config8.signals - config9.signals,
			computeds = config8.computeds - config9.computeds,
			effects = config8.effects - config9.effects
		}).toEqual(config7)
		ExpectFunction({
			signals = CountNodesModuleResult1.signals - CountNodesModuleResult.signals,
			computeds = CountNodesModuleResult1.computeds - CountNodesModuleResult.computeds,
			effects = CountNodesModuleResult1.effects - CountNodesModuleResult.effects
		}).toEqual({
			signals = config7.signals + config5.signals,
			computeds = config7.computeds + config5.computeds,
			effects = config7.effects + config5.effects
		})
		local Ours = Mount.ours
		ExpectFunction({
			signals = CountNodesModuleResult1.signals - CountNodesModuleResult.signals,
			computeds = CountNodesModuleResult1.computeds - CountNodesModuleResult.computeds,
			effects = CountNodesModuleResult1.effects - CountNodesModuleResult.effects
		}).toEqual({
			signals = Ours.signals,
			computeds = Ours.computeds,
			effects = Ours.effects
		})
		local CountNodesModuleResult4 = CountNodesModule(function()
			-- upvalues: renderTooltip (upval), config1 (upval), ReactTestingLibraryModule (upval), ToggleModule (upval)
			local RenderTooltipResult = renderTooltip(config1)
			ReactTestingLibraryModule.act(function()
				-- upvalues: ToggleModule (upval), RenderTooltipResult (copy)
				ToggleModule(RenderTooltipResult.getByText("home"), nil)
			end)
		end)
		ExpectFunction({
			signals = CountNodesModuleResult4.signals - CountNodesModuleResult1.signals,
			computeds = CountNodesModuleResult4.computeds - CountNodesModuleResult1.computeds,
			effects = CountNodesModuleResult4.effects - CountNodesModuleResult1.effects
		}).toEqual({ signals = 4, computeds = 3, effects = 2 })
	end)
	ItFunction("SHOULD render no more on mount, an equal input, a new context or an open than the binding needs", function()
		-- upvalues: Parent (upval), renderTooltip (upval), config1 (upval), ReactTestingLibraryModule (upval), v19 (upval), ToggleModule (upval), ExpectFunction (upval)
		local SignalsReactModule = require(Parent.SignalsReact)
		local UseSignalStateFunction = SignalsReactModule.useSignalState
		local Mount = 0
		
		function SignalsReactModule.useSignalState(p5)
			-- upvalues: Mount (ref), UseSignalStateFunction (copy)
			Mount += 1
			
			return UseSignalStateFunction(p5)
		end
		
		local Success, Result = pcall(function()
			-- upvalues: renderTooltip (upval), config1 (upval), Mount (ref), ReactTestingLibraryModule (upval), v19 (upval), ToggleModule (upval)
			local RenderTooltipResult = renderTooltip(config1)
			local config = { equalInputs = 0, newContext = 0, open = 0, mount = Mount }
			local Mount1 = Mount
			ReactTestingLibraryModule.act(function()
				-- upvalues: v19 (upval)
				v19(nil)
			end)
			local Mount2 = Mount
			config.equalInputs = Mount - Mount1
			ReactTestingLibraryModule.act(function()
				-- upvalues: v19 (upval)
				v19({
					appPage = "Home",
					dependencies = {
						logger = { reportError = function() end }
					}
				})
			end)
			local Mount3 = Mount
			config.newContext = Mount - Mount2
			ReactTestingLibraryModule.act(function()
				-- upvalues: ToggleModule (upval), RenderTooltipResult (copy)
				ToggleModule(RenderTooltipResult.getByText("home"), nil)
			end)
			config.open = Mount - Mount3
			
			return config
		end)
		SignalsReactModule.useSignalState = UseSignalStateFunction
		assert(Success, (tostring(Result)))
		ExpectFunction(Result).toEqual({ mount = 3, equalInputs = 0, newContext = 2, open = 2 })
	end)
	ItFunction("SHOULD draw the anchor, and show the title and text once the tooltip opens", function()
		-- upvalues: renderTooltip (upval), prop (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval), ToggleModule (upval)
		local RenderTooltipResult = renderTooltip({
			title = prop("StringProp", "literal", "Early access"),
			text = prop("StringProp", "literal", "Join before everybody else."),
			anchor = prop("NestedComponentProp", "literal", { roblox_component = "AnchorIcon" })
		})
		local HomeByText = RenderTooltipResult.getByText("home")
		ExpectFunction(RenderTooltipResult.queryByText("Early access")).toBeNil()
		ReactTestingLibraryModule.act(function()
			-- upvalues: ToggleModule (upval), HomeByText (copy)
			ToggleModule(HomeByText, nil)
		end)
		ExpectFunction(RenderTooltipResult.getByText("Early access")).never.toBeNil()
		ExpectFunction(RenderTooltipResult.getByText("Join before everybody else.")).never.toBeNil()
	end)
	ItFunction("SHOULD draw a bound title's change, and draw the tooltip again once it is filtered out and back in", function()
		-- upvalues: SignalsModule (upval), renderTooltip (upval), prop (upval), ReactTestingLibraryModule (upval), ToggleModule (upval), ExpectFunction (upval)
		local EarlyAccess, EarlyAccess2 = SignalsModule.createSignal({ title = "Early access", hidden = false })
		local RenderTooltipResult = renderTooltip({
			title = prop("StringProp", "binding_path", "title"),
			text = prop("StringProp", "literal", "Join before everybody else."),
			anchor = prop("NestedComponentProp", "literal", { roblox_component = "AnchorIcon" })
		}, nil, nil, { filteredBy = "hidden", data = EarlyAccess })
		ReactTestingLibraryModule.act(function()
			-- upvalues: ToggleModule (upval), RenderTooltipResult (copy)
			ToggleModule(RenderTooltipResult.getByText("home"), nil)
		end)
		ExpectFunction(RenderTooltipResult.getByText("Early access")).never.toBeNil()
		ReactTestingLibraryModule.act(function()
			-- upvalues: EarlyAccess2 (copy)
			EarlyAccess2({ title = "Now open", hidden = false })
		end)
		ExpectFunction(RenderTooltipResult.queryByText("Early access")).toBeNil()
		ExpectFunction(RenderTooltipResult.getByText("Now open")).never.toBeNil()
		ReactTestingLibraryModule.act(function()
			-- upvalues: EarlyAccess2 (copy)
			EarlyAccess2({ title = "Now open", hidden = true })
		end)
		ExpectFunction(RenderTooltipResult.queryByText("home")).toBeNil()
		ExpectFunction(RenderTooltipResult.queryByText("Now open")).toBeNil()
		ReactTestingLibraryModule.act(function()
			-- upvalues: EarlyAccess2 (copy)
			EarlyAccess2({ title = "Back again", hidden = false })
		end)
		ReactTestingLibraryModule.act(function()
			-- upvalues: ToggleModule (upval), RenderTooltipResult (copy)
			ToggleModule(RenderTooltipResult.getByText("home"), nil)
		end)
		ExpectFunction(RenderTooltipResult.getByText("Back again")).never.toBeNil()
	end)
end)