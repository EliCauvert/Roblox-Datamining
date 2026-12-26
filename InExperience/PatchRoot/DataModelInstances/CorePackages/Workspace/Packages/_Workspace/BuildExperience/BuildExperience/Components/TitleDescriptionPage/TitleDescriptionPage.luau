-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.7ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local GameConfigurationActionsModule = require(BuildExperience.utils.GameConfigurationActions)
local ConfigurationActionTelemetryModule = require(BuildExperience.Telemetry.ConfigurationActionTelemetry)
local FFlagBuildExperienceActionOutcomeTelemetryModule = require(BuildExperience.Flags.FFlagBuildExperienceActionOutcomeTelemetry)
local FFlagBuildExperienceTitleDescriptionSaveFooterModule = require(BuildExperience.Flags.FFlagBuildExperienceTitleDescriptionSaveFooter)
local OverflowMenuPageShellModule = require(BuildExperience.Components.BuildPillMenu.OverflowMenuPageShell)
local Button = FoundationModule.Button
local IconButton = FoundationModule.IconButton
local Text = FoundationModule.Text
local TextArea = FoundationModule.TextArea
local TextInput = FoundationModule.TextInput
local View = FoundationModule.View
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local IconName = FoundationModule.Enums.IconName
local InputSize = FoundationModule.Enums.InputSize
local Action = ConfigurationActionTelemetryModule.Action
local FailureReason = ConfigurationActionTelemetryModule.FailureReason

local function isSameText(Logged, Title, Description): boolean --[[ Line: 46 | Recovered 1 call inlined by the compiler ]]
	return Logged ~= nil and (Logged.title == Title and Logged.description == Description)
end

local function getSaveParameters(Logged, Title, Description)
	-- upvalues: ConfigurationActionTelemetryModule (copy)
	return {
		changedFields = ConfigurationActionTelemetryModule.getChangedFields(Title ~= Logged.title, Description ~= Logged.description)
	}
end

local function logSaveSuccess(UseRefResult, UniverseId, Title, Description)
	-- upvalues: ConfigurationActionTelemetryModule (copy), Action (copy), isSameText (copy)
	local Current = UseRefResult.current
	
	if Current.loggedSuccess then
		local Logged = Current.logged
		
		if isSameText(Logged, Title, Description) then return end
	end
	local Saved = Current.saved
	ConfigurationActionTelemetryModule.sendSuccess(Action.ExperienceDetailsSave, { universeId = UniverseId }, nil, {
		changedFields = ConfigurationActionTelemetryModule.getChangedFields(Title ~= Saved.title, Description ~= Saved.description)
	})
	local Logged = { title = Title, description = Description }
	UseRefResult.current = { loggedSuccess = true, saved = Logged, logged = Logged }
end

local function logSaveFailure(UseRefResult, UniverseId, Title, Description, p1)
	-- upvalues: ConfigurationActionTelemetryModule (copy), Action (copy), FailureReason (copy)
	local Current = UseRefResult.current
	local Logged = Current.logged
	
	if Logged == nil or (Logged.title ~= Title or Logged.description ~= Description) then
		local Saved = Current.saved
		ConfigurationActionTelemetryModule.sendFailure(Action.ExperienceDetailsSave, { universeId = UniverseId }, { reason = FailureReason.RequestFailed, error = p1 }, nil, {
			changedFields = ConfigurationActionTelemetryModule.getChangedFields(Title ~= Saved.title, Description ~= Saved.description)
		})
		UseRefResult.current = {
			loggedSuccess = false,
			saved = Current.saved,
			logged = { title = Title, description = Description }
		}
	end
end

local function TitleDescriptionPage(p1)
	-- upvalues: ReactModule (copy), UseLocalizationFunction (copy), LocalizationStringsModule (copy), FFlagBuildExperienceActionOutcomeTelemetryModule (copy), GameConfigurationActionsModule (copy), logSaveSuccess (copy), logSaveFailure (copy), View (copy), IconButton (copy), IconName (copy), InputSize (copy), ButtonVariant (copy), Text (copy), TextInput (copy), TextArea (copy)
	local TestId = p1.testId or "title-description-page"
	local TitleText = p1.titleText or ""
	local DescriptionText = p1.descriptionText or ""
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(TitleText)
	local UseBindingResult1, UseBindingResult2_1 = ReactModule.useBinding(DescriptionText)
	local UseLocalizationResult = UseLocalizationFunction({
		descriptionLabel = LocalizationStringsModule.TITLE_DESCRIPTION_DESCRIPTION_LABEL,
		title = LocalizationStringsModule.TITLE_DESCRIPTION_TITLE,
		titleLabel = LocalizationStringsModule.TITLE_DESCRIPTION_TITLE_LABEL
	})
	local DescriptionLabel = UseLocalizationResult.descriptionLabel
	local Title = UseLocalizationResult.title
	local TitleLabel = UseLocalizationResult.titleLabel
	local UseRefResult = if FFlagBuildExperienceActionOutcomeTelemetryModule then ReactModule.useRef({
		logged = nil,
		loggedSuccess = false,
		saved = { title = TitleText, description = DescriptionText }
	}) else nil
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: p1 (copy), UseBindingResult (copy), UseBindingResult1 (copy), TitleText (copy), DescriptionText (copy), GameConfigurationActionsModule (upval), FFlagBuildExperienceActionOutcomeTelemetryModule (upval), logSaveSuccess (upval), UseRefResult (copy), logSaveFailure (upval)
		local UniverseId = p1.universeId
		
		if UniverseId == nil then return end
		local Value = UseBindingResult:getValue()
		local Value1 = UseBindingResult1:getValue()
		
		if Value == TitleText and Value1 == DescriptionText then return end
		local UpdateTitleDescriptionResult = GameConfigurationActionsModule.updateTitleDescription(UniverseId, Value, Value1)
		
		if FFlagBuildExperienceActionOutcomeTelemetryModule then
			UpdateTitleDescriptionResult = UpdateTitleDescriptionResult:andThen(function()
				-- upvalues: logSaveSuccess (upval), UseRefResult (upval), UniverseId (copy), Value (copy), Value1 (copy)
				logSaveSuccess(UseRefResult, UniverseId, Value, Value1)
			end)
		end
		UpdateTitleDescriptionResult:catch(function(Err)
			-- upvalues: FFlagBuildExperienceActionOutcomeTelemetryModule (upval), logSaveFailure (upval), UseRefResult (upval), UniverseId (copy), Value (copy), Value1 (copy)
			warn(`[BuildExperience] Failed to save title and description: {tostring(Err)}`)
			
			if FFlagBuildExperienceActionOutcomeTelemetryModule then
				logSaveFailure(UseRefResult, UniverseId, Value, Value1, Err)
			end
		end)
	end, {
		UseBindingResult1,
		DescriptionText,
		TitleText,
		p1.universeId,
		UseBindingResult
	})
	ReactModule.useEffect(function()
		-- upvalues: UseResult (copy)
		return UseResult
	end, { UseResult })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseResult (copy), p1 (copy)
		UseResult()
		p1.onBack()
	end, { p1.onBack, UseResult })
	
	return ReactModule.createElement(View, {
		LayoutOrder = p1.layoutOrder,
		tag = {
			["composition-layout-detail"] = true,
			["col align-x-center size-full bg-surface-0"] = true
		},
		testId = TestId
	}, {
		Header = ReactModule.createElement(View, {
			LayoutOrder = 1,
			tag = "composition-content-header row align-y-center gap-small size-full-0 auto-y padding-y-medium",
			testId = `{TestId}-header`
		}, {
			Back = ReactModule.createElement(IconButton, {
				LayoutOrder = 1,
				isCircular = true,
				icon = IconName.ArrowLargeLeft,
				onActivated = UseResult1,
				size = InputSize.Medium,
				variant = ButtonVariant.Utility,
				testId = `{TestId}-back`
			}),
			Title = ReactModule.createElement(Text, {
				LayoutOrder = 2,
				tag = "fill auto-y text-heading-medium text-align-x-left text-truncate-end content-emphasis",
				Text = Title
			})
		}),
		Content = ReactModule.createElement(View, {
			LayoutOrder = 2,
			tag = "composition-content-body col gap-xlarge size-full-0 auto-y padding-y-large",
			testId = `{TestId}-content-body`
		}, {
			TitleInput = ReactModule.createElement(TextInput, {
				LayoutOrder = 1,
				label = TitleLabel,
				placeholder = p1.titlePlaceholder,
				text = UseBindingResult,
				width = UDim.new(1, 0),
				onChanged = UseBindingResult2,
				onFocusLost = UseResult,
				testId = `{TestId}-title-input`
			}),
			DescriptionInput = ReactModule.createElement(TextArea, {
				LayoutOrder = 2,
				numLines = 4,
				label = DescriptionLabel,
				placeholder = p1.descriptionPlaceholder,
				text = UseBindingResult1,
				width = UDim.new(1, 0),
				onChanged = UseBindingResult2_1,
				onFocusLost = UseResult,
				testId = `{TestId}-description-input`
			})
		})
	})
end

local function TitleDescriptionSavePage(p1)
	-- upvalues: ReactModule (copy), UseLocalizationFunction (copy), LocalizationStringsModule (copy), FFlagBuildExperienceActionOutcomeTelemetryModule (copy), GameConfigurationActionsModule (copy), logSaveSuccess (copy), logSaveFailure (copy), OverflowMenuPageShellModule (copy), View (copy), TextInput (copy), TextArea (copy), Text (copy), Button (copy), InputSize (copy), ButtonVariant (copy)
	local TestId = p1.testId or "title-description-page"
	local TitleText = p1.titleText or ""
	local DescriptionText = p1.descriptionText or ""
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(TitleText)
	local UseBindingResult1, UseBindingResult2_1 = ReactModule.useBinding(DescriptionText)
	local UseLocalizationResult = UseLocalizationFunction({
		descriptionLabel = LocalizationStringsModule.TITLE_DESCRIPTION_DESCRIPTION_LABEL,
		save = LocalizationStringsModule.TITLE_DESCRIPTION_SAVE,
		saveError = LocalizationStringsModule.TITLE_DESCRIPTION_SAVE_ERROR,
		title = LocalizationStringsModule.TITLE_DESCRIPTION_TITLE,
		titleLabel = LocalizationStringsModule.TITLE_DESCRIPTION_TITLE_LABEL
	})
	local UseRefResult = if FFlagBuildExperienceActionOutcomeTelemetryModule then ReactModule.useRef({
		logged = nil,
		loggedSuccess = false,
		saved = { title = TitleText, description = DescriptionText }
	}) else nil
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: p1 (copy)
		p1.onBack()
	end, { p1.onBack })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: p1 (copy), UseBindingResult (copy), UseBindingResult1 (copy), TitleText (copy), DescriptionText (copy), UseResult (copy), UseStateResult2 (copy), UseStateResult2_1 (copy), GameConfigurationActionsModule (upval), FFlagBuildExperienceActionOutcomeTelemetryModule (upval), logSaveSuccess (upval), UseRefResult (copy), logSaveFailure (upval)
		local UniverseId = p1.universeId
		local Value = UseBindingResult:getValue()
		local Value1 = UseBindingResult1:getValue()
		
		if UniverseId == nil or Value == TitleText and Value1 == DescriptionText then
			UseResult()
			
			return
		end
		UseStateResult2(true)
		UseStateResult2_1(false)
		local UpdateTitleDescriptionResult = GameConfigurationActionsModule.updateTitleDescription(UniverseId, Value, Value1)
		
		if FFlagBuildExperienceActionOutcomeTelemetryModule then
			UpdateTitleDescriptionResult = UpdateTitleDescriptionResult:andThen(function()
				-- upvalues: logSaveSuccess (upval), UseRefResult (upval), UniverseId (copy), Value (copy), Value1 (copy)
				logSaveSuccess(UseRefResult, UniverseId, Value, Value1)
			end)
		end
		UpdateTitleDescriptionResult:andThen(function()
			-- upvalues: UseStateResult2 (upval), UseResult (upval)
			UseStateResult2(false)
			UseResult()
		end):catch(function(Err)
			-- upvalues: FFlagBuildExperienceActionOutcomeTelemetryModule (upval), logSaveFailure (upval), UseRefResult (upval), UniverseId (copy), Value (copy), Value1 (copy), UseStateResult2 (upval), UseStateResult2_1 (upval)
			warn(`[BuildExperience] Failed to save title and description: {tostring(Err)}`)
			
			if FFlagBuildExperienceActionOutcomeTelemetryModule then
				logSaveFailure(UseRefResult, UniverseId, Value, Value1, Err)
			end
			UseStateResult2(false)
			UseStateResult2_1(true)
		end)
	end, {
		UseResult, UseBindingResult, UseBindingResult1, TitleText, DescriptionText,
		p1.universeId
	})
	
	return ReactModule.createElement(OverflowMenuPageShellModule, {
		layoutOrder = p1.layoutOrder,
		title = UseLocalizationResult.title,
		onClose = UseResult,
		isCloseDisabled = UseStateResult,
		testId = TestId,
		content = ReactModule.createElement(View, {
			tag = "col gap-xlarge size-full-0 auto-y padding-y-large"
		}, {
			TitleInput = ReactModule.createElement(TextInput, {
				LayoutOrder = 1,
				isDisabled = UseStateResult,
				label = UseLocalizationResult.titleLabel,
				placeholder = p1.titlePlaceholder,
				text = UseBindingResult,
				width = UDim.new(1, 0),
				onChanged = function(p2)
					-- upvalues: UseBindingResult2 (copy), UseStateResult2_1 (copy)
					UseBindingResult2(p2)
					UseStateResult2_1(false)
				end,
				testId = `{TestId}-title-input`
			}),
			DescriptionInput = ReactModule.createElement(TextArea, {
				LayoutOrder = 2,
				numLines = 6,
				isDisabled = UseStateResult,
				label = UseLocalizationResult.descriptionLabel,
				placeholder = p1.descriptionPlaceholder,
				text = UseBindingResult1,
				width = UDim.new(1, 0),
				onChanged = function(p2)
					-- upvalues: UseBindingResult2_1 (copy), UseStateResult2_1 (copy)
					UseBindingResult2_1(p2)
					UseStateResult2_1(false)
				end,
				testId = `{TestId}-description-input`
			}),
			SaveRow = ReactModule.createElement(View, {
				LayoutOrder = 3,
				tag = "row align-x-right align-y-center gap-medium size-full-0 auto-y"
			}, {
				Error = if UseStateResult1 then ReactModule.createElement(Text, {
					LayoutOrder = 1,
					tag = "fill auto-y text-body-small text-wrap text-align-x-left content-alert",
					Text = UseLocalizationResult.saveError,
					testId = `{TestId}-save-error`
				}) else nil,
				Save = ReactModule.createElement(Button, {
					LayoutOrder = 2,
					isLoading = UseStateResult,
					onActivated = UseResult1,
					size = InputSize.Small,
					testId = `{TestId}-save`,
					text = UseLocalizationResult.save,
					variant = ButtonVariant.Emphasis,
					width = UDim.new(0.5, 0)
				})
			})
		})
	})
end

return if FFlagBuildExperienceTitleDescriptionSaveFooterModule then TitleDescriptionSavePage else TitleDescriptionPage