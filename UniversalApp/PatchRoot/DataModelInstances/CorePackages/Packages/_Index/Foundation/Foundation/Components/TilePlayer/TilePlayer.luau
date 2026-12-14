local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local BaseTileModule = require(Foundation.Components.Tile.BaseTile)
local ControlStateModule = require(Foundation.Enums.ControlState)
local MetadataModule = require(Foundation.Components.Metadata)
local MetadataSizeModule = require(Foundation.Enums.MetadataSize)
local TextModule = require(Foundation.Components.Text)
local TileAspectRatioModule = require(Foundation.Enums.TileAspectRatio)
local TilePlayerAvatarModule = require(script.Parent.TilePlayerAvatar)
local _ = require(Foundation.Components.Types)
local _ = require(Foundation.Enums.UserPresence)
local ViewModule = require(Foundation.Components.View)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local config = {
	testId = "--foundation-tile-player",
	Size = UDim2.fromScale(1, 0)
}
local list = { { tag = "col align-x-center size-full-0 auto-y" } }

local function TilePlayer(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), TilePlayer (copy), WithDefaultsModule (copy), config (copy), UseTokensModule (copy), ReactModule (copy), ControlStateModule (copy), TilePlayerAvatarModule (copy), TextModule (copy), MetadataModule (copy), MetadataSizeModule (copy), ViewModule (copy), list (copy), BaseTileModule (copy), TileAspectRatioModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(34, TilePlayer)
	local CgResultEntry = CgResult[2]
	
	if CgResult[1] ~= p1 then
		CgResultEntry = WithDefaultsModule(p1, config)
		CgResult[1] = p1
		CgResult[2] = CgResultEntry
	end
	local UseTokensModuleResult = UseTokensModule()
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(ControlStateModule.Default)
	local None = UseTokensModuleResult.Color.None
	local UserId = CgResultEntry.userId
	local UserPresence = CgResultEntry.userPresence
	local IncludeProfileFrame = CgResultEntry.includeProfileFrame
	local BackgroundStyle = CgResultEntry.backgroundStyle
	local UseBindingResult1 = if CgResultEntry.onActivated then UseBindingResult else nil
	local TestId = CgResultEntry.testId
	local CgResultEntry1 = CgResult[9]
	
	if CgResult[3] ~= BackgroundStyle or CgResult[4] ~= IncludeProfileFrame or CgResult[5] ~= TestId or CgResult[6] ~= UserId or CgResult[7] ~= UserPresence or CgResult[8] ~= UseBindingResult1 then
		CgResultEntry1 = ReactCompilerRuntimeModule.jsx(TilePlayerAvatarModule, {
			userId = UserId,
			userPresence = UserPresence,
			includeProfileFrame = IncludeProfileFrame,
			backgroundStyle = BackgroundStyle,
			controlState = UseBindingResult1,
			testId = TestId
		})
		CgResult[3] = BackgroundStyle
		CgResult[4] = IncludeProfileFrame
		CgResult[5] = TestId
		CgResult[6] = UserId
		CgResult[7] = UserPresence
		CgResult[8] = UseBindingResult1
		CgResult[9] = CgResultEntry1
	end
	local Title = CgResultEntry.title
	local Text = ("" .. tostring(CgResultEntry.testId)) .. "--title"
	local CgResultEntry2 = CgResult[12]
	
	if CgResult[10] ~= Title or CgResult[11] ~= Text then
		CgResultEntry2 = ReactCompilerRuntimeModule.jsx(TextModule, {
			tag = "size-full-0 auto-y text-title-small text-align-x-center text-truncate-split content-emphasis",
			Text = Title,
			testId = Text
		})
		CgResult[10] = Title
		CgResult[11] = Text
		CgResult[12] = CgResultEntry2
	end
	local Metadata1 = nil
	if CgResultEntry.metadata then
		local Metadata = CgResultEntry.metadata
		local Text1 = ("" .. tostring(CgResultEntry.testId)) .. "--metadata"
		local _ = CgResult[15]
		local CgResultEntry3 = CgResult[16]
		
		if CgResult[13] ~= Metadata or CgResult[14] ~= Text1 then
			local JsxResult1 = ReactCompilerRuntimeModule.jsx(MetadataModule, {
				text = Metadata,
				size = MetadataSizeModule.Small,
				testId = Text1
			})
			CgResultEntry3 = ReactModule.createElement(ViewModule, list[1], { Metadata = JsxResult1 })
			CgResult[13] = Metadata
			CgResult[14] = Text1
			CgResult[15] = JsxResult1
			CgResult[16] = CgResultEntry3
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
	local JsxResult = CgResult[34]
	
	if CgResult[17] ~= Ref or CgResult[18] ~= AnchorPoint or (CgResult[19] ~= LayoutOrder or CgResult[20] ~= Position or CgResult[21] ~= Size or CgResult[22] ~= Visible or CgResult[23] ~= ZIndex or CgResult[24] ~= OnAbsolutePositionChanged or CgResult[25] ~= OnAbsoluteSizeChanged or CgResult[26] ~= OnActivated1 or CgResult[27] ~= TestId1 or CgResult[28] ~= None or CgResult[29] ~= CgResultEntry1 or CgResult[30] ~= CgResultEntry2 or CgResult[31] ~= Metadata1 or CgResult[32] ~= UseBindingResult3 or CgResult[33] ~= _Vector2) then
		JsxResult = ReactCompilerRuntimeModule.jsx(BaseTileModule, {
			mediaAspectRatio = TileAspectRatioModule.Ratio1x1,
			mediaBackgroundStyle = None,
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
		CgResult[17] = Ref
		CgResult[18] = AnchorPoint
		CgResult[19] = LayoutOrder
		CgResult[20] = Position
		CgResult[21] = Size
		CgResult[22] = Visible
		CgResult[23] = ZIndex
		CgResult[24] = OnAbsolutePositionChanged
		CgResult[25] = OnAbsoluteSizeChanged
		CgResult[26] = OnActivated1
		CgResult[27] = TestId1
		CgResult[28] = None
		CgResult[29] = CgResultEntry1
		CgResult[30] = CgResultEntry2
		CgResult[31] = Metadata1
		CgResult[32] = UseBindingResult3
		CgResult[33] = _Vector2
		CgResult[34] = JsxResult
	end
	return JsxResult
end

return ReactModule.memo(ReactModule.forwardRef(TilePlayer))