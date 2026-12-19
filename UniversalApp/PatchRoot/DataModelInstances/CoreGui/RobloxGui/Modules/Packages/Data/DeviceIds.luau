local CreatePersistedValueModule = require(script.Parent.createPersistedValue)

local function _(p1)
	local ReadResult = p1.read()
	
	return if type(ReadResult) == "string" then ReadResult else nil
end

local function create(p1)
	-- upvalues: CreatePersistedValueModule (copy)
	local PersistedValueModule = CreatePersistedValueModule(p1, {
		key = "MobileAdvertisingId",
		backend = "appStorage",
		format = "text",
		readOnly = true
	})
	local PersistedValueModule1 = CreatePersistedValueModule(p1, {
		key = "BrowserTrackerId",
		backend = "appStorage",
		format = "text",
		readOnly = true
	})
	
	return {
		mobileAdvertisingId = function()
			-- upvalues: PersistedValueModule (copy)
			local ReadResult = PersistedValueModule.read()
			
			return if type(ReadResult) == "string" then ReadResult else nil
		end,
		browserTrackerId = function()
			-- upvalues: PersistedValueModule1 (copy)
			local ReadResult = PersistedValueModule1.read()
			
			return if type(ReadResult) == "string" then ReadResult else nil
		end,
		dispose = function()
			-- upvalues: PersistedValueModule (copy), PersistedValueModule1 (copy)
			PersistedValueModule.dispose()
			PersistedValueModule1.dispose()
		end
	}
end

local DataDeviceIds = require(script:FindFirstAncestor("Data").Parent.Host.hostScoped)("Data.deviceIds", create)

return {
	create = create,
	mobileAdvertisingId = function()
		-- upvalues: DataDeviceIds (copy)
		return DataDeviceIds.get().mobileAdvertisingId()
	end,
	browserTrackerId = function()
		-- upvalues: DataDeviceIds (copy)
		return DataDeviceIds.get().browserTrackerId()
	end
}