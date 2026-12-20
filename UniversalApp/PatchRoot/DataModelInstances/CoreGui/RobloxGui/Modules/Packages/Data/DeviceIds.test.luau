local Parent = script:FindFirstAncestor("Data").Parent
local DeviceIdsModule = require(Parent.Data.DeviceIds)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
DescribeFunction("DeviceIds", function()
	-- upvalues: ItFunction (copy), Callback (copy), DeviceIdsModule (copy), ExpectFunction (copy)
	ItFunction("reads both ids from device storage, nil when the engine wrote none", function()
		-- upvalues: Callback (upval), DeviceIdsModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local NewDeviceIds = DeviceIdsModule.create(CallbackResult)
		ExpectFunction(NewDeviceIds.mobileAdvertisingId()).toBeNil()
		ExpectFunction(NewDeviceIds.browserTrackerId()).toBeNil()
		CallbackResult.storageValues.MobileAdvertisingId = "ad-1"
		CallbackResult.storageValues.BrowserTrackerId = "bt-2"
		ExpectFunction(NewDeviceIds.mobileAdvertisingId()).toBe("ad-1")
		ExpectFunction(NewDeviceIds.browserTrackerId()).toBe("bt-2")
		NewDeviceIds.dispose()
	end)
	ItFunction("reads through the runtime host and survives a user change", function()
		-- upvalues: Callback (upval), ExpectFunction (upval), DeviceIdsModule (upval)
		local CallbackResult = Callback()
		CallbackResult.storageValues.MobileAdvertisingId = "ad-1"
		ExpectFunction(DeviceIdsModule.mobileAdvertisingId()).toBe("ad-1")
		CallbackResult.set.identity(2, "signedIn")
		ExpectFunction(DeviceIdsModule.mobileAdvertisingId()).toBe("ad-1")
		ExpectFunction(CallbackResult.recorded.telemetry).toEqual({})
	end)
	ItFunction("reads nil when the storage throws", function()
		-- upvalues: Callback (upval), DeviceIdsModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.set.storageReadRefusal("storage gone")
		local NewDeviceIds = DeviceIdsModule.create(CallbackResult)
		ExpectFunction(NewDeviceIds.mobileAdvertisingId()).toBeNil()
		NewDeviceIds.dispose()
	end)
end)