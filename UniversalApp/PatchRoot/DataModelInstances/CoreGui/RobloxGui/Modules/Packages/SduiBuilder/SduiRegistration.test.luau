local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
JestGlobalsModule.beforeEach(function()
	-- upvalues: Callback (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy)
	Callback({ flags = AllOnHostFlagsModule(DefaultHostFlagsModule()) })
end)
local SduiClientBindingBuilderModule = require(SduiBuilder.SduiClientBindingBuilder)
local SduiRegistrationModule = require(SduiBuilder.SduiRegistration)
local config = {
	appPage = "TEST_PAGE",
	debugName = "TEST_DEBUG_NAME",
	getPropBuilder = function()
		return function(_, p1)
			return p1, "Literal"
		end
	end,
	getTemplateForRobloxComponent = function() end
}

local function experimentalTemplate(Experimental_type)
	return {
		kind = {
			type = "experimental_component",
			value = {
				shared = {
					component_type = "UI_COMPONENT_TYPE_EXPERIMENTAL",
					data = {}
				},
				experimental_type = Experimental_type
			}
		}
	}
end

local function _(Experimental_type)
	-- upvalues: SduiClientBindingBuilderModule (copy), experimentalTemplate (copy), config (copy)
	return SduiClientBindingBuilderModule.buildConfigForComponent(experimentalTemplate(Experimental_type), function()
		return {}
	end, config)
end

DescribeFunction("SduiRegistration local types", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), SduiClientBindingBuilderModule (copy), experimentalTemplate (copy), config (copy), SduiRegistrationModule (copy)
	ItFunction("SHOULD reject an experimental_type in neither the enum nor the installed local types", function()
		-- upvalues: ExpectFunction (upval), SduiClientBindingBuilderModule (upval), experimentalTemplate (upval), config (upval)
		ExpectFunction(function()
			-- upvalues: SduiClientBindingBuilderModule (upval), experimentalTemplate (upval), config (upval)
			local _ = SduiClientBindingBuilderModule.buildConfigForComponent(experimentalTemplate("LocalOnlyWidget"), function()
				return {}
			end, config)
		end).toThrow("Could not determine ui component type")
	end)
	ItFunction("SHOULD resolve an installed local component type, and keep enum types resolving", function()
		-- upvalues: SduiRegistrationModule (upval), ExpectFunction (upval), SduiClientBindingBuilderModule (upval), experimentalTemplate (upval), config (upval)
		SduiRegistrationModule.installLocalTypes({
			components = { "LocalOnlyWidget" },
			actions = { "LocalOnlyAction" }
		})
		ExpectFunction(SduiClientBindingBuilderModule.buildConfigForComponent(experimentalTemplate("LocalOnlyWidget"), function()
			return {}
		end, config).componentType).toBe("LocalOnlyWidget")
		ExpectFunction(SduiClientBindingBuilderModule.buildConfigForComponent(experimentalTemplate("Card"), function()
			return {}
		end, config).componentType).toBe("Card")
		ExpectFunction(SduiRegistrationModule.getLocalType("actions", "LocalOnlyAction")).toBe("LocalOnlyAction")
		ExpectFunction(SduiRegistrationModule.getLocalType("actions", "LocalOnlyWidget")).toBeNil()
		ExpectFunction(function()
			-- upvalues: SduiClientBindingBuilderModule (upval), experimentalTemplate (upval), config (upval)
			local _ = SduiClientBindingBuilderModule.buildConfigForComponent(experimentalTemplate("StillUnknown"), function()
				return {}
			end, config)
		end).toThrow("Could not determine ui component type")
	end)
end)