local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local Icon = require(Parent.BuilderIcons).Icon
local _ = require(script.Parent.Parent.Utilities.DateTimeCalendarViewUtilities)
local DateTimeUtilitiesModule = require(script.Parent.Parent.DateTimeUtilities)
local ButtonVariantModule = require(Foundation.Enums.ButtonVariant)
local DropdownModule = require(Foundation.Components.Dropdown)
local IconButtonModule = require(Foundation.Components.IconButton)
local InputSizeModule = require(Foundation.Enums.InputSize)
local InputVariantModule = require(Foundation.Enums.InputVariant)
local ViewModule = require(Foundation.Components.View)
local UseScaledValueModule = require(Foundation.Utility.useScaledValue)
local UseScrollToSelectedRefModule = require(script.Parent.useScrollToSelectedRef)
local UseTextSizeModule = require(Foundation.Utility.useTextSize)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local list = {
	function()
		-- upvalues: DateTimeUtilitiesModule (copy)
		local List = {}
		
		for Id, Text in DateTimeUtilitiesModule.monthMap do
			table.insert(List, { id = Id, text = Text })
		end
		return List
	end,
	{
		LayoutOrder = 2,
		tag = "row align-x-center align-y-center grow gap-small auto-y"
	}
}

return function(Frame: Frame)
	-- upvalues: ReactCompilerRuntimeModule (copy), UseTokensModule (copy), DateTimeUtilitiesModule (copy), UseTextSizeModule (copy), UseScaledValueModule (copy), ReactModule (copy), list (copy), UseScrollToSelectedRefModule (copy), IconButtonModule (copy), Icon (copy), InputSizeModule (copy), ButtonVariantModule (copy), DropdownModule (copy), InputVariantModule (copy), ViewModule (copy)
	local ViewDate = nil
	local CResult = ReactCompilerRuntimeModule.c(32)
	ViewDate = Frame.viewDate
	local UseTokensModuleResult = UseTokensModule()
	local Text = tostring(ViewDate.year)
	local UseTextSizeModuleResult = UseTextSizeModule(DateTimeUtilitiesModule.monthMap[ViewDate.month], UseTokensModuleResult.Typography.BodySmall)
	local UseTextSizeModuleResult1 = UseTextSizeModule(Text, UseTokensModuleResult.Typography.BodySmall)
	local UseScaledValueModuleResult = UseScaledValueModule(44)
	local UseScaledValueModuleResult1 = UseScaledValueModule(200)
	local NewCeiled: number = if UseTextSizeModuleResult then math.ceil(UseTextSizeModuleResult.X) + UseScaledValueModuleResult else 110
	local NewCeiled1: number = if UseTextSizeModuleResult1 then math.ceil(UseTextSizeModuleResult1.X) + UseScaledValueModuleResult else 70
	local UseMemoResult = ReactModule.useMemo(list[1], {})
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: Frame (copy), DateTimeUtilitiesModule (upval), ViewDate (ref)
		local Year = nil
		local Year1 = nil
		if Frame.selectableDateRange then
			Year = DateTimeUtilitiesModule.toLocalTime(Frame.selectableDateRange.startDate).Year
			Year1 = DateTimeUtilitiesModule.toLocalTime(Frame.selectableDateRange.endDate).Year
		else
			Year = ViewDate.year - 50
			Year1 = ViewDate.year + 50
		end
		local List = {}
		
		for i = Year, Year1 do
			table.insert(List, { id = i, text = tostring(i) })
		end
		return List
	end, { Frame.selectableDateRange, ViewDate.year })
	local UseResult = ReactModule.useCallback(function(p1)
		-- upvalues: Frame (copy), ViewDate (ref)
		local Number: number? = tonumber(p1)
		
		if Number then
			Frame.onViewDateChanged({ month = Number, year = ViewDate.year })
		end
	end, { Frame.onViewDateChanged, ViewDate.year })
	local UseResult1 = ReactModule.useCallback(function(p1)
		-- upvalues: Frame (copy), ViewDate (ref)
		local Number: number? = tonumber(p1)
		
		if Number then
			Frame.onViewDateChanged({ month = ViewDate.month, year = Number })
		end
	end, { Frame.onViewDateChanged, ViewDate.month })
	local UseScrollToSelectedRefModuleResult = UseScrollToSelectedRefModule(UseMemoResult, ViewDate.month)
	local UseScrollToSelectedRefModuleResult1 = UseScrollToSelectedRefModule(UseMemoResult1, ViewDate.year)
	local LayoutOrder = Frame.LayoutOrder
	local CResultEntry = CResult[2]
	
	if CResult[1] ~= Frame.LayoutOrder then
		CResultEntry = {
			tag = "row align-y-center gap-small size-full-0 auto-y padding-y-small",
			LayoutOrder = LayoutOrder
		}
		CResult[1] = Frame.LayoutOrder
		CResult[2] = CResultEntry
	end
	local OnPreviousMonth = Frame.onPreviousMonth
	local Text1 = ("" .. tostring(Frame.testId)) .. "--previous-month-button"
	local CResultEntry1 = CResult[5]
	
	if CResult[3] ~= Frame.onPreviousMonth or CResult[4] ~= Text1 then
		CResultEntry1 = ReactCompilerRuntimeModule.jsx(IconButtonModule, {
			LayoutOrder = 1,
			icon = Icon.ChevronSmallLeft,
			onActivated = OnPreviousMonth,
			size = InputSizeModule.Small,
			testId = Text1,
			variant = ButtonVariantModule.Utility
		})
		CResult[3] = Frame.onPreviousMonth
		CResult[4] = Text1
		CResult[5] = CResultEntry1
	end
	local Text2 = ("" .. tostring(Frame.testId)) .. "--month-dropdown"
	local Month = ViewDate.month
	local _UDim = UDim.new(0, NewCeiled)
	local Month1 = Frame.viewDate.month
	local CResultEntry2 = CResult[13]
	
	if CResult[6] ~= Month1 or CResult[7] ~= UseScaledValueModuleResult1 or CResult[8] ~= UseMemoResult or CResult[9] ~= UseResult or CResult[10] ~= UseScrollToSelectedRefModuleResult or CResult[11] ~= Text2 or CResult[12] ~= _UDim then
		CResultEntry2 = ReactCompilerRuntimeModule.jsx(DropdownModule.Root, {
			label = "",
			LayoutOrder = 1,
			items = UseMemoResult,
			maxHeight = UseScaledValueModuleResult1,
			onItemChanged = UseResult,
			scrollingFrameRef = UseScrollToSelectedRefModuleResult,
			size = InputSizeModule.XSmall,
			testId = Text2,
			value = Month,
			variant = InputVariantModule.Utility,
			width = _UDim
		})
		CResult[6] = Month1
		CResult[7] = UseScaledValueModuleResult1
		CResult[8] = UseMemoResult
		CResult[9] = UseResult
		CResult[10] = UseScrollToSelectedRefModuleResult
		CResult[11] = Text2
		CResult[12] = _UDim
		CResult[13] = CResultEntry2
	end
	local Text3 = ("" .. tostring(Frame.testId)) .. "--year-dropdown"
	local Year = ViewDate.year
	local _UDim1 = UDim.new(0, NewCeiled1)
	local Year1 = Frame.viewDate.year
	local CResultEntry3 = CResult[21]
	
	if CResult[14] ~= Year1 or CResult[15] ~= UseScaledValueModuleResult1 or CResult[16] ~= UseMemoResult1 or CResult[17] ~= UseResult1 or CResult[18] ~= UseScrollToSelectedRefModuleResult1 or CResult[19] ~= Text3 or CResult[20] ~= _UDim1 then
		CResultEntry3 = ReactCompilerRuntimeModule.jsx(DropdownModule.Root, {
			label = "",
			LayoutOrder = 2,
			items = UseMemoResult1,
			maxHeight = UseScaledValueModuleResult1,
			onItemChanged = UseResult1,
			scrollingFrameRef = UseScrollToSelectedRefModuleResult1,
			size = InputSizeModule.XSmall,
			testId = Text3,
			value = Year,
			variant = InputVariantModule.Utility,
			width = _UDim1
		})
		CResult[14] = Year1
		CResult[15] = UseScaledValueModuleResult1
		CResult[16] = UseMemoResult1
		CResult[17] = UseResult1
		CResult[18] = UseScrollToSelectedRefModuleResult1
		CResult[19] = Text3
		CResult[20] = _UDim1
		CResult[21] = CResultEntry3
	end
	local CResultEntry4 = CResult[24]
	
	if CResult[22] ~= CResultEntry2 or CResult[23] ~= CResultEntry3 then
		CResultEntry4 = ReactModule.createElement(ViewModule, list[2], {
			MonthDropdown = CResultEntry2,
			YearDropdown = CResultEntry3
		})
		CResult[22] = CResultEntry2
		CResult[23] = CResultEntry3
		CResult[24] = CResultEntry4
	end
	local OnNextMonth = Frame.onNextMonth
	local Text4 = ("" .. tostring(Frame.testId)) .. "--next-month-button"
	local CResultEntry5 = CResult[27]
	
	if CResult[25] ~= Frame.onNextMonth or CResult[26] ~= Text4 then
		CResultEntry5 = ReactCompilerRuntimeModule.jsx(IconButtonModule, {
			LayoutOrder = 3,
			icon = Icon.ChevronSmallRight,
			onActivated = OnNextMonth,
			size = InputSizeModule.Small,
			testId = Text4,
			variant = ButtonVariantModule.Utility
		})
		CResult[25] = Frame.onNextMonth
		CResult[26] = Text4
		CResult[27] = CResultEntry5
	end
	local Element = CResult[32]
	
	if CResult[28] ~= CResultEntry or CResult[29] ~= CResultEntry1 or (CResult[30] ~= CResultEntry4 or CResult[31] ~= CResultEntry5) then
		Element = ReactModule.createElement(ViewModule, CResultEntry, {
			PreviousMonthButton = CResultEntry1,
			MonthYearDropdowns = CResultEntry4,
			NextMonthButton = CResultEntry5
		})
		CResult[28] = CResultEntry
		CResult[29] = CResultEntry1
		CResult[30] = CResultEntry4
		CResult[31] = CResultEntry5
		CResult[32] = Element
	end
	return Element
end