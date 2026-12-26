-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Parent = script:FindFirstAncestor("BugReporting").Parent
local ReactModule = require(Parent.React)
local UIBloxModule = require(Parent.UIBlox)
local FoundationModule = require(Parent.Foundation)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local UseCurrentCameraFunction = require(Parent.RobloxAppHooks).useCurrentCamera
local BugReporterInExpBackdropModule = require(script.Parent.BugReporterInExpBackdrop)
local ButtonType = UIBloxModule.App.Button.Enum.ButtonType
local PartialPageModal = UIBloxModule.App.Dialog.Modal.PartialPageModal
local UseStyleFunction = UIBloxModule.Core.Style.useStyle
local NormalizeFontFaceFunction = FoundationModule.Utility.normalizeFontFace

return function(p1)
	-- upvalues: UseStyleFunction (copy), UseCurrentCameraFunction (copy), UseLocalizationFunction (copy), ReactModule (copy), BugReporterInExpBackdropModule (copy), PartialPageModal (copy), ButtonType (copy), NormalizeFontFaceFunction (copy)
	local Tokens = UseStyleFunction().Tokens
	local UseCurrentCameraResult = UseCurrentCameraFunction()
	local UseLocalizationResult = UseLocalizationFunction({
		title = "Feature.InAppBugReporting.Message.Title",
		success = "Feature.InAppBugReporting.Message.ToastSuccess",
		failure = "Feature.InAppBugReporting.Message.ToastFailure",
		ok = "CommonUI.Controls.Action.OK"
	})
	local Size600 = Tokens.Size.Size_600
	
	return ReactModule.createElement(BugReporterInExpBackdropModule, nil, {
		Modal = ReactModule.createElement(PartialPageModal, {
			marginSize = 0,
			title = UseLocalizationResult.title,
			screenSize = Vector2.new(math.floor(UseCurrentCameraResult.ViewportSize.X), (math.floor(UseCurrentCameraResult.ViewportSize.Y))),
			buttonStackProps = {
				buttons = {
					{
						buttonType = ButtonType.PrimaryContextual,
						props = {
							onActivated = p1.onClose,
							text = UseLocalizationResult.ok
						}
					}
				}
			},
			onCloseClicked = p1.onClose
		}, {
			Message = ReactModule.createElement("TextLabel", {
				BackgroundTransparency = 1,
				TextWrapped = true,
				AutomaticSize = Enum.AutomaticSize.Y,
				Size = UDim2.fromScale(1, 0),
				FontFace = NormalizeFontFaceFunction(Tokens.Typography.BodyLarge.Font),
				TextSize = Tokens.Typography.BodyLarge.FontSize,
				TextColor3 = Tokens.Color.Content.Emphasis.Color3,
				TextTransparency = Tokens.Color.Content.Emphasis.Transparency,
				TextXAlignment = Enum.TextXAlignment.Left,
				Text = if p1.succeeded then UseLocalizationResult.success else UseLocalizationResult.failure
			}, {
				Padding = ReactModule.createElement("UIPadding", {
					PaddingTop = UDim.new(0, Size600),
					PaddingBottom = UDim.new(0, Size600),
					PaddingLeft = UDim.new(0, Size600),
					PaddingRight = UDim.new(0, Size600)
				})
			})
		})
	})
end