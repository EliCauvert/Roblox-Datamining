-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local MockViewsDailyQuarterResponseModule = require(script.Parent.mockViewsDailyQuarterResponse)
local MockViewsDailyWeekResponseModule = require(script.Parent.mockViewsDailyWeekResponse)
local MockViewsHourlyResponseModule = require(script.Parent.mockViewsHourlyResponse)

return table.freeze({
	hourly = MockViewsHourlyResponseModule,
	dailyWeek = MockViewsDailyWeekResponseModule,
	dailyQuarter = MockViewsDailyQuarterResponseModule,
	all = table.freeze({
		MockViewsHourlyResponseModule,
		MockViewsDailyWeekResponseModule,
		MockViewsDailyQuarterResponseModule
	})
})