local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local BaseTileModule = require(Foundation.Components.Tile.BaseTile)
local BaseTileMediaClippingModule = require(Foundation.Enums.BaseTileMediaClipping)
local ControlStateModule = require(Foundation.Enums.ControlState)
local MetadataModule = require(Foundation.Components.Metadata)
local MetadataSizeModule = require(Foundation.Enums.MetadataSize)
local TextModule = require(Foundation.Components.Text)
local TileAspectRatioModule = require(Foundation.Enums.TileAspectRatio)
local _ = require(script.Parent.TileIconIndicator)
local TileIconMediaModule = require(script.Parent.TileIconMedia)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local config = {
	testId = "--foundation-tile-icon",
	Size = UDim2.fromScale(1, 0)
}
local list = { { tag = "col align-x-center size-full-0 auto-y" } }

local function TileIcon(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), TileIcon (copy), WithDefaultsModule (copy), config (copy), UseTokensModule (copy), ReactModule (copy), ControlStateModule (copy), TileIconMediaModule (copy), TextModule (copy), MetadataModule (copy), MetadataSizeModule (copy), ViewModule (copy), list (copy), BaseTileModule (copy), TileAspectRatioModule (copy), BaseTileMediaClippingModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(33, TileIcon)
	local CgResultEntry = CgResult[2]
	
	if CgResult[1] ~= p1 then
		CgResultEntry = WithDefaultsModule(p1, config)
		CgResult[1] = p1
		CgResult[2] = CgResultEntry
	end
	local UseTokensModuleResult = UseTokensModule()
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(ControlStateModule.Default)
	local None = UseTokensModuleResult.Color.None
	local Name = if typeof(CgResultEntry.icon) == "table" then CgResultEntry.icon.name else CgResultEntry.icon
	local Variant = if typeof(CgResultEntry.icon) == "table" then CgResultEntry.icon.variant else nil
	local Indicator = CgResultEntry.indicator
	local UseBindingResult1 = if CgResultEntry.onActivated then UseBindingResult else nil
	local TestId = CgResultEntry.testId
	local CgResultEntry1 = CgResult[8]
	
	if CgResult[3] ~= Indicator or CgResult[4] ~= TestId or CgResult[5] ~= Name or CgResult[6] ~= Variant or CgResult[7] ~= UseBindingResult1 then
		CgResultEntry1 = ReactCompilerRuntimeModule.jsx(TileIconMediaModule, {
			icon = Name,
			iconVariant = Variant,
			indicator = Indicator,
			controlState = UseBindingResult1,
			testId = TestId
		})
		CgResult[3] = Indicator
		CgResult[4] = TestId
		CgResult[5] = Name
		CgResult[6] = Variant
		CgResult[7] = UseBindingResult1
		CgResult[8] = CgResultEntry1
	end
	local Label = CgResultEntry.label
	local Text = ("" .. tostring(CgResultEntry.testId)) .. "--label"
	local CgResultEntry2 = CgResult[11]
	
	if CgResult[9] ~= Label or CgResult[10] ~= Text then
		CgResultEntry2 = ReactCompilerRuntimeModule.jsx(TextModule, {
			tag = "size-full-0 auto-y text-title-small text-align-x-center text-truncate-split content-emphasis",
			Text = Label,
			testId = Text
		})
		CgResult[9] = Label
		CgResult[10] = Text
		CgResult[11] = CgResultEntry2
	end
	local Metadata1 = nil
	if CgResultEntry.metadata then
		local Metadata = CgResultEntry.metadata
		local Text1 = ("" .. tostring(CgResultEntry.testId)) .. "--metadata"
		local _ = CgResult[14]
		local CgResultEntry3 = CgResult[15]
		
		if CgResult[12] ~= Metadata or CgResult[13] ~= Text1 then
			local JsxResult1 = ReactCompilerRuntimeModule.jsx(MetadataModule, {
				text = Metadata,
				size = MetadataSizeModule.Small,
				testId = Text1
			})
			CgResultEntry3 = ReactModule.createElement(ViewModule, list[1], { Metadata = JsxResult1 })
			CgResult[12] = Metadata
			CgResult[13] = Text1
			CgResult[14] = JsxResult1
			CgResult[15] = CgResultEntry3
		end
		Metadata1 = CgResultEntry3
	else
		Metadata1 = nil
	end
	local OnActivated = CgResultEntry.onActivated
	local OnActivated1 = CgResultEntry.onActivated
	local UseBindingResult3 = if OnActivated1 then UseBindingResult2 else nil
	local Size = CgResultEntry.Size
	local _Vector2 = Vector2.new(UseTokensModuleResult.Size.Size_2400, 1e999)
	local AnchorPoint = CgResultEntry.AnchorPoint
	local LayoutOrder = CgResultEntry.LayoutOrder
	local Position = CgResultEntry.Position
	local Visible = CgResultEntry.Visible
	local ZIndex = CgResultEntry.ZIndex
	local OnAbsoluteSizeChanged = CgResultEntry.onAbsoluteSizeChanged
	local OnAbsolutePositionChanged = CgResultEntry.onAbsolutePositionChanged
	local TestId1 = CgResultEntry.testId
	local JsxResult = CgResult[33]
	
	if CgResult[16] ~= Ref or CgResult[17] ~= AnchorPoint or CgResult[18] ~= LayoutOrder or (CgResult[19] ~= Position or CgResult[20] ~= Size or (CgResult[21] ~= Visible or CgResult[22] ~= ZIndex or CgResult[23] ~= OnAbsolutePositionChanged or CgResult[24] ~= OnAbsoluteSizeChanged or CgResult[25] ~= OnActivated1 or CgResult[26] ~= TestId1 or CgResult[27] ~= None or CgResult[28] ~= CgResultEntry1 or CgResult[29] ~= CgResultEntry2 or CgResult[30] ~= Metadata1 or CgResult[31] ~= UseBindingResult3 or CgResult[32] ~= _Vector2)) then
		JsxResult = ReactCompilerRuntimeModule.jsx(BaseTileModule, {
			mediaAspectRatio = TileAspectRatioModule.Ratio1x1,
			mediaBackgroundStyle = None,
			mediaClippingStyle = BaseTileMediaClippingModule.None,
			mediaContent = CgResultEntry1,
			title = CgResultEntry2,
			metadata = Metadata1,
			onActivated = OnActivated,
			onStateChanged = UseBindingResult3,
			Size = Size,
			maxSize = _Vector2,
			AnchorPoint = AnchorPoint,
			LayoutOrder = LayoutOrder,
			Position = Position,
			Visible = Visible,
			ZIndex = ZIndex,
			onAbsoluteSizeChanged = OnAbsoluteSizeChanged,
			onAbsolutePositionChanged = OnAbsolutePositionChanged,
			testId = TestId1,
			ref = Ref
		})
		CgResult[16] = Ref
		CgResult[17] = AnchorPoint
		CgResult[18] = LayoutOrder
		CgResult[19] = Position
		CgResult[20] = Size
		CgResult[21] = Visible
		CgResult[22] = ZIndex
		CgResult[23] = OnAbsolutePositionChanged
		CgResult[24] = OnAbsoluteSizeChanged
		CgResult[25] = OnActivated1
		CgResult[26] = TestId1
		CgResult[27] = None
		CgResult[28] = CgResultEntry1
		CgResult[29] = CgResultEntry2
		CgResult[30] = Metadata1
		CgResult[31] = UseBindingResult3
		CgResult[32] = _Vector2
		CgResult[33] = JsxResult
	end
	return JsxResult
end

return ReactModule.memo(ReactModule.forwardRef(TileIcon))