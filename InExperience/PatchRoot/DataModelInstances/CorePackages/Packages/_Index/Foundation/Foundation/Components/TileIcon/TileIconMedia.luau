-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.BuilderIcons)
local _ = require(Foundation.Enums.ControlState)
local FlagsModule = require(Foundation.Utility.Flags)
local IconModule = require(Foundation.Components.Icon)
local TileIconIndicatorModule = require(script.Parent.TileIconIndicator)
local ViewModule = require(Foundation.Components.View)
local BlendColorsModule = require(Foundation.Utility.blendColors)
local GetStateLayerStyleModule = require(Foundation.Components.Interactable.getStateLayerStyle)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)

return ReactModule.memo(function(p1)
	-- upvalues: UseTokensModule (copy), FlagsModule (copy), ReactModule (copy), ViewModule (copy), BlendColorsModule (copy), GetStateLayerStyleModule (copy), IconModule (copy), TileIconIndicatorModule (copy)
	local UseTokensModuleResult = UseTokensModule()
	local Size600 = UseTokensModuleResult.Size.Size_600
	local Size1000 = UseTokensModuleResult.Size.Size_1000
	local Size1600 = if FlagsModule.FoundationTileIconMatchHandoff then UseTokensModuleResult.Size.Size_1600 else UseTokensModuleResult.Size.Size_1200
	local Size800 = UseTokensModuleResult.Size.Size_800
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local Enabled = nil
	local Callback = nil
	
	if FlagsModule.FoundationTileIconMatchHandoff then
		Enabled, Callback = ReactModule.useState(false)
	end
	return ReactModule.createElement(ViewModule, {
		tag = "size-full-full radius-circle",
		backgroundStyle = if p1.controlState then p1.controlState:map(function(p2)
			-- upvalues: BlendColorsModule (upval), UseTokensModuleResult (copy), GetStateLayerStyleModule (upval)
			return BlendColorsModule(UseTokensModuleResult.Color.Shift.Shift_200, GetStateLayerStyleModule(UseTokensModuleResult, nil, p2))
		end) else UseTokensModuleResult.Color.Shift.Shift_200,
		onAbsoluteSizeChanged = ReactModule.useCallback(function(Frame: Frame)
			-- upvalues: UseBindingResult2 (copy), UseStateResult2 (copy), Size1600 (copy), FlagsModule (upval), Callback (ref), Size800 (copy)
			UseBindingResult2(Frame.AbsoluteSize.X)
			UseStateResult2(Frame.AbsoluteSize.X <= Size1600)
			
			if FlagsModule.FoundationTileIconMatchHandoff then
				Callback(Frame.AbsoluteSize.X <= Size800)
			end
		end, { Size1600, Size800 }),
		testId = `{p1.testId}--circle`
	}, {
		Icon = ReactModule.createElement(IconModule, {
			name = p1.icon,
			variant = p1.iconVariant,
			size = UseBindingResult:map(function(Scale: number): number
				-- upvalues: FlagsModule (upval), Size600 (copy), Size1000 (copy)
				local RoundedScale = math.round(Scale * 0.4)
				
				return if FlagsModule.FoundationTileIconMatchHandoff then RoundedScale else math.clamp(RoundedScale, Size600, Size1000)
			end),
			style = UseTokensModuleResult.Color.Content.Emphasis,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			testId = `{p1.testId}--icon`
		}),
		Indicator = if p1.indicator then ReactModule.createElement(TileIconIndicatorModule, {
			indicator = p1.indicator,
			isCompact = UseStateResult,
			isDotOnly = Enabled == true,
			testId = p1.testId
		}) else nil
	})
end)