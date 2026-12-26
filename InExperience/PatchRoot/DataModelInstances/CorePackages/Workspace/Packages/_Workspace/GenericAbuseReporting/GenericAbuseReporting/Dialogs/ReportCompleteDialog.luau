-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local ReactModule = require(Parent.React)
local UIBloxModule = require(Parent.UIBlox)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local UseLocalizedStringsModule = require(GenericAbuseReporting.LocalizationKeys.useLocalizedStrings)
local ModalPositionOffsetModule = require(GenericAbuseReporting.Common.MODAL_POSITION_OFFSET)
local GetModalPlacementModule = require(GenericAbuseReporting.Common.getModalPlacement)
local FFlagAbuseReportCenteredDialogsModule = require(GenericAbuseReporting.Flags.FFlagAbuseReportCenteredDialogs)
local InteractiveAlert = UIBloxModule.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBloxModule.App.Button.Enum.ButtonType
local UseLayerCollectorFunction = UIBloxModule.Core.Layout.LayerCollector.useLayerCollector

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), UseLocalizedStringsModule (copy), UseLayerCollectorFunction (copy), FFlagAbuseReportCenteredDialogsModule (copy), GetModalPlacementModule (copy), ReactModule (copy), InteractiveAlert (copy), ModalPositionOffsetModule (copy), ButtonType (copy)
	local UseLocalizationResult = p1.localizationKeys and UseLocalizationFunction(p1.localizationKeys) or UseLocalizedStringsModule()
	local UseLayerCollectorResult = UseLayerCollectorFunction()
	local AbsoluteSize = UseLayerCollectorResult.absoluteSize
	local ModalPlacementModule = if FFlagAbuseReportCenteredDialogsModule then GetModalPlacementModule(UseLayerCollectorResult.insets.top, p1.isCentered) else nil
	
	return ReactModule.createElement(InteractiveAlert, {
		screenSize = Vector2.new(AbsoluteSize.X, AbsoluteSize.Y - UseLayerCollectorResult.insets.top),
		title = UseLocalizationResult.completeTitle,
		bodyText = UseLocalizationResult.completeDescription,
		anchorPoint = if FFlagAbuseReportCenteredDialogsModule then ModalPlacementModule.anchorPoint else Vector2.new(0.5, 0),
		position = if FFlagAbuseReportCenteredDialogsModule then ModalPlacementModule.position else UDim2.new(0.5, 0, 0, UseLayerCollectorResult.insets.top + ModalPositionOffsetModule),
		buttonStackInfo = p1.buttonStackInfo or {
			buttons = {
				{
					buttonType = ButtonType.Secondary,
					props = {
						onActivated = p1.onDismiss,
						text = UseLocalizationResult.completeClose
					}
				}
			}
		},
		middleContent = p1.middleContent
	})
end