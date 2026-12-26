-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local UserList = script:FindFirstAncestor("UserList")
local ReactModule = require(UserList.Parent.React)
local _ = require(UserList.Common.Types)
local EnumsModule = require(UserList.Common.Enums)
local ReportCtaActivatedModule = require(UserList.Analytics.reportCtaActivated)
local ReportViewCtaModule = require(UserList.Analytics.reportViewCta)
local FFlagUserListCanonicalCtaAnalyticsModule = require(UserList.Flags.FFlagUserListCanonicalCtaAnalytics)
local FFlagUserListViewCtaAnalyticsModule = require(UserList.Flags.FFlagUserListViewCtaAnalytics)

return function(p1, p2, p3, p4, p5, Callback)
	-- upvalues: ReactModule (copy), FFlagUserListViewCtaAnalyticsModule (copy), FFlagUserListCanonicalCtaAnalyticsModule (copy), EnumsModule (copy), ReportViewCtaModule (copy), ReportCtaActivatedModule (copy)
	return ReactModule.useCallback(function()
		-- upvalues: p1 (copy), p5 (copy), Callback (copy), p3 (copy), FFlagUserListViewCtaAnalyticsModule (upval), FFlagUserListCanonicalCtaAnalyticsModule (upval), EnumsModule (upval), ReportViewCtaModule (upval), p2 (copy), ReportCtaActivatedModule (upval), p4 (copy)
		if not p1 or not p1.onActivated then return end
		if not p5 and Callback then
			Callback({ buttonType = p1.type, userId = p3 or "" })
		end
		if if p5 then FFlagUserListViewCtaAnalyticsModule else FFlagUserListCanonicalCtaAnalyticsModule then
			if p5 and p1.type == EnumsModule.ButtonTypes.View then
				ReportViewCtaModule(p2)
			else
				ReportCtaActivatedModule(p2, p1.type, p3 or "", p4)
			end
		end
		p1.onActivated()
	end, {
		p1, p2, p3, p4, p5, Callback
	})
end