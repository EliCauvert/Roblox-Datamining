-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local CardMediaPlacementModule = require(Foundation.Enums.CardMediaPlacement)
local _ = require(Foundation.Enums.ControlState)
local _ = require(Foundation.Enums.MediaScrimType)
local MediaScrimModule = require(script.Parent.MediaScrim)
local ImageModule = require(Foundation.Components.Image)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local CardMediaLayoutModule = require(script.Parent.Parent.cardMediaLayout)
local GetStateLayerStyleModule = require(Foundation.Components.Interactable.getStateLayerStyle)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)

return function(p1)
	-- upvalues: UseTokensModule (copy), ReactModule (copy), GetStateLayerStyleModule (copy), CardMediaLayoutModule (copy), CardMediaPlacementModule (copy), ImageModule (copy), MediaScrimModule (copy), ViewModule (copy)
	local UseTokensModuleResult = UseTokensModule()
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(1)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: ReactModule (upval), p1 (copy), UseBindingResult (copy)
		return ReactModule.joinBindings({ size = p1.bodyAbsoluteSize, scale = UseBindingResult }):map(function(p2): UDim2
			return UDim2.fromOffset(p2.size.X / p2.scale, p2.size.Y / p2.scale)
		end)
	end, { p1.bodyAbsoluteSize, UseBindingResult })
	local UseResult = ReactModule.useCallback(function(Frame: Frame)
		-- upvalues: UseBindingResult2 (copy)
		if Frame.AbsoluteSize.X > 0 then
			UseBindingResult2(Frame.AbsoluteSize.X / 100)
		end
	end, {})
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: p1 (copy), GetStateLayerStyleModule (upval), UseTokensModuleResult (copy)
		return if p1.controlState then p1.controlState:map(function(p2)
			-- upvalues: GetStateLayerStyleModule (upval), UseTokensModuleResult (upval)
			return GetStateLayerStyleModule(UseTokensModuleResult, nil, p2)
		end) else nil
	end, { p1.controlState, UseTokensModuleResult })
	local Size: UDim2? = nil
	local SizeConstraint = nil
	local FlexItem = nil
	
	if CardMediaLayoutModule.isSidePlacement(p1.placement) then
		Size = UDim2.new(0, p1.width, if p1.isFillHeight then 1 else 0, 0)
		SizeConstraint = { MaxSize = Vector2.new(p1.width, math.huge) }
		FlexItem = {
			FlexMode = Enum.UIFlexMode.Shrink,
			ItemLineAlignment = Enum.ItemLineAlignment.Stretch
		}
	elseif p1.placement ~= CardMediaPlacementModule.Background then
		Size = UDim2.new(1, 0, 0, p1.bottomHeight)
	end
	local Element = ReactModule.createElement(ImageModule, {
		Image = p1.image,
		ScaleType = Enum.ScaleType.Crop,
		tag = p1.tag,
		Size = Size,
		sizeConstraint = SizeConstraint,
		flexItem = FlexItem,
		LayoutOrder = if p1.placement == CardMediaPlacementModule.Start then 0 else 2,
		testId = `{p1.testId}--image`
	}, if p1.placement == CardMediaPlacementModule.Background then {
		MediaScrim = ReactModule.createElement(MediaScrimModule, {
			scrimType = p1.scrimType,
			tag = p1.tag,
			testId = `{p1.testId}--media-scrim`
		})
	} else nil)
	
	if p1.placement == CardMediaPlacementModule.Background then
		return ReactModule.createElement(ViewModule, { ZIndex = 0, Size = UseMemoResult }, {
			Reference = ReactModule.createElement(ViewModule, {
				Size = UDim2.fromOffset(100, 0),
				onAbsoluteSizeChanged = UseResult,
				testId = `{p1.testId}--scale-reference`
			}),
			Image = Element,
			StateLayer = if UseMemoResult1 then ReactModule.createElement(ViewModule, {
				ZIndex = 2,
				tag = p1.tag,
				backgroundStyle = UseMemoResult1,
				testId = `{p1.testId}--state-layer`
			}) else nil
		})
	else
		return Element
	end
end