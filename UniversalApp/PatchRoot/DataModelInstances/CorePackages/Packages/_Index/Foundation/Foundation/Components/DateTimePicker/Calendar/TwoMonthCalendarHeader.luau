local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local Icon = require(Parent.BuilderIcons).Icon
local _ = require(script.Parent.Parent.Utilities.DateTimeCalendarViewUtilities)
local DateTimeUtilitiesModule = require(script.Parent.Parent.DateTimeUtilities)
local ButtonVariantModule = require(Foundation.Enums.ButtonVariant)
local IconButtonModule = require(Foundation.Components.IconButton)
local InputSizeModule = require(Foundation.Enums.InputSize)
local TextModule = require(Foundation.Components.Text)
local ViewModule = require(Foundation.Components.View)
local list = {
	{
		LayoutOrder = 1,
		tag = "row align-y-center gap-small size-full-0 auto-y padding-x-large padding-y-medium"
	}
}

local function TwoMonthCalendarHeader(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), TwoMonthCalendarHeader (copy), IconButtonModule (copy), Icon (copy), InputSizeModule (copy), ButtonVariantModule (copy), DateTimeUtilitiesModule (copy), TextModule (copy), ReactModule (copy), ViewModule (copy), list (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(17, TwoMonthCalendarHeader)
	local Text = ("" .. tostring(p1.testId)) .. "--previous-month-button"
	local CgResultEntry = CgResult[3]
	
	if CgResult[1] ~= p1.onPreviousMonth or CgResult[2] ~= Text then
		CgResultEntry = ReactCompilerRuntimeModule.jsx(IconButtonModule, {
			isCircular = false,
			LayoutOrder = 1,
			icon = Icon.ChevronSmallLeft,
			onActivated = p1.onPreviousMonth,
			size = InputSizeModule.Small,
			testId = Text,
			variant = ButtonVariantModule.Utility
		})
		CgResult[1] = p1.onPreviousMonth
		CgResult[2] = Text
		CgResult[3] = CgResultEntry
	end
	local Text1 = ("" .. tostring(p1.testId)) .. "--first-month-label"
	local Text11 = (("" .. tostring(DateTimeUtilitiesModule.monthMap[p1.currViewDate.month])) .. " ") .. tostring(p1.currViewDate.year)
	local CgResultEntry1 = CgResult[6]
	
	if CgResult[4] ~= Text1 or CgResult[5] ~= Text11 then
		CgResultEntry1 = ReactCompilerRuntimeModule.jsx(TextModule, {
			LayoutOrder = 2,
			tag = "grow auto-y text-title-small text-align-x-center",
			testId = Text1,
			Text = Text11
		})
		CgResult[4] = Text1
		CgResult[5] = Text11
		CgResult[6] = CgResultEntry1
	end
	local Text2 = ("" .. tostring(p1.testId)) .. "--second-month-label"
	local Text21 = (("" .. tostring(DateTimeUtilitiesModule.monthMap[p1.secondMonth])) .. " ") .. tostring(p1.secondYear)
	local CgResultEntry2 = CgResult[9]
	
	if CgResult[7] ~= Text2 or CgResult[8] ~= Text21 then
		CgResultEntry2 = ReactCompilerRuntimeModule.jsx(TextModule, {
			LayoutOrder = 3,
			tag = "grow auto-y text-title-small text-align-x-center",
			testId = Text2,
			Text = Text21
		})
		CgResult[7] = Text2
		CgResult[8] = Text21
		CgResult[9] = CgResultEntry2
	end
	local Text3 = ("" .. tostring(p1.testId)) .. "--next-month-button"
	local CgResultEntry3 = CgResult[12]
	
	if CgResult[10] ~= p1.onNextMonth or CgResult[11] ~= Text3 then
		CgResultEntry3 = ReactCompilerRuntimeModule.jsx(IconButtonModule, {
			isCircular = false,
			LayoutOrder = 4,
			icon = Icon.ChevronSmallRight,
			onActivated = p1.onNextMonth,
			size = InputSizeModule.Small,
			testId = Text3,
			variant = ButtonVariantModule.Utility
		})
		CgResult[10] = p1.onNextMonth
		CgResult[11] = Text3
		CgResult[12] = CgResultEntry3
	end
	local CgResultEntry4 = CgResult[17]
	
	if CgResult[13] ~= CgResultEntry or CgResult[14] ~= CgResultEntry1 or CgResult[15] ~= CgResultEntry2 or CgResult[16] ~= CgResultEntry3 then
		CgResultEntry4 = ReactModule.createElement(ViewModule, list[1], {
			PreviousMonthButton = CgResultEntry,
			FirstMonthLabel = CgResultEntry1,
			SecondMonthLabel = CgResultEntry2,
			NextMonthButton = CgResultEntry3
		})
		CgResult[13] = CgResultEntry
		CgResult[14] = CgResultEntry1
		CgResult[15] = CgResultEntry2
		CgResult[16] = CgResultEntry3
		CgResult[17] = CgResultEntry4
	end
	return CgResultEntry4
end

ReactCompilerRuntimeModule.am(TwoMonthCalendarHeader, {
	"currViewDate", "onNextMonth", "onPreviousMonth", "secondMonth", "secondYear",
	"testId"
})

return TwoMonthCalendarHeader