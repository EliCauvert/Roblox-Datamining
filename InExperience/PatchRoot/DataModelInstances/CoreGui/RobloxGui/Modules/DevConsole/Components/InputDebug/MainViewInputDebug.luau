local CorePackages = game:GetService("CorePackages")
local RunService = game:GetService("RunService")
local FoundationModule = require(CorePackages.Packages.Foundation)
local ReactModule = require(CorePackages.Packages.React)
local UtilAndTabModule = require(script.Parent.Parent.UtilAndTab)
local InputDebugApiModule = require(script.Parent.InputDebugApi)
local InputDebugUtilsModule = require(script.Parent.InputDebugUtils)
local InputEnumerationContentModule = require(script.Parent.InputEnumerationContent)
local InputInspectionContentModule = require(script.Parent.InputInspectionContent)
local MainRowPadding = require(script.Parent.Parent.Parent.Constants).GeneralFormatting.MainRowPadding
local Segments = {
	{ id = "Enumeration", text = "Enumeration" },
	{ id = "Inspection", text = "Inspection" }
}
local config = { Keyboard = {}, Mouse = {}, Gamepad = {} }

local function _(p1)
	-- upvalues: InputDebugUtilsModule (copy)
	return function(p2)
		-- upvalues: InputDebugUtilsModule (upval), p1 (copy)
		return if InputDebugUtilsModule.deepEqual(p2, p1) then p2 else p1
	end
end

return function(p1)
	-- upvalues: InputDebugApiModule (copy), RunService (copy), ReactModule (copy), config (copy), InputDebugUtilsModule (copy), InputEnumerationContentModule (copy), InputInspectionContentModule (copy), MainRowPadding (copy), UtilAndTabModule (copy), FoundationModule (copy), Segments (copy)
	local InputDebugApi = p1.inputDebugApi or InputDebugApiModule
	local RunService1 = p1.runService or RunService
	local Enumeration, Enumeration2 = ReactModule.useState("Enumeration")
	local UseStateResult, UseStateResult2 = ReactModule.useState({})
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(config)
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState(0)
	local UseRefResult = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), UseStateResult2_2 (copy)
		local Current = UseRefResult.current
		local Connection = nil
		
		if Current then
			local function syncHeight()
				-- upvalues: UseStateResult2_2 (upval), Current (copy)
				UseStateResult2_2(Current.Size.Y.Offset)
			end
			
			UseStateResult2_2(Current.Size.Y.Offset)
			Connection = Current:GetPropertyChangedSignal("Size"):Connect(syncHeight)
		end
		return function()
			-- upvalues: Connection (ref)
			if Connection then
				Connection:Disconnect()
			end
		end
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: InputDebugApi (copy)
		InputDebugApi.setMonitoringEnabled(true)
		
		return function()
			-- upvalues: InputDebugApi (upval)
			InputDebugApi.setMonitoringEnabled(false)
		end
	end, { InputDebugApi })
	ReactModule.useEffect(function()
		-- upvalues: Enumeration (copy), UseStateResult2 (copy), InputDebugApi (copy), InputDebugUtilsModule (upval), UseStateResult2_1 (copy), RunService1 (copy)
		local function _()
			-- upvalues: Enumeration (upval), UseStateResult2 (upval), InputDebugApi (upval), InputDebugUtilsModule (upval), UseStateResult2_1 (upval)
			if Enumeration == "Enumeration" then
				local Devices = InputDebugApi.getDevices()
				UseStateResult2(function(p2)
					-- upvalues: InputDebugUtilsModule (upval), Devices (copy)
					return if InputDebugUtilsModule.deepEqual(p2, Devices) then p2 else Devices
				end)
				
				return
			end
			if Enumeration == "Inspection" then
				local States = InputDebugApi.getStates()
				UseStateResult2_1(function(p2)
					-- upvalues: InputDebugUtilsModule (upval), States (copy)
					return if InputDebugUtilsModule.deepEqual(p2, States) then p2 else States
				end)
			end
		end
		
		if Enumeration == "Enumeration" then
			local Devices = InputDebugApi.getDevices()
			UseStateResult2(function(p2)
				-- upvalues: InputDebugUtilsModule (upval), Devices (copy)
				return if InputDebugUtilsModule.deepEqual(p2, Devices) then p2 else Devices
			end)
		elseif Enumeration == "Inspection" then
			local States = InputDebugApi.getStates()
			UseStateResult2_1(function(p2)
				-- upvalues: InputDebugUtilsModule (upval), States (copy)
				return if InputDebugUtilsModule.deepEqual(p2, States) then p2 else States
			end)
		end
		local Total = 0
		local HeartbeatConnection = RunService1.Heartbeat:Connect(function(DeltaTime: number)
			-- upvalues: Total (ref), Enumeration (upval), UseStateResult2 (upval), InputDebugApi (upval), InputDebugUtilsModule (upval), UseStateResult2_1 (upval)
			Total += DeltaTime
			
			if Enumeration ~= "Enumeration" or Total >= 0.5 then
				Total = 0
				
				if Enumeration == "Enumeration" then
					local Devices = InputDebugApi.getDevices()
					UseStateResult2(function(p2)
						-- upvalues: InputDebugUtilsModule (upval), Devices (copy)
						return if InputDebugUtilsModule.deepEqual(p2, Devices) then p2 else Devices
					end)
					
					return
				end
				if Enumeration == "Inspection" then
					local States = InputDebugApi.getStates()
					UseStateResult2_1(function(p2)
						-- upvalues: InputDebugUtilsModule (upval), States (copy)
						return if InputDebugUtilsModule.deepEqual(p2, States) then p2 else States
					end)
				end
			end
		end)
		
		return function()
			-- upvalues: HeartbeatConnection (copy)
			HeartbeatConnection:Disconnect()
		end
	end, { InputDebugApi, RunService1, Enumeration })
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: Enumeration2 (copy)
		Enumeration2(p2)
	end, {})
	local Element = if Enumeration == "Enumeration" then ReactModule.createElement(InputEnumerationContentModule, { devices = UseStateResult }) elseif Enumeration == "Inspection" then ReactModule.createElement(InputInspectionContentModule, {
		keys = UseStateResult1.Keyboard,
		mice = UseStateResult1.Mouse,
		gamepads = UseStateResult1.Gamepad
	}) else nil
	local Size = p1.size
	
	return ReactModule.createElement("Frame", { BackgroundTransparency = 1, LayoutOrder = 3, Size = Size }, {
		UIListLayout = ReactModule.createElement("UIListLayout", {
			Padding = UDim.new(0, MainRowPadding),
			SortOrder = Enum.SortOrder.LayoutOrder
		}),
		UtilAndTab = ReactModule.createElement(UtilAndTabModule, {
			layoutOrder = 1,
			windowWidth = Size.X.Offset,
			formFactor = p1.formFactor,
			tabList = p1.tabList,
			refForParent = UseRefResult,
			onHeightChanged = UseStateResult2_2
		}),
		Body = UseStateResult3 > 0 and ReactModule.createElement("Frame", {
			LayoutOrder = 2,
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 1, -UseStateResult3)
		}, {
			Foundation = ReactModule.createElement(FoundationModule.FoundationProvider, { colorMode = FoundationModule.Enums.ColorMode.Dark }, {
				Layout = ReactModule.createElement(FoundationModule.View, { tag = "col gap-small size-full" }, {
					Subtabs = ReactModule.createElement(FoundationModule.SegmentedControl, {
						testId = "InputDebugSubtabs",
						LayoutOrder = 1,
						segments = Segments,
						value = Enumeration,
						onActivated = UseResult,
						size = FoundationModule.Enums.InputSize.Small
					}),
					Content = ReactModule.createElement("ScrollingFrame", {
						LayoutOrder = 2,
						BackgroundTransparency = 1,
						BorderSizePixel = 0,
						ScrollBarThickness = 8,
						Size = UDim2.fromScale(1, 0),
						VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar,
						AutomaticCanvasSize = Enum.AutomaticSize.Y,
						CanvasSize = UDim2.new()
					}, {
						Fill = ReactModule.createElement("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill }),
						Body = Element
					})
				})
			})
		})
	})
end