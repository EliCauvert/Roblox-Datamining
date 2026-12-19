local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local BeforeEachFunction = JestGlobalsModule.beforeEach
local Jest = JestGlobalsModule.jest
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
JestGlobalsModule.beforeEach(function()
	-- upvalues: Callback (copy)
	Callback()
end)
local SduiActionTypeModule = require(SduiBuilder.Generated.SduiActionType)

local function _()
	-- upvalues: SduiBuilder (copy)
	local v1 = require(SduiBuilder.getSduiActionHandlerRegistry)()
	assert(v1, "the registry loads")
	
	return v1
end

DescribeFunction("getSduiActionHandlerRegistry", function()
	-- upvalues: BeforeEachFunction (copy), SduiBuilder (copy), DescribeFunction (copy), ItFunction (copy), SduiActionTypeModule (copy), ExpectFunction (copy), Jest (copy)
	local v1 = nil
	BeforeEachFunction(function()
		-- upvalues: v1 (ref), SduiBuilder (upval)
		local v2 = require(SduiBuilder.getSduiActionHandlerRegistry)()
		assert(v2, "the registry loads")
		v1 = v2
	end)
	DescribeFunction("get", function()
		-- upvalues: ItFunction (upval), v1 (ref), SduiActionTypeModule (upval), ExpectFunction (upval), Jest (upval)
		ItFunction("should return nil when action type is not registered", function()
			-- upvalues: v1 (upval), SduiActionTypeModule (upval), ExpectFunction (upval)
			ExpectFunction((v1.get(SduiActionTypeModule.Link))).toBeNil()
		end)
		ItFunction("should return registered config for action type", function()
			-- upvalues: v1 (upval), SduiActionTypeModule (upval), ExpectFunction (upval)
			local config = {
				skipDefaultActionReport = false,
				handler = function() end
			}
			v1.register(SduiActionTypeModule.Link, config)
			ExpectFunction((v1.get(SduiActionTypeModule.Link))).toBe(config)
		end)
		ItFunction("should evaluate lazyHandler on first get", function()
			-- upvalues: Jest (upval), v1 (upval), SduiActionTypeModule (upval), ExpectFunction (upval)
			local FnResult = Jest.fn(function() end)
			local Count = 0
			local FnResult1 = Jest.fn(function()
				-- upvalues: Count (ref), FnResult (copy)
				Count += 1
				
				return FnResult
			end)
			v1.register(SduiActionTypeModule.Link, { skipDefaultActionReport = false, lazyHandler = FnResult1 })
			ExpectFunction(Count).toBe(0)
			ExpectFunction(#FnResult1.mock.calls).toBe(0)
			local GetResult = v1.get(SduiActionTypeModule.Link)
			ExpectFunction(Count).toBe(1)
			ExpectFunction(#FnResult1.mock.calls).toBe(1)
			ExpectFunction(GetResult.handler).toBe(FnResult)
		end)
		ItFunction("should preserve skipDefaultActionReport when using lazyHandler", function()
			-- upvalues: Jest (upval), v1 (upval), SduiActionTypeModule (upval), ExpectFunction (upval)
			local FnResult = Jest.fn(function() end)
			v1.register(SduiActionTypeModule.Link, {
				skipDefaultActionReport = true,
				lazyHandler = Jest.fn(function()
					-- upvalues: FnResult (copy)
					return FnResult
				end)
			})
			local GetResult = v1.get(SduiActionTypeModule.Link)
			ExpectFunction(GetResult.skipDefaultActionReport).toBe(true)
			ExpectFunction(GetResult.handler).toBe(FnResult)
		end)
		ItFunction("should evaluate lazyTelemetryHandler on first get", function()
			-- upvalues: Jest (upval), v1 (upval), SduiActionTypeModule (upval), ExpectFunction (upval)
			local FnResult = Jest.fn(function() end)
			local Count = 0
			v1.register(SduiActionTypeModule.Link, {
				skipDefaultActionReport = false,
				lazyHandler = function()
					return function() end
				end,
				lazyTelemetryHandler = Jest.fn(function()
					-- upvalues: Count (ref), FnResult (copy)
					Count += 1
					
					return FnResult
				end)
			})
			ExpectFunction(Count).toBe(0)
			local GetResult = v1.get(SduiActionTypeModule.Link)
			ExpectFunction(Count).toBe(1)
			ExpectFunction(GetResult.telemetryHandler).toBe(FnResult)
		end)
	end)
	DescribeFunction("register", function()
		-- upvalues: ItFunction (upval), v1 (ref), SduiActionTypeModule (upval), ExpectFunction (upval)
		ItFunction("should overwrite existing config when different config is registered", function()
			-- upvalues: v1 (upval), SduiActionTypeModule (upval), ExpectFunction (upval)
			local config = {
				skipDefaultActionReport = true,
				handler = function() end
			}
			v1.register(SduiActionTypeModule.Link, {
				skipDefaultActionReport = false,
				handler = function() end
			})
			v1.register(SduiActionTypeModule.Link, config)
			ExpectFunction((v1.get(SduiActionTypeModule.Link))).toBe(config)
		end)
	end)
	DescribeFunction("registered action types", function()
		-- upvalues: ItFunction (upval), v1 (ref), SduiActionTypeModule (upval), ExpectFunction (upval)
		local config = {
			skipDefaultActionReport = false,
			handler = function() end
		}
		ItFunction("SHOULD return registered action types in deterministic order", function()
			-- upvalues: v1 (upval), SduiActionTypeModule (upval), config (copy), ExpectFunction (upval)
			v1.register(SduiActionTypeModule.OpenGameDetails, config)
			v1.register(SduiActionTypeModule.Link, config)
			ExpectFunction(v1.keys()).toEqual({
				SduiActionTypeModule.Link,
				SduiActionTypeModule.OpenGameDetails
			})
		end)
	end)
end)