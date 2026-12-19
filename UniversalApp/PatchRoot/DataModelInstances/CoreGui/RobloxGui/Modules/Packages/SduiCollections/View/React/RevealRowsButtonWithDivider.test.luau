local SduiCollections = script:FindFirstAncestor("SduiCollections")
local Parent = SduiCollections.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local GetSduiNodeDefinitionsModule = require(Parent.SduiRenderer.getSduiNodeDefinitions)
local GetSduiComponentViewsModule = require(Parent.SduiRenderer.View.React.getSduiComponentViews)
local SduiNodeModule = require(Parent.SduiRenderer.View.React.SduiNode)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SduiRevealRowsButtonWithDividerModule = require(SduiCollections.Mappings.SduiRevealRowsButtonWithDivider)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
local v1 = nil

local function ButtonProbe(p1)
	-- upvalues: v1 (ref)
	v1 = p1
	
	return nil
end

AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), v1 (ref)
	ReactTestingLibraryModule.cleanup()
	v1 = nil
end)
DescribeFunction("RevealRowsButtonWithDivider wrapper", function()
	-- upvalues: ItFunction (copy), Callback (copy), GetSduiNodeDefinitionsModule (copy), GetSduiComponentViewsModule (copy), ButtonProbe (copy), CreateViewModelParentModule (copy), Jest (copy), SduiRevealRowsButtonWithDividerModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), SduiNodeModule (copy), ExpectFunction (copy), v1 (ref)
	ItFunction("SHOULD hand the CTA the reveal's onActivated and keep its own props", function()
		-- upvalues: Callback (upval), GetSduiNodeDefinitionsModule (upval), GetSduiComponentViewsModule (upval), ButtonProbe (upval), CreateViewModelParentModule (upval), Jest (upval), SduiRevealRowsButtonWithDividerModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), SduiNodeModule (upval), ExpectFunction (upval), v1 (upval)
		Callback()
		GetSduiNodeDefinitionsModule().register("Button", function()
			return {}
		end)
		GetSduiComponentViewsModule().register("Button", function()
			-- upvalues: ButtonProbe (upval)
			return { component = ButtonProbe }
		end)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local FnResult = Jest.fn()
		local config = {
			props = function()
				-- upvalues: FnResult (copy)
				return {
					ctaComponent = {
						componentType = "Button",
						props = { text = "Custom CTA" },
						analyticsContext = {}
					},
					onActivated = FnResult
				}
			end,
			sduiContext = function()
				return {
					appPage = "Home",
					dependencies = {
						logger = { reportError = function() end }
					}
				}
			end
		}
		ReactTestingLibraryModule.render(TypedReactModule.createElement(SduiNodeModule, {
			node = SduiRevealRowsButtonWithDividerModule.create(config, {
				inputs = function()
					return {}
				end,
				configs = function(_, p1)
					-- upvalues: config (copy)
					return { ctaComponent = config.props(p1).ctaComponent }
				end
			}).slotNodes(ViewModelParentModule, config).ctaComponent(false)
		}))
		ExpectFunction(v1.text).toBe("Custom CTA")
		ReactTestingLibraryModule.act(function()
			-- upvalues: v1 (upval)
			v1.onActivated()
		end)
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		ViewModelParentModule2()
	end)
end)