-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.4ms ]]

local Parent = script.Parent.Parent.Parent
local Parent1 = Parent.Parent
local DashModule = require(Parent1.Dash)
local FoundationModule = require(Parent1.Foundation)
local LocalizationModule = require(Parent1.Localization)
local ReactModule = require(Parent1.React)
local RoactUtilsModule = require(Parent1.RoactUtils)
local RobloxAppHooksModule = require(Parent1.RobloxAppHooks)
local UIBloxModule = require(Parent1.UIBlox)
local Images = UIBloxModule.App.ImageSet.Images
local ImageSetButton = UIBloxModule.Core.ImageSet.ImageSetButton
local GridView = UIBloxModule.App.Grid.GridView
local UseStyleFunction = UIBloxModule.Core.Style.useStyle
local ScrollBarVisibility = FoundationModule.Enums.ScrollBarVisibility
local ScrollView = FoundationModule.ScrollView
local Text = FoundationModule.Text
local View = FoundationModule.View
local UseAnalyticsModule = require(Parent.Analytics.useAnalytics)
local UseCallbackFunction = ReactModule.useCallback
local UseDispatchFunction = RoactUtilsModule.Hooks.RoactRodux.useDispatch
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local UseScreenSizeFunction = RobloxAppHooksModule.useScreenSize
local UseSelectorFunction = RoactUtilsModule.Hooks.RoactRodux.useSelector
local UseStateFunction = ReactModule.useState
local UseTopbarInsetHeightModule = require(Parent.Hooks.useTopbarInsetHeight)
local CaptureManagerClosedModule = require(Parent.Actions.CaptureManagerClosed)
local CaptureManagerItemModule = require(Parent.Components.CaptureManager.CaptureManagerItem)
local CaptureManagerCTAContainerModule = require(Parent.Components.CaptureManager.CaptureManagerCTAContainer)
local ConstantsModule = require(Parent.Constants)
local DeleteCapturesModule = require(Parent.Thunks.DeleteCaptures)
local DeleteWarningModalModule = require(Parent.Components.Common.DeleteWarningModal)
local EventNamesModule = require(Parent.Analytics.EventNames)
local PermissionModalModule = require(Parent.Components.Common.PermissionModal)
local ShowMoreButtonModule = require(Parent.Components.Common.ShowMoreButton)
local ToastContainerModule = require(Parent.Components.Common.ToastContainer)
local _ = require(Parent.Types)
local UpdateSelectedCapturesModule = require(Parent.Actions.UpdateSelectedCaptures)
local _UDim2 = UDim2.fromOffset(32, 32)

local function getItemsPerRow(XDelta: number): number --[[ Line: 66 | Recovered 3 calls inlined by the compiler ]]
	return (math.clamp(math.floor(XDelta / 90), 1, 3))
end

local function getGalleryItemSize(Scale, A: number): Vector2
	-- upvalues: getItemsPerRow (copy)
	local ItemsPerRow: number = getItemsPerRow(A)
	local Value = (A - (ItemsPerRow - 1) * 4) / ItemsPerRow
	
	return Vector2.new(math.floor(Value), (math.floor(Value * Scale)))
end

local function renderItem(Capture, CaptureIndex)
	-- upvalues: ReactModule (copy), CaptureManagerItemModule (copy)
	return ReactModule.createElement(CaptureManagerItemModule, { capture = Capture, captureIndex = CaptureIndex })
end

return function(_)
	-- upvalues: UseAnalyticsModule (copy), UseDispatchFunction (copy), UseStyleFunction (copy), UseTopbarInsetHeightModule (copy), UseSelectorFunction (copy), ConstantsModule (copy), UseLocalizationFunction (copy), ReactModule (copy), UseStateFunction (copy), UseScreenSizeFunction (copy), UseCallbackFunction (copy), CaptureManagerClosedModule (copy), DeleteCapturesModule (copy), UpdateSelectedCapturesModule (copy), EventNamesModule (copy), DashModule (copy), View (copy), ImageSetButton (copy), Images (copy), _UDim2 (copy), Text (copy), ScrollView (copy), ScrollBarVisibility (copy), GridView (copy), renderItem (copy), ShowMoreButtonModule (copy), CaptureManagerCTAContainerModule (copy), DeleteWarningModalModule (copy), PermissionModalModule (copy), ToastContainerModule (copy), getItemsPerRow (copy)
	local UseAnalyticsModuleResult = UseAnalyticsModule()
	local UseDispatchResult = UseDispatchFunction()
	local UseStyleResult = UseStyleFunction()
	local UseTopbarInsetHeightModuleResult = UseTopbarInsetHeightModule()
	local UseSelectorResult = UseSelectorFunction(function(p1)
		-- upvalues: ConstantsModule (upval)
		return p1[ConstantsModule.RoduxKey].Captures
	end)
	local UseSelectorResult1 = UseSelectorFunction(function(p1)
		-- upvalues: ConstantsModule (upval)
		return p1[ConstantsModule.RoduxKey].CaptureManager.SelectedCaptures
	end)
	local UseSelectorResult2 = UseSelectorFunction(function(p1)
		-- upvalues: ConstantsModule (upval)
		return p1[ConstantsModule.RoduxKey].CaptureManager.IsOpen
	end)
	local UseLocalizationResult = UseLocalizationFunction({
		cancelSelectAllAction = "Feature.Captures.Action.CancelSelectAllCaptures",
		selectAllAction = "Feature.Captures.Action.SelectAllCaptures"
	})
	local UseRefResult = ReactModule.useRef(nil)
	local UseStateResult, UseStateResult2 = UseStateFunction(Vector2.new(0, 0))
	local UseStateResult1, UseStateResult2_1 = UseStateFunction(false)
	local UseStateResult3, UseStateResult2_2 = UseStateFunction(false)
	local UseStateResult4, UseStateResult2_3 = ReactModule.useState(24)
	local SelectAllAction = if #UseSelectorResult1 == 0 then UseLocalizationResult.selectAllAction else UseLocalizationResult.cancelSelectAllAction
	local UseScreenSizeResult = UseScreenSizeFunction()
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), UseStateResult2 (copy)
		if UseRefResult.current then
			UseStateResult2(UseRefResult.current.AbsoluteSize)
		end
	end, {})
	local UseCallbackResult = UseCallbackFunction(function(Frame)
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(Frame.AbsoluteSize)
	end, {})
	local UseCallbackResult1 = UseCallbackFunction(function()
		-- upvalues: UseStateResult2_1 (copy), UseDispatchResult (copy), CaptureManagerClosedModule (upval)
		UseStateResult2_1(false)
		UseDispatchResult(CaptureManagerClosedModule())
	end, {})
	local UseCallbackResult2 = UseCallbackFunction(function()
		-- upvalues: UseStateResult2_2 (copy)
		UseStateResult2_2(true)
	end, {})
	local UseCallbackResult3 = UseCallbackFunction(function()
		-- upvalues: UseStateResult2_2 (copy)
		UseStateResult2_2(false)
	end, {})
	local UseCallbackResult4 = UseCallbackFunction(function()
		-- upvalues: UseDispatchResult (copy), DeleteCapturesModule (upval), UseSelectorResult1 (copy)
		UseDispatchResult(DeleteCapturesModule(UseSelectorResult1))
	end, { UseSelectorResult1 })
	local UseCallbackResult5 = UseCallbackFunction(function()
		-- upvalues: UseSelectorResult1 (copy), UseDispatchResult (copy), UpdateSelectedCapturesModule (upval), UseSelectorResult (copy), UseAnalyticsModuleResult (copy), EventNamesModule (upval)
		if #UseSelectorResult1 == 0 then
			UseDispatchResult(UpdateSelectedCapturesModule(UseSelectorResult))
			UseAnalyticsModuleResult.fireEvent(EventNamesModule.CapturesManagerSelectAllActivated)
		else
			UseDispatchResult(UpdateSelectedCapturesModule({}))
		end
	end, { UseSelectorResult1, UseSelectorResult })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2_3 (copy), UseStateResult4 (copy)
		UseStateResult2_3(UseStateResult4 + 24)
	end, { UseStateResult4 })
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseSelectorResult (copy), UseStateResult4 (copy), DashModule (upval)
		return DashModule.slice(UseSelectorResult, 1, (math.min(#UseSelectorResult, UseStateResult4)))
	end, { UseSelectorResult, UseStateResult4 })
	
	if UseSelectorResult2 then
		local IsYAbove: boolean = UseStateResult.X > 0 and UseStateResult.Y > 0
		local ClampedY = math.clamp(UseScreenSizeResult.Y / UseScreenSizeResult.X, 0.42857142857142855, 1)
		local Y = UseStateResult.Y
		local XDelta = UseStateResult.X - 41
		local ItemsPerRow: number = getItemsPerRow(XDelta)
		local Value = (XDelta - (ItemsPerRow - 1) * 4) / ItemsPerRow
		local _Vector2 = Vector2.new(math.floor(Value), (math.floor(Value * ClampedY)))
		local IsYBelow = Y < XDelta
		local Height: number = if IsYBelow then 44 else 82
		local ScaledY = (_Vector2.Y + 4) * math.ceil(#UseSelectorResult / getItemsPerRow(XDelta))
		
		return ReactModule.createElement(View, {
			BorderSizePixel = 0,
			tag = "bg-surface-100",
			onAbsoluteSizeChanged = UseCallbackResult,
			Position = UDim2.fromOffset(0, -UseTopbarInsetHeightModuleResult),
			ref = UseRefResult,
			Size = UDim2.new(1, 0, 1, UseTopbarInsetHeightModuleResult)
		}, {
			CaptureManagerContainer = ReactModule.createElement(View, {
				tag = "bg-action-subtle size-full padding-bottom-small padding-right-small padding-left-xxlarge padding-top-xxlarge gap-xsmall col align-x-center align-y-top"
			}, {
				TitleFrame = ReactModule.createElement(View, {
					LayoutOrder = 1,
					tag = "bg-action-subtle",
					ZIndex = 2,
					Size = UDim2.new(1, 0, 0, 32)
				}, {
					CloseButton = ReactModule.createElement(ImageSetButton, {
						AnchorPoint = Vector2.new(0, 0.5),
						BackgroundTransparency = 1,
						Image = Images["icons/navigation/close"],
						ImageColor3 = UseStyleResult.Theme.IconEmphasis.Color,
						ImageTransparency = UseStyleResult.Theme.IconEmphasis.Transparency,
						Position = UDim2.new(0, 0, 0.5, 0),
						Size = _UDim2,
						[ReactModule.Event.Activated] = UseCallbackResult1
					}),
					SelectOrDeselectAllButton = ReactModule.createElement(Text, {
						LayoutOrder = 1,
						tag = "auto-x anchor-center-right bg-action-subtle size-0-full text-defaults text-align-x-center text-align-y-center text-title-large",
						ZIndex = 2,
						onActivated = UseCallbackResult5,
						Position = UDim2.new(1, -16, 0.5, 2),
						Text = SelectAllAction
					})
				}),
				ScrollingFrame = ReactModule.createElement(ScrollView, {
					BorderSizePixel = 0,
					LayoutOrder = 2,
					tag = "bg-action-subtle gap-xsmall col align-x-center align-y-top",
					scroll = {
						AutomaticCanvasSize = Enum.AutomaticSize.Y,
						CanvasSize = UDim2.fromScale(1, 0),
						ScrollingDirection = Enum.ScrollingDirection.Y,
						scrollBarVisibility = ScrollBarVisibility.None
					},
					Size = UDim2.new(1, 0, 1, -(Height + 40))
				}, {
					GridView = IsYAbove and ReactModule.createElement(GridView, {
						LayoutOrder = 1,
						itemPadding = Vector2.new(4, 4),
						items = UseMemoResult,
						itemSize = _Vector2,
						maxHeight = ScaledY,
						renderItem = renderItem,
						Size = UDim2.fromScale(1, 0.9)
					}),
					ShowMoreButton = UseStateResult4 < #UseSelectorResult and ReactModule.createElement(ShowMoreButtonModule, {
						buttonHeight = 40,
						LayoutOrder = 2,
						onActivated = UseResult
					})
				}),
				CTAContainer = ReactModule.createElement(CaptureManagerCTAContainerModule, {
					LayoutOrder = 3,
					ZIndex = 2,
					deleteItem = UseCallbackResult4,
					height = Height,
					isDisabled = UseStateResult1,
					isHorizontal = IsYBelow,
					openPermissionModal = UseCallbackResult2,
					width = XDelta
				})
			}),
			DeleteWarningModal = ReactModule.createElement(DeleteWarningModalModule, { zIndex = 3, deleteItem = UseCallbackResult4 }),
			PermissionModal = ReactModule.createElement(PermissionModalModule, {
				zIndex = 3,
				closeModal = UseCallbackResult3,
				visible = UseStateResult3
			}),
			ToastsFrame = ReactModule.createElement(View, {
				tag = "bg-action-subtle size-full",
				ZIndex = ConstantsModule.ZIndex.Toasts
			}, {
				ToastContainer = ReactModule.createElement(ToastContainerModule)
			})
		})
	else
		return nil
	end
end