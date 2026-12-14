local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local BaseTileMediaClippingModule = require(Foundation.Enums.BaseTileMediaClipping)
local TileAspectRatioModule = require(Foundation.Enums.TileAspectRatio)
local _ = require(Foundation.Components.Types)
local GetBaseTileMediaCornersModule = require(script.Parent.getBaseTileMediaCorners)
local GetTestIdTagModule = require(Foundation.Utility.getTestIdTag)
local MapBindableModule = require(Foundation.Utility.mapBindable)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local config = {
	[TileAspectRatioModule.Ratio1x1] = 1,
	[TileAspectRatioModule.Ratio16x9] = 1.7777777777777777,
	[TileAspectRatioModule.Ratio2x3] = 0.6666666666666666
}
local _UDim2 = UDim2.fromScale(1, 1)
local list = {
	function(p1)
		return p1.Color3
	end,
	function(p1)
		return p1.Transparency
	end,
	{ "AspectRatio", plainKeys = true }
}

local function BaseTileMedia(Frame)
	-- upvalues: ReactCompilerRuntimeModule (copy), BaseTileMedia (copy), UseTokensModule (copy), config (copy), _UDim2 (copy), GetBaseTileMediaCornersModule (copy), BaseTileMediaClippingModule (copy), MapBindableModule (copy), list (copy), ReactModule (copy), GetTestIdTagModule (copy)
	local _UDim = nil
	local CgResult = ReactCompilerRuntimeModule.cg(13, BaseTileMedia)
	local UseTokensModuleResult = UseTokensModule()
	local Entry = config[Frame.aspectRatio]
	local TileSize = if typeof(Frame.tileSize) == "UDim2" then Frame.tileSize else nil
	local NoIsSizeConstrained: boolean = TileSize ~= nil and TileSize.X.Scale == 0 and not Frame.isSizeConstrained
	local Offset = if NoIsSizeConstrained then TileSize.X.Offset else nil
	local _UDim2_1 = if Offset == nil then _UDim2 else UDim2.fromOffset(Offset, Offset / Entry)
	_UDim = _UDim2_1
	local Size = nil
	
	if Frame.maxHeight == nil then
		Size = _UDim
	else
		local CgResultEntry = CgResult[3]
		
		if CgResult[1] ~= Frame.maxHeight or CgResult[2] ~= _UDim2_1 then
			local CgResultEntry1: (any) -> any = CgResult[5]
			
			if CgResult[4] ~= _UDim2_1 then
				CgResultEntry1 = function(YOffset)
					-- upvalues: _UDim (ref)
					return if YOffset == nil then _UDim else UDim2.new(1, 0, 0, YOffset)
				end
				
				CgResult[4] = _UDim2_1
				CgResult[5] = CgResultEntry1
			end
			CgResultEntry = Frame.maxHeight.map(Frame.maxHeight, CgResultEntry1)
			CgResult[1] = Frame.maxHeight
			CgResult[2] = _UDim2_1
			CgResult[3] = CgResultEntry
		end
		Size = CgResultEntry
	end
	local BaseTileMediaCornersModule = GetBaseTileMediaCornersModule(UseTokensModuleResult, Frame.isContained)
	local HasContent: boolean = Frame.clippingStyle == BaseTileMediaClippingModule.Rounded and Frame.content ~= nil
	local CanvasGroup: string = if HasContent then "CanvasGroup" else "Frame"
	local config1 = {
		BorderSizePixel = 0,
		BackgroundColor3 = MapBindableModule(Frame.backgroundStyle, list[1]),
		BackgroundTransparency = MapBindableModule(Frame.backgroundStyle, list[2]),
		ClipsDescendants = Frame.clippingStyle ~= BaseTileMediaClippingModule.None,
		LayoutOrder = Frame.LayoutOrder,
		Size = Size,
		[ReactModule.Tag] = GetTestIdTagModule(Frame.testId)
	}
	local BottomLeftRadius = BaseTileMediaCornersModule.BottomLeftRadius
	local BottomRightRadius = BaseTileMediaCornersModule.BottomRightRadius
	local TopLeftRadius = BaseTileMediaCornersModule.TopLeftRadius
	local TopRightRadius = BaseTileMediaCornersModule.TopRightRadius
	local CgResultEntry = CgResult[11]
	
	if CgResult[6] ~= Frame.testId or CgResult[7] ~= BottomLeftRadius or CgResult[8] ~= BottomRightRadius or CgResult[9] ~= TopLeftRadius or CgResult[10] ~= TopRightRadius then
		CgResultEntry = ReactCompilerRuntimeModule.jsx("UICorner", {
			TopLeftRadius = BaseTileMediaCornersModule.TopLeftRadius,
			TopRightRadius = BaseTileMediaCornersModule.TopRightRadius,
			BottomLeftRadius = BaseTileMediaCornersModule.BottomLeftRadius,
			BottomRightRadius = BaseTileMediaCornersModule.BottomRightRadius,
			[ReactModule.Tag] = GetTestIdTagModule(("" .. tostring(Frame.testId)) .. "--corner")
		})
		CgResult[6] = Frame.testId
		CgResult[7] = BottomLeftRadius
		CgResult[8] = BottomRightRadius
		CgResult[9] = TopLeftRadius
		CgResult[10] = TopRightRadius
		CgResult[11] = CgResultEntry
	end
	local AspectRatio = nil
	if Offset == nil or Frame.maxHeight ~= nil then
		local UIAspectRatioConstraint = CgResult[13]
		
		if CgResult[12] ~= Entry then
			UIAspectRatioConstraint = ReactCompilerRuntimeModule.el("UIAspectRatioConstraint", {
				AspectRatio = Entry,
				AspectType = Enum.AspectType.FitWithinMaxSize,
				DominantAxis = Enum.DominantAxis.Width
			}, nil, list[3])
			CgResult[12] = Entry
			CgResult[13] = UIAspectRatioConstraint
		end
		AspectRatio = UIAspectRatioConstraint
	else
		AspectRatio = nil
	end
	return ReactCompilerRuntimeModule.jsx(CanvasGroup, config1, {
		Corner = CgResultEntry,
		AspectRatio = AspectRatio,
		Content = Frame.content
	})
end

return ReactModule.memo(BaseTileMedia)