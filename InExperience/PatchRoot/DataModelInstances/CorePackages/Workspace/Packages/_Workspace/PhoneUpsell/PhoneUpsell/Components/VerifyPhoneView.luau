-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.3ms ]]

local PhoneUpsell = script:FindFirstAncestor("PhoneUpsell")
local Parent = PhoneUpsell.Parent
local ReactModule = require(Parent.React)
local UIBloxModule = require(Parent.UIBlox)
local NormalizeFontFaceFunction = require(Parent.Foundation).Utility.normalizeFontFace
local UseStyleFunction = UIBloxModule.Core.Style.useStyle
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local ButtonType = UIBloxModule.App.Button.Enum.ButtonType
local AuthCommonModule = require(Parent.AuthCommon)
local TextInputBoxWithBorder = AuthCommonModule.Components.TextInputBoxWithBorder
local PartialPageModal = UIBloxModule.App.Dialog.Modal.PartialPageModal
local GetPartialPageModalMiddleContentWidthFunction = UIBloxModule.App.Dialog.Modal.getPartialPageModalMiddleContentWidth
local ScrollablePartialPageModal = AuthCommonModule.Components.ScrollablePartialPageModal
local ScrollablePartialPageModal1 = if require(Parent.SharedFlags).FFlagScrollVerificationUpsellModalContent then ScrollablePartialPageModal else PartialPageModal
local LinkButton = UIBloxModule.App.Button.LinkButton
local GetFFlagDisableVerifyPhoneViewOnSuccessModule = require(PhoneUpsell.Flags.GetFFlagDisableVerifyPhoneViewOnSuccess)

return function(p1)
	-- upvalues: UseStyleFunction (copy), UseLocalizationFunction (copy), ReactModule (copy), ButtonType (copy), GetFFlagDisableVerifyPhoneViewOnSuccessModule (copy), GetPartialPageModalMiddleContentWidthFunction (copy), ScrollablePartialPageModal1 (copy), NormalizeFontFaceFunction (copy), TextInputBoxWithBorder (copy), LinkButton (copy)
	local UseStyleResult = UseStyleFunction()
	local Config = {
		titleKey = "Feature.VerificationUpsell.Heading.VerifyYourPhone",
		verificationCodeKey = "Feature.VerificationUpsell.Heading.VerificationCode",
		placeholderKey = "Feature.VerificationUpsell.Label.SixDigitCode",
		descriptionKey = "Feature.VerificationUpsell.Label.EnterCode",
		buttonKey = "Feature.VerificationUpsell.Action.ResendCode",
		buttonDisabledKey = "Feature.VerificationUpsell.Action.CodeResent",
		changePhoneNumberKey = "Feature.VerificationUpsell.Action.ChangePhoneNumber"
	}
	
	if p1.extraButtonKey and p1.extraButtonKey ~= "" then
		Config.extraButtonKey = p1.extraButtonKey
	end
	local UseLocalizationResult = UseLocalizationFunction(Config)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(0)
	
	local function getButtonStackProps(ButtonKey, ButtonDisabledKey, A, Callback, Text, OnActivated)
		-- upvalues: UseStateResult2 (copy), UseStateResult2_1 (copy), UseStateResult (copy), UseStateResult1 (copy), ButtonType (upval), GetFFlagDisableVerifyPhoneViewOnSuccessModule (upval), p1 (copy)
		local function getButtonText() --[[ Line: 98 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: UseStateResult (upval), ButtonDisabledKey (copy), UseStateResult1 (upval), ButtonKey (copy)
			return if UseStateResult then ButtonDisabledKey .. " (" .. UseStateResult1 .. ")" else ButtonKey
		end
		
		local Buttons = {
			{
				buttonType = ButtonType.PrimarySystem,
				props = {
					onActivated = function()
						-- upvalues: Callback (copy), UseStateResult2 (upval), UseStateResult2_1 (upval), A (copy)
						Callback()
						UseStateResult2(true)
						UseStateResult2_1(A)
						local CurrentTime = tick()
						
						local function countDown()
							-- upvalues: CurrentTime (copy), A (upval), UseStateResult2_1 (upval), countDown (copy), UseStateResult2 (upval)
							local Value = A - (tick() - CurrentTime)
							
							if Value > 0 then
								UseStateResult2_1((math.round(Value)))
								task.delay(1, countDown)
							else
								UseStateResult2_1(0)
								UseStateResult2(false)
							end
						end
						
						countDown()
					end,
					text = getButtonText(),
					isDisabled = UseStateResult or GetFFlagDisableVerifyPhoneViewOnSuccessModule() and p1.isDisabled
				}
			}
		}
		
		if OnActivated and Text and Text ~= "" then
			table.insert(Buttons, 1, {
				buttonType = ButtonType.Secondary,
				props = {
					onActivated = OnActivated,
					text = Text,
					isDisabled = GetFFlagDisableVerifyPhoneViewOnSuccessModule() and p1.isDisabled
				}
			})
		end
		return {
			buttonHeight = 48,
			forcedFillDirection = Enum.FillDirection.Vertical,
			buttons = Buttons
		}
	end
	
	local function getBodyText(Text: string): string
		-- upvalues: p1 (copy)
		return Text:gsub("{phoneNumber}", "+" .. p1.prefix .. p1.phoneNumber)
	end
	
	local PartialPageModalMiddleContentWidth = GetPartialPageModalMiddleContentWidthFunction(p1.screenSize.X)
	
	return ReactModule.createElement(ScrollablePartialPageModal1, {
		title = UseLocalizationResult.titleKey,
		screenSize = p1.screenSize,
		buttonStackProps = getButtonStackProps(UseLocalizationResult.buttonKey, UseLocalizationResult.buttonDisabledKey, 10, p1.onResendPhoneCode, UseLocalizationResult.extraButtonKey, p1.onExtraButtonClick),
		onCloseClicked = p1.onClose,
		position = p1.isKeyboardShowing and UDim2.new(0.5, 0, 1, -p1.keyboardHeight) or nil,
		anchorPoint = p1.isKeyboardShowing and Vector2.new(0.5, 1) or nil
	}, {
		Middle = ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			AutomaticSize = Enum.AutomaticSize.Y,
			Size = UDim2.new(1, 0, 0, 0)
		}, {
			ContentPadding = ReactModule.createElement("UIPadding", {
				PaddingTop = UDim.new(0, 24),
				PaddingBottom = UDim.new(0, 24)
			}),
			ListLayout = ReactModule.createElement("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
				HorizontalAlignment = Enum.HorizontalAlignment.Left,
				Padding = UDim.new(0, 12)
			}),
			BodyText = ReactModule.createElement("TextLabel", {
				LayoutOrder = 1,
				BackgroundTransparency = 1,
				TextWrapped = true,
				Text = UseLocalizationResult.descriptionKey:gsub("{phoneNumber}", "+" .. p1.prefix .. p1.phoneNumber),
				TextSize = UseStyleResult.Font.BaseSize,
				TextColor3 = UseStyleResult.Theme.TextDefault.Color,
				TextTransparency = UseStyleResult.Theme.TextDefault.Transparency,
				FontFace = NormalizeFontFaceFunction(UseStyleResult.Tokens.Typography.BodyLarge.Font),
				TextXAlignment = Enum.TextXAlignment.Left,
				AutomaticSize = Enum.AutomaticSize.Y,
				Size = UDim2.new(0, PartialPageModalMiddleContentWidth, 0, 0)
			}),
			TextBox = ReactModule.createElement(TextInputBoxWithBorder, {
				textInputHeight = 36,
				layoutOrder = 2,
				maxLength = 6,
				text = p1.code,
				textInputType = p1.useOTPInputType and Enum.TextInputType.OneTimePassword or Enum.TextInputType.Number,
				placeholderText = UseLocalizationResult.placeholderKey,
				errorText = p1.errorMessage,
				onChangeTextCallback = p1.onCodeTextChange,
				Size = UDim2.new(1, 0, 0, 0),
				onFocused = p1.onCodeInputFocus
			}),
			ChangePhoneButton = ReactModule.createElement(LinkButton, {
				layoutOrder = 3,
				fontStyle = "CaptionBody",
				minPaddingX = 0,
				minPaddingY = 0,
				text = UseLocalizationResult.changePhoneNumberKey,
				onActivated = p1.returnToAddPhone
			})
		})
	})
end