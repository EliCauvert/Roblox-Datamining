-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local CorePackages = game:GetService("CorePackages")
local PublishAssetPrompt = script:FindFirstAncestor("PublishAssetPrompt")
local FFlagUseSignalsForPublishAssetPromptModule = require(PublishAssetPrompt.Flags.FFlagUseSignalsForPublishAssetPrompt)
local ConnectIECPromptWrapperModule = require(PublishAssetPrompt.connectIECPromptWrapper)
local UserInputService = game:GetService("UserInputService")
local UIBloxModule = require(CorePackages.Packages.UIBlox)
local ButtonType = UIBloxModule.App.Button.Enum.ButtonType
local InteractiveAlert = UIBloxModule.App.Dialog.Alert.InteractiveAlert
local RobloxTranslatorModule = require(CorePackages.Workspace.Packages.RobloxTranslator)
local IconsControlsKeysXboxA = UIBloxModule.App.ImageSet.Images["icons/controls/keys/xboxA"]
local RoactModule = require(CorePackages.Packages.Roact)
local RoactRoduxModule = require(CorePackages.Packages.RoactRodux)
local TModule = require(CorePackages.Packages.t)
local InputTypeModule = require(CorePackages.Workspace.Packages.InputType)
local GetInputGroupFunction = require(CorePackages.Workspace.Packages.InputType).getInputGroup
local CloseResultModalModule = require(script.Parent.Parent.Thunks.CloseResultModal)
local PromptCreatePlatformContentResult = if game:GetEngineFeature("EnableImagePublish") then Enum.PromptCreatePlatformContentResult else Enum.PromptPublishAssetResult
local ResultModal = RoactModule.PureComponent:extend("ResultModal")
ResultModal.validateProps = TModule.strictInterface({
	screenSize = TModule.Vector2,
	resultModalType = TModule.enum(PromptCreatePlatformContentResult),
	closeResultModal = TModule.callback
})

local function isGamepadInput(LastInputType): boolean --[[ Line: 46 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: GetInputGroupFunction (copy), InputTypeModule (copy)
	return GetInputGroupFunction(LastInputType) == InputTypeModule.InputTypeConstants.Gamepad
end

function ResultModal.init(p1)
	-- upvalues: UserInputService (copy), GetInputGroupFunction (copy), InputTypeModule (copy), isGamepadInput (copy)
	p1:setState({
		isGamepad = isGamepadInput(UserInputService:GetLastInputType())
	})
end

function ResultModal:getLocalizedStringForResultPrompt(ResultModalType)
	-- upvalues: PromptCreatePlatformContentResult (copy), RobloxTranslatorModule (copy)
	if ResultModalType == PromptCreatePlatformContentResult.Success then
		return RobloxTranslatorModule:FormatByKey("CoreScripts.PublishAssetPrompt.PublishSuccessMessage")
	elseif ResultModalType == PromptCreatePlatformContentResult.UploadFailed then
		return RobloxTranslatorModule:FormatByKey("CoreScripts.PublishAssetPrompt.PublishFailed")
	elseif ResultModalType == PromptCreatePlatformContentResult.NoUserInput then
		return RobloxTranslatorModule:FormatByKey("CoreScripts.PublishAssetPrompt.NoUserInput")
	else
		return RobloxTranslatorModule:FormatByKey("CoreScripts.PublishAssetPrompt.UndefinedError", { RESULT_TYPE = tostring(ResultModalType) })
	end
end

function ResultModal:getLocalizedTitleForResultPrompt(ResultModalType)
	-- upvalues: PromptCreatePlatformContentResult (copy), RobloxTranslatorModule (copy)
	if ResultModalType == PromptCreatePlatformContentResult.Success then
		return RobloxTranslatorModule:FormatByKey("CoreScripts.PublishAssetPrompt.PublishSuccessTitle")
	else
		return RobloxTranslatorModule:FormatByKey("CoreScripts.PublishAssetPrompt.PublishFailedTitle")
	end
end

function ResultModal.render(p1)
	-- upvalues: RoactModule (copy), InteractiveAlert (copy), ButtonType (copy), RobloxTranslatorModule (copy), IconsControlsKeysXboxA (copy)
	return RoactModule.createElement(InteractiveAlert, {
		title = p1:getLocalizedTitleForResultPrompt(p1.props.resultModalType),
		bodyText = p1:getLocalizedStringForResultPrompt(p1.props.resultModalType),
		screenSize = p1.props.screenSize,
		buttonStackInfo = {
			buttons = {
				{
					buttonType = ButtonType.PrimarySystem,
					props = {
						onActivated = p1.props.closeResultModal,
						text = RobloxTranslatorModule:FormatByKey("CoreScripts.PublishAssetPrompt.ResultModalOk"),
						inputIcon = p1.state.isGamepad and IconsControlsKeysXboxA or nil
					}
				}
			}
		}
	})
end

local function mapStateToProps(p1)
	return { resultModalType = p1.promptRequest.resultModalType }
end

local function mapDispatchToProps(Callback)
	-- upvalues: CloseResultModalModule (copy)
	return {
		closeResultModal = function()
			-- upvalues: Callback (copy), CloseResultModalModule (upval)
			return Callback(CloseResultModalModule)
		end
	}
end

local function mapSignalsToProps(p1, p2)
	return {
		resultModalType = p1.getResultModalType(p2),
		closeResultModal = p1.closeResultModal
	}
end

return if FFlagUseSignalsForPublishAssetPromptModule then ConnectIECPromptWrapperModule(mapSignalsToProps)(ResultModal) else RoactRoduxModule.connect(mapStateToProps, mapDispatchToProps)(ResultModal)