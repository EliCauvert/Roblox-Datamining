local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Jest = JestGlobalsModule.jest
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local AfterAllFunction = JestGlobalsModule.afterAll
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
JestGlobalsModule.beforeEach(function()
	-- upvalues: Callback (copy)
	Callback()
end)
local SignalsModule = require(Parent.Signals)
local SduiMockUtilitiesModule = require(Parent.Dev.SduiBuilderDev.SduiMockUtilities)
local CreateDataHydrationMockModule = require(Parent.Dev.SduiBuilderDev.TestHelpers.createDataHydrationMock)
local LocalizationService = game:GetService("LocalizationService")
JestGlobalsModule.beforeEach(function()
	-- upvalues: CreateDataHydrationMockModule (copy), Jest (copy), SignalsModule (copy)
	CreateDataHydrationMockModule.installDataHydrationMock(function()
		-- upvalues: CreateDataHydrationMockModule (upval), Jest (upval), SignalsModule (upval)
		return CreateDataHydrationMockModule.createDataHydrationMock({
			Badges = {
				getBadgeInfoStore = Jest.fn(function()
					-- upvalues: Jest (upval), SignalsModule (upval)
					return {
						getBadgeInfo = Jest.fn(function()
							-- upvalues: SignalsModule (upval)
							return {
								data = SignalsModule.createSignal({ playerCount = 12345 }),
								status = SignalsModule.createSignal("Ready")
							}
						end)
					}
				end)
			}
		})
	end)
end)
Jest.mock(SduiBuilder.SduiLogger, function()
	-- upvalues: Jest (copy)
	return { reportError = Jest.fn() }
end)
local BuildInputsForNestedComponentModule = require(script.Parent.buildInputsForNestedComponent)

local function _(p1)
	return function()
		-- upvalues: p1 (copy)
		return p1
	end
end

local config = {
	appPage = "TestPage",
	debugName = "TestComponent",
	getTemplateForRobloxComponent = Jest.fn(),
	getPropBuilder = Jest.fn(),
	resolveLocalizedLiteral = Jest.fn(function(p1): string
		assert(p1 and p1.key == "visits_template", "unexpected translation ref")
		
		return "Visits: {x}"
	end)
}
DescribeFunction("buildInputsForNestedComponent", function()
	-- upvalues: AfterAllFunction (copy), Jest (copy), ItFunction (copy), Parent (copy), BuildInputsForNestedComponentModule (copy), config (copy), LocalizationService (copy), ExpectFunction (copy), SduiMockUtilitiesModule (copy)
	AfterAllFunction(function()
		-- upvalues: Jest (upval)
		Jest.clearAllMocks()
	end)
	ItFunction("SHOULD resolve TemplateArg.format with per-arg TYPE_NUMBER_ABBREVIATE", function()
		-- upvalues: Parent (upval), BuildInputsForNestedComponentModule (upval), config (upval), LocalizationService (upval), ExpectFunction (upval)
		local NumberLocalizationModule = require(Parent.Localization.NumberLocalization)
		local t = {}
		local config1 = { badge = { contentType = "badge", id = "1" } }
		
		local function v14()
			-- upvalues: config1 (copy)
			return config1
		end
		
		BuildInputsForNestedComponentModule(v14, {
			text = {
				kind = {
					type = "format",
					value = {
						str = "{x}",
						args = {
							x = {
								kind = { type = "binding_path", value = "badge.playerCount" },
								formatter = { type = "TYPE_NUMBER_ABBREVIATE" }
							}
						}
					}
				}
			}
		}, v14, false, t, config)
		ExpectFunction(t.text).toBe((NumberLocalizationModule.abbreviate(12345, LocalizationService.RobloxLocaleId)))
	end)
	ItFunction("SHOULD resolve TemplateArg.format when StringFormat uses translation instead of str", function()
		-- upvalues: Parent (upval), BuildInputsForNestedComponentModule (upval), config (upval), LocalizationService (upval), ExpectFunction (upval)
		local NumberLocalizationModule = require(Parent.Localization.NumberLocalization)
		local t = {}
		local config1 = { badge = { contentType = "badge", id = "1" } }
		
		local function v18()
			-- upvalues: config1 (copy)
			return config1
		end
		
		BuildInputsForNestedComponentModule(v18, {
			text = {
				kind = {
					type = "format",
					value = {
						translation = {
							namespace = "Common",
							key = "visits_template",
							map_key = "x"
						},
						args = {
							x = {
								kind = { type = "binding_path", value = "badge.playerCount" },
								formatter = { type = "TYPE_NUMBER_ABBREVIATE" }
							}
						}
					}
				}
			}
		}, v18, false, t, config)
		ExpectFunction(t.text).toBe("Visits: " .. NumberLocalizationModule.abbreviate(12345, LocalizationService.RobloxLocaleId))
		ExpectFunction(config.resolveLocalizedLiteral).toHaveBeenCalled()
	end)
	ItFunction("SHOULD still resolve literal nested inputs", function()
		-- upvalues: BuildInputsForNestedComponentModule (upval), SduiMockUtilitiesModule (upval), config (upval), ExpectFunction (upval)
		local t = {}
		local t1 = {}
		local t2 = {}
		BuildInputsForNestedComponentModule(function()
			-- upvalues: t1 (copy)
			return t1
		end, {
			label = SduiMockUtilitiesModule.createMockInputForNestedComponent("literal", "hello")
		}, function()
			-- upvalues: t2 (copy)
			return t2
		end, false, t, config)
		ExpectFunction(t.label).toBe("hello")
	end)
	ItFunction("SHOULD still resolve binding_path nested inputs", function()
		-- upvalues: BuildInputsForNestedComponentModule (upval), SduiMockUtilitiesModule (upval), config (upval), ExpectFunction (upval)
		local t = {}
		local config1 = { badge = { contentType = "badge", id = "1" } }
		
		local function v24()
			-- upvalues: config1 (copy)
			return config1
		end
		
		BuildInputsForNestedComponentModule(v24, {
			count = SduiMockUtilitiesModule.createMockInputForNestedComponent("binding_path", "badge.playerCount")
		}, v24, false, t, config)
		ExpectFunction(t.count).toBe(12345)
	end)
	ItFunction("SHOULD still resolve translation nested inputs", function()
		-- upvalues: config (upval), Jest (upval), BuildInputsForNestedComponentModule (upval), SduiMockUtilitiesModule (upval), ExpectFunction (upval)
		local t = {}
		local Copy = table.clone(config)
		Copy.resolveLocalizedLiteral = Jest.fn(function(): string
			return "translated"
		end)
		local t1 = {}
		local t2 = {}
		BuildInputsForNestedComponentModule(function()
			-- upvalues: t1 (copy)
			return t1
		end, {
			title = SduiMockUtilitiesModule.createMockInputForNestedComponent("translation", { namespace = "n", key = "k", map_key = "m" })
		}, function()
			-- upvalues: t2 (copy)
			return t2
		end, false, t, Copy)
		ExpectFunction(t.title).toBe("translated")
	end)
end)