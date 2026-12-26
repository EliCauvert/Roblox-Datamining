-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.0ms ]]

local CorePackages = game:GetService("CorePackages")
local PublishAssetPrompt = script:FindFirstAncestor("PublishAssetPrompt")
local FFlagUseSignalsForPublishAssetPromptModule = require(PublishAssetPrompt.Flags.FFlagUseSignalsForPublishAssetPrompt)
local ConnectIECPromptWrapperModule = require(PublishAssetPrompt.connectIECPromptWrapper)
local RoactModule = require(CorePackages.Packages.Roact)
local RoactRoduxModule = require(CorePackages.Packages.RoactRodux)
local TModule = require(CorePackages.Packages.t)
local RoactGamepadModule = require(CorePackages.Packages.RoactGamepad)
local RobloxTranslatorModule = require(CorePackages.Workspace.Packages.RobloxTranslator)
local Focusable = RoactGamepadModule.Focusable
local UIBloxModule = require(CorePackages.Packages.UIBlox)
local NormalizeFontFaceFunction = require(CorePackages.Packages.Foundation).Utility.normalizeFontFace
local GetTextSizeFunction = require(CorePackages.Workspace.Packages.Style).GetTextSize
local WithStyleFunction = UIBloxModule.Style.withStyle
local WithSelectionCursorProviderFunction = UIBloxModule.App.SelectionImage.withSelectionCursorProvider
local CursorKind = UIBloxModule.App.SelectionImage.CursorKind
local Images = UIBloxModule.App.ImageSet.Images
local ImageSetLabel = UIBloxModule.Core.ImageSet.ImageSetLabel
local FFlagPublishAssetPromptHandleInvalidUtf8Module = require(script.Parent.Parent.Flags.FFlagPublishAssetPromptHandleInvalidUtf8)
local ComponentAssetsCircle17Stroke1 = Images["component_assets/circle_17_stroke_1"]
local _Rect = Rect.new(8, 8, 8, 8)
local AssetDescriptionTextBox = RoactModule.PureComponent:extend("AssetDescriptionTextBox")
AssetDescriptionTextBox.validateProps = TModule.strictInterface({
	Size = TModule.optional(TModule.UDim2),
	Position = TModule.optional(TModule.UDim2),
	onAssetDescriptionUpdated = TModule.callback,
	descriptionTextBoxRef = TModule.optional(TModule.table),
	NextSelectionUp = TModule.optional(TModule.table),
	assetType = TModule.optional(TModule.enum(Enum.AssetType)),
	defaultDescription = TModule.optional(TModule.string)
})

local function getStringLength(p1): number --[[ Line: 56 | Recovered 3 calls inlined by the compiler ]]
	local Length = utf8.len(utf8.nfcnormalize(p1))
	
	return if Length == nil then 0 else Length
end

local function isDescriptionTooLong(p1, p2): boolean
	-- upvalues: getStringLength (copy)
	return p2 < getStringLength(p1)
end

function AssetDescriptionTextBox.init(p1)
	-- upvalues: FFlagPublishAssetPromptHandleInvalidUtf8Module (copy)
	p1:setState({
		descriptionLength = 0,
		scrollingFrameHeight = 100,
		canvasHeight = 100,
		canvasPosition = 0,
		cursorPosition = 0,
		textBoxWidth = 100,
		lastValidDescription = FFlagPublishAssetPromptHandleInvalidUtf8Module and p1.props.defaultDescription or "",
		assetDescription = p1.props.defaultDescription or ""
	})
	p1.wasInitiallyFocused = false
	
	function p1.tryFocusTextBox()
		-- upvalues: p1 (copy)
		if p1.wasInitiallyFocused then return end
		local Value = p1.props.descriptionTextBoxRef:getValue()
		
		if Value and Value:IsDescendantOf(game) then
			Value:CaptureFocus()
			p1.wasInitiallyFocused = true
		end
	end
end

function AssetDescriptionTextBox.calculateNeedsRescroll(p1, p2, CaptionBody)
	-- upvalues: GetTextSizeFunction (copy)
	if p1.state.cursorPosition == -1 then return end
	local ScaledRelativeSize = CaptionBody.RelativeSize * p2.Font.BaseSize
	local TextSize = GetTextSizeFunction((p1.state.assetDescription or ""):sub(1, p1.state.cursorPosition - 1), ScaledRelativeSize, p2.Tokens.Typography.BodySmall.Font, Vector2.new(p1.state.textBoxWidth, 10000), { addTemporaryPadding = false })
	
	if p1.state.scrollingFrameHeight + p1.state.canvasPosition < TextSize.Y then
		p1:setState({
			canvasPosition = TextSize.Y - p1.state.scrollingFrameHeight
		})
		
		return
	end
	if TextSize.Y - ScaledRelativeSize < p1.state.canvasPosition then
		p1:setState({ canvasPosition = TextSize.Y - ScaledRelativeSize })
	end
end

function AssetDescriptionTextBox.onTextChanged(p1, p2, p3, CaptionBody)
	-- upvalues: FFlagPublishAssetPromptHandleInvalidUtf8Module (copy), GetTextSizeFunction (copy), getStringLength (copy)
	local Text = p2.Text
	local LastValidDescription = p1.state.lastValidDescription
	local Flag = false
	
	if FFlagPublishAssetPromptHandleInvalidUtf8Module and utf8.len(Text) == nil then
		Flag = true
	elseif getStringLength(Text) > 1000 then
		Flag = true
	else
		LastValidDescription = p2.Text
	end
	if Flag then
		Text = LastValidDescription
		p2.Text = Text
	end
	p1:setState({
		lastValidDescription = LastValidDescription,
		assetDescription = Text,
		descriptionLength = getStringLength(Text),
		canvasHeight = math.max(100, GetTextSizeFunction(Text, CaptionBody.RelativeSize * p3.Font.BaseSize, p3.Tokens.Typography.BodySmall.Font, Vector2.new(p1.state.textBoxWidth, 10000), { addTemporaryPadding = false }).Y)
	})
	p1.props.onAssetDescriptionUpdated(Text)
end

function AssetDescriptionTextBox.renderWithProviders(p1, p2, Callback)
	-- upvalues: RoactModule (copy), ImageSetLabel (copy), ComponentAssetsCircle17Stroke1 (copy), _Rect (copy), Focusable (copy), NormalizeFontFaceFunction (copy), RobloxTranslatorModule (copy), CursorKind (copy)
	local _Font = p2.Font
	local CaptionBody = _Font.CaptionBody
	local Theme = p2.Theme
	
	return RoactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = p1.props.Size,
		Position = p1.props.Position
	}, {
		TextboxContainer = RoactModule.createElement(ImageSetLabel, {
			BackgroundTransparency = 1,
			LayoutOrder = 1,
			Image = ComponentAssetsCircle17Stroke1,
			ImageColor3 = Theme.UIDefault.Color,
			ImageTransparency = Theme.UIDefault.Transparency,
			ScaleType = Enum.ScaleType.Slice,
			Size = UDim2.new(1, 0, 1, -15),
			SliceCenter = _Rect
		}, {
			ScrollingFrame = RoactModule.createElement("ScrollingFrame", {
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				CanvasPosition = Vector2.new(0, p1.state.canvasPosition),
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
				ScrollBarThickness = 12,
				BorderSizePixel = 0,
				[RoactModule.Change.CanvasPosition] = function(ScrollFrame)
					-- upvalues: p1 (copy)
					p1:setState({ canvasPosition = ScrollFrame.CanvasPosition.Y })
				end,
				[RoactModule.Change.AbsoluteSize] = function(Frame)
					-- upvalues: p1 (copy), p2 (copy), CaptionBody (copy)
					p1:setState({ scrollingFrameHeight = Frame.AbsoluteSize.Y })
					p1:calculateNeedsRescroll(p2, CaptionBody)
				end
			}, {
				Textbox = RoactModule.createElement(Focusable.TextBox, {
					Text = p1.state.assetDescription,
					BackgroundTransparency = 1,
					ClearTextOnFocus = false,
					FontFace = NormalizeFontFaceFunction(p2.Tokens.Typography.TitleLarge.Font),
					TextSize = _Font.BaseSize * CaptionBody.RelativeSize,
					PlaceholderColor3 = Theme.PlaceHolder.Color,
					PlaceholderText = RobloxTranslatorModule:FormatByKey("CoreScripts.PublishAssetPrompt.AssetDescriptionPlaceholder"),
					Position = UDim2.fromOffset(6, 0),
					Size = UDim2.new(1, -24, 0, p1.state.canvasHeight),
					MultiLine = true,
					TextColor3 = Theme.TextDefault.Color,
					TextTruncate = Enum.TextTruncate.AtEnd,
					TextWrapped = true,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextYAlignment = Enum.TextYAlignment.Top,
					OverlayNativeInput = true,
					NextSelectionUp = p1.props.NextSelectionUp,
					[RoactModule.Change.TextFits] = p1.onTextFitsChanged,
					SelectionImageObject = Callback(CursorKind.InputFields),
					[RoactModule.Ref] = p1.props.descriptionTextBoxRef,
					[RoactModule.Event.AncestryChanged] = p1.tryFocusTextBox,
					[RoactModule.Change.Text] = function(p3)
						-- upvalues: p1 (copy), p2 (copy), CaptionBody (copy)
						p1:onTextChanged(p3, p2, CaptionBody)
					end,
					[RoactModule.Change.AbsoluteSize] = function(Frame)
						-- upvalues: p1 (copy), p2 (copy), CaptionBody (copy)
						p1:setState({ textBoxWidth = Frame.AbsoluteSize.X })
						p1:calculateNeedsRescroll(p2, CaptionBody)
					end,
					[RoactModule.Change.CursorPosition] = function(TextBox)
						-- upvalues: p1 (copy), p2 (copy), CaptionBody (copy)
						p1:setState({ cursorPosition = TextBox.CursorPosition })
						p1:calculateNeedsRescroll(p2, CaptionBody)
					end
				})
			})
		}),
		LengthDisplay = if p1.state.descriptionLength / 1000 > 0.9 then RoactModule.createElement("TextLabel", {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 15),
			AnchorPoint = Vector2.new(1, 1),
			Position = UDim2.fromScale(1, 1),
			Text = p1.state.descriptionLength .. "/" .. 1000,
			TextXAlignment = Enum.TextXAlignment.Right,
			TextColor3 = Theme.TextDefault.Color
		}) else nil
	})
end

function AssetDescriptionTextBox.render(p1)
	-- upvalues: WithStyleFunction (copy), WithSelectionCursorProviderFunction (copy)
	return WithStyleFunction(function(p2)
		-- upvalues: WithSelectionCursorProviderFunction (upval), p1 (copy)
		return WithSelectionCursorProviderFunction(function(p3)
			-- upvalues: p1 (upval), p2 (copy)
			return p1:renderWithProviders(p2, p3)
		end)
	end)
end

function AssetDescriptionTextBox.didMount(p1)
	p1.tryFocusTextBox()
end

local function mapStateToProps(p1)
	return { assetType = p1.promptRequest.promptInfo.assetType }
end

local function mapSignalsToProps(p1, p2)
	return { assetType = p1.getAssetType(p2) }
end

return if FFlagUseSignalsForPublishAssetPromptModule then ConnectIECPromptWrapperModule(mapSignalsToProps)(AssetDescriptionTextBox) else RoactRoduxModule.connect(mapStateToProps)(AssetDescriptionTextBox)