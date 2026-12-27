local list = { "left", "right", "middle" }
local list1 = {
	"A", "B", "X", "Y", "Back", "Guide", "Start", "L3", "R3", "LB", "RB", "Up",
	"Down", "Left", "Right", "Misc"
}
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

function InputDebugUtils.formatHidUsage(HidUsage): string
	local HidUsage1 = HidUsage or 0
	
	return string.format("0x%02X (%d)", HidUsage1, HidUsage1)
end

function InputDebugUtils.formatDeviceName(Source)
	return if Source and Source.deviceName and Source.deviceName ~= "" then Source.deviceName else "Unknown"
end

function InputDebugUtils.formatSources(Sources): string
	-- upvalues: InputDebugUtils (copy)
	if type(Sources) ~= "table" or #Sources == 0 then
		return "Unknown"
	end
	local List = {}
	
	for _, source in ipairs(Sources) do
		table.insert(List, InputDebugUtils.formatDeviceName(source))
	end
	return table.concat(List, ", ")
end

local function formatButtons(List, p1): string
	if type(List) ~= "table" then
		return ""
	end
	local List1 = {}
	
	for i, value in ipairs(List) do
		local v1 = p1[i] or tostring(i)
		
		if value then
			table.insert(List1, string.format("[%s]", v1))
		else
			table.insert(List1, v1)
		end
	end
	return table.concat(List1, " ")
end

function InputDebugUtils.formatMouseButtons(Buttons)
	-- upvalues: formatButtons (copy), list (copy)
	return formatButtons(Buttons, list)
end

function InputDebugUtils.formatGamepadButtons(Buttons)
	-- upvalues: formatButtons (copy), list1 (copy)
	return formatButtons(Buttons, list1)
end

local function formatDeviceCells(p2, p3)
	-- upvalues: InputDebugUtils (copy)
	local List = {
		p2.product or "",
		p2.manufacturer or "",
		InputDebugUtils.formatHex16(p2.vendorId),
		InputDebugUtils.formatHex16(p2.productId)
	}
	
	if p3 then
		table.insert(List, (tostring(p2.usagePage or 0)))
		table.insert(List, (tostring(p2.usage or 0)))
	end
	return List
end

local Headers = { "Product", "Manufacturer", "Vendor ID", "Product ID" }
local Headers1 = {
	"Product", "Manufacturer", "Vendor ID", "Product ID", "Usage Page", "Usage"
}
local KeyHeaders = {
	"Key Name",
	"HID Usage",
	"Press Count",
	"Source Device(s)"
}
local MouseHeaders = { "Device", "Delta", "Scroll", "Buttons" }
local GamepadHeaders = {
	"Device", "Vendor ID", "Product ID", "Left Stick", "Right Stick", "Triggers",
	"Buttons"
}

local function mapDeviceRows(Devices, ShowUsage)
	-- upvalues: formatDeviceCells (copy)
	local List = {}
	
	for _, device in ipairs(Devices) do
		table.insert(List, (formatDeviceCells(device, ShowUsage)))
	end
	return List
end

function InputDebugUtils.buildEnumerationDisplay(p2)
	-- upvalues: InputDebugUtils (copy), Headers1 (copy), Headers (copy), mapDeviceRows (copy)
	local GroupDevicesResult = InputDebugUtils.groupDevices(p2)
	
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
		header = string.format("Connected HID Devices: %d", #p2),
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

function InputDebugUtils.buildInspectionDisplay(List, List1, List2)
	-- upvalues: InputDebugUtils (copy), KeyHeaders (copy), MouseHeaders (copy), GamepadHeaders (copy)
	local KeyRows = {}
	
	for _, value in ipairs(List) do
		table.insert(KeyRows, {
			value.keyName or "Unknown",
			InputDebugUtils.formatHidUsage(value.hidUsage),
			tostring(value.pressCount or 0),
			InputDebugUtils.formatSources(value.sources)
		})
	end
	local MouseRows = {}
	
	for _, value1 in ipairs(List1) do
		table.insert(MouseRows, {
			InputDebugUtils.formatDeviceName(value1.source),
			string.format("(%d, %d)", value1.deltaX or 0, value1.deltaY or 0),
			string.format("(%d, %d)", value1.scrollDeltaX or 0, value1.scrollDeltaY or 0),
			InputDebugUtils.formatMouseButtons(value1.buttons)
		})
	end
	local GamepadRows = {}
	
	for _, value2 in ipairs(List2) do
		table.insert(GamepadRows, {
			InputDebugUtils.formatDeviceName(value2.source),
			InputDebugUtils.formatHex16(value2.vendorId),
			InputDebugUtils.formatHex16(value2.productId),
			string.format("(%d, %d)", value2.leftX or 0, value2.leftY or 0),
			string.format("(%d, %d)", value2.rightX or 0, value2.rightY or 0),
			string.format("L=%d  R=%d", value2.triggerLeft or 0, value2.triggerRight or 0),
			InputDebugUtils.formatGamepadButtons(value2.buttons)
		})
	end
	return {
		keyEmptyText = "No keys pressed",
		miceEmptyText = "No mouse activity",
		gamepadsEmptyText = "No gamepads connected",
		keysPressed = string.format("Keys pressed: %d", #List),
		keyHeaders = KeyHeaders,
		keyRows = KeyRows,
		mouseHeaders = MouseHeaders,
		mouseRows = MouseRows,
		gamepadHeaders = GamepadHeaders,
		gamepadRows = GamepadRows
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