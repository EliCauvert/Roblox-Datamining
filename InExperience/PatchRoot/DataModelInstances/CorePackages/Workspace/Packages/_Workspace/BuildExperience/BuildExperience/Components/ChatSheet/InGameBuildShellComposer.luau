-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.3ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FFlagBuildExperienceComposerDictationModule = require(BuildExperience.Flags.FFlagBuildExperienceComposerDictation)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local FFlagBuildExperienceInGameShellComposerRoundButtonsModule = require(BuildExperience.Flags.FFlagBuildExperienceInGameShellComposerRoundButtons)
local PromptQueuePanelModule = require(BuildExperience.Components.Chat.PromptQueuePanel)
local _ = require(BuildExperience.PromptQueue.PromptQueueUiTypes)
local Chip = FoundationModule.Chip
local IconButton = FoundationModule.IconButton
local Text = FoundationModule.Text
local View = FoundationModule.View
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local ChipSize = FoundationModule.Enums.ChipSize
local ChipVariant = FoundationModule.Enums.ChipVariant
local IconName = FoundationModule.Enums.IconName
local InputSize = FoundationModule.Enums.InputSize
local StateLayerAffordance = FoundationModule.Enums.StateLayerAffordance

local function noop() end

return function(p1)
	-- upvalues: ReactModule (copy), View (copy), PromptQueuePanelModule (copy), Chip (copy), IconName (copy), ChipSize (copy), ChipVariant (copy), StateLayerAffordance (copy), FFlagBuildExperienceInGameShellComposerRoundButtonsModule (copy), IconButton (copy), InputSize (copy), ButtonVariant (copy), Text (copy), noop (copy), FFlagBuildExperienceComposerDictationModule (copy)
	local Replaced: string = if p1.draftText == nil then "" else string.gsub(p1.draftText, "%s+", " ")
	local HasMatch = string.match(Replaced, "%S") ~= nil
	local AttachmentCount = p1.attachmentCount or 0
	local TestIdPrefix = p1.testIdPrefix
	
	return ReactModule.createElement(View, {
		tag = "col align-x-center gap-small size-full-0 auto-y",
		testId = `{TestIdPrefix}-composer-container`
	}, {
		PromptQueue = if p1.promptQueue == nil or #p1.promptQueue.items <= 0 and p1.promptQueue.isDispatching ~= true then nil else ReactModule.createElement(PromptQueuePanelModule, {
			LayoutOrder = 0,
			opensUpward = true,
			promptQueue = p1.promptQueue
		}),
		AttachmentCount = if AttachmentCount > 0 then ReactModule.createElement(Chip, {
			LayoutOrder = 1,
			leading = IconName.Image,
			onActivated = p1.onActivated,
			size = ChipSize.Small,
			text = p1.attachmentCountText or "",
			variant = ChipVariant.Standard,
			testId = `{TestIdPrefix}-attachment-count`
		}) else nil,
		Composer = ReactModule.createElement(View, {
			LayoutOrder = 2,
			onActivated = p1.onActivated,
			stateLayer = { affordance = StateLayerAffordance.None },
			tag = {
				["row align-y-center gap-xsmall size-full-0 auto-y stroke-default radius-circle bg-shift-100"] = true,
				["padding-small"] = FFlagBuildExperienceInGameShellComposerRoundButtonsModule,
				["padding-xsmall"] = not FFlagBuildExperienceInGameShellComposerRoundButtonsModule
			},
			testId = `{TestIdPrefix}-composer`
		}, {
			Add = ReactModule.createElement(IconButton, {
				LayoutOrder = 1,
				icon = if FFlagBuildExperienceInGameShellComposerRoundButtonsModule then IconName.PlusSmall else IconName.PlusLarge,
				isCircular = if FFlagBuildExperienceInGameShellComposerRoundButtonsModule then true else nil,
				onActivated = p1.onActivated,
				size = InputSize.Small,
				testId = `{TestIdPrefix}-composer-add`,
				variant = if FFlagBuildExperienceInGameShellComposerRoundButtonsModule then ButtonVariant.Standard else ButtonVariant.Utility
			}),
			Draft = ReactModule.createElement(Text, {
				LayoutOrder = 2,
				Text = if HasMatch then Replaced else p1.placeholder,
				tag = {
					["fill auto-y text-body-large text-align-x-left text-truncate-end"] = true,
					["content-default"] = HasMatch,
					["content-muted"] = not HasMatch
				},
				testId = `{TestIdPrefix}-composer-draft`
			}),
			Select = if p1.showAttachTools == false then nil else ReactModule.createElement(IconButton, {
				LayoutOrder = 3,
				icon = IconName.CursorStars,
				isCircular = if FFlagBuildExperienceInGameShellComposerRoundButtonsModule then true else nil,
				isDisabled = p1.isAttachingDisabled,
				onActivated = p1.onSelectionActivated or noop,
				size = InputSize.Small,
				testId = `{TestIdPrefix}-select`,
				variant = ButtonVariant.Utility
			}),
			Capture = if p1.showAttachTools == false then nil else ReactModule.createElement(IconButton, {
				LayoutOrder = 4,
				icon = IconName.FrameCameraCenter,
				isCircular = if FFlagBuildExperienceInGameShellComposerRoundButtonsModule then true else nil,
				isDisabled = p1.isAttachingDisabled,
				onActivated = p1.onCaptureActivated or noop,
				size = InputSize.Small,
				testId = `{TestIdPrefix}-capture`,
				variant = ButtonVariant.Utility
			}),
			Dictation = if FFlagBuildExperienceComposerDictationModule and p1.onDictationActivated ~= nil then ReactModule.createElement(IconButton, {
				LayoutOrder = 5,
				icon = IconName.Microphone,
				isCircular = if FFlagBuildExperienceInGameShellComposerRoundButtonsModule then true else nil,
				isDisabled = p1.isAttachingDisabled,
				onActivated = p1.onDictationActivated,
				size = InputSize.Small,
				testId = `{TestIdPrefix}-dictation`,
				variant = ButtonVariant.Utility
			}) else nil
		})
	})
end