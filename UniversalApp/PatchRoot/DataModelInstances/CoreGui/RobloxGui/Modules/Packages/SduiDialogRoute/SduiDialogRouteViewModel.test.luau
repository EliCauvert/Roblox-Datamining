local SduiDialogRoute = script:FindFirstAncestor("SduiDialogRoute")
local Parent = SduiDialogRoute.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local CreatePageViewModelModule = require(Parent.PageRuntime.createPageViewModel)
local JsonAdapterModule = require(Parent.PageRuntime.jsonAdapter)
local SduiDialogRouteDefinitionModule = require(SduiDialogRoute.Generated.SduiDialogRouteDefinition)
local SduiDialogRoute1 = require(Parent.SduiFoundation.Generated.SduiFoundationSheetRoutes).SduiDialogRoute
local SduiDialogRouteViewModelModule = require(script.Parent.SduiDialogRouteViewModel)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
local Count = 0

local function create(p1)
	-- upvalues: Callback (copy), Count (ref), SduiDialogRoute1 (copy), CreatePageFunction (copy), SduiDialogRouteDefinitionModule (copy), JsonAdapterModule (copy), CreatePageViewModelModule (copy), SduiDialogRouteViewModelModule (copy)
	local CallbackResult = Callback()
	Count += 1
	local EntryName: string = `entry-modal-{Count}`
	
	if p1 ~= nil then
		SduiDialogRoute1.attach(p1)(EntryName)
	end
	return CreatePageViewModelModule({
		resource = CreatePageFunction({
			definition = SduiDialogRouteDefinitionModule,
			adapter = JsonAdapterModule
		}),
		create = SduiDialogRouteViewModelModule,
		routeParameters = {},
		entryKey = EntryName,
		entry = {
			key = EntryName,
			name = SduiDialogRouteDefinitionModule.route,
			scope = { onDispose = function() end }
		}
	}), CallbackResult
end

DescribeFunction("SduiDialogRoute page ViewModel", function()
	-- upvalues: ItFunction (copy), create (copy), ExpectFunction (copy), Count (ref)
	ItFunction("SHOULD render the payload's config as its root node", function()
		-- upvalues: create (upval), ExpectFunction (upval)
		local RootResult = create({
			sduiContext = { appPage = "Home", dependencies = {} },
			build = function()
				return { componentType = "Dialog", props = {} }
			end
		}).root(false)
		ExpectFunction(RootResult).never.toBeNil()
		ExpectFunction(RootResult.componentType).toBe("Dialog")
	end)
	ItFunction("SHOULD build the config with route info linked to its own entry, whatever the opener's owners", function()
		-- upvalues: create (upval), ExpectFunction (upval), Count (upval)
		local List = {}
		create({
			sduiContext = { appPage = "Home", dependencies = {} },
			build = function(Callback)
				-- upvalues: List (copy)
				table.insert(List, (Callback()))
				
				return { componentType = "Dialog", props = {} }
			end
		})
		ExpectFunction(#List).toBe(1)
		ExpectFunction(List[1].entry.key).toBe(`entry-modal-{Count}`)
	end)
	ItFunction("SHOULD draw nothing and log a shell error when opened with no payload", function()
		-- upvalues: create (upval), ExpectFunction (upval)
		local CreateResult, CreateResult2 = create(nil)
		ExpectFunction(CreateResult.root(false)).toBeNil()
		ExpectFunction(#CreateResult2.recorded.logs).toBe(1)
	end)
end)