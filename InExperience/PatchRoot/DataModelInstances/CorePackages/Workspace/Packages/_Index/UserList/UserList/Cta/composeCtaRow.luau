-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local _ = require(Parent.React)
local FFlagUserRowCtaAnalytics = require(Parent.SharedFlags).FFlagUserRowCtaAnalytics
local FFlagUserListCtaAnalyticsEnabled = require(Parent.SharedFlags).FFlagUserListCtaAnalyticsEnabled
local _ = require(Parent.DataHydration)
local _ = require(UserList.Common.Types)
local FFlagUserListSurfacePresenceWins = require(Parent.SharedFlags).FFlagUserListSurfacePresenceWins

return function(p1, p2, p3, p4)
	-- upvalues: FFlagUserRowCtaAnalytics (copy), FFlagUserListCtaAnalyticsEnabled (copy), FFlagUserListSurfacePresenceWins (copy)
	local HasPrimaryCtaMinWidth: boolean = p2 ~= nil and (p2.showLoadingPlaceholder ~= false and p2.primaryCtaMinWidth ~= nil)
	local Data = if p4.isLoading and HasPrimaryCtaMinWidth and p2 then {
		minWidth = p2.primaryCtaMinWidth,
		maxWidth = p2.primaryCtaMaxWidth
	} else nil
	local UserPresenceType = if p3 then p3.userPresenceType else nil
	local Analytics = nil
	local OnCtaActivated = nil
	
	if FFlagUserRowCtaAnalytics and p2 then
		Analytics = p2.analytics
		
		if FFlagUserListCtaAnalyticsEnabled then
			OnCtaActivated = p2.onCtaActivated
		end
	end
	local RenderRowFunction = p1.renderRow
	
	if RenderRowFunction then
		local CreateRowFunction = p1.createRow
		
		return RenderRowFunction(function(Tbl)
			-- upvalues: FFlagUserRowCtaAnalytics (upval), Analytics (ref), p4 (copy), OnCtaActivated (ref), UserPresenceType (copy), FFlagUserListSurfacePresenceWins (upval), Data (copy), CreateRowFunction (copy)
			local Copy = table.clone(Tbl)
			
			if FFlagUserRowCtaAnalytics then
				Copy.analytics = Copy.analytics or Analytics
				Copy.isSelfProfileCta = p4.isSelfProfileCta
				Copy.onCtaActivated = OnCtaActivated
			end
			Copy.presence = UserPresenceType
			
			if FFlagUserListSurfacePresenceWins and Tbl.presence ~= nil then
				Copy.presence = Tbl.presence
			end
			Copy.primaryCta = p4.primaryCta
			Copy.secondaryCta = p4.secondaryCta
			Copy.ctaLoading = Data
			
			return CreateRowFunction(Copy)
		end, p1.entity, p1.index or 0)
	else
		return p1.createRow({
			analytics = if FFlagUserRowCtaAnalytics then Analytics else nil,
			isSelfProfileCta = if FFlagUserRowCtaAnalytics then p4.isSelfProfileCta else nil,
			onCtaActivated = if FFlagUserRowCtaAnalytics then OnCtaActivated else nil,
			presence = UserPresenceType,
			primaryCta = p4.primaryCta,
			secondaryCta = p4.secondaryCta,
			ctaLoading = Data
		})
	end
end