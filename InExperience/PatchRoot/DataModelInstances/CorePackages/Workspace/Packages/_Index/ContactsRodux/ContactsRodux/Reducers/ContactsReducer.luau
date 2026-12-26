-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Parent = script.Parent.Parent
local Types = Parent.Types
local ByContactIdModule = require(Parent.Reducers.Contacts.byContactId)
local ByDeviceContactIdModule = require(Parent.Reducers.Contacts.byDeviceContactId)
local HasSentRequestModule = require(Parent.Reducers.Contacts.hasSentRequest)
local _ = require(Types.ReducerTypes)
local DeviceContactToRobloxContactModule = require(Parent.Reducers.Contacts.deviceContactToRobloxContact)
local Config = {
	byContactId = {},
	byDeviceContactId = {},
	hasSentRequest = {},
	deviceContactToRobloxContact = {}
}

return function(p1)
	-- upvalues: ByContactIdModule (copy), ByDeviceContactIdModule (copy), HasSentRequestModule (copy), DeviceContactToRobloxContactModule (copy), Config (copy)
	local ByContactIdModuleResult = ByContactIdModule(p1)
	local ByDeviceContactIdModuleResult = ByDeviceContactIdModule(p1)
	local HasSentRequestModule1 = HasSentRequestModule(p1)
	local DeviceContactToRobloxContactModuleResult = DeviceContactToRobloxContactModule(p1)
	
	return function(p2, p3)
		-- upvalues: Config (upval), ByContactIdModuleResult (copy), ByDeviceContactIdModuleResult (copy), HasSentRequestModule1 (copy), DeviceContactToRobloxContactModuleResult (copy)
		local p4 = p2 or Config
		
		return {
			byContactId = ByContactIdModuleResult(p4.byContactId, p3),
			byDeviceContactId = ByDeviceContactIdModuleResult(p4.byDeviceContactId, p3),
			hasSentRequest = HasSentRequestModule1(p4.hasSentRequest, p3),
			deviceContactToRobloxContact = DeviceContactToRobloxContactModuleResult(p4.deviceContactToRobloxContact, p3)
		}
	end
end