-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local ReactModule = require(Parent.React)
local FFlagUserRowCtaAnalytics = require(Parent.SharedFlags).FFlagUserRowCtaAnalytics
local FriendsCommonModule = require(Parent.FriendsCommon)
local SocialExperienceJoinModule = require(Parent.SocialExperienceJoin)
local _ = require(UserList.Common.Types)
local UseGetPresenceByUserIdFunction = FriendsCommonModule.Hooks.useGetPresenceByUserId
local UseJoinUserInExperienceFunction = SocialExperienceJoinModule.useJoinUserInExperience
local UseCtaForRowModule = require(UserList.Hooks.useCtaForRow)
local UseProfileCtaModule = require(UserList.Hooks.useProfileCta)
local ComposeCtaRowModule = require(script.Parent.composeCtaRow)
local FFlagUserListCanonicalCtaAnalyticsModule = require(UserList.Flags.FFlagUserListCanonicalCtaAnalytics)
local FFlagUserListSurfaceExtensions = require(Parent.SharedFlags).FFlagUserListSurfaceExtensions
local FFlagUserListSurfacePresenceWins = require(Parent.SharedFlags).FFlagUserListSurfacePresenceWins

return ReactModule.memo(function(p1)
	-- upvalues: UseProfileCtaModule (copy), UseGetPresenceByUserIdFunction (copy), UseJoinUserInExperienceFunction (copy), UseCtaForRowModule (copy), FFlagUserListCanonicalCtaAnalyticsModule (copy), FFlagUserListSurfaceExtensions (copy), FFlagUserRowCtaAnalytics (copy), ComposeCtaRowModule (copy), FFlagUserListSurfacePresenceWins (copy)
	local Id = p1.entity.id
	local UseProfileCtaModuleResult, UseProfileCtaModuleResult2 = UseProfileCtaModule(Id)
	local UseGetPresenceByUserIdResult = UseGetPresenceByUserIdFunction(Id)
	local UseCtaForRowModuleResult = UseCtaForRowModule(UseProfileCtaModuleResult, UseProfileCtaModuleResult2, p1.actionHandlers, Id, p1.ctaConfig, UseJoinUserInExperienceFunction(Id, { presence = UseGetPresenceByUserIdResult }), if FFlagUserListCanonicalCtaAnalyticsModule then p1.index else nil)
	
	if FFlagUserListSurfaceExtensions or FFlagUserRowCtaAnalytics then
		return ComposeCtaRowModule(p1, p1.ctaConfig, UseGetPresenceByUserIdResult, UseCtaForRowModuleResult)
	end
	local CtaConfig = p1.ctaConfig
	local HasPrimaryCtaMinWidth: boolean = CtaConfig ~= nil and (CtaConfig.showLoadingPlaceholder ~= false and CtaConfig.primaryCtaMinWidth ~= nil)
	local Data = if UseCtaForRowModuleResult.isLoading and HasPrimaryCtaMinWidth and CtaConfig then {
		minWidth = CtaConfig.primaryCtaMinWidth,
		maxWidth = CtaConfig.primaryCtaMaxWidth
	} else nil
	local RenderRowFunction = p1.renderRow
	
	if RenderRowFunction then
		local CreateRowFunction = p1.createRow
		
		return RenderRowFunction(function(Tbl)
			-- upvalues: UseGetPresenceByUserIdResult (copy), FFlagUserListSurfacePresenceWins (upval), UseCtaForRowModuleResult (copy), Data (copy), CreateRowFunction (copy)
			local Copy = table.clone(Tbl)
			Copy.presence = if UseGetPresenceByUserIdResult then UseGetPresenceByUserIdResult.userPresenceType else nil
			
			if FFlagUserListSurfacePresenceWins and Tbl.presence ~= nil then
				Copy.presence = Tbl.presence
			end
			Copy.primaryCta = UseCtaForRowModuleResult.primaryCta
			Copy.secondaryCta = UseCtaForRowModuleResult.secondaryCta
			Copy.ctaLoading = Data
			
			return CreateRowFunction(Copy)
		end, p1.entity, p1.index or 0)
	else
		return p1.createRow({
			presence = if UseGetPresenceByUserIdResult then UseGetPresenceByUserIdResult.userPresenceType else nil,
			primaryCta = UseCtaForRowModuleResult.primaryCta,
			secondaryCta = UseCtaForRowModuleResult.secondaryCta,
			ctaLoading = Data
		})
	end
end)