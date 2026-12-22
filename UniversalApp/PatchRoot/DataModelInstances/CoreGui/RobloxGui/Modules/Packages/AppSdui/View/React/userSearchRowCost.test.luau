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
local MeasureMountModule = require(Parent.Dev.PageRuntimeDev.View.React.measureMount)
local AssertWithinCostModule = require(Parent.Dev.PageRuntimeDev.assertWithinCost)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback1 = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local Mount = require(Parent.Dev.PageRuntimeDev.Generated.ParityCosts)["app-sdui:modules/social/social-server-driven-ui/src/Components/SduiUserSearchTile.lua"].mount
local TemplateApiMessages = require(Parent.ServiceContractsProto).apppageplatform.templates.template_api_messages
local Callback: (() -> ())? = nil
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), Callback (ref)
	ReactTestingLibraryModule.cleanup()
	
	if Callback then
		Callback()
		Callback = nil
	end
end)

local function rowTemplate()
	-- upvalues: TemplateApiMessages (copy)
	return TemplateApiMessages.GetTemplatesResponse.jsonDecode({
		templates = {
			["search-people-tab-user-row"] = {
				roblox_component = "SearchPeopleTabUserRow",
				template = game:GetService("HttpService"):JSONDecode("{\"badgeTile\":{\"props\":{\"imageAspectRatio\":{\"literal\":1},\"titleText\":{\"bindingPath\":\"user_profile.combinedName\"},\"image\":{\"format\":{\"str\":\"rbxthumb://type=AvatarHeadShot&id={id}&w=150&h=150&includeBackground=true&includeprofileframe=true\",\"args\":{\"id\":{\"bindingPath\":\"user_id\"}}}},\"isContained\":{\"literal\":false},\"onActivated\":{\"value\":{\"openProfileAction\":{\"actionType\":\"ACTION_TYPE_OPEN_PROFILE\",\"actionParams\":{\"profileId\":{\"bindingPath\":\"user_id\"},\"profileType\":{\"literal\":\"User\"},\"source\":{\"literal\":\"PlayerSearch\"}}},\"telemetryHandler\":{\"literal\":\"PlayerTileClick\"},\"skipUnifiedLogging\":{\"literal\":true}}},\"cornerRadius\":{\"literal\":9999},\"footerComponent\":{\"literal\":{\"inputs\":{},\"robloxComponent\":\"\",\"inlineComponent\":{\"text\":{\"props\":{\"text\":{\"format\":{\"str\":\"@{username}\",\"args\":{\"username\":{\"bindingPath\":\"user_profile.username\"}}}},\"fontStyle\":{\"token\":\"Typography.CaptionLarge\"},\"textTruncate\":{\"literal\":\"SplitWord\"},\"textXAlignment\":{\"literal\":\"Center\"},\"tag\":{\"literal\":\"auto-y size-full-0\"},\"textStyle\":{\"token\":\"Color.Content.Default\"},\"textWrapped\":{\"literal\":false}},\"shared\":{\"componentType\":\"UI_COMPONENT_TYPE_TEXT\",\"data\":[],\"analyticsData\":{}}}}}},\"thumbnailOverlayComponent\":{\"conditional\":{\"options\":[{\"condition\":{\"comparison\":{\"field\":\"responsive.preferredInput\",\"op\":\"OP_NE\",\"stringValue\":\"Directional\"}},\"literal\":{\"inputs\":{},\"robloxComponent\":\"\",\"inlineComponent\":{\"slotOverlay\":{\"props\":{\"bottomRightSlot\":{\"literal\":{\"inputs\":{},\"robloxComponent\":\"\",\"inlineComponent\":{\"friendRequestButton\":{\"props\":{\"userId\":{\"bindingPath\":\"user_id\"},\"source\":{\"literal\":\"PlayerSearch\"},\"size\":{\"literal\":\"Small\"}},\"shared\":{\"componentType\":\"UI_COMPONENT_TYPE_FRIEND_REQUEST_BUTTON\",\"data\":[],\"analyticsData\":{}}}}}},\"padding\":{\"literal\":10}},\"shared\":{\"componentType\":\"UI_COMPONENT_TYPE_SLOT_OVERLAY\",\"data\":[],\"analyticsData\":{}}}}}}]}},\"thumbnailBackgroundStyle\":{\"token\":\"Color.Shift.Shift_300\"},\"titleFont\":{\"token\":\"Typography.TitleLarge\"},\"imagePadding\":{\"literal\":0},\"imageCornerRadius\":{\"literal\":9999},\"holdActionConfig\":{\"literal\":{\"onHoldCompleted\":{\"value\":{\"requestFriendshipAction\":{\"actionType\":\"ACTION_TYPE_REQUEST_FRIENDSHIP\",\"actionParams\":{\"targetUserId\":{\"bindingPath\":\"user_id\"},\"source\":{\"literal\":\"PlayerSearch\"}}}}},\"focusNavigationEventName\":{\"literal\":\"HoldToAddFriend\"},\"keyCode\":{\"literal\":\"KEY_CODE_BUTTON_A\"}}},\"titleTextXAlignment\":{\"literal\":\"TEXT_X_ALIGNMENT_CENTER\"},\"thumbnailPadding\":{\"literal\":5}},\"shared\":{\"componentType\":\"UI_COMPONENT_TYPE_BADGE_TILE\",\"data\":[{\"contentType\":\"HYDRATION_CONTENT_TYPE_USER_PROFILE\",\"idBinding\":{\"inputPath\":\"user_id\"},\"alias\":\"user_profile\",\"clientFetch\":false,\"requiredFields\":[],\"required\":false,\"clientHints\":[]}],\"analyticsData\":{\"id\":{\"bindingPath\":\"user_id\"},\"playerId\":{\"bindingPath\":\"user_id\"},\"playerName\":{\"bindingPath\":\"user_profile.username\"},\"itemPosition\":{\"bindingPath\":\"item_position\"},\"userSearchSessionId\":{\"bindingPath\":\"user_search_session_id\"}}}}}")
			}
		}
	}).templates["search-people-tab-user-row"].template
end

local function mountRows(p1)
	-- upvalues: Callback1 (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), Parent (copy), rowTemplate (copy), ShellTestStructureModule (copy), CreateAppShellModule (copy), CreatePageViewModelModule (copy), SignalsModule (copy), BuildConfigForComponentFunction (copy), CreateBuilderConfigModule (copy), ChildNodeFunction (copy), Callback (ref), TypedReactModule (copy), SduiNodeModule (copy), ReactTestingLibraryModule (copy), FoundationModule (copy)
	local _, CallbackResult2 = Callback1(nil, { flags = AllOnHostFlagsModule(DefaultHostFlagsModule()) })
	require(Parent.AppSdui.View.React.registerAppSdui)()
	require(Parent.AppSdui.installAppSdui)()
	local RowTemplateResult = rowTemplate()
	local ShellTestStructureModuleResult = ShellTestStructureModule({ bar = { "Home" } })
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	local t = {}
	local _, PageViewModelModule2 = CreatePageViewModelModule({
		resource = { page = "Home", data = SignalsModule.createSignal(nil) },
		create = function(p2)
			-- upvalues: p1 (copy), BuildConfigForComponentFunction (upval), RowTemplateResult (copy), CreateBuilderConfigModule (upval), SignalsModule (upval), t (copy), ChildNodeFunction (upval)
			for i = 1, p1 do
				local Signal, _ = SignalsModule.createSignal({
					config = BuildConfigForComponentFunction(RowTemplateResult, function()
						-- upvalues: i (copy)
						return {
							user_search_session_id = "uuid-1",
							user_id = tostring(i + 1000),
							item_position = i
						}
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
					})),
					sduiContext = {
						appPage = "Home",
						dependencies = {
							logger = { reportError = function() end }
						}
					},
					debugName = `row{i}`
				})
				t[i] = ChildNodeFunction(p2, Signal)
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
	
	local Elements = {}
	
	for i, value in t do
		Elements[`Row{i}`] = TypedReactModule.createElement(SduiNodeModule, { node = value(false) })
	end
	ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, Elements))
end

local function measure(p3)
	-- upvalues: MeasureMountModule (copy), mountRows (copy), ReactTestingLibraryModule (copy), Callback (ref)
	local MeasureMountModuleResult = MeasureMountModule(function()
		-- upvalues: mountRows (upval), p3 (copy)
		mountRows(p3)
	end, { SduiNode = "SduiNode" })
	MeasureMountModuleResult.stop()
	ReactTestingLibraryModule.cleanup()
	
	if Callback then
		Callback()
		Callback = nil
	end
	local Renders = 0
	local Total = 0
	
	for _, render in MeasureMountModuleResult.renders do
		Renders += render
	end
	for _, effect in MeasureMountModuleResult.effects do
		Total += effect
	end
	return {
		signals = MeasureMountModuleResult.nodes.signals,
		computeds = MeasureMountModuleResult.nodes.computeds,
		effects = MeasureMountModuleResult.nodes.effects + Total,
		renders = Renders
	}
end

DescribeFunction("the People tab's user row, one page of 25 users", function()
	-- upvalues: ItFunction (copy), measure (copy), AssertWithinCostModule (copy), Mount (copy), ExpectFunction (copy)
	ItFunction("SHOULD make no more reactive nodes per row than lua-apps' UserSearchTile", function()
		-- upvalues: measure (upval), AssertWithinCostModule (upval), Mount (upval), ExpectFunction (upval)
		measure(1)
		local MeasureResult = measure(1)
		local MeasureResult1 = measure(25)
		local config = {
			signals = (MeasureResult1.signals - MeasureResult.signals) / 24,
			computeds = (MeasureResult1.computeds - MeasureResult.computeds) / 24,
			effects = (MeasureResult1.effects - MeasureResult.effects) / 24,
			renders = (MeasureResult1.renders - MeasureResult.renders) / 24
		}
		print(`People row per row: {config.signals} signals, {config.computeds} computeds, {config.effects} effects, {config.renders} renders`)
		AssertWithinCostModule(Mount, config)
		ExpectFunction(config.signals).toBeLessThanOrEqual(Mount.luaApps.signals)
		ExpectFunction(config.computeds).toBeLessThanOrEqual(Mount.luaApps.computeds)
		ExpectFunction(config.effects).toBeLessThanOrEqual(Mount.luaApps.effects)
		ExpectFunction(config.renders).toBeLessThanOrEqual(Mount.luaApps.renders)
	end)
end)