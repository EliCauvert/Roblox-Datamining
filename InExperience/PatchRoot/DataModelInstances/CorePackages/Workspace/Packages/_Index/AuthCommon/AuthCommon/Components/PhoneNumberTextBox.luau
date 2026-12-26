-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.7ms ]]

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local CoreGui = game:GetService("CoreGui")
local RoactModule = require(Parent.Roact)
local _ = require(Parent.React)
local UIBloxModule = require(Parent.UIBlox)
local FoundationModule = require(Parent.Foundation)
local GetTextSizeFunction = require(Parent.Style).GetTextSize
local NormalizeFontFaceFunction = FoundationModule.Utility.normalizeFontFace
local WithStyleFunction = UIBloxModule.Style.withStyle
local ImageSetLabel = UIBloxModule.Core.ImageSet.ImageSetLabel
local GetImageDataFunction = require(Parent.RobloxAppAssets).GetImageData
local CountryCodeSelectorModule = require(AuthCommon.Components.CountryCodeSelector)
local _ = require(AuthCommon.Common.Types)
local PhoneNumberTextBox = RoactModule.Component:extend("PhoneNumberTextBox")
local Portal = RoactModule.Portal
PhoneNumberTextBox.defaultProps = { CountryCodeSize = 70, InnerPadding = 12 }

function PhoneNumberTextBox.init(p1)
	p1:setState({
		CountryCodeHover = false,
		CountryCodeSearchVisible = false
	})
	
	function p1.CountryCodeMouseEnter()
		-- upvalues: p1 (copy)
		p1:setState({ CountryCodeHover = true })
	end
	
	function p1.CountryCodeMouseLeave()
		-- upvalues: p1 (copy)
		p1:setState({ CountryCodeHover = false })
	end
	
	function p1.OpenCountryCode()
		-- upvalues: p1 (copy)
		p1:setState({ CountryCodeSearchVisible = true })
		local Props = p1.props
		
		if Props.phoneCountryCodeSelectorCallback then
			Props.phoneCountryCodeSelectorCallback(true)
		end
	end
	
	function p1.CloseCountryCode()
		-- upvalues: p1 (copy)
		p1:setState({ CountryCodeSearchVisible = false })
		local Props = p1.props
		
		if Props.phoneCountryCodeSelectorCallback then
			Props.phoneCountryCodeSelectorCallback(false)
		end
	end
	
	function p1.SelectCountryCode(p2)
		-- upvalues: p1 (copy)
		local Props = p1.props
		
		if Props.SetCountryCode then
			Props.SetCountryCode(p2)
		end
		p1.CloseCountryCode()
	end
end

function PhoneNumberTextBox.render(p1)
	-- upvalues: WithStyleFunction (copy), GetTextSizeFunction (copy), RoactModule (copy), ImageSetLabel (copy), GetImageDataFunction (copy), NormalizeFontFaceFunction (copy), Portal (copy), CoreGui (copy), CountryCodeSelectorModule (copy)
	local Props = p1.props
	
	return WithStyleFunction(function(p2)
		-- upvalues: Props (copy), GetTextSizeFunction (upval), RoactModule (upval), ImageSetLabel (upval), GetImageDataFunction (upval), NormalizeFontFaceFunction (upval), p1 (copy), Portal (upval), CoreGui (upval), CountryCodeSelectorModule (upval)
		local Color = Props.Color
		local Color1 = p2.Theme.BackgroundMuted.Color
		local Transparency = Props.Transparency
		local ScaledBaseSize = p2.Font.BaseSize * p2.Font.Body.RelativeSize
		local Color2 = p2.Theme.TextDefault.Color
		local Transparency1 = p2.Theme.TextDefault.Transparency
		local Color3 = p2.Theme.UIDefault.Color
		local _ = Props.PlaceholderText or ""
		local Text = Props.Text or ""
		local TextInputTypeOverride = Props.TextInputTypeOverride or Enum.TextInputType.Phone
		local Text1 = " +" .. Props.CountryCode.prefix
		local Largest = math.max(GetTextSizeFunction(Text1, ScaledBaseSize, p2.Tokens.Typography.BodyLarge.Font, Vector2.new(10000, 10000)).X + Props.InnerPadding * 2, Props.CountryCodeSize)
		
		return RoactModule.createElement("TextButton", {
			Size = Props.Size,
			Position = Props.Position,
			AnchorPoint = Props.AnchorPoint,
			LayoutOrder = Props.LayoutOrder,
			BackgroundTransparency = 1,
			Text = "",
			[RoactModule.Event.MouseEnter] = Props.onMouseEnter,
			[RoactModule.Event.MouseLeave] = Props.onMouseLeave
		}, {
			InputWrapper = RoactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				ClipsDescendants = true,
				Size = UDim2.new(1, -Largest - 2, 1, 0),
				Position = UDim2.new(0, Largest + 2, 0, 0)
			}, {
				Background = RoactModule.createElement(ImageSetLabel, {
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Size = UDim2.new(1, 18, 1, 0),
					Position = UDim2.new(0, -18, 0, 0),
					Image = GetImageDataFunction("LuaApp/buttons/buttonFill") or "LuaApp/buttons/buttonFill",
					ImageColor3 = Color,
					ImageTransparency = Transparency,
					ScaleType = Enum.ScaleType.Slice,
					SliceCenter = Rect.new(8, 8, 9, 9)
				}),
				InputField = RoactModule.createElement("TextBox", {
					BackgroundTransparency = 1,
					ZIndex = 2,
					Size = UDim2.new(1, -Props.InnerPadding * 2, 1, 0),
					Position = UDim2.new(0, Props.InnerPadding, 0, 0),
					PlaceholderColor3 = Color3,
					PlaceholderText = Props.PlaceholderText,
					Text = Text,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextColor3 = Color2,
					TextSize = ScaledBaseSize,
					TextInputType = TextInputTypeOverride,
					FontFace = NormalizeFontFaceFunction(p2.Tokens.Typography.BodyLarge.Font),
					ClearTextOnFocus = false,
					[RoactModule.Event.Focused] = Props.onFocused,
					[RoactModule.Event.FocusLost] = Props.onFocusLost,
					[RoactModule.Change.Text] = Props.onChangeText
				})
			}),
			CountryCodeButton = RoactModule.createElement("TextButton", {
				Size = UDim2.new(0, Largest, 1, 0),
				ZIndex = 2,
				Text = "",
				BackgroundTransparency = 1,
				ClipsDescendants = true,
				[RoactModule.Event.MouseEnter] = p1.CountryCodeMouseEnter,
				[RoactModule.Event.MouseLeave] = p1.CountryCodeMouseLeave,
				[RoactModule.Event.Activated] = p1.OpenCountryCode
			}, {
				Background = RoactModule.createElement(ImageSetLabel, {
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Size = UDim2.new(1, 18, 1, 0),
					Image = GetImageDataFunction("LuaApp/buttons/buttonFill") or "LuaApp/buttons/buttonFill",
					ImageColor3 = p1.state.CountryCodeHover and Color1 or Color,
					ImageTransparency = Transparency,
					ScaleType = Enum.ScaleType.Slice,
					SliceCenter = Rect.new(8, 8, 9, 9)
				}),
				Prefix = RoactModule.createElement("TextLabel", {
					ZIndex = 2,
					BackgroundTransparency = 1,
					RichText = true,
					Size = UDim2.new(1, -Props.InnerPadding, 1, 0),
					TextXAlignment = Enum.TextXAlignment.Right,
					FontFace = NormalizeFontFaceFunction(p2.Tokens.Typography.BodyLarge.Font),
					Text = "<u>" .. Text1 .. "</u>",
					TextSize = ScaledBaseSize,
					TextColor3 = Color2,
					TextTransparency = Transparency1
				})
			}),
			Divider = RoactModule.createElement("Frame", {
				BorderSizePixel = 0,
				ZIndex = 2,
				BackgroundColor3 = Color1,
				Size = UDim2.new(0, 2, 1, 0),
				Position = UDim2.new(0, Largest, 0, 0),
				BackgroundTransparency = Transparency
			}),
			CountryCodePortal = RoactModule.createElement(Portal, { target = CoreGui }, {
				CountryCodeSelectionGui = RoactModule.createElement("ScreenGui", {
					Enabled = true,
					DisplayOrder = 13,
					ZIndexBehavior = Enum.ZIndexBehavior.Sibling
				}, {
					CountryCodeSelector = RoactModule.createElement(CountryCodeSelectorModule, {
						WidgetVisible = p1.state.CountryCodeSearchVisible,
						CloseCallback = p1.CloseCountryCode,
						SelectionCallback = p1.SelectCountryCode
					})
				})
			})
		})
	end)
end

return PhoneNumberTextBox