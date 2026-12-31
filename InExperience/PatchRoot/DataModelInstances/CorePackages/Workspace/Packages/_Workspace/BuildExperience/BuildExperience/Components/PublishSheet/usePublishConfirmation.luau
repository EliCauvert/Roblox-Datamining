local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local ReactModule = require(Parent.React)
local ResponsiveModule = require(Parent.Responsive)
local SignalsReactModule = require(Parent.SignalsReact)
local UniverseConfigurationModule = require(Parent.DataHydration.UniverseConfiguration)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local AutoDismissSnackbarModule = require(BuildExperience.Components.AutoDismissSnackbar.AutoDismissSnackbar)
local FFlagBuildExperienceSuggestedContentRatingModule = require(BuildExperience.Flags.FFlagBuildExperienceSuggestedContentRating)
local UsePublishShareActionModule = require(BuildExperience.Components.GameConfigurations.PublishFooter.usePublishShareAction)
local FIntBuildPostPublishSnackbarAutoDismissSecondsModule = require(BuildExperience.Flags.FIntBuildPostPublishSnackbarAutoDismissSeconds)
local GameConfigurationLabelsModule = require(BuildExperience.utils.GameConfigurationLabels)
local _ = require(script.Parent.PublishBottomSheet)

local function PublishConfirmationHost(p1)
	-- upvalues: UseLocalizationFunction (copy), LocalizationStringsModule (copy), FFlagBuildExperienceSuggestedContentRatingModule (copy), ResponsiveModule (copy), SignalsReactModule (copy), UniverseConfigurationModule (copy), ReactModule (copy), UsePublishShareActionModule (copy), GameConfigurationLabelsModule (copy), AutoDismissSnackbarModule (copy), FIntBuildPostPublishSnackbarAutoDismissSecondsModule (copy)
	local UseLocalizationResult = UseLocalizationFunction({
		published = LocalizationStringsModule.GAME_CONFIGURATION_PUBLISH_SUCCESS,
		ratingComing = if FFlagBuildExperienceSuggestedContentRatingModule then LocalizationStringsModule.PUBLISH_SUGGESTED_RATING_COMING else nil
	})
	local Published = UseLocalizationResult.published
	local RatingComing = UseLocalizationResult.ratingComing
	local IsUsePreferredInputResultMatch = ResponsiveModule.usePreferredInput() == ResponsiveModule.Input.Directional
	local UseSignalStateResult = SignalsReactModule.useSignalState(SignalsReactModule.useSignalState(UniverseConfigurationModule.getUniverseConfigurationStore).getAndFetchConfiguration(p1.target.universeId).data)
	local UseStateResult, UseStateResult2 = ReactModule.useState(function()
		-- upvalues: p1 (copy), RatingComing (copy), Published (copy)
		return {
			offersShare = true,
			text = if p1.confirmation == "ratingComing" and RatingComing ~= nil then RatingComing else Published
		}
	end)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(nil)
	end, {})
	local UsePublishShareActionModuleResult = UsePublishShareActionModule({
		universeId = p1.target.universeId,
		placeId = p1.target.placeId,
		sessionId = p1.target.sessionId,
		audience = GameConfigurationLabelsModule.getAudience(UseSignalStateResult),
		showMessage = ReactModule.useCallback(function(Text)
			-- upvalues: UseStateResult2 (copy)
			UseStateResult2({ offersShare = false, text = Text })
		end, {}),
		hideMessage = UseResult
	})
	local HasUseStateResult = UseStateResult ~= nil
	local HasDialog = UsePublishShareActionModuleResult.dialog ~= nil
	local OnFinishedFunction = p1.onFinished
	local Id = p1.id
	ReactModule.useEffect(function()
		-- upvalues: HasUseStateResult (copy), HasDialog (copy), OnFinishedFunction (copy), Id (copy)
		if not HasUseStateResult and not HasDialog then
			OnFinishedFunction(Id)
		end
	end, { HasUseStateResult, HasDialog, OnFinishedFunction, Id })
	
	return ReactModule.createElement(ReactModule.Fragment, nil, {
		Snackbar = if UseStateResult == nil then nil else ReactModule.createElement(AutoDismissSnackbarModule, {
			testId = "publish-confirmation-snackbar",
			key = UseStateResult.text,
			title = UseStateResult.text,
			action = if UseStateResult.offersShare and UsePublishShareActionModuleResult.canShare and not IsUsePreferredInputResultMatch then UsePublishShareActionModuleResult.action else nil,
			onClose = UseResult,
			autoDismissSeconds = FIntBuildPostPublishSnackbarAutoDismissSecondsModule
		}),
		SharePrompt = UsePublishShareActionModuleResult.dialog
	})
end

return function(p1)
	-- upvalues: ReactModule (copy), PublishConfirmationHost (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseRefResult = ReactModule.useRef(0)
	local OnCloseFunction = p1.onClose
	local Target = p1.target
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(0)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseStateResult2_1 (copy)
		if p1.isOpen then
			UseStateResult2_1(function(p2: number): number
				return p2 + 1
			end)
		end
	end, { p1.isOpen })
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState(nil)
	local UseRefResult1 = ReactModule.useRef({ isOpen = p1.isOpen, session = UseStateResult1 })
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult1 (copy), p1 (copy), UseStateResult1 (copy)
		UseRefResult1.current = { isOpen = p1.isOpen, session = UseStateResult1 }
	end, { p1.isOpen, UseStateResult1 })
	local UseResult = ReactModule.useCallback(function(Id)
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(function(p2)
			-- upvalues: Id (copy)
			return if p2 == nil or p2.id ~= Id then p2 else nil
		end)
	end, {})
	
	return {
		onPublished = ReactModule.useCallback(function(Confirmation)
			-- upvalues: UseRefResult (copy), UseStateResult2 (copy), Target (copy), UseRefResult1 (copy), UseStateResult1 (copy), UseStateResult2_2 (copy), OnCloseFunction (copy)
			UseRefResult.current += 1
			UseStateResult2({
				id = UseRefResult.current,
				confirmation = Confirmation,
				target = Target
			})
			
			if UseRefResult1.current.isOpen and UseRefResult1.current.session == UseStateResult1 then
				UseStateResult2_2(UseStateResult1)
				OnCloseFunction()
			end
		end, { OnCloseFunction, Target, UseStateResult1 }),
		isDismissed = not p1.isOpen and UseStateResult3 == UseStateResult1,
		element = if UseStateResult == nil then nil else ReactModule.createElement(PublishConfirmationHost, {
			key = tostring(UseStateResult.id),
			id = UseStateResult.id,
			target = UseStateResult.target,
			confirmation = UseStateResult.confirmation,
			onFinished = UseResult
		})
	}
end