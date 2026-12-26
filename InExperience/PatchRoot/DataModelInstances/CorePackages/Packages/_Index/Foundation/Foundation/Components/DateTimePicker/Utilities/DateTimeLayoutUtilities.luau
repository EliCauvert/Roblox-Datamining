-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local _ = require(script:FindFirstAncestor("Foundation").Providers.Style.Tokens)
local DaysPerWeek = require(script.Parent.DateTimeCalendarConstants).DAYS_PER_WEEK

return {
	CALENDAR_WIDTH = 272,
	PANE_WIDTH = 280,
	TIME_LIST_WIDTH = 132,
	computeSingleWithTimeLayout = function(p1, p2, p3, Scale)
		-- upvalues: DaysPerWeek (copy)
		local Large: number = p3.Padding.Large
		local ScaledScale = Scale * (p1 / DaysPerWeek)
		local NewLarge = 2 * Large + (p3.Size.Size_800 + 2 * p3.Padding.Small) + p3.Gap.Small + ScaledScale
		local NewLarge1 = p1 + 2 * Large
		local NewLarge2 = p2 + 2 * Large
		
		return {
			bodyHeight = NewLarge,
			calendarColumnWidth = NewLarge1,
			contentWidth = NewLarge1 + p3.Stroke.Standard + NewLarge2,
			gridHeight = ScaledScale,
			timeListColumnWidth = NewLarge2,
			timeListHeight = NewLarge - 2 * Large
		}
	end
}