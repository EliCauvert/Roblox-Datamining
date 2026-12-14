local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local ImageModule = require(Foundation.Components.Image)
local StateLayerAffordanceModule = require(Foundation.Enums.StateLayerAffordance)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local BrickColorConstantsModule = require(Foundation.Components.ColorPicker.BrickColorConstants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WrappersModule = require(Foundation.Utility.Wrappers)
local Connection = WrappersModule.Connection
local Signal = WrappersModule.Signal

local function calculateGridRadius(Count): number
	for i = 3, 20, 2 do
		if Count < i * i - math.floor(i / 2) * (math.floor(i / 2) + 1) then
			return i - 2
		end
	end
	return 7
end

local function BottomRowSwatches(p1)
	-- upvalues: ReactModule (copy), Signal (copy), Connection (copy), ImageModule (copy), ViewModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(0)
	local UseRefResult = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), UseStateResult (copy), UseStateResult2 (copy), Signal (upval), Connection (upval)
		local Current = UseRefResult.current
		
		if not Current then return end
		local Rounded = math.round(Current.AbsoluteSize.X)
		
		if Rounded ~= UseStateResult then
			UseStateResult2(Rounded)
		end
		local ConnectResult = Signal.Connect(Current:GetPropertyChangedSignal("AbsoluteSize"), function()
			-- upvalues: UseStateResult2 (upval), Current (copy)
			UseStateResult2((math.round(Current.AbsoluteSize.X)))
		end)
		
		return function()
			-- upvalues: Connection (upval), ConnectResult (copy)
			Connection.Disconnect(ConnectResult)
		end
	end, { UseStateResult })
	local Elements = {}
	
	if UseStateResult > 0 then
		local CountColors = #p1.colors
		local UseStateResultDelta = UseStateResult - p1.paddingHorizontal * 2
		local Floored = math.floor(UseStateResultDelta / CountColors)
		local NewPaddingHorizontal = p1.paddingHorizontal + math.floor((UseStateResultDelta - Floored * (CountColors - 1)) / 2)
		
		for i, color in ipairs(p1.colors) do
			Elements[`Swatch_{i}`] = ReactModule.createElement(ImageModule, {
				Image = "component_assets/hexagon_24",
				Size = UDim2.fromOffset(p1.swatchWidth, p1.swatchHeight),
				Position = UDim2.fromOffset(NewPaddingHorizontal + Floored * (i - 1), p1.swatchCenterY),
				AnchorPoint = Vector2.new(0.5, 0.5),
				imageStyle = { Color3 = color.Color }
			})
		end
	end
	return ReactModule.createElement(ViewModule, { tag = "size-full", ref = UseRefResult }, Elements)
end

local StateLayers = {
	function()
		-- upvalues: BrickColorConstantsModule (copy)
		return BrickColorConstantsModule.MAIN
	end,
	function()
		-- upvalues: BrickColorConstantsModule (copy)
		return BrickColorConstantsModule.BOTTOM
	end,
	false,
	false
}

return function(p2)
	-- upvalues: ReactCompilerRuntimeModule (copy), UseTokensModule (copy), ReactModule (copy), StateLayers (copy), calculateGridRadius (copy), ImageModule (copy), StateLayerAffordanceModule (copy), WithCommonPropsModule (copy), ViewModule (copy), BottomRowSwatches (copy)
	local v1 = nil
	local UseTokensModuleResult1 = nil
	local Size200 = nil
	local Size350 = nil
	local Size400 = nil
	local Size100 = nil
	local Size200_1 = nil
	local UseMemoResult = nil
	local Colors = nil
	local UseMemoResult2 = nil
	local UseMemoResult3 = nil
	local UseMemoResult2_1 = nil
	local UseResult2 = nil
	local CResult = ReactCompilerRuntimeModule.c(11)
	v1 = p2
	local UseTokensModuleResult = UseTokensModule()
	UseTokensModuleResult1 = UseTokensModuleResult
	Size200 = UseTokensModuleResult1.Size.Size_200
	Size350 = UseTokensModuleResult1.Size.Size_350
	Size400 = UseTokensModuleResult1.Size.Size_400
	Size100 = UseTokensModuleResult1.Size.Size_100
	local Size350_1 = UseTokensModuleResult1.Size.Size_350
	local Size400_1 = UseTokensModuleResult1.Size.Size_400
	Size200_1 = UseTokensModuleResult1.Size.Size_200
	UseMemoResult = ReactModule.useMemo(StateLayers[1], {})
	local UseMemoResult1 = ReactModule.useMemo(StateLayers[2], {})
	Colors = UseMemoResult1
	UseMemoResult2 = ReactModule.useMemo(function(): number
		-- upvalues: calculateGridRadius (upval), UseMemoResult (ref)
		local GridRadius: number = calculateGridRadius(#UseMemoResult)
		
		if GridRadius < 3 then
			warn("BrickColorPicker: Calculated grid radius is too small, falling back to minimum")
			
			return 3
		else
			return GridRadius
		end
	end, {})
	UseMemoResult3, UseMemoResult2_1 = ReactModule.useMemo(function()
		-- upvalues: UseMemoResult2 (ref), Size200 (ref), UseMemoResult (ref), Size350 (ref), Size400 (ref)
		local List = {}
		local Count = 1
		local UseMemoResult1: number = UseMemoResult2
		local NewSize = Size200 + 1
		local Size: number = Size200
		local Rounded = math.round(NewSize * 1.5)
		
		for i = 0, UseMemoResult1 - 1 do
			for i1 = 0, 2 * UseMemoResult1 - 1 - 1 do
				if math.abs(math.floor(UseMemoResult1 / 2) - i) + math.abs(math.floor((2 * UseMemoResult1 - 1) / 2) - i1) < UseMemoResult1 and i % 2 == i1 % 2 and Count <= #UseMemoResult then
					table.insert(List, {
						brickColor = UseMemoResult[Count],
						x = Size * i1,
						y = if Rounded then Rounded * i else math.round(NewSize * 1.5 * i)
					})
					Count += 1
				end
			end
		end
		local X = 1e999
		local Largest = -1e999
		local Y = 1e999
		local Largest1 = -1e999
		
		for _, Vector in List do
			X = math.min(X, Vector.x - Size350 / 2)
			Largest = math.max(Largest, Vector.x + Size350 / 2)
			Y = math.min(Y, Vector.y - Size400 / 2)
			Largest1 = math.max(Largest1, Vector.y + Size400 / 2)
		end
		return List, {
			width = Largest - X,
			height = Largest1 - Y,
			offset = Vector2.new(X, Y)
		}
	end, {
		UseMemoResult2, Size200, UseMemoResult, Colors,
		UseTokensModuleResult1.Size.Size_100, UseTokensModuleResult1.Size.Size_50
	})
	local UseResult = ReactModule.useCallback(function(Frame: Frame, Input)
		-- upvalues: UseMemoResult2_1 (ref), UseMemoResult3 (ref), Size200 (ref), v1 (ref)
		if Input.UserInputType == Enum.UserInputType.MouseButton1 then
			local v2 = nil
			local v3 = 1e999
			local NewX = Input.Position.X - Frame.AbsolutePosition.X + UseMemoResult2_1.offset.X
			local NewY = Input.Position.Y - Frame.AbsolutePosition.Y + UseMemoResult2_1.offset.Y
			
			for _, value in UseMemoResult3 do
				local NewNewX = (NewX - value.x) ^ 2 + (NewY - value.y) ^ 2
				
				if NewNewX < v3 then
					v3 = NewNewX
					v2 = value
				end
			end
			if v2 and v3 < Size200 * Size200 then
				v1.onBrickColorChanged(v2.brickColor)
				
				if v1.onColorChanged then
					v1.onColorChanged(v2.brickColor.Color)
				end
			end
		end
	end, {
		UseMemoResult3,
		UseMemoResult2_1,
		Size200,
		v1.onBrickColorChanged,
		v1.onColorChanged
	})
	local UseResult1 = ReactModule.useCallback(function(Frame: Frame, Input)
		-- upvalues: Size100 (ref), Colors (ref), v1 (ref)
		if Input.UserInputType == Enum.UserInputType.MouseButton1 then
			local XDelta = Frame.AbsoluteSize.X - 2 * Size100
			local XDelta1 = Input.Position.X - Frame.AbsolutePosition.X - Size100
			
			if XDelta1 >= 0 and XDelta1 <= XDelta then
				local Color = Colors[math.clamp(math.floor(XDelta1 / XDelta * #Colors) + 1, 1, #Colors)]
				v1.onBrickColorChanged(Color)
				
				if v1.onColorChanged then
					v1.onColorChanged(Color.Color)
				end
			end
		end
	end, { Colors, v1.onBrickColorChanged, v1.onColorChanged })
	UseResult2 = ReactModule.useCallback(function(Vector, p3)
		-- upvalues: UseMemoResult2_1 (ref), ReactModule (upval), ImageModule (upval), Size350 (ref), Size200_1 (ref), Size400 (ref), UseTokensModuleResult1 (ref)
		local _UDim2 = UDim2.fromOffset(Vector.x - UseMemoResult2_1.offset.X, Vector.y - UseMemoResult2_1.offset.Y)
		local t = {}
		
		if p3 then
			t.outline = ReactModule.createElement(ImageModule, {
				Image = "component_assets/hexagon_24",
				ZIndex = 1,
				Size = UDim2.fromOffset(Size350 + Size200_1, Size400 + Size200_1),
				Position = _UDim2,
				AnchorPoint = Vector2.new(0.5, 0.5),
				imageStyle = UseTokensModuleResult1.Color.System.Emphasis
			})
		end
		t.hexagon = ReactModule.createElement(ImageModule, {
			Image = "component_assets/hexagon_24",
			ZIndex = 2,
			Size = UDim2.fromOffset(Size350, Size400),
			Position = _UDim2,
			AnchorPoint = Vector2.new(0.5, 0.5),
			imageStyle = { Color3 = Vector.brickColor.Color }
		})
		
		return t
	end, {
		UseMemoResult2_1.offset.X,
		UseMemoResult2_1.offset.Y,
		Size350,
		Size400,
		UseTokensModuleResult1
	})
	local StateLayer = StateLayers[3]
	
	if StateLayer == false then
		StateLayer = { affordance = StateLayerAffordanceModule.None }
		StateLayers[3] = StateLayer
	end
	local UseResult3 = ReactModule.useCallback(function()
		-- upvalues: v1 (ref), UseMemoResult3 (ref), UseResult2 (ref)
		local t = {}
		local Value = v1.selectedColor and v1.selectedColor:getValue() or nil
		for i, value in UseMemoResult3 do
			local IsValueMatch: boolean = Value ~= nil and Value == value.brickColor.Color
			for i1, value1 in UseResult2(value, IsValueMatch) do
				t[`{i1}_{i}`] = value1
			end
		end
		return t
	end, { v1.selectedColor })
	local WithCommonPropsModuleResult = WithCommonPropsModule(v1, { tag = "col align-x-center gap-small size-full-0 auto-y" })
	local JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, {
		LayoutOrder = 1,
		Size = UDim2.fromOffset(UseMemoResult2_1.width, UseMemoResult2_1.height),
		onActivated = UseResult,
		stateLayer = StateLayer
	}, (UseResult3()))
	local _UDim2 = UDim2.new(1, -UseTokensModuleResult1.Size.Size_400, 0, UseTokensModuleResult1.Size.Size_500)
	local StateLayer1 = StateLayers[4]
	
	if StateLayer1 == false then
		StateLayer1 = { affordance = StateLayerAffordanceModule.None }
		StateLayers[4] = StateLayer1
	end
	local config = CResult[3]
	
	if CResult[1] ~= UseResult1 or CResult[2] ~= _UDim2 then
		config = {
			tag = "stroke-standard stroke-muted radius-circle bg-surface-100",
			LayoutOrder = 2,
			Size = _UDim2,
			onActivated = UseResult1,
			stateLayer = StateLayer1
		}
		CResult[1] = UseResult1
		CResult[2] = _UDim2
		CResult[3] = config
	end
	local Size250 = UseTokensModuleResult1.Size.Size_250
	local Size100_1 = UseTokensModuleResult.Size.Size_100
	local Size250_1 = UseTokensModuleResult.Size.Size_250
	local Size350_2 = UseTokensModuleResult.Size.Size_350
	local Size400_2 = UseTokensModuleResult.Size.Size_400
	local _ = CResult[10]
	local CResultEntry = CResult[11]
	
	if CResult[4] ~= Size100_1 or CResult[5] ~= Size250_1 or CResult[6] ~= Size350_2 or CResult[7] ~= Size400_2 or CResult[8] ~= UseMemoResult1 or CResult[9] ~= config then
		local JsxResult1 = ReactCompilerRuntimeModule.jsx(BottomRowSwatches, {
			colors = Colors,
			paddingHorizontal = Size100,
			swatchWidth = Size350_1,
			swatchHeight = Size400_1,
			swatchCenterY = Size250
		})
		CResultEntry = ReactModule.createElement(ViewModule, config, { Swatches = JsxResult1 })
		CResult[4] = Size100_1
		CResult[5] = Size250_1
		CResult[6] = Size350_2
		CResult[7] = Size400_2
		CResult[8] = UseMemoResult1
		CResult[9] = config
		CResult[10] = JsxResult1
		CResult[11] = CResultEntry
	end
	return ReactModule.createElement(ViewModule, WithCommonPropsModuleResult, { ColorGrid = JsxResult, BottomRow = CResultEntry })
end