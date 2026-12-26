-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 11.2ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local FoundationModule = require(Parent.Foundation)
local MomentsCommonModule = require(Parent.MomentsCommon)
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.ReactRoblox)
local SharedFlagsModule = require(Parent.SharedFlags)
local SignalsReactModule = require(Parent.SignalsReact)
local FoundationProvider = FoundationModule.FoundationProvider
local SnackbarDeprecated = FoundationModule.Snackbar_DEPRECATED
local Toast = FoundationModule.Toast
local View = FoundationModule.View
local ColorMode = FoundationModule.Enums.ColorMode
local UseDeviceInsetsFunction = MomentsCommonModule.Hooks.useDeviceInsets
local UseScreenSizeFunction = MomentsCommonModule.Hooks.useScreenSize
local UseStatusBarHeightFunction = MomentsCommonModule.Hooks.useStatusBarHeight
local UseTokensFunction = FoundationModule.Hooks.useTokens
local SwipeableToastContainerModule = require(Moments.Components.SwipeableToast.SwipeableToastContainer)
local ThumbnailToastModule = require(Moments.Components.ThumbnailToast)
local GetToastStoreModule = require(Moments.Stores.GetToastStore)
local _ = require(Moments.Stores.GetToastStore.createToastStore)
local ConstantsModule = require(Moments.Constants)
local MomentLayoutModule = require(Moments.Components.Feed.Items.Moment.momentLayout)
local UseScreenBottomInsetModule = require(Moments.Hooks.useScreenBottomInset)
local FFlagMomentsEngagementToastsModule = require(Moments.Flags.FFlagMomentsEngagementToasts)
local FFlagMomentsEngagementToastSwipeModule = require(Moments.Flags.FFlagMomentsEngagementToastSwipe)
local FFlagMomentsToastOverlayAboveSheetsModule = require(Moments.Flags.FFlagMomentsToastOverlayAboveSheets)
local FFlagMomentsComments = SharedFlagsModule.FFlagMomentsComments
local FFlagMomentsPostFeedbackPostingSnackbar = SharedFlagsModule.FFlagMomentsPostFeedbackPostingSnackbar
local GetExperienceDetailsSheetStoreModule = if FFlagMomentsToastOverlayAboveSheetsModule then require(Moments.ExperienceDetailsSheet.Sheet.getExperienceDetailsSheetStore) else nil
local GetCommentsSheetStoreModule = if FFlagMomentsToastOverlayAboveSheetsModule and FFlagMomentsComments then require(Moments.Components.Comments.Sheet.getCommentsSheetStore) else nil

local function ToastItem(p1)
	-- upvalues: ReactModule (copy), SnackbarDeprecated (copy), ThumbnailToastModule (copy), Toast (copy)
	local Entry = p1.entry
	local OnDismissFunction = p1.onDismiss
	ReactModule.useEffect(function()
		-- upvalues: Entry (copy), OnDismissFunction (copy)
		local DelayedThread = task.delay(Entry.data.duration or 3, function()
			-- upvalues: OnDismissFunction (upval), Entry (upval)
			OnDismissFunction(Entry.id)
		end)
		
		return function()
			-- upvalues: DelayedThread (copy)
			task.cancel(DelayedThread)
		end
	end, { Entry.id, Entry.data.duration, OnDismissFunction })
	
	if Entry.data.variant == "snackbar" then
		return ReactModule.createElement(SnackbarDeprecated, { title = Entry.data.title, LayoutOrder = Entry.id })
	end
	local Thumbnail = Entry.data.thumbnail
	
	if Thumbnail ~= nil and Thumbnail ~= "" then
		return ReactModule.createElement(ThumbnailToastModule, {
			title = Entry.data.title,
			text = Entry.data.text,
			thumbnail = Thumbnail,
			actions = Entry.data.actions,
			LayoutOrder = Entry.id,
			width = p1.toastWidth
		})
	end
	local Actions = nil
	
	if Entry.data.actions ~= nil then
		local List = {}
		
		for _, Action in Entry.data.actions do
			table.insert(List, { text = Action.text, onActivated = Action.onActivated })
		end
		Actions = List
	end
	return ReactModule.createElement(Toast, {
		title = Entry.data.title,
		text = if Entry.data.text == "" then nil else Entry.data.text,
		actions = Actions,
		LayoutOrder = Entry.id,
		width = p1.toastWidth
	})
end

local function BottomToastStack(p2)
	-- upvalues: UseDeviceInsetsFunction (copy), UseTokensFunction (copy), UseScreenBottomInsetModule (copy), MomentLayoutModule (copy), ReactModule (copy), View (copy), ConstantsModule (copy), FoundationProvider (copy), ColorMode (copy)
	local UseDeviceInsetsResult = UseDeviceInsetsFunction()
	local UseTokensResult = UseTokensFunction()
	local UseScreenBottomInsetModuleResult = UseScreenBottomInsetModule()
	
	return ReactModule.createElement(View, {
		tag = "position-bottom-center anchor-bottom-center size-full-0 auto-y",
		ZIndex = ConstantsModule.ZIndex.Toasts,
		padding = {
			bottom = UDim.new(0, UseScreenBottomInsetModuleResult + MomentLayoutModule.getInfoBottomGap(UseTokensResult, UseScreenBottomInsetModuleResult, UseDeviceInsetsResult.bottom) + UseTokensResult.Padding.Large - UseTokensResult.Padding.Medium),
			left = UDim.new(0, UseDeviceInsetsResult.left + UseTokensResult.Padding.Large),
			right = UDim.new(0, UseDeviceInsetsResult.right + UseTokensResult.Padding.Large)
		}
	}, {
		DarkScope = ReactModule.createElement(FoundationProvider, { colorMode = ColorMode.Dark }, {
			Stack = ReactModule.createElement(View, { tag = "col align-x-center gap-small size-full-0 auto-y" }, p2.children)
		})
	})
end

local function BelowHeaderToastStack(p2)
	-- upvalues: UseDeviceInsetsFunction (copy), UseTokensFunction (copy), UseStatusBarHeightFunction (copy), ReactModule (copy), View (copy), ConstantsModule (copy)
	local UseDeviceInsetsResult = UseDeviceInsetsFunction()
	local UseTokensResult = UseTokensFunction()
	
	return ReactModule.createElement(View, {
		tag = "col gap-small position-top-center anchor-top-center auto-xy",
		ZIndex = ConstantsModule.ZIndex.Toasts,
		padding = {
			top = UDim.new(0, UseStatusBarHeightFunction() + UseTokensResult.Size.Size_1400 + UseTokensResult.Padding.Small),
			left = UDim.new(0, UseDeviceInsetsResult.left + UseTokensResult.Padding.Large),
			right = UDim.new(0, UseDeviceInsetsResult.right + UseTokensResult.Padding.Large)
		}
	}, p2.children)
end

local function TopToastStack(p2)
	-- upvalues: MomentsCommonModule (copy), FoundationModule (copy), UseTokensFunction (copy), GetExperienceDetailsSheetStoreModule (copy), SignalsReactModule (copy), FFlagMomentsComments (copy), GetCommentsSheetStoreModule (copy), ReactModule (copy), View (copy), ConstantsModule (copy), ReactRobloxModule (copy)
	local UseDeviceInsetsResult = MomentsCommonModule.Hooks.useDeviceInsets()
	local UseOverlayResult = FoundationModule.Hooks.useOverlay()
	local UseTokensResult = UseTokensFunction()
	local UseSignalStateResult = GetExperienceDetailsSheetStoreModule ~= nil and SignalsReactModule.useSignalState(GetExperienceDetailsSheetStoreModule(false).getIsOpen)
	local UseSignalStateResult1 = if FFlagMomentsComments and GetCommentsSheetStoreModule ~= nil then SignalsReactModule.useSignalState(GetCommentsSheetStoreModule(false).getIsOpen) else false
	local UseRefResult = ReactModule.useRef(false)
	
	if UseSignalStateResult1 or UseSignalStateResult then
		UseRefResult.current = true
	end
	if p2.isTopShell == false or UseOverlayResult == nil then
		UseRefResult.current = false
	end
	local HasUseOverlayResult: boolean = p2.isTopShell ~= false and (UseRefResult.current and UseOverlayResult ~= nil)
	local UseOverlayResult1 = if HasUseOverlayResult and UseOverlayResult ~= nil then if UseOverlayResult:IsA("ScreenGui") then UseOverlayResult else UseOverlayResult:FindFirstAncestorWhichIsA("ScreenGui") else nil
	local IsNotScreenInsetsMatch: boolean = UseOverlayResult1 ~= nil and UseOverlayResult1.ScreenInsets ~= Enum.ScreenInsets.None
	local Element = ReactModule.createElement(View, {
		tag = "col gap-small position-top-center anchor-top-center auto-xy",
		testId = "moments-top-toast-stack",
		ZIndex = if HasUseOverlayResult then 999 else ConstantsModule.ZIndex.Toasts,
		padding = {
			top = UDim.new(0, (if IsNotScreenInsetsMatch then 0 else UseDeviceInsetsResult.top) + UseTokensResult.Padding.Large),
			left = UDim.new(0, (if IsNotScreenInsetsMatch then 0 else UseDeviceInsetsResult.left) + UseTokensResult.Padding.Large),
			right = UDim.new(0, (if IsNotScreenInsetsMatch then 0 else UseDeviceInsetsResult.right) + UseTokensResult.Padding.Large)
		}
	}, p2.children)
	
	if HasUseOverlayResult and UseOverlayResult ~= nil then
		return ReactRobloxModule.createPortal(Element, UseOverlayResult)
	else
		return Element
	end
end

local function PlacedToastStacks(p2)
	-- upvalues: UseDeviceInsetsFunction (copy), UseTokensFunction (copy), ReactModule (copy), ToastItem (copy), FFlagMomentsToastOverlayAboveSheetsModule (copy), TopToastStack (copy), View (copy), ConstantsModule (copy), BottomToastStack (copy), BelowHeaderToastStack (copy)
	local UseDeviceInsetsResult = UseDeviceInsetsFunction()
	local UseTokensResult = UseTokensFunction()
	local Children = {}
	local Children1 = {}
	local Children2 = {}
	local Flag = false
	local Flag1 = false
	local Flag2 = false
	
	for _, Toast in p2.toasts do
		local Element = ReactModule.createElement(ToastItem, {
			entry = Toast,
			onDismiss = p2.onDismiss,
			toastWidth = p2.toastWidth
		})
		
		if Toast.data.placement == "bottom" then
			Flag1 = true
			Children1["Toast_" .. tostring(Toast.id)] = Element
		elseif Toast.data.placement == "belowHeader" then
			Flag2 = true
			Children2["Toast_" .. tostring(Toast.id)] = Element
		else
			Flag = true
			Children["Toast_" .. tostring(Toast.id)] = Element
		end
	end
	return ReactModule.createElement(ReactModule.Fragment, nil, {
		Top = if FFlagMomentsToastOverlayAboveSheetsModule then if Flag then ReactModule.createElement(TopToastStack, { children = Children, isTopShell = p2.isTopShell }) else nil else ReactModule.createElement(View, {
			tag = "col gap-small position-top-center anchor-top-center auto-xy",
			ZIndex = ConstantsModule.ZIndex.Toasts,
			padding = {
				top = UDim.new(0, UseDeviceInsetsResult.top + UseTokensResult.Padding.Large),
				left = UDim.new(0, UseDeviceInsetsResult.left + UseTokensResult.Padding.Large),
				right = UDim.new(0, UseDeviceInsetsResult.right + UseTokensResult.Padding.Large)
			}
		}, Children),
		Bottom = if Flag1 then ReactModule.createElement(BottomToastStack, { children = Children1 }) else nil,
		BelowHeader = if Flag2 then ReactModule.createElement(BelowHeaderToastStack, { children = Children2 }) else nil
	})
end

local function noop() end

local function SwipeToastCard(p3)
	-- upvalues: ReactModule (copy), SnackbarDeprecated (copy), noop (copy), ThumbnailToastModule (copy), Toast (copy)
	local Data = p3.entry.data
	
	if Data.variant == "snackbar" then
		return ReactModule.createElement(SnackbarDeprecated, { title = Data.title })
	end
	local Actions = nil
	
	if Data.actions ~= nil then
		local List = {}
		
		for _, Action in Data.actions do
			table.insert(List, {
				text = Action.text,
				onActivated = if p3.isExiting then noop else Action.onActivated
			})
		end
		Actions = List
	end
	local Thumbnail = Data.thumbnail
	
	if Thumbnail ~= nil and Thumbnail ~= "" then
		return ReactModule.createElement(ThumbnailToastModule, {
			title = Data.title,
			text = Data.text,
			thumbnail = Thumbnail,
			actions = Actions,
			width = p3.toastWidth
		})
	end
	local Actions1 = nil
	
	if Actions ~= nil then
		local List = {}
		
		for _, Action1 in Actions do
			table.insert(List, { text = Action1.text, onActivated = Action1.onActivated })
		end
		Actions1 = List
	end
	return ReactModule.createElement(Toast, {
		title = Data.title,
		text = if Data.text == "" then nil else Data.text,
		actions = Actions1,
		width = p3.toastWidth
	})
end

local function SwipeToastLayer(p4)
	-- upvalues: UseTokensFunction (copy), UseStatusBarHeightFunction (copy), ReactModule (copy), SwipeableToastContainerModule (copy), SwipeToastCard (copy), ConstantsModule (copy)
	local UseTokensResult = UseTokensFunction()
	local NewUseStatusBarHeightResult = UseStatusBarHeightFunction() + UseTokensResult.Size.Size_1400 + UseTokensResult.Padding.Small
	local UseStateResult, UseStateResult2 = ReactModule.useState(Vector2.zero)
	local UseRefResult = ReactModule.useRef({})
	local _, UseStateResult2_1 = ReactModule.useState(0)
	local T = {}
	
	for _, Entry in p4.entries do
		T[Entry.id] = true
	end
	local T1 = {}
	
	for _, Value in UseRefResult.current do
		T1[Value.id] = true
	end
	for _, Entry1 in p4.entries do
		if not T1[Entry1.id] then
			table.insert(UseRefResult.current, Entry1)
		end
	end
	local UseResult = ReactModule.useCallback(function(Id)
		-- upvalues: UseRefResult (copy), UseStateResult2_1 (copy)
		local Current = {}
		
		for _, Value in UseRefResult.current do
			if Value.id ~= Id then
				table.insert(Current, Value)
			end
		end
		UseRefResult.current = Current
		UseStateResult2_1(function(A: number): number
			return A + 1
		end)
	end, {})
	local UseResult1 = ReactModule.useCallback(function(Frame)
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(Frame.AbsoluteSize)
	end, {})
	local Elements = {}
	
	if UseStateResult.X > 0 then
		for _, Entry2 in UseRefResult.current do
			local Id = Entry2.id
			local Inverted = not T[Id]
			Elements["Toast_" .. tostring(Id)] = ReactModule.createElement(SwipeableToastContainerModule, {
				card = ReactModule.createElement(SwipeToastCard, {
					entry = Entry2,
					toastWidth = p4.toastWidth,
					isExiting = Inverted
				}),
				width = p4.toastWidth.Offset,
				hostSize = UseStateResult,
				restTop = NewUseStatusBarHeightResult,
				duration = Entry2.data.duration or 3,
				isExiting = Inverted,
				onDismiss = function()
					-- upvalues: p4 (copy), Id (copy)
					p4.onDismiss(Id)
				end,
				onExited = function()
					-- upvalues: UseResult (copy), Id (copy)
					UseResult(Id)
				end
			})
		end
	end
	return ReactModule.createElement("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = ConstantsModule.ZIndex.Toasts,
		[ReactModule.Change.AbsoluteSize] = UseResult1
	}, Elements)
end

local function SwipeToastOverlay(p5)
	-- upvalues: ReactModule (copy), PlacedToastStacks (copy), FFlagMomentsToastOverlayAboveSheetsModule (copy), SwipeToastLayer (copy)
	local Toasts = {}
	local Entries = {}
	
	for _, Toast in p5.toasts do
		table.insert(if Toast.data.placement == "belowHeader" then Entries else Toasts, Toast)
	end
	return ReactModule.createElement(ReactModule.Fragment, nil, {
		Stacks = if #Toasts > 0 then ReactModule.createElement(PlacedToastStacks, {
			toasts = Toasts,
			onDismiss = p5.onDismiss,
			toastWidth = p5.toastWidth,
			isTopShell = if FFlagMomentsToastOverlayAboveSheetsModule then p5.isTopShell else nil
		}) else nil,
		SwipeLayer = ReactModule.createElement(SwipeToastLayer, {
			entries = Entries,
			onDismiss = p5.onDismiss,
			toastWidth = p5.toastWidth
		})
	})
end

return function(p6)
	-- upvalues: GetToastStoreModule (copy), SignalsReactModule (copy), UseDeviceInsetsFunction (copy), UseScreenSizeFunction (copy), UseTokensFunction (copy), ReactModule (copy), FFlagMomentsEngagementToastsModule (copy), FFlagMomentsEngagementToastSwipeModule (copy), SwipeToastOverlay (copy), FFlagMomentsToastOverlayAboveSheetsModule (copy), FFlagMomentsPostFeedbackPostingSnackbar (copy), PlacedToastStacks (copy), ToastItem (copy), TopToastStack (copy), View (copy), ConstantsModule (copy)
	local ToastStoreModule = GetToastStoreModule(false)
	local UseSignalStateResult = SignalsReactModule.useSignalState(ToastStoreModule.getToasts)
	local UseDeviceInsetsResult = UseDeviceInsetsFunction()
	local UseScreenSizeResult = UseScreenSizeFunction()
	local UseTokensResult = UseTokensFunction()
	local UseResult = ReactModule.useCallback(function(p7)
		-- upvalues: ToastStoreModule (copy)
		ToastStoreModule.dismissToast(p7)
	end, { ToastStoreModule.dismissToast })
	
	if FFlagMomentsEngagementToastsModule and FFlagMomentsEngagementToastSwipeModule then
		return ReactModule.createElement(SwipeToastOverlay, {
			toasts = UseSignalStateResult,
			onDismiss = UseResult,
			toastWidth = UDim.new(0, (math.min(400, UseScreenSizeResult.X - 40))),
			isTopShell = if FFlagMomentsToastOverlayAboveSheetsModule and p6 ~= nil then p6.isTopShell else nil
		})
	end
	if #UseSignalStateResult == 0 then
		return nil
	end
	local _UDim = UDim.new(0, (math.min(400, UseScreenSizeResult.X - 40)))
	
	if FFlagMomentsPostFeedbackPostingSnackbar or FFlagMomentsEngagementToastsModule then
		return ReactModule.createElement(PlacedToastStacks, {
			toasts = UseSignalStateResult,
			onDismiss = UseResult,
			toastWidth = _UDim,
			isTopShell = if FFlagMomentsToastOverlayAboveSheetsModule and p6 ~= nil then p6.isTopShell else nil
		})
	end
	local Children = {}
	
	for _, Entry in UseSignalStateResult do
		Children["Toast_" .. tostring(Entry.id)] = ReactModule.createElement(ToastItem, { entry = Entry, onDismiss = UseResult, toastWidth = _UDim })
	end
	if FFlagMomentsToastOverlayAboveSheetsModule then
		return ReactModule.createElement(TopToastStack, {
			children = Children,
			isTopShell = if p6 == nil then nil else p6.isTopShell
		})
	else
		return ReactModule.createElement(View, {
			tag = "col gap-small position-top-center anchor-top-center auto-xy",
			ZIndex = ConstantsModule.ZIndex.Toasts,
			padding = {
				top = UDim.new(0, UseDeviceInsetsResult.top + UseTokensResult.Padding.Large),
				left = UDim.new(0, UseDeviceInsetsResult.left + UseTokensResult.Padding.Large),
				right = UDim.new(0, UseDeviceInsetsResult.right + UseTokensResult.Padding.Large)
			}
		}, Children)
	end
end