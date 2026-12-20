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
local SduiImpressionEventTypeModule = require(SduiBuilder.SduiImpressionEventType)

local function _()
	-- upvalues: SduiBuilder (copy)
	local v1 = require(SduiBuilder.getSduiImpressionHandlerRegistry)()
	assert(v1, "the registry loads")
	
	return v1
end

DescribeFunction("getSduiImpressionHandlerRegistry", function()
	-- upvalues: BeforeEachFunction (copy), SduiBuilder (copy), DescribeFunction (copy), ItFunction (copy), SduiImpressionEventTypeModule (copy), ExpectFunction (copy), Jest (copy)
	local v1 = nil
	BeforeEachFunction(function()
		-- upvalues: v1 (ref), SduiBuilder (upval)
		local v2 = require(SduiBuilder.getSduiImpressionHandlerRegistry)()
		assert(v2, "the registry loads")
		v1 = v2
	end)
	DescribeFunction("get", function()
		-- upvalues: ItFunction (upval), v1 (ref), SduiImpressionEventTypeModule (upval), ExpectFunction (upval), Jest (upval)
		ItFunction("SHOULD return nil when event type is not registered", function()
			-- upvalues: v1 (upval), SduiImpressionEventTypeModule (upval), ExpectFunction (upval)
			ExpectFunction((v1.get(SduiImpressionEventTypeModule.gameImpressions))).toBeNil()
		end)
		ItFunction("SHOULD return registered config for event type", function()
			-- upvalues: v1 (upval), SduiImpressionEventTypeModule (upval), ExpectFunction (upval)
			local config = {
				skipItemImpressionsLog = false,
				handler = function() end
			}
			v1.register(SduiImpressionEventTypeModule.gameImpressions, config)
			ExpectFunction((v1.get(SduiImpressionEventTypeModule.gameImpressions))).toBe(config)
		end)
		ItFunction("SHOULD evaluate lazyHandler on first get", function()
			-- upvalues: Jest (upval), v1 (upval), SduiImpressionEventTypeModule (upval), ExpectFunction (upval)
			local FnResult = Jest.fn(function() end)
			local Count = 0
			v1.register(SduiImpressionEventTypeModule.gameImpressions, {
				skipItemImpressionsLog = false,
				lazyHandler = Jest.fn(function()
					-- upvalues: Count (ref), FnResult (copy)
					Count += 1
					
					return FnResult
				end)
			})
			ExpectFunction(Count).toBe(0)
			local GetResult = v1.get(SduiImpressionEventTypeModule.gameImpressions)
			ExpectFunction(Count).toBe(1)
			ExpectFunction(GetResult.handler).toBe(FnResult)
		end)
		ItFunction("SHOULD preserve skipItemImpressionsLog when using lazyHandler", function()
			-- upvalues: Jest (upval), v1 (upval), SduiImpressionEventTypeModule (upval), ExpectFunction (upval)
			local FnResult = Jest.fn(function() end)
			v1.register(SduiImpressionEventTypeModule.gameImpressions, {
				skipItemImpressionsLog = true,
				lazyHandler = Jest.fn(function()
					-- upvalues: FnResult (copy)
					return FnResult
				end)
			})
			local GetResult = v1.get(SduiImpressionEventTypeModule.gameImpressions)
			ExpectFunction(GetResult.skipItemImpressionsLog).toBe(true)
			ExpectFunction(GetResult.handler).toBe(FnResult)
		end)
	end)
	DescribeFunction("register", function()
		-- upvalues: ItFunction (upval), v1 (ref), SduiImpressionEventTypeModule (upval), ExpectFunction (upval)
		ItFunction("SHOULD overwrite existing config when different config is registered", function()
			-- upvalues: v1 (upval), SduiImpressionEventTypeModule (upval), ExpectFunction (upval)
			local config = {
				skipItemImpressionsLog = true,
				handler = function() end
			}
			v1.register(SduiImpressionEventTypeModule.gameImpressions, {
				skipItemImpressionsLog = false,
				handler = function() end
			})
			v1.register(SduiImpressionEventTypeModule.gameImpressions, config)
			ExpectFunction((v1.get(SduiImpressionEventTypeModule.gameImpressions))).toBe(config)
		end)
	end)
end)