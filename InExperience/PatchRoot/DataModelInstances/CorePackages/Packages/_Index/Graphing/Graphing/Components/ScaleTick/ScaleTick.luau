-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local Graphing = script:FindFirstAncestor("Graphing")
local ReactModule = require(Graphing.Parent.React)
local TypesModule = require(Graphing.Types)
local SidePositionerModule = require(Graphing.Components.SidePositioner)
local GridUtilModule = require(Graphing.Util.GridUtil)
local StyleUtilModule = require(Graphing.Util.StyleUtil)

local function isX(Side): boolean --[[ Line: 39 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: TypesModule (copy)
	return Side == TypesModule.SIDE_TOP or Side == TypesModule.SIDE_BOTTOM
end

function ScaleTick(Label)
	-- upvalues: StyleUtilModule (copy), GridUtilModule (copy), TypesModule (copy), ReactModule (copy), SidePositionerModule (copy), isX (copy)
	local Length = Label.Length
	local Thickness = Label.Thickness or StyleUtilModule.SCALE_TICK_THICKNESS
	local TextPadding = Label.TextPadding or StyleUtilModule.SCALE_TICK_LABEL_PADDING
	local NoHasLabel = Label.HasLabel == nil or Label.HasLabel
	local AnchorPointForSide = GridUtilModule.getAnchorPointForSide(Label.Side)
	local TextAlignmentsFromAnchorPoint, TextAlignmentsFromAnchorPoint2 = GridUtilModule.getTextAlignmentsFromAnchorPoint(AnchorPointForSide)
	local Side = Label.Side
	local IsX: boolean = isX(Side)
	local _UDim2: UDim2 = if IsX then UDim2.fromOffset(Thickness, Length) else UDim2.fromOffset(Length, Thickness)
	local NewLength = Length + TextPadding
	local _UDim2_1 = UDim2.fromOffset(-2 * NewLength * AnchorPointForSide.X + NewLength, -2 * NewLength * AnchorPointForSide.Y + NewLength)
	
	return ReactModule.createElement(SidePositionerModule, {
		Side = Label.Side,
		Position = Label.Position,
		ZIndex = Label.ZIndex
	}, {
		Tick = ReactModule.createElement("Frame", {
			BorderSizePixel = 0,
			AnchorPoint = AnchorPointForSide,
			Size = _UDim2,
			BackgroundColor3 = Label.Color3 or StyleUtilModule.SCALE_TICK_COLOR3
		}, Label.children),
		Label = NoHasLabel and ReactModule.createElement("TextLabel", {
			BackgroundTransparency = 1,
			AnchorPoint = AnchorPointForSide,
			Position = _UDim2_1,
			Text = if Label.Formatter then Label.Formatter(Label.Position) else tostring(Label.Position),
			TextXAlignment = TextAlignmentsFromAnchorPoint,
			TextYAlignment = TextAlignmentsFromAnchorPoint2,
			TextColor3 = Label.Color3 or StyleUtilModule.SCALE_TICK_LABEL_COLOR3,
			TextSize = Label.TextSize or StyleUtilModule.SCALE_TICK_LABEL_SIZE
		})
	})
end

return ScaleTick