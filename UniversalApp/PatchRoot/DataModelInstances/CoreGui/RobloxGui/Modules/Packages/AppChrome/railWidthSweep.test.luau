local Parent = script:FindFirstAncestor("AppChrome").Parent
local TestMetricsModule = require(Parent.Dev.AppChromeDev.testMetrics)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(JestGlobalsModule.afterEach)

local function _()
	return {
		ViewportDisplaySize = Enum.DisplaySize.Small,
		GetPropertyChangedSignal = function(_, _)
			return {
				Connect = function()
					return { Disconnect = function() end }
				end
			}
		end
	}
end

local function railWidths(FFlagLuaAppEnableWindowsHandheldScale)
	-- upvalues: DefaultHostFlagsModule (copy), Callback (copy), TestMetricsModule (copy)
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FFlagLuaAppEnableWindowsHandheldScale = FFlagLuaAppEnableWindowsHandheldScale
	local _, CallbackResult2 = Callback({
		viewport = Vector2.new(960, 540),
		guiService = {
			ViewportDisplaySize = Enum.DisplaySize.Small,
			GetPropertyChangedSignal = function(_, _)
				return {
					Connect = function()
						return { Disconnect = function() end }
					end
				}
			end
		}
	}, { flags = DefaultHostFlagsModuleResult })
	local TestMetricsModuleResult = TestMetricsModule(CallbackResult2)
	local List = {}
	
	for i = 960, 2560, 160 do
		CallbackResult2.setViewportSize(Vector2.new(i, 540))
		table.insert(List, TestMetricsModuleResult.navigationRailWidth(false, false))
	end
	return List
end

DescribeFunction("nav rail width across viewport widths", function()
	-- upvalues: ItFunction (copy), railWidths (copy), ExpectFunction (copy)
	ItFunction("is constant on a Small display size with the handheld scale off", function()
		-- upvalues: railWidths (upval), ExpectFunction (upval)
		local RailWidthsResult = railWidths(false)
		
		for _, value in RailWidthsResult do
			ExpectFunction(value).toBe(RailWidthsResult[1])
			ExpectFunction(value).toBe((math.round(value)))
		end
	end)
	ItFunction("grows with the width with the handheld scale on", function()
		-- upvalues: railWidths (upval), ExpectFunction (upval)
		local RailWidthsResult = railWidths(true)
		ExpectFunction(RailWidthsResult[#RailWidthsResult]).toBeGreaterThan(RailWidthsResult[1])
	end)
end)