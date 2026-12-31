local UserList = script:FindFirstAncestor("UserList")
local ReactModule = require(UserList.Parent.React)
local _ = require(UserList.Common.Types)
local EnumsModule = require(UserList.Common.Enums)
local ReportCtaActivatedModule = require(UserList.Analytics.reportCtaActivated)
local ReportViewCtaModule = require(UserList.Analytics.reportViewCta)

return function(p1, p2, p3, p4, p5, Callback)
	-- upvalues: ReactModule (copy), EnumsModule (copy), ReportViewCtaModule (copy), ReportCtaActivatedModule (copy)
	return ReactModule.useCallback(function()
		-- upvalues: p1 (copy), p5 (copy), Callback (copy), p3 (copy), EnumsModule (upval), ReportViewCtaModule (upval), p2 (copy), ReportCtaActivatedModule (upval), p4 (copy)
		if not p1 or not p1.onActivated then return end
		if not p5 and Callback then
			Callback({ buttonType = p1.type, userId = p3 or "" })
		end
		if p5 and p1.type == EnumsModule.ButtonTypes.View then
			ReportViewCtaModule(p2)
		else
			ReportCtaActivatedModule(p2, p1.type, p3 or "", p4)
		end
		p1.onActivated()
	end, {
		p1, p2, p3, p4, p5, Callback
	})
end