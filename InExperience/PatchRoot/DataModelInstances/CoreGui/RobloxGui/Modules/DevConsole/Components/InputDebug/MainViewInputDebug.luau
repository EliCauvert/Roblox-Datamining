local CorePackages = game:GetService("CorePackages")
local RunService = game:GetService("RunService")
local FoundationModule = require(CorePackages.Packages.Foundation)
local ReactModule = require(CorePackages.Packages.React)
local UtilAndTabModule = require(script.Parent.Parent.UtilAndTab)
local InputDebugApiModule = require(script.Parent.InputDebugApi)
local InputDebugUtilsModule = require(script.Parent.InputDebugUtils)
local InputEnumerationContentModule = require(script.Parent.InputEnumerationContent)
local MainRowPadding = require(script.Parent.Parent.Parent.Constants).GeneralFormatting.MainRowPadding

local function _(p1)
	-- upvalues: InputDebugUtilsModule (copy)
	return function(p2)
		-- upvalues: InputDebugUtilsModule (upval), p1 (copy)
		return if InputDebugUtilsModule.deepEqual(p2, p1) then p2 else p1
	end
end

return function(p1)
	-- upvalues: InputDebugApiModule (copy), RunService (copy), ReactModule (copy), InputDebugUtilsModule (copy), MainRowPadding (copy), UtilAndTabModule (copy), FoundationModule (copy), InputEnumerationContentModule (copy)
	local InputDebugApi = p1.inputDebugApi or InputDebugApiModule
	local RunService1 = p1.runService or RunService
	local UseStateResult, UseStateResult2 = ReactModule.useState({})
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(0)
	local UseRefResult = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), UseStateResult2_1 (copy)
		local Current = UseRefResult.current
		local Connection = nil
		
		if Current then
			local function syncHeight()
				-- upvalues: UseStateResult2_1 (upval), Current (copy)
				UseStateResult2_1(Current.Size.Y.Offset)
			end
			
			UseStateResult2_1(Current.Size.Y.Offset)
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
		-- upvalues: UseStateResult2 (copy), InputDebugApi (copy), InputDebugUtilsModule (upval), RunService1 (copy)
		local function _()
			-- upvalues: UseStateResult2 (upval), InputDebugApi (upval), InputDebugUtilsModule (upval)
			local Devices = InputDebugApi.getDevices()
			UseStateResult2(function(p2)
				-- upvalues: InputDebugUtilsModule (upval), Devices (copy)
				return if InputDebugUtilsModule.deepEqual(p2, Devices) then p2 else Devices
			end)
		end
		
		local Devices = InputDebugApi.getDevices()
		UseStateResult2(function(p2)
			-- upvalues: InputDebugUtilsModule (upval), Devices (copy)
			return if InputDebugUtilsModule.deepEqual(p2, Devices) then p2 else Devices
		end)
		local Total = 0
		local HeartbeatConnection = RunService1.Heartbeat:Connect(function(DeltaTime: number)
			-- upvalues: Total (ref), UseStateResult2 (upval), InputDebugApi (upval), InputDebugUtilsModule (upval)
			Total += DeltaTime
			
			if Total >= 0.5 then
				Total = 0
				local Devices = InputDebugApi.getDevices()
				UseStateResult2(function(p2)
					-- upvalues: InputDebugUtilsModule (upval), Devices (copy)
					return if InputDebugUtilsModule.deepEqual(p2, Devices) then p2 else Devices
				end)
			end
		end)
		
		return function()
			-- upvalues: HeartbeatConnection (copy)
			HeartbeatConnection:Disconnect()
		end
	end, { InputDebugApi, RunService1 })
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
			onHeightChanged = UseStateResult2_1
		}),
		Content = UseStateResult1 > 0 and ReactModule.createElement("ScrollingFrame", {
			LayoutOrder = 2,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ScrollBarThickness = 8,
			Size = UDim2.new(1, 0, 1, -UseStateResult1),
			VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar,
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			CanvasSize = UDim2.new()
		}, {
			Foundation = ReactModule.createElement(FoundationModule.FoundationProvider, { colorMode = FoundationModule.Enums.ColorMode.Dark }, {
				Body = ReactModule.createElement(InputEnumerationContentModule, { devices = UseStateResult })
			})
		})
	})
end