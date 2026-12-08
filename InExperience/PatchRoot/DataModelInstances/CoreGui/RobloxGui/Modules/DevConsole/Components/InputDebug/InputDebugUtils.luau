local InputDebugUtils = {
	classifyDevice = function(p1): string
		local Usage = p1.usage
		
		if p1.usagePage == 1 then
			if Usage == 6 or Usage == 7 then
				return "keyboards"
			elseif Usage == 1 or Usage == 2 then
				return "mice"
			elseif Usage == 4 or Usage == 5 then
				return "gamepads"
			end
		end
		return "other"
	end
}

function InputDebugUtils.groupDevices(List)
	-- upvalues: InputDebugUtils (copy)
	local config = { keyboards = {}, mice = {}, gamepads = {}, other = {} }
	
	for _, value in ipairs(List) do
		table.insert(config[InputDebugUtils.classifyDevice(value)], value)
	end
	return config
end

function InputDebugUtils.formatHex16(ProductId): string
	return string.format("0x%04X", ProductId or 0)
end

local function formatDeviceCells(p1, p2)
	-- upvalues: InputDebugUtils (copy)
	local List = {
		p1.product or "",
		p1.manufacturer or "",
		InputDebugUtils.formatHex16(p1.vendorId),
		InputDebugUtils.formatHex16(p1.productId)
	}
	
	if p2 then
		table.insert(List, (tostring(p1.usagePage or 0)))
		table.insert(List, (tostring(p1.usage or 0)))
	end
	return List
end

local Headers = { "Product", "Manufacturer", "Vendor ID", "Product ID" }
local Headers1 = {
	"Product", "Manufacturer", "Vendor ID", "Product ID", "Usage Page", "Usage"
}

local function mapDeviceRows(Devices, ShowUsage)
	-- upvalues: formatDeviceCells (copy)
	local List = {}
	
	for _, device in ipairs(Devices) do
		table.insert(List, (formatDeviceCells(device, ShowUsage)))
	end
	return List
end

function InputDebugUtils.buildEnumerationDisplay(p1)
	-- upvalues: InputDebugUtils (copy), Headers1 (copy), Headers (copy), mapDeviceRows (copy)
	local GroupDevicesResult = InputDebugUtils.groupDevices(p1)
	
	local function _(Title, Devices, ShowUsage)
		-- upvalues: Headers1 (upval), Headers (upval), mapDeviceRows (upval)
		return {
			emptyText = "None",
			title = Title,
			showUsage = ShowUsage,
			devices = Devices,
			headers = if ShowUsage then Headers1 else Headers,
			rows = mapDeviceRows(Devices, ShowUsage)
		}
	end
	
	local Keyboards = GroupDevicesResult.keyboards
	local Mice = GroupDevicesResult.mice
	local Gamepads = GroupDevicesResult.gamepads
	local Other = GroupDevicesResult.other
	
	return {
		header = string.format("Connected HID Devices: %d", #p1),
		sections = {
			{
				title = "Keyboards",
				emptyText = "None",
				showUsage = false,
				devices = Keyboards,
				headers = Headers,
				rows = mapDeviceRows(Keyboards, false)
			},
			{
				title = "Mice",
				emptyText = "None",
				showUsage = false,
				devices = Mice,
				headers = Headers,
				rows = mapDeviceRows(Mice, false)
			},
			{
				title = "Gamepads",
				emptyText = "None",
				showUsage = false,
				devices = Gamepads,
				headers = Headers,
				rows = mapDeviceRows(Gamepads, false)
			},
			{
				title = "Other Devices",
				emptyText = "None",
				showUsage = true,
				devices = Other,
				headers = Headers1,
				rows = mapDeviceRows(Other, true)
			}
		}
	}
end

function InputDebugUtils.deepEqual(List, List1): boolean
	-- upvalues: InputDebugUtils (copy)
	if List == List1 then
		return true
	end
	if type(List) ~= "table" or type(List1) ~= "table" then
		return false
	end
	for i, value in pairs(List) do
		if not InputDebugUtils.deepEqual(value, List1[i]) then
			return false
		end
	end
	for i1 in pairs(List1) do
		if List[i1] == nil then
			return false
		end
	end
	return true
end

return InputDebugUtils