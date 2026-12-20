local Parent = script:FindFirstAncestor("AppSdui").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
require(Parent.Foundation)
local Callback = FakeRuntimeHostsModule(AfterEach)
ItFunction("SHOULD register the neutral types, the components' neutral half, then their React Views", function()
	-- upvalues: Callback (copy), Parent (copy), ExpectFunction (copy)
	Callback()
	local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
	local SduiComponentTypeModule = require(Parent.SduiBuilder.Generated.SduiComponentType)
	local GetSduiActionHandlerRegistryModule = require(Parent.SduiBuilder.getSduiActionHandlerRegistry)
	local GetSduiComponentRegistryModule = require(Parent.SduiBuilder.getSduiComponentRegistry)
	local GetSduiNodeDefinitionsModule = require(Parent.SduiRenderer.getSduiNodeDefinitions)
	local GetSduiComponentViewsModule = require(Parent.SduiRenderer.View.React.getSduiComponentViews)
	require(Parent.AppSdui.View.React.registerAppSdui)()
	ExpectFunction(GetSduiActionHandlerRegistryModule().get(SduiActionTypeModule.OpenGameDetails)).never.toBeNil()
	ExpectFunction(GetSduiComponentRegistryModule().get(SduiComponentTypeModule.GameTile)).never.toBeNil()
	ExpectFunction(GetSduiNodeDefinitionsModule().get(SduiComponentTypeModule.GameTile)).never.toBeNil()
	ExpectFunction(GetSduiComponentViewsModule().get(SduiComponentTypeModule.GameTile)).never.toBeNil()
end)