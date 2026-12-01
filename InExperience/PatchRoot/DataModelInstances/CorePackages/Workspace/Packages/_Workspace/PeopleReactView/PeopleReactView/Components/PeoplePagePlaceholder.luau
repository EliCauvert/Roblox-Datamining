local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local Parent = PeopleReactView.Parent
local ReactModule = require(Parent.React)
local RobloxAppEnumsModule = require(Parent.RobloxAppEnums)
local UseDeviceOrientationFunction = require(Parent.RobloxAppHooks).useDeviceOrientation
local FoundationModule = require(Parent.Foundation)
local View = FoundationModule.View
local UseScaledValueFunction = FoundationModule.Hooks.useScaledValue
local UseTokensFunction = FoundationModule.Hooks.useTokens
local FFlagFixVirtualizedGridNumItems = require(Parent.PeopleService).getService("Flags").FFlagFixVirtualizedGridNumItems
local ConstantsModule = require(PeopleReactView.Constants)
local FFlagPeopleListButtonOverflowModule = require(PeopleReactView.Flags.FFlagPeopleListButtonOverflow)
local UseCardWidthModule = require(PeopleReactView.Hooks.useCardWidth)
local UsePeopleWindowWidthModule = require(PeopleReactView.Hooks.usePeopleWindowWidth)
local GetPersonCardHeightModule = require(PeopleReactView.Utils.getPersonCardHeight)
local GetPersonRowPlaceholderTagModule = require(PeopleReactView.Utils.getPersonRowPlaceholderTag)
local IsPeoplePageCompactModule = require(PeopleReactView.Utils.isPeoplePageCompact)
local ResolveMinimumCardWidthModule = require(PeopleReactView.Utils.resolveMinimumCardWidth)
local ScaledMAXCARDCOLUMNS = ConstantsModule.PEOPLEPAGE.PEOPLE_CARDS.MAX_CARD_COLUMNS * ConstantsModule.PEOPLEPAGE.PEOPLE_CARDS.PLACEHOLDER_CARD_ROW_COUNT
local PLACEHOLDERROWCOUNT = ConstantsModule.PEOPLEPAGE.PERSON_ROW.PLACEHOLDER_ROW_COUNT

return ReactModule.memo(function(p1)
	-- upvalues: UseTokensFunction (copy), UseDeviceOrientationFunction (copy), RobloxAppEnumsModule (copy), UsePeopleWindowWidthModule (copy), FFlagPeopleListButtonOverflowModule (copy), IsPeoplePageCompactModule (copy), UseScaledValueFunction (copy), ConstantsModule (copy), ResolveMinimumCardWidthModule (copy), UseCardWidthModule (copy), ReactModule (copy), GetPersonCardHeightModule (copy), View (copy), ScaledMAXCARDCOLUMNS (copy), GetPersonRowPlaceholderTagModule (copy), PLACEHOLDERROWCOUNT (copy), FFlagFixVirtualizedGridNumItems (copy)
	local UseTokensResult = UseTokensFunction()
	local Medium = UseTokensResult.Gap.Medium
	local IsUseDeviceOrientationResultMatch = UseDeviceOrientationFunction() == RobloxAppEnumsModule.DeviceOrientationMode.Portrait
	local UsePeopleWindowWidthModuleResult, UsePeopleWindowWidthModuleResult2 = UsePeopleWindowWidthModule()
	local IsUseDeviceOrientationResultMatch1 = IsUseDeviceOrientationResultMatch or FFlagPeopleListButtonOverflowModule and IsPeoplePageCompactModule(UsePeopleWindowWidthModuleResult)
	local ResolveMinimumCardWidthModuleResult = ResolveMinimumCardWidthModule(p1.minimumCardWidth, UseScaledValueFunction(ConstantsModule.PEOPLEPAGE.PEOPLE_CARDS.MINIMUM_CARD_WIDTH), UseTokensResult.Config.UI.Scale)
	local UseCardWidthModuleResult, UseCardWidthModuleResult2 = UseCardWidthModule()
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseCardWidthModuleResult (copy), GetPersonCardHeightModule (upval), UseTokensResult (copy)
		return UseCardWidthModuleResult:map(function(XOffset): UDim2
			-- upvalues: GetPersonCardHeightModule (upval), UseTokensResult (upval)
			return UDim2.fromOffset(XOffset, GetPersonCardHeightModule(XOffset, UseTokensResult))
		end)
	end, { UseCardWidthModuleResult, UseTokensResult })
	local UseResult = ReactModule.useCallback(function(Frame)
		-- upvalues: UseCardWidthModuleResult2 (copy), ResolveMinimumCardWidthModuleResult (copy), Medium (copy)
		UseCardWidthModuleResult2(ResolveMinimumCardWidthModuleResult, Frame.AbsoluteSize.X, Medium)
	end, {
		UseCardWidthModuleResult2,
		ResolveMinimumCardWidthModuleResult,
		Medium
	})
	local IsPeoplePageLayoutMatch: boolean = p1.peoplePageLayout ~= nil and p1.peoplePageLayout == Enum.PeoplePageLayout.Card
	local HasPeoplePageLayout = p1.peoplePageLayout ~= nil
	local Elements = {}
	
	for i = 1, 2 do
		Elements["CoreButton" .. i] = ReactModule.createElement(View, {
			tag = "flex-x-fill grow size-0-1200 radius-medium bg-surface-200",
			testId = "peoplePagePlaceholderCoreButton",
			LayoutOrder = i
		})
	end
	local config = {
		Title = ReactModule.createElement(View, {
			tag = "radius-small bg-surface-100",
			LayoutOrder = 1,
			Size = UDim2.fromOffset(UseTokensResult.Size.Size_1400 * 2, UseTokensResult.Size.Size_350)
		})
	}
	
	if HasPeoplePageLayout then
		config.LayoutToggle = ReactModule.createElement(View, {
			tag = "row gap-xxsmall auto-xy padding-xsmall radius-medium bg-shift-100",
			LayoutOrder = 2,
			testId = "peoplePagePlaceholderLayoutToggle"
		}, {
			Card = ReactModule.createElement(View, {
				tag = "size-1000-1000 radius-medium",
				LayoutOrder = 1,
				testId = "peoplePagePlaceholderLayoutToggleCard"
			}),
			List = ReactModule.createElement(View, {
				tag = "size-1000-1000 radius-medium",
				LayoutOrder = 2,
				testId = "peoplePagePlaceholderLayoutToggleList"
			})
		})
	end
	local Element = nil
	if IsPeoplePageLayoutMatch then
		local Elements1 = {}
		
		for i1 = 1, ScaledMAXCARDCOLUMNS do
			Elements1["Card" .. i1] = ReactModule.createElement(View, {
				tag = "radius-medium bg-surface-100",
				testId = "peoplePagePlaceholderCard",
				Size = UseMemoResult,
				LayoutOrder = i1
			})
		end
		Element = ReactModule.createElement(View, {
			tag = "size-full-0 auto-y",
			LayoutOrder = 2,
			layout = {
				Wraps = true,
				FillDirection = Enum.FillDirection.Horizontal,
				SortOrder = Enum.SortOrder.LayoutOrder,
				Padding = UDim.new(0, Medium)
			},
			onAbsoluteSizeChanged = UseResult
		}, Elements1)
	else
		local Elements2 = {}
		local PersonRowPlaceholderTagModule = GetPersonRowPlaceholderTagModule(IsUseDeviceOrientationResultMatch1, false)
		
		for i2 = 1, PLACEHOLDERROWCOUNT do
			Elements2["Row" .. i2] = ReactModule.createElement(View, {
				testId = "peoplePagePlaceholderRow",
				tag = PersonRowPlaceholderTagModule,
				LayoutOrder = i2
			})
		end
		Element = ReactModule.createElement(View, {
			tag = "col gap-small size-full-0 auto-y",
			LayoutOrder = 2
		}, Elements2)
	end
	return ReactModule.createElement(View, {
		testId = "peoplePagePlaceholder",
		tag = {
			["col size-full-0 auto-y padding-bottom-small"] = true,
			["gap-large"] = not FFlagFixVirtualizedGridNumItems,
			["padding-x-medium"] = not IsUseDeviceOrientationResultMatch
		},
		ref = if FFlagPeopleListButtonOverflowModule then UsePeopleWindowWidthModuleResult2 else nil
	}, {
		Header = ReactModule.createElement(View, {
			LayoutOrder = 1,
			tag = {
				["col gap-large size-full-0 auto-y"] = true,
				["padding-bottom-large"] = FFlagFixVirtualizedGridNumItems
			}
		}, {
			CoreButtons = ReactModule.createElement(View, {
				tag = "row gap-large size-full-0 auto-y",
				LayoutOrder = 1
			}, Elements),
			TitleRow = ReactModule.createElement(View, {
				tag = "row flex-x-between align-y-center size-full-0 auto-y",
				LayoutOrder = 2
			}, config)
		}),
		People = Element
	})
end)