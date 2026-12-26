-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.1ms ]]

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local FoundationModule = require(Parent.Foundation)
local InputHandlersModule = require(Parent.InputHandlers)
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local Icon = FoundationModule.Icon
local IconButton = FoundationModule.IconButton
local Loading = FoundationModule.Loading
local Sheet = FoundationModule.Sheet
local Text = FoundationModule.Text
local View = FoundationModule.View
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local DialogSize = FoundationModule.Enums.DialogSize
local IconSize = FoundationModule.Enums.IconSize
local InputSize = FoundationModule.Enums.InputSize
local UseFocusRootFunction = FocusNavigationUtilsModule.useFocusRoot
local UseLastInputModeFunction = FocusNavigationUtilsModule.useLastInputMode
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtilsModule.FocusNavigationEventNameEnum
local UseDefaultFocusBehaviorFunction = ReactFocusNavigationModule.useDefaultFocusBehavior
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local _ = require(MomentsCreation.Components.Voice.voiceCatalog)
local Speaker = BuilderIconsModule.Icon.Speaker
local PlaySmall = BuilderIconsModule.Icon.PlaySmall
local SnapPoints = { 0.9 }
local Map = {
	[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
}

local function VoiceRow(Frame)
	-- upvalues: ReactModule (copy), View (copy), Loading (copy), IconSize (copy), IconButton (copy), PlaySmall (copy), ButtonVariant (copy), InputSize (copy), Icon (copy), Speaker (copy), Text (copy)
	local Id = Frame.voice.id
	local OnAuditionFunction = Frame.onAudition
	local Element = if OnAuditionFunction == nil then nil elseif Frame.isAuditioning then ReactModule.createElement(View, {
		tag = "align-x-center align-y-center size-800-800",
		LayoutOrder = 2
	}, {
		Spinner = ReactModule.createElement(Loading, {
			size = IconSize.Small,
			testId = `voice-audition-loading-{Id}`
		})
	}) else ReactModule.createElement(IconButton, {
		isCircular = true,
		LayoutOrder = 2,
		icon = PlaySmall,
		variant = ButtonVariant.Standard,
		size = InputSize.Small,
		onActivated = function()
			-- upvalues: OnAuditionFunction (copy), Id (copy)
			OnAuditionFunction(Id)
		end,
		testId = `voice-audition-{Id}`
	})
	
	return ReactModule.createElement(View, {
		tag = "row align-y-center gap-medium size-full-0 auto-y padding-y-small radius-medium",
		ref = Frame.focusRef,
		onActivated = function()
			-- upvalues: Frame (copy), Id (copy)
			Frame.onSelect(Id)
		end,
		testId = `voice-row-{Id}`,
		LayoutOrder = Frame.LayoutOrder
	}, {
		Info = ReactModule.createElement(View, {
			tag = "row align-y-center fill gap-medium auto-y",
			LayoutOrder = 1
		}, {
			IconTile = ReactModule.createElement(View, {
				tag = "align-x-center align-y-center size-1000-1000 radius-medium bg-surface-300",
				LayoutOrder = 1
			}, {
				VoiceIcon = ReactModule.createElement(Icon, { name = Speaker, size = IconSize.Medium })
			}),
			Name = ReactModule.createElement(Text, {
				tag = "fill auto-y text-title-medium text-align-x-left content-emphasis",
				LayoutOrder = 2,
				Text = Frame.voice.name
			})
		}),
		Play = Element
	})
end

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), ReactModule (copy), FocusNavigationEventNameEnum (copy), InputHandlersModule (copy), UseFocusRootFunction (copy), FocusNavigableSurfaceIdentifierEnum (copy), Map (copy), UseDefaultFocusBehaviorFunction (copy), UseLastInputModeFunction (copy), SignalsModule (copy), SignalsReactModule (copy), VoiceRow (copy), Sheet (copy), DialogSize (copy), SnapPoints (copy), Text (copy), View (copy)
	local OnSelect = p1.onSelect
	local OnAudition = p1.onAudition
	local OnCloseFunction = p1.onClose
	local FeatureMomentsLabelChooseVoice = UseLocalizationFunction({ title = "Feature.Moments.Label.ChooseVoice" })
	local UseDefaultFocusBehaviorResult, UseDefaultFocusBehaviorResult2 = UseDefaultFocusBehaviorFunction((UseFocusRootFunction({
		isAutoFocusRoot = true,
		shouldRestoreFocus = false,
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
		eventMap = Map,
		eventHandlers = ReactModule.useMemo(function()
			-- upvalues: FocusNavigationEventNameEnum (upval), InputHandlersModule (upval), OnCloseFunction (copy)
			return {
				[FocusNavigationEventNameEnum.NavigateBack] = {
					handler = InputHandlersModule.onRelease(function(p2)
						-- upvalues: OnCloseFunction (upval)
						OnCloseFunction()
						p2:cancel()
					end)
				}
			}
		end, { OnCloseFunction })
	})))
	local IsNotFocus = UseLastInputModeFunction() ~= "Focus"
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval)
		return (SignalsModule.createSignal(nil))
	end, {})
	local UseSignalStateResult = SignalsReactModule.useSignalState(p1.getAuditioningVoiceId or UseMemoResult)
	local Elements = {}
	
	for LayoutOrder, Voice in p1.voices do
		Elements[`Voice_{Voice.id}`] = ReactModule.createElement(VoiceRow, {
			voice = Voice,
			onSelect = OnSelect,
			onAudition = OnAudition,
			isAuditioning = UseSignalStateResult == Voice.id,
			focusRef = if Voice.id == p1.selectedVoiceId then UseDefaultFocusBehaviorResult else nil,
			LayoutOrder = LayoutOrder
		})
	end
	return ReactModule.createElement(Sheet.Root, {
		ref = UseDefaultFocusBehaviorResult2,
		size = DialogSize.Medium,
		snapPoints = SnapPoints,
		onClose = OnCloseFunction
	}, {
		Header = ReactModule.createElement(Sheet.Header, { hasCloseAffordance = IsNotFocus }, {
			Title = ReactModule.createElement(Text, {
				tag = "fill auto-y text-heading-small text-align-x-left content-emphasis",
				LayoutOrder = 1,
				Text = FeatureMomentsLabelChooseVoice.title
			})
		}),
		Content = ReactModule.createElement(Sheet.Content, {}, {
			List = ReactModule.createElement(View, { tag = "col gap-xsmall size-full-0 auto-y" }, Elements)
		})
	})
end