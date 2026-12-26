-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.3ms ]]

local List = { "left", "right", "middle" }
local List1 = {
	"A", "B", "X", "Y", "Back", "Guide", "Start", "L3", "R3", "LB", "RB", "Up",
	"Down", "Left", "Right", "Misc"
}
local Module = {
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

function Module.groupDevices(List)
	-- upvalues: Module (copy)
	local Config = { keyboards = {}, mice = {}, gamepads = {}, other = {} }
	
	for _, Value in ipairs(List) do
		table.insert(Config[Module.classifyDevice(Value)], Value)
	end
	return Config
end

function Module.formatHex16(ProductId): string
	return string.format("0x%04X", ProductId or 0)
end

function Module.formatHidUsage(HidUsage): string
	local HidUsage1 = HidUsage or 0
	
	return string.format("0x%02X (%d)", HidUsage1, HidUsage1)
end

function Module.formatDeviceName(Source)
	return if Source and Source.deviceName and Source.deviceName ~= "" then Source.deviceName else "Unknown"
end

function Module.formatSources(Sources): string
	-- upvalues: Module (copy)
	if type(Sources) ~= "table" or #Sources == 0 then
		return "Unknown"
	end
	local List = {}
	
	for _, Source in ipairs(Sources) do
		table.insert(List, Module.formatDeviceName(Source))
	end
	return table.concat(List, ", ")
end

local function formatButtons(List, p1): string
	if type(List) ~= "table" then
		return ""
	end
	local List1 = {}
	
	for i, Value in ipairs(List) do
		local v1 = p1[i] or tostring(i)
		
		if Value then
			table.insert(List1, string.format("[%s]", v1))
		else
			table.insert(List1, v1)
		end
	end
	return table.concat(List1, " ")
end

function Module.formatMouseButtons(Buttons)
	-- upvalues: formatButtons (copy), List (copy)
	return formatButtons(Buttons, List)
end

function Module.formatGamepadButtons(Buttons)
	-- upvalues: formatButtons (copy), List1 (copy)
	return formatButtons(Buttons, List1)
end

local function formatDeviceCells(p2, p3)
	-- upvalues: Module (copy)
	local List = {
		p2.product or "",
		p2.manufacturer or "",
		Module.formatHex16(p2.vendorId),
		Module.formatHex16(p2.productId)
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
	
	for _, Device in ipairs(Devices) do
		table.insert(List, (formatDeviceCells(Device, ShowUsage)))
	end
	return List
end

function Module.buildEnumerationDisplay(p2)
	-- upvalues: Module (copy), Headers1 (copy), Headers (copy), mapDeviceRows (copy)
	local GroupDevicesResult = Module.groupDevices(p2)
	
	local function section(Title, Devices, ShowUsage)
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

function Module.buildInspectionDisplay(List, List1, List2)
	-- upvalues: Module (copy), KeyHeaders (copy), MouseHeaders (copy), GamepadHeaders (copy)
	local KeyRows = {}
	
	for _, Value in ipairs(List) do
		table.insert(KeyRows, {
			Value.keyName or "Unknown",
			Module.formatHidUsage(Value.hidUsage),
			tostring(Value.pressCount or 0),
			Module.formatSources(Value.sources)
		})
	end
	local MouseRows = {}
	
	for _, Value1 in ipairs(List1) do
		table.insert(MouseRows, {
			Module.formatDeviceName(Value1.source),
			string.format("(%d, %d)", Value1.deltaX or 0, Value1.deltaY or 0),
			string.format("(%d, %d)", Value1.scrollDeltaX or 0, Value1.scrollDeltaY or 0),
			Module.formatMouseButtons(Value1.buttons)
		})
	end
	local GamepadRows = {}
	
	for _, Value2 in ipairs(List2) do
		table.insert(GamepadRows, {
			Module.formatDeviceName(Value2.source), Module.formatHex16(Value2.vendorId),
			Module.formatHex16(Value2.productId),
			string.format("(%d, %d)", Value2.leftX or 0, Value2.leftY or 0),
			string.format("(%d, %d)", Value2.rightX or 0, Value2.rightY or 0),
			string.format("L=%d  R=%d", Value2.triggerLeft or 0, Value2.triggerRight or 0),
			Module.formatGamepadButtons(Value2.buttons)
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

function Module.deepEqual(List, List1): boolean
	-- upvalues: Module (copy)
	if List == List1 then
		return true
	end
	if type(List) ~= "table" or type(List1) ~= "table" then
		return false
	end
	for i, Value in pairs(List) do
		if not Module.deepEqual(Value, List1[i]) then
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

return Module