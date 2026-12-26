-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.8ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ChatBubbleContainerModule = require(script.Parent.Bubble.ChatBubbleContainer)
local ReactModule = require(Parent.React)
local GetTextSizeFunction = require(Parent.Style).GetTextSize
local UseStyleFunction = require(Parent.UIBlox).Core.Style.useStyle
local CryoModule = require(Parent.Cryo)
local UseTokensFunction = require(Parent.Foundation).Hooks.useTokens
local FFlagAppChatEnableAutotranslationModule = require(AppChat.Flags.FFlagAppChatEnableAutotranslation)
local FoundationModule = require(Parent.Foundation)
local NormalizeFontFaceFunction = FoundationModule.Utility.normalizeFontFace
local View = FoundationModule.View
local Text = FoundationModule.Text
local Divider = FoundationModule.Divider
local DividerVariant = FoundationModule.Enums.DividerVariant
local Map = {
	text = "",
	maxWidth = 0,
	innerPadding = 0,
	isIncoming = false,
	hasTail = false,
	LayoutOrder = 0,
	isPending = false,
	isUnfiltered = false,
	isRepliedTo = false,
	isPressed = false,
	isLastMessageInMessageGroup = false,
	[ReactModule.Change.AbsoluteSize] = function() end
}

function PlainText(p1)
	-- upvalues: CryoModule (copy), Map (copy), UseTokensFunction (copy), UseStyleFunction (copy), GetTextSizeFunction (copy), FFlagAppChatEnableAutotranslationModule (copy), ReactModule (copy), NormalizeFontFaceFunction (copy), ChatBubbleContainerModule (copy), View (copy), Text (copy), Divider (copy), DividerVariant (copy)
	local JoinResult = CryoModule.Dictionary.join(Map, p1)
	local UseTokensResult = UseTokensFunction()
	local UseStyleResult = UseStyleFunction()
	local MaxWidth: number = JoinResult.maxWidth
	local InnerPadding: number = JoinResult.innerPadding
	local Largest = math.max(0, MaxWidth - InnerPadding)
	local Body = UseStyleResult.Font.Body
	local TextSize = JoinResult.textSize or UseStyleResult.Font.BaseSize * Body.RelativeSize
	local Text1 = JoinResult.text
	local _Font = JoinResult.font or Body.Font
	local IsRepliedTo = JoinResult.isRepliedTo
	local TextSize1 = GetTextSizeFunction(Text1, TextSize, _Font, Vector2.new(Largest, if IsRepliedTo then TextSize * 3 else math.huge), { addTemporaryPadding = false })
	local Color = if JoinResult.isRepliedTo then UseStyleResult.Theme.TextDefault.Color elseif JoinResult.isIncoming then UseTokensResult.Color.Content.Emphasis.Color3 else Color3.new(1, 1, 1)
	local UseMemoResult = if FFlagAppChatEnableAutotranslationModule then ReactModule.useMemo(function()
		-- upvalues: IsRepliedTo (copy), TextSize (copy)
		return {
			MinSize = Vector2.new(0, 0),
			MaxSize = Vector2.new(math.huge, if IsRepliedTo then TextSize * 3 else math.huge)
		}
	end, { IsRepliedTo, JoinResult.textSize }) else nil
	local UseMemoResult1 = if FFlagAppChatEnableAutotranslationModule then ReactModule.useMemo(function()
		-- upvalues: Largest (copy), MaxWidth (copy)
		return {
			MinSize = Vector2.new(0, 0),
			MaxSize = Vector2.new(Largest or MaxWidth, math.huge)
		}
	end, { Largest, MaxWidth }) else nil
	
	if FFlagAppChatEnableAutotranslationModule and JoinResult.translatedText then
		local Properties = {
			TextColor3 = Color,
			FontFace = NormalizeFontFaceFunction(_Font),
			TextSize = TextSize,
			TextTransparency = JoinResult.isPending and UseStyleResult.Theme.TextMuted.Transparency or 0,
			sizeConstraint = UseMemoResult
		}
		
		return ReactModule.createElement(ChatBubbleContainerModule, {
			isIncoming = JoinResult.isIncoming,
			hasTail = JoinResult.hasTail,
			isPending = JoinResult.isPending,
			padding = {
				top = UDim.new(0, InnerPadding),
				bottom = UDim.new(0, InnerPadding),
				left = UDim.new(0, InnerPadding + 2),
				right = UDim.new(0, InnerPadding + 2)
			},
			LayoutOrder = JoinResult.LayoutOrder,
			isRepliedTo = JoinResult.isRepliedTo,
			isPressed = JoinResult.isPressed,
			[ReactModule.Change.AbsoluteSize] = JoinResult[ReactModule.Change.AbsoluteSize],
			isLastMessageInMessageGroup = JoinResult.isLastMessageInMessageGroup,
			bubbleRef = JoinResult.bubbleRef
		}, {
			Wrapper = ReactModule.createElement(View, {
				tag = "auto-xy col gap-xsmall",
				sizeConstraint = UseMemoResult1
			}, {
				textContent = ReactModule.createElement(Text, CryoModule.Dictionary.union(Properties, {
					LayoutOrder = 1,
					Text = Text1,
					tag = {
						["text-align-x-left text-align-y-top auto-xy text-wrap content-muted text-body-small"] = true,
						["text-truncate-end"] = IsRepliedTo,
						["text-truncate-none"] = not IsRepliedTo
					}
				})),
				Divider = ReactModule.createElement(View, { tag = "size-0 self-stretch auto-y", LayoutOrder = 2 }, ReactModule.createElement(Divider, { variant = DividerVariant.Default })),
				translatedTextContent = ReactModule.createElement(Text, CryoModule.Dictionary.union(Properties, {
					LayoutOrder = 3,
					Text = JoinResult.translatedText,
					tag = {
						["text-align-x-left text-align-y-top auto-xy text-wrap"] = true,
						["text-truncate-none"] = not IsRepliedTo,
						["text-truncate-end"] = IsRepliedTo
					}
				}))
			})
		})
	else
		return ReactModule.createElement(ChatBubbleContainerModule, {
			isIncoming = JoinResult.isIncoming,
			hasTail = JoinResult.hasTail,
			isPending = JoinResult.isPending,
			padding = {
				top = UDim.new(0, InnerPadding),
				bottom = UDim.new(0, InnerPadding),
				left = UDim.new(0, InnerPadding + 2),
				right = UDim.new(0, InnerPadding + 2)
			},
			LayoutOrder = JoinResult.LayoutOrder,
			isRepliedTo = JoinResult.isRepliedTo,
			isPressed = JoinResult.isPressed,
			[ReactModule.Change.AbsoluteSize] = JoinResult[ReactModule.Change.AbsoluteSize],
			isLastMessageInMessageGroup = JoinResult.isLastMessageInMessageGroup,
			bubbleRef = JoinResult.bubbleRef
		}, {
			textContent = ReactModule.createElement("TextLabel", {
				BackgroundTransparency = 1,
				TextWrapped = true,
				Text = Text1,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = Color,
				AutomaticSize = Enum.AutomaticSize.XY,
				FontFace = NormalizeFontFaceFunction(_Font),
				TextSize = TextSize,
				Size = UDim2.fromOffset(math.ceil(TextSize1.X), (math.ceil(TextSize1.Y))),
				TextTransparency = JoinResult.isPending and UseStyleResult.Theme.TextMuted.Transparency or 0,
				TextYAlignment = Enum.TextYAlignment.Top,
				TextTruncate = if IsRepliedTo then Enum.TextTruncate.AtEnd else nil
			}, {
				SizeConstraint = ReactModule.createElement("UISizeConstraint", {
					MaxSize = Vector2.new(Largest or MaxWidth, if IsRepliedTo then TextSize * 3 else math.huge)
				})
			})
		})
	end
end

return PlainText