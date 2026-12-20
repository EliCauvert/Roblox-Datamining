local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Jest = JestGlobalsModule.jest
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local AfterAllFunction = JestGlobalsModule.afterAll
local BeforeEachFunction = JestGlobalsModule.beforeEach
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
JestGlobalsModule.beforeEach(function()
	-- upvalues: Callback (copy)
	Callback()
end)
local SignalsModule = require(Parent.Signals)
local SduiMockUtilitiesModule = require(Parent.Dev.SduiBuilderDev.SduiMockUtilities)
local CreateDataHydrationMockModule = require(Parent.Dev.SduiBuilderDev.TestHelpers.createDataHydrationMock)
local FireActivatedModule = require(Parent.Dev.SduiBuilderDev.TestHelpers.fireActivated)

local function _(p1)
	return function()
		-- upvalues: p1 (copy)
		return p1
	end
end

local CreateBuilderConfigModule = nil
local BuildActionPropModule = nil
local SduiContextRouteInfoModule = nil
local t = {}

local function buildActionFunction(...)
	-- upvalues: BuildActionPropModule (ref)
	return (BuildActionPropModule(...))
end

local _ = function()
	-- upvalues: CreateBuilderConfigModule (ref), Jest (copy)
	return CreateBuilderConfigModule({
		appPage = "TEST_PAGE",
		debugName = "TEST_DEBUG_NAME",
		configKey = "TEST_CONFIG_KEY",
		getTemplateForRobloxComponent = Jest.fn(),
		resolveTranslation = Jest.fn()
	})
end

local config = { name = "Test Badge", description = "Badge Description" }
DescribeFunction("buildActionProp", function()
	-- upvalues: Jest (copy), SduiBuilder (copy), JestGlobalsModule (copy), CreateDataHydrationMockModule (copy), SignalsModule (copy), config (copy), CreateBuilderConfigModule (ref), BuildActionPropModule (ref), SduiContextRouteInfoModule (ref), BeforeEachFunction (copy), AfterAllFunction (copy), ItFunction (copy), buildActionFunction (copy), t (copy), ExpectFunction (copy), SduiMockUtilitiesModule (copy), FireActivatedModule (copy)
	local FnResult = Jest.fn()
	local FnResult1 = Jest.fn(function()
		-- upvalues: FnResult (copy)
		return { skipDefaultActionReport = false, handler = FnResult }
	end)
	Jest.mock(SduiBuilder.getSduiActionHandlerRegistry, function()
		-- upvalues: Jest (upval), FnResult1 (copy)
		return Jest.fn(function()
			-- upvalues: FnResult1 (upval)
			return { get = FnResult1 }
		end)
	end)
	local self = setmetatable({}, { __index = { navigation = "mock" } })
	Jest.mock(SduiBuilder.getSduiServiceDependenciesStore, function()
		-- upvalues: Jest (upval), self (copy)
		return Jest.fn(function()
			-- upvalues: Jest (upval), self (upval)
			return {
				getDependencies = Jest.fn(function()
					-- upvalues: self (upval)
					return self
				end)
			}
		end)
	end)
	JestGlobalsModule.beforeEach(function()
		-- upvalues: CreateDataHydrationMockModule (upval), Jest (upval), SignalsModule (upval), config (upval)
		CreateDataHydrationMockModule.installDataHydrationMock(function()
			-- upvalues: CreateDataHydrationMockModule (upval), Jest (upval), SignalsModule (upval), config (upval)
			return CreateDataHydrationMockModule.createDataHydrationMock({
				Badges = {
					getBadgeInfoStore = Jest.fn(function()
						-- upvalues: Jest (upval), SignalsModule (upval), config (upval)
						return {
							getBadgeInfo = Jest.fn(function()
								-- upvalues: SignalsModule (upval), config (upval)
								return {
									data = SignalsModule.createSignal(config),
									status = SignalsModule.createSignal("Ready")
								}
							end)
						}
					end)
				}
			})
		end)
	end)
	local FnResult2 = Jest.fn()
	local FnResult3 = Jest.fn(function()
		return nil
	end)
	Jest.mock(SduiBuilder.getSduiTelemetryHandlerNameRegistry, function()
		-- upvalues: Jest (upval), FnResult3 (copy)
		return Jest.fn(function()
			-- upvalues: FnResult3 (upval)
			return { get = FnResult3 }
		end)
	end)
	Jest.mock(SduiBuilder.getSduiDefaultActionHandler, function()
		-- upvalues: Jest (upval), FnResult2 (copy)
		return Jest.fn(function()
			-- upvalues: FnResult2 (upval)
			return {
				get = function()
					-- upvalues: FnResult2 (upval)
					return FnResult2
				end
			}
		end)
	end)
	local FnResult4 = Jest.fn()
	local FnResult5 = Jest.fn()
	self.logger = { reportError = FnResult5, reportCounter = FnResult4 }
	Jest.mock(SduiBuilder.SduiLogger, function()
		-- upvalues: FnResult4 (copy), FnResult5 (copy)
		return { reportCounter = FnResult4, reportError = FnResult5 }
	end)
	CreateBuilderConfigModule = require(SduiBuilder.createBuilderConfig)
	BuildActionPropModule = require(script.Parent.buildActionProp)
	SduiContextRouteInfoModule = require(SduiBuilder.sduiContextRouteInfo)
	BeforeEachFunction(function()
		-- upvalues: Jest (upval), FnResult (copy), FnResult2 (copy), FnResult3 (copy)
		Jest.clearAllMocks()
		FnResult.mockReset()
		FnResult2.mockReset()
		FnResult3.mockReset()
		FnResult3.mockReturnValue(nil)
	end)
	AfterAllFunction(function()
		-- upvalues: Jest (upval)
		Jest.clearAllMocks()
	end)
	ItFunction("SHOULD return the value the action handler returns", function()
		-- upvalues: FnResult (copy), buildActionFunction (upval), CreateBuilderConfigModule (upval), Jest (upval), t (upval), ExpectFunction (upval)
		local config = { refreshed = true }
		FnResult.mockReturnValue(config)
		local t1 = {}
		local t2 = {}
		ExpectFunction(buildActionFunction("value", {
			kind = {
				value = { action_type = "ACTION_TYPE_OPEN_GAME_DETAILS" }
			}
		}, function()
			-- upvalues: t1 (copy)
			return t1
		end, function()
			-- upvalues: t2 (copy)
			return t2
		end, CreateBuilderConfigModule({
			appPage = "TEST_PAGE",
			debugName = "TEST_DEBUG_NAME",
			configKey = "TEST_CONFIG_KEY",
			getTemplateForRobloxComponent = Jest.fn(),
			resolveTranslation = Jest.fn()
		}), t)({})).toBe(config)
	end)
	ItFunction("SHOULD execute action handler when action function is called", function()
		-- upvalues: buildActionFunction (upval), CreateBuilderConfigModule (upval), Jest (upval), t (upval), ExpectFunction (upval), FnResult (copy)
		local t1 = {}
		local t2 = {}
		buildActionFunction("value", {
			kind = {
				value = { action_type = "ACTION_TYPE_OPEN_GAME_DETAILS" }
			}
		}, function()
			-- upvalues: t1 (copy)
			return t1
		end, function()
			-- upvalues: t2 (copy)
			return t2
		end, CreateBuilderConfigModule({
			appPage = "TEST_PAGE",
			debugName = "TEST_DEBUG_NAME",
			configKey = "TEST_CONFIG_KEY",
			getTemplateForRobloxComponent = Jest.fn(),
			resolveTranslation = Jest.fn()
		}), t)({})
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
	end)
	ItFunction("SHOULD fail an action lua-apps knows but the app has no handler for, and count the press with its name", function()
		-- upvalues: FnResult1 (copy), BuildActionPropModule (upval), CreateBuilderConfigModule (upval), Jest (upval), t (upval), ExpectFunction (upval), FnResult4 (copy)
		FnResult1.mockReturnValueOnce(nil)
		local t1 = {}
		local t2 = {}
		local Value, Value2, Value3 = BuildActionPropModule("value", {
			kind = {
				value = { action_type = "ACTION_TYPE_OPEN_GAME_DETAILS" }
			}
		}, function()
			-- upvalues: t1 (copy)
			return t1
		end, function()
			-- upvalues: t2 (copy)
			return t2
		end, CreateBuilderConfigModule({
			appPage = "TEST_PAGE",
			debugName = "TEST_DEBUG_NAME",
			configKey = "TEST_CONFIG_KEY",
			getTemplateForRobloxComponent = Jest.fn(),
			resolveTranslation = Jest.fn()
		}), t)
		ExpectFunction(Value2).toBe("Failed")
		ExpectFunction((tostring(Value3))).toContain("Could not find action for actionType: OpenGameDetails")
		FnResult4.mockClear()
		Value({})
		ExpectFunction(FnResult4).toHaveBeenCalledTimes(1)
		ExpectFunction(FnResult4.mock.calls[1][2].name).toBe("OpenGameDetails")
	end)
	ItFunction("SHOULD fail a published-only action as unmapped, counting the press with no name", function()
		-- upvalues: BuildActionPropModule (upval), CreateBuilderConfigModule (upval), Jest (upval), t (upval), ExpectFunction (upval), FnResult4 (copy)
		local t1 = {}
		local t2 = {}
		local Value, Value2, Value3 = BuildActionPropModule("value", {
			kind = { value = { action_type = "ACTION_TYPE_DOWNLOAD_APP" } }
		}, function()
			-- upvalues: t1 (copy)
			return t1
		end, function()
			-- upvalues: t2 (copy)
			return t2
		end, CreateBuilderConfigModule({
			appPage = "TEST_PAGE",
			debugName = "TEST_DEBUG_NAME",
			configKey = "TEST_CONFIG_KEY",
			getTemplateForRobloxComponent = Jest.fn(),
			resolveTranslation = Jest.fn()
		}), t)
		ExpectFunction(Value2).toBe("Failed")
		ExpectFunction((tostring(Value3))).toContain("Could not map actionType: ACTION_TYPE_DOWNLOAD_APP")
		FnResult4.mockClear()
		Value({})
		ExpectFunction(FnResult4).toHaveBeenCalledTimes(1)
		ExpectFunction(FnResult4.mock.calls[1][2].name).toBeNil()
	end)
	ItFunction("SHOULD build action params when provided", function()
		-- upvalues: SduiMockUtilitiesModule (upval), buildActionFunction (upval), CreateBuilderConfigModule (upval), Jest (upval), t (upval), FnResult (copy), ExpectFunction (upval)
		local t1 = {}
		local t2 = {}
		buildActionFunction("value", {
			kind = {
				value = {
					action_type = "ACTION_TYPE_OPEN_GAME_DETAILS",
					action_params = {
						pageId = {
							descriptor = { name = "StringProp" },
							kind = SduiMockUtilitiesModule.createLiteralKind("HomePage")
						}
					}
				}
			}
		}, function()
			-- upvalues: t1 (copy)
			return t1
		end, function()
			-- upvalues: t2 (copy)
			return t2
		end, CreateBuilderConfigModule({
			appPage = "TEST_PAGE",
			debugName = "TEST_DEBUG_NAME",
			configKey = "TEST_CONFIG_KEY",
			getTemplateForRobloxComponent = Jest.fn(),
			resolveTranslation = Jest.fn()
		}), t)({})
		ExpectFunction(FnResult.mock.calls[1][1].actionParams.pageId).toBe("HomePage")
	end)
	ItFunction("SHOULD hand the action handler the compiled template's literal params read-only", function()
		-- upvalues: SduiBuilder (upval), SduiMockUtilitiesModule (upval), CreateBuilderConfigModule (upval), Jest (upval), FnResult (copy), ExpectFunction (upval)
		local t = {}
		require(SduiBuilder.SduiClientBindingBuilder).buildConfigForComponent({
			kind = {
				value = {
					shared = { component_type = "UI_COMPONENT_TYPE_BUTTON" },
					props = {
						on_activated = {
							descriptor = { name = "ActionProp" },
							kind = {
								type = "value",
								value = {
									kind = {
										value = {
											action_type = "ACTION_TYPE_OPEN_GAME_DETAILS",
											action_params = {
												tags = {
													descriptor = { name = "StringArrayProp" },
													kind = SduiMockUtilitiesModule.createLiteralKind({ "a", "b" })
												}
											}
										}
									}
								}
							}
						}
					}
				}
			}
		}, function()
			-- upvalues: t (copy)
			return t
		end, CreateBuilderConfigModule({
			appPage = "TEST_PAGE",
			debugName = "TEST_DEBUG_NAME",
			configKey = "TEST_CONFIG_KEY",
			getTemplateForRobloxComponent = Jest.fn(),
			resolveTranslation = Jest.fn()
		}), nil).props.onActivated({})
		local ActionParams = FnResult.mock.calls[1][1].actionParams
		ExpectFunction(ActionParams.tags).toEqual({ "a", "b" })
		ExpectFunction(table.isfrozen(ActionParams.tags)).toBe(true)
	end)
	ItFunction("SHOULD merge paramOverrides over template action params if it's a table", function()
		-- upvalues: SduiMockUtilitiesModule (upval), buildActionFunction (upval), CreateBuilderConfigModule (upval), Jest (upval), t (upval), FnResult (copy), ExpectFunction (upval)
		local t1 = {}
		local t2 = {}
		buildActionFunction("value", {
			kind = {
				value = {
					action_type = "ACTION_TYPE_OPEN_GAME_DETAILS",
					action_params = {
						pageId = {
							descriptor = { name = "StringProp" },
							kind = SduiMockUtilitiesModule.createLiteralKind("HomePage")
						},
						other = {
							descriptor = { name = "StringProp" },
							kind = SduiMockUtilitiesModule.createLiteralKind("fromTemplate")
						}
					}
				}
			}
		}, function()
			-- upvalues: t1 (copy)
			return t1
		end, function()
			-- upvalues: t2 (copy)
			return t2
		end, CreateBuilderConfigModule({
			appPage = "TEST_PAGE",
			debugName = "TEST_DEBUG_NAME",
			configKey = "TEST_CONFIG_KEY",
			getTemplateForRobloxComponent = Jest.fn(),
			resolveTranslation = Jest.fn()
		}), t)(nil, nil, { pageId = "FromCall" })
		local CallEntry = FnResult.mock.calls[1][1]
		ExpectFunction(CallEntry.actionParams.pageId).toBe("FromCall")
		ExpectFunction(CallEntry.actionParams.other).toBe("fromTemplate")
	end)
	ItFunction("SHOULD evaluate computed action params from binding_path when provided", function()
		-- upvalues: SduiMockUtilitiesModule (upval), buildActionFunction (upval), CreateBuilderConfigModule (upval), Jest (upval), t (upval), FnResult (copy), ExpectFunction (upval), config (upval)
		local config1 = { badge = { contentType = "badge", id = "123" } }
		local t1 = {}
		buildActionFunction("value", {
			kind = {
				value = {
					action_type = "ACTION_TYPE_OPEN_GAME_DETAILS",
					action_params = {
						staticParameter = {
							descriptor = { name = "StringProp" },
							kind = SduiMockUtilitiesModule.createLiteralKind("static")
						},
						dynamicParameter = {
							descriptor = { name = "StringProp" },
							kind = SduiMockUtilitiesModule.createBindingPathKind("badge.name")
						}
					}
				}
			}
		}, function()
			-- upvalues: config1 (copy)
			return config1
		end, function()
			-- upvalues: t1 (copy)
			return t1
		end, CreateBuilderConfigModule({
			appPage = "TEST_PAGE",
			debugName = "TEST_DEBUG_NAME",
			configKey = "TEST_CONFIG_KEY",
			getTemplateForRobloxComponent = Jest.fn(),
			resolveTranslation = Jest.fn()
		}), t)({})
		local CallEntry = FnResult.mock.calls[1][1]
		ExpectFunction(CallEntry.actionParams.staticParameter).toBe("static")
		ExpectFunction(CallEntry.actionParams.dynamicParameter).toBe(config.name)
	end)
	ItFunction("SHOULD report unified logging when skipDefaultActionReport is false", function()
		-- upvalues: buildActionFunction (upval), CreateBuilderConfigModule (upval), Jest (upval), ExpectFunction (upval), FnResult2 (copy)
		local t = {}
		local t1 = {}
		buildActionFunction("value", {
			kind = {
				value = { action_type = "ACTION_TYPE_OPEN_GAME_DETAILS" }
			}
		}, function()
			-- upvalues: t (copy)
			return t
		end, function()
			-- upvalues: t1 (copy)
			return t1
		end, CreateBuilderConfigModule({
			appPage = "TEST_PAGE",
			debugName = "TEST_DEBUG_NAME",
			configKey = "TEST_CONFIG_KEY",
			getTemplateForRobloxComponent = Jest.fn(),
			resolveTranslation = Jest.fn()
		}), { test = "context" })({})
		ExpectFunction(FnResult2).toHaveBeenCalledTimes(1)
	end)
	ItFunction("SHOULD NOT report unified logging when skipDefaultActionReport is true", function()
		-- upvalues: FnResult1 (copy), Jest (upval), buildActionFunction (upval), CreateBuilderConfigModule (upval), t (upval), ExpectFunction (upval), FnResult2 (copy)
		FnResult1.mockReturnValueOnce({ skipDefaultActionReport = true, handler = Jest.fn() })
		local t1 = {}
		local t2 = {}
		buildActionFunction("value", {
			kind = {
				value = { action_type = "ACTION_TYPE_OPEN_GAME_DETAILS" }
			}
		}, function()
			-- upvalues: t1 (copy)
			return t1
		end, function()
			-- upvalues: t2 (copy)
			return t2
		end, CreateBuilderConfigModule({
			appPage = "TEST_PAGE",
			debugName = "TEST_DEBUG_NAME",
			configKey = "TEST_CONFIG_KEY",
			getTemplateForRobloxComponent = Jest.fn(),
			resolveTranslation = Jest.fn()
		}), t)({})
		ExpectFunction(FnResult2).never.toHaveBeenCalled()
	end)
	ItFunction("SHOULD pass guiObject to action handler", function()
		-- upvalues: buildActionFunction (upval), CreateBuilderConfigModule (upval), Jest (upval), t (upval), FnResult (copy), ExpectFunction (upval)
		local t1 = {}
		local t2 = {}
		local Button = Instance.new("TextButton")
		buildActionFunction("value", {
			kind = {
				value = { action_type = "ACTION_TYPE_OPEN_GAME_DETAILS" }
			}
		}, function()
			-- upvalues: t1 (copy)
			return t1
		end, function()
			-- upvalues: t2 (copy)
			return t2
		end, CreateBuilderConfigModule({
			appPage = "TEST_PAGE",
			debugName = "TEST_DEBUG_NAME",
			configKey = "TEST_CONFIG_KEY",
			getTemplateForRobloxComponent = Jest.fn(),
			resolveTranslation = Jest.fn()
		}), t)(nil, Button)
		ExpectFunction(FnResult.mock.calls[1][4]).toBe(Button)
	end)
	ItFunction("SHOULD pass the activated instance, not the InputObject, when fired as the engine fires Activated", function()
		-- upvalues: buildActionFunction (upval), CreateBuilderConfigModule (upval), Jest (upval), t (upval), FireActivatedModule (upval), FnResult (copy), ExpectFunction (upval)
		local t1 = {}
		local t2 = {}
		local Frame = Instance.new("Frame")
		FireActivatedModule(buildActionFunction("value", {
			kind = {
				value = { action_type = "ACTION_TYPE_OPEN_GAME_DETAILS" }
			}
		}, function()
			-- upvalues: t1 (copy)
			return t1
		end, function()
			-- upvalues: t2 (copy)
			return t2
		end, CreateBuilderConfigModule({
			appPage = "TEST_PAGE",
			debugName = "TEST_DEBUG_NAME",
			configKey = "TEST_CONFIG_KEY",
			getTemplateForRobloxComponent = Jest.fn(),
			resolveTranslation = Jest.fn()
		}), t), Frame)
		ExpectFunction(FnResult.mock.calls[1][4]).toBe(Frame)
	end)
	ItFunction("SHOULD not error when actionType cannot be mapped", function()
		-- upvalues: BuildActionPropModule (upval), CreateBuilderConfigModule (upval), Jest (upval), t (upval), ExpectFunction (upval), FnResult4 (copy)
		local Success, Result = pcall(function()
			-- upvalues: BuildActionPropModule (upval), CreateBuilderConfigModule (upval), Jest (upval), t (upval)
			local t1 = {}
			local t2 = {}
			
			return (BuildActionPropModule("value", {
				kind = { value = { action_type = "UNKNOWN_ACTION_TYPE" } }
			}, function()
				-- upvalues: t1 (copy)
				return t1
			end, function()
				-- upvalues: t2 (copy)
				return t2
			end, CreateBuilderConfigModule({
				appPage = "TEST_PAGE",
				debugName = "TEST_DEBUG_NAME",
				configKey = "TEST_CONFIG_KEY",
				getTemplateForRobloxComponent = Jest.fn(),
				resolveTranslation = Jest.fn()
			}), t))
		end)
		ExpectFunction(Success).toBe(true)
		ExpectFunction((typeof(Result))).toBe("function")
		ExpectFunction(FnResult4).never.toHaveBeenCalled()
		Result()
		ExpectFunction(FnResult4).toHaveBeenCalled()
	end)
	ItFunction("SHOULD not error when action handler not found in registry", function()
		-- upvalues: FnResult1 (copy), BuildActionPropModule (upval), CreateBuilderConfigModule (upval), Jest (upval), t (upval), ExpectFunction (upval), FnResult4 (copy)
		FnResult1.mockReturnValueOnce(nil)
		local Success, Result = pcall(function()
			-- upvalues: BuildActionPropModule (upval), CreateBuilderConfigModule (upval), Jest (upval), t (upval)
			local t1 = {}
			local t2 = {}
			
			return (BuildActionPropModule("value", {
				kind = {
					value = { action_type = "ACTION_TYPE_OPEN_GAME_DETAILS" }
				}
			}, function()
				-- upvalues: t1 (copy)
				return t1
			end, function()
				-- upvalues: t2 (copy)
				return t2
			end, CreateBuilderConfigModule({
				appPage = "TEST_PAGE",
				debugName = "TEST_DEBUG_NAME",
				configKey = "TEST_CONFIG_KEY",
				getTemplateForRobloxComponent = Jest.fn(),
				resolveTranslation = Jest.fn()
			}), t))
		end)
		ExpectFunction(Success).toBe(true)
		ExpectFunction((typeof(Result))).toBe("function")
		ExpectFunction(FnResult4).never.toHaveBeenCalled()
		Result()
		ExpectFunction(FnResult4).toHaveBeenCalled()
	end)
	ItFunction("SHOULD pass sduiContext with dependencies and appPage to action handler", function()
		-- upvalues: buildActionFunction (upval), CreateBuilderConfigModule (upval), Jest (upval), t (upval), FnResult (copy), ExpectFunction (upval), self (copy)
		local t1 = {}
		local t2 = {}
		buildActionFunction("value", {
			kind = {
				value = { action_type = "ACTION_TYPE_OPEN_GAME_DETAILS" }
			}
		}, function()
			-- upvalues: t1 (copy)
			return t1
		end, function()
			-- upvalues: t2 (copy)
			return t2
		end, CreateBuilderConfigModule({
			appPage = "TEST_PAGE",
			debugName = "TEST_DEBUG_NAME",
			configKey = "TEST_CONFIG_KEY",
			getTemplateForRobloxComponent = Jest.fn(),
			resolveTranslation = Jest.fn()
		}), t)({})
		local CallEntry = FnResult.mock.calls[1][3]
		ExpectFunction(CallEntry.dependencies.navigation).toBe(self.navigation)
		ExpectFunction(CallEntry.dependencies).never.toBe(self)
		ExpectFunction(CallEntry.dependencies.logger).never.toBe(self.logger)
		ExpectFunction(CallEntry.appPage).toBe("TEST_PAGE")
	end)
	ItFunction("SHOULD pass the owning config key to action handlers", function()
		-- upvalues: buildActionFunction (upval), CreateBuilderConfigModule (upval), Jest (upval), t (upval), FnResult (copy), ExpectFunction (upval)
		local t1 = {}
		local t2 = {}
		buildActionFunction("value", {
			kind = {
				value = { action_type = "ACTION_TYPE_OPEN_GAME_DETAILS" }
			}
		}, function()
			-- upvalues: t1 (copy)
			return t1
		end, function()
			-- upvalues: t2 (copy)
			return t2
		end, CreateBuilderConfigModule({
			appPage = "TEST_PAGE",
			debugName = "TEST_DEBUG_NAME",
			configKey = "TEST_CONFIG_KEY",
			getTemplateForRobloxComponent = Jest.fn(),
			resolveTranslation = Jest.fn()
		}), t)({})
		ExpectFunction(FnResult.mock.calls[1][3].configKey).toBe("TEST_CONFIG_KEY")
	end)
	ItFunction("SHOULD freeze the action context and link it to the page's owners", function()
		-- upvalues: CreateBuilderConfigModule (upval), Jest (upval), buildActionFunction (upval), FnResult (copy), ExpectFunction (upval), SduiContextRouteInfoModule (upval)
		local Frozen = table.freeze({})
		local BuilderConfigModule = CreateBuilderConfigModule({
			appPage = "TEST_PAGE",
			debugName = "TEST_DEBUG_NAME",
			configKey = "TEST_CONFIG_KEY",
			getTemplateForRobloxComponent = Jest.fn(),
			resolveTranslation = Jest.fn()
		})
		
		function BuilderConfigModule.getSduiRouteInfo()
			-- upvalues: Frozen (copy)
			return Frozen
		end
		
		local t = {}
		local t1 = {}
		buildActionFunction("value", {
			kind = {
				value = { action_type = "ACTION_TYPE_OPEN_GAME_DETAILS" }
			}
		}, function()
			-- upvalues: t (copy)
			return t
		end, function()
			-- upvalues: t1 (copy)
			return t1
		end, BuilderConfigModule, nil)({})
		local CallEntry = FnResult.mock.calls[1][3]
		ExpectFunction(table.isfrozen(CallEntry)).toBe(true)
		ExpectFunction(SduiContextRouteInfoModule.routeInfoOf(CallEntry)).toBe(Frozen)
	end)
	ItFunction("SHOULD take precedence over per-ActionType telemetryHandler when telemetry_handler is specified", function()
		-- upvalues: Jest (upval), FnResult3 (copy), FnResult1 (copy), FnResult (copy), SduiMockUtilitiesModule (upval), buildActionFunction (upval), CreateBuilderConfigModule (upval), t (upval), ExpectFunction (upval), FnResult2 (copy)
		local FnResult4 = Jest.fn()
		local FnResult5 = Jest.fn()
		FnResult3.mockReturnValueOnce(FnResult4)
		FnResult1.mockReturnValueOnce({
			skipDefaultActionReport = false,
			handler = FnResult,
			telemetryHandler = FnResult5
		})
		local t1 = {}
		local t2 = {}
		buildActionFunction("value", {
			telemetry_handler = {
				descriptor = { name = "StringProp", fullName = "StringProp" },
				kind = SduiMockUtilitiesModule.createLiteralKind("TestHandler")
			},
			kind = {
				value = { action_type = "ACTION_TYPE_OPEN_GAME_DETAILS" }
			}
		}, function()
			-- upvalues: t1 (copy)
			return t1
		end, function()
			-- upvalues: t2 (copy)
			return t2
		end, CreateBuilderConfigModule({
			appPage = "TEST_PAGE",
			debugName = "TEST_DEBUG_NAME",
			configKey = "TEST_CONFIG_KEY",
			getTemplateForRobloxComponent = Jest.fn(),
			resolveTranslation = Jest.fn()
		}), t)({})
		ExpectFunction(FnResult4).toHaveBeenCalledTimes(1)
		ExpectFunction(FnResult5).never.toHaveBeenCalled()
		ExpectFunction(FnResult2).toHaveBeenCalledTimes(1)
	end)
	ItFunction("SHOULD report error when named telemetry handler is not found in registry", function()
		-- upvalues: FnResult3 (copy), SduiMockUtilitiesModule (upval), buildActionFunction (upval), CreateBuilderConfigModule (upval), Jest (upval), t (upval), ExpectFunction (upval), FnResult5 (copy), FnResult (copy)
		FnResult3.mockReturnValueOnce(nil)
		local t1 = {}
		local t2 = {}
		buildActionFunction("value", {
			telemetry_handler = {
				descriptor = { name = "StringProp", fullName = "StringProp" },
				kind = SduiMockUtilitiesModule.createLiteralKind("NonExistentHandler")
			},
			kind = {
				value = { action_type = "ACTION_TYPE_OPEN_GAME_DETAILS" }
			}
		}, function()
			-- upvalues: t1 (copy)
			return t1
		end, function()
			-- upvalues: t2 (copy)
			return t2
		end, CreateBuilderConfigModule({
			appPage = "TEST_PAGE",
			debugName = "TEST_DEBUG_NAME",
			configKey = "TEST_CONFIG_KEY",
			getTemplateForRobloxComponent = Jest.fn(),
			resolveTranslation = Jest.fn()
		}), t)({})
		ExpectFunction(FnResult5).toHaveBeenCalled()
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
	end)
	ItFunction("SHOULD fall back to per-ActionType telemetryHandler when no telemetry_handler is specified", function()
		-- upvalues: Jest (upval), FnResult1 (copy), FnResult (copy), buildActionFunction (upval), CreateBuilderConfigModule (upval), t (upval), ExpectFunction (upval), FnResult3 (copy), FnResult2 (copy)
		local FnResult4 = Jest.fn()
		FnResult1.mockReturnValueOnce({
			skipDefaultActionReport = false,
			handler = FnResult,
			telemetryHandler = FnResult4
		})
		local t1 = {}
		local t2 = {}
		buildActionFunction("value", {
			kind = {
				value = { action_type = "ACTION_TYPE_OPEN_GAME_DETAILS" }
			}
		}, function()
			-- upvalues: t1 (copy)
			return t1
		end, function()
			-- upvalues: t2 (copy)
			return t2
		end, CreateBuilderConfigModule({
			appPage = "TEST_PAGE",
			debugName = "TEST_DEBUG_NAME",
			configKey = "TEST_CONFIG_KEY",
			getTemplateForRobloxComponent = Jest.fn(),
			resolveTranslation = Jest.fn()
		}), t)({})
		ExpectFunction(FnResult3).never.toHaveBeenCalled()
		ExpectFunction(FnResult4).toHaveBeenCalledTimes(1)
		ExpectFunction(FnResult2).toHaveBeenCalledTimes(1)
	end)
	ItFunction("SHOULD fall back to reportServerConfiguredAction when no telemetry handler at all", function()
		-- upvalues: FnResult1 (copy), FnResult (copy), buildActionFunction (upval), CreateBuilderConfigModule (upval), Jest (upval), t (upval), ExpectFunction (upval), FnResult3 (copy), FnResult2 (copy)
		FnResult1.mockReturnValueOnce({ skipDefaultActionReport = false, handler = FnResult })
		local t1 = {}
		local t2 = {}
		buildActionFunction("value", {
			kind = {
				value = { action_type = "ACTION_TYPE_OPEN_GAME_DETAILS" }
			}
		}, function()
			-- upvalues: t1 (copy)
			return t1
		end, function()
			-- upvalues: t2 (copy)
			return t2
		end, CreateBuilderConfigModule({
			appPage = "TEST_PAGE",
			debugName = "TEST_DEBUG_NAME",
			configKey = "TEST_CONFIG_KEY",
			getTemplateForRobloxComponent = Jest.fn(),
			resolveTranslation = Jest.fn()
		}), t)({})
		ExpectFunction(FnResult3).never.toHaveBeenCalled()
		ExpectFunction(FnResult2).toHaveBeenCalledTimes(1)
	end)
	ItFunction("SHOULD skip unified logging WHEN the template sets skip_unified_logging on an action that does not", function()
		-- upvalues: SduiMockUtilitiesModule (upval), buildActionFunction (upval), CreateBuilderConfigModule (upval), Jest (upval), t (upval), ExpectFunction (upval), FnResult2 (copy), FnResult (copy)
		local t1 = {}
		local t2 = {}
		buildActionFunction("value", {
			skip_unified_logging = {
				descriptor = { name = "BoolProp", fullName = "BoolProp" },
				kind = SduiMockUtilitiesModule.createLiteralKind(true)
			},
			kind = {
				value = { action_type = "ACTION_TYPE_OPEN_GAME_DETAILS" }
			}
		}, function()
			-- upvalues: t1 (copy)
			return t1
		end, function()
			-- upvalues: t2 (copy)
			return t2
		end, CreateBuilderConfigModule({
			appPage = "TEST_PAGE",
			debugName = "TEST_DEBUG_NAME",
			configKey = "TEST_CONFIG_KEY",
			getTemplateForRobloxComponent = Jest.fn(),
			resolveTranslation = Jest.fn()
		}), t)({})
		ExpectFunction(FnResult2).never.toHaveBeenCalled()
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
	end)
	ItFunction("SHOULD preserve each action owner's context when actions execute in reverse build order", function()
		-- upvalues: FnResult1 (copy), FnResult (copy), CreateBuilderConfigModule (upval), Jest (upval), buildActionFunction (upval), t (upval), ExpectFunction (upval), FnResult5 (copy), self (copy)
		FnResult1.mockReturnValue({ skipDefaultActionReport = true, handler = FnResult })
		local ErrorContexts = {
			{
				fullName = "Home.Feed.Tile[first]",
				rctPath = "Feed.Tile",
				templateId = "tile-template"
			},
			{
				fullName = "Home.Feed.Tile[second]",
				rctPath = "Feed.Tile",
				templateId = "tile-template"
			}
		}
		local t1 = {}
		
		for i, errorContext in ErrorContexts do
			local BuilderConfigModule = CreateBuilderConfigModule({
				appPage = "TEST_PAGE",
				debugName = "TEST_DEBUG_NAME",
				configKey = "TEST_CONFIG_KEY",
				getTemplateForRobloxComponent = Jest.fn(),
				resolveTranslation = Jest.fn()
			})
			BuilderConfigModule.errorContext = errorContext
			local t2 = {}
			local t3 = {}
			t1[i] = buildActionFunction("value", {
				kind = {
					value = { action_type = "ACTION_TYPE_OPEN_GAME_DETAILS" }
				}
			}, function()
				-- upvalues: t2 (copy)
				return t2
			end, function()
				-- upvalues: t3 (copy)
				return t3
			end, BuilderConfigModule, t)
		end
		t1[2](nil)
		t1[1](nil)
		ExpectFunction(FnResult).toHaveBeenCalledTimes(2)
		
		for i1, value in { FnResult.mock.calls[1][3], FnResult.mock.calls[2][3] } do
			value.dependencies.logger.reportError("InvalidActionParams", { message = "bad params" }, "TEST_PAGE")
			local CallEntry = FnResult5.mock.calls[i1][2]
			local ErrorContext = ErrorContexts[3 - i1]
			ExpectFunction(CallEntry.fullName).toBe(ErrorContext.fullName)
			ExpectFunction(CallEntry.rctPath).toBe(ErrorContext.rctPath)
			ExpectFunction(CallEntry.templateId).toBe(ErrorContext.templateId)
			ExpectFunction(CallEntry.name).toBe("OpenGameDetails")
		end
		ExpectFunction(self.logger.reportError).toBe(FnResult5)
	end)
	
	for _, value in { "unknown telemetry handler", "missing analytics context" } do
		ItFunction(`SHOULD forward the owner context for {value}`, function()
			-- upvalues: FnResult1 (copy), FnResult (copy), CreateBuilderConfigModule (upval), Jest (upval), t (upval), value (copy), SduiMockUtilitiesModule (upval), BuildActionPropModule (upval), ExpectFunction (upval), FnResult5 (copy)
			FnResult1.mockReturnValueOnce({ skipDefaultActionReport = false, handler = FnResult })
			local ErrorContext = {
				fullName = "Home.Feed.Tile[one]",
				rctPath = "Feed.Tile",
				templateId = "tile-template"
			}
			local BuilderConfigModule = CreateBuilderConfigModule({
				appPage = "TEST_PAGE",
				debugName = "TEST_DEBUG_NAME",
				configKey = "TEST_CONFIG_KEY",
				getTemplateForRobloxComponent = Jest.fn(),
				resolveTranslation = Jest.fn()
			})
			BuilderConfigModule.errorContext = ErrorContext
			local config = {
				kind = {
					value = { action_type = "ACTION_TYPE_OPEN_GAME_DETAILS" }
				}
			}
			local t4 = t
			
			if value == "unknown telemetry handler" then
				config.telemetry_handler = {
					descriptor = { name = "StringProp" },
					kind = SduiMockUtilitiesModule.createLiteralKind("MissingHandler")
				}
			else
				t4 = nil
			end
			local t5 = {}
			local t6 = {}
			BuildActionPropModule("value", config, function()
				-- upvalues: t5 (copy)
				return t5
			end, function()
				-- upvalues: t6 (copy)
				return t6
			end, BuilderConfigModule, t4)(nil)
			ExpectFunction(FnResult5).toHaveBeenCalledTimes(1)
			ExpectFunction(FnResult5).toHaveBeenCalledWith(if value == "unknown telemetry handler" then "InvalidActionParams" else "NilAnalyticsContext", ExpectFunction.objectContaining({
				name = "OpenGameDetails",
				fullName = ErrorContext and ErrorContext.fullName,
				rctPath = ErrorContext and ErrorContext.rctPath,
				templateId = ErrorContext and ErrorContext.templateId
			}), "TEST_PAGE")
		end)
	end
end)