local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local config = {
	[true] = {
		sheet = { 300, 399 },
		dialog = { 400, 499 },
		floating = { 100, 199 },
		notification = { 600, 699 }
	},
	[false] = {
		sheet = { 200, 299 },
		dialog = { 300, 399 },
		floating = { 500, 599 },
		notification = { 400, 499 }
	}
}

local function _(FFlagFoundationSpatialModelV2, FFlagFoundationFloatingElevationLayer)
	-- upvalues: Jest (copy), Parent (copy)
	Jest.resetModules()
	Jest.mock(Parent.PlatformFlags.PlatformFlags, function()
		-- upvalues: FFlagFoundationFloatingElevationLayer (copy), FFlagFoundationSpatialModelV2 (copy)
		return table.freeze({
			FFlagFoundationBadgeOverMediaAdaptive = false,
			FFlagFoundationDisableTokenScaling2 = false,
			FFlagFoundationHeaderBarSlotSizing = false,
			FFlagFoundationFloatingElevationLayer = FFlagFoundationFloatingElevationLayer,
			FFlagFoundationSpatialModelV2 = FFlagFoundationSpatialModelV2
		})
	end)
	
	return (require(script.Parent.notificationLayer))
end

AfterEachFunction(function()
	-- upvalues: Jest (copy)
	Jest.resetModules()
end)
DescribeFunction("notificationLayer", function()
	-- upvalues: ItFunction (copy), Jest (copy), Parent (copy), config (copy), ExpectFunction (copy)
	for _, value in { true, false } do
		ItFunction(`follows elevation.lua's Notification range with SpatialModelV2 off and the floating flag {if value then "on" else "off"}`, function()
			-- upvalues: value (copy), Jest (upval), Parent (upval), config (upval), ExpectFunction (upval)
			Jest.resetModules()
			local FFlagFoundationSpatialModelV2 = false
			Jest.mock(Parent.PlatformFlags.PlatformFlags, function()
				-- upvalues: value (copy), FFlagFoundationSpatialModelV2 (copy)
				return table.freeze({
					FFlagFoundationBadgeOverMediaAdaptive = false,
					FFlagFoundationDisableTokenScaling2 = false,
					FFlagFoundationHeaderBarSlotSizing = false,
					FFlagFoundationFloatingElevationLayer = value,
					FFlagFoundationSpatialModelV2 = FFlagFoundationSpatialModelV2
				})
			end)
			local NotificationLayerModule = require(script.Parent.notificationLayer)
			local Entry = config[value]
			ExpectFunction(NotificationLayerModule.start).toBe(Entry.notification[1])
			ExpectFunction(NotificationLayerModule.start < NotificationLayerModule.snackbar and NotificationLayerModule.snackbar <= Entry.notification[2]).toBe(true)
			ExpectFunction(Entry.dialog[2] < NotificationLayerModule.start).toBe(true)
			ExpectFunction(Entry.sheet[2] < NotificationLayerModule.start).toBe(true)
			ExpectFunction(Entry.floating[2] < NotificationLayerModule.start).toBe(value)
		end)
	end
	ItFunction("takes Foundation's Peripheral and Companion tiers with SpatialModelV2 on", function()
		-- upvalues: Jest (upval), Parent (upval), ExpectFunction (upval)
		Jest.resetModules()
		local FFlagFoundationFloatingElevationLayer = false
		local FFlagFoundationSpatialModelV2 = true
		Jest.mock(Parent.PlatformFlags.PlatformFlags, function()
			-- upvalues: FFlagFoundationFloatingElevationLayer (copy), FFlagFoundationSpatialModelV2 (copy)
			return table.freeze({
				FFlagFoundationBadgeOverMediaAdaptive = false,
				FFlagFoundationDisableTokenScaling2 = false,
				FFlagFoundationHeaderBarSlotSizing = false,
				FFlagFoundationFloatingElevationLayer = FFlagFoundationFloatingElevationLayer,
				FFlagFoundationSpatialModelV2 = FFlagFoundationSpatialModelV2
			})
		end)
		local NotificationLayerModule = require(script.Parent.notificationLayer)
		ExpectFunction(NotificationLayerModule.start).toBe(7000)
		ExpectFunction(NotificationLayerModule.snackbar).toBe(7010)
	end)
end)