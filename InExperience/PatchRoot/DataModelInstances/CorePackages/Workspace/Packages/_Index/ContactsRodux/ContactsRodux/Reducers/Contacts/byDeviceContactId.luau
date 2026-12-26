-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script.Parent.Parent.Parent
local Parent1 = Parent.Parent
local Types = Parent.Types
local RoduxModule = require(Parent1.Rodux)
local _ = require(Types.ReducerTypes)
local _ = require(Types.ActionTypes)
local DeviceContactsReceived = require(Parent.Actions).DeviceContactsReceived
local DashModule = require(Parent1.Dash)
local DeviceContactModule = require(Parent.Models.DeviceContact)
local T = {}

return function(_)
	-- upvalues: RoduxModule (copy), T (copy), DeviceContactsReceived (copy), DashModule (copy), DeviceContactModule (copy)
	return RoduxModule.createReducer(T, {
		[DeviceContactsReceived.name] = function(_, p1)
			-- upvalues: DashModule (upval), DeviceContactModule (upval)
			local FormatFromDeviceResults = {}
			DashModule.forEach(p1.payload, function(p2)
				-- upvalues: DeviceContactModule (upval), FormatFromDeviceResults (copy)
				local FormatFromDeviceResult = DeviceContactModule.formatFromDevice(p2)
				FormatFromDeviceResults[FormatFromDeviceResult.id] = FormatFromDeviceResult
			end)
			
			return FormatFromDeviceResults
		end
	})
end