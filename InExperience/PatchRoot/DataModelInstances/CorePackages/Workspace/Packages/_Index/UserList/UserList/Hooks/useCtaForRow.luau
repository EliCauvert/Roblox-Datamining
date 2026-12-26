-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.4ms ]]

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local ReactModule = require(Parent.React)
local FFlagUserRowCtaAnalytics = require(Parent.SharedFlags).FFlagUserRowCtaAnalytics
local FoundationModule = require(Parent.Foundation)
local DataHydrationModule = require(Parent.DataHydration)
local RoactUtilsModule = require(Parent.RoactUtils)
local EnumsModule = require(UserList.Common.Enums)
local UseDispatchFunction = RoactUtilsModule.Hooks.RoactRodux.useDispatch
local UseLocalUserIdFunction = require(Parent.RobloxAppHooks).useLocalUserId
local NavigateDownFunction = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local FFlagUserListCtaAnalyticsEnabled = require(Parent.SharedFlags).FFlagUserListCtaAnalyticsEnabled
local FFlagGameJoinCardSourceAttribution = require(Parent.SharedFlags).FFlagGameJoinCardSourceAttribution
local FFlagUserListSurfaceExtensions = require(Parent.SharedFlags).FFlagUserListSurfaceExtensions
local FFlagUserListCanonicalCtaAnalyticsModule = require(UserList.Flags.FFlagUserListCanonicalCtaAnalytics)
local FFlagUserListViewCtaAnalyticsModule = require(UserList.Flags.FFlagUserListViewCtaAnalytics)
local FFlagUserListRowViewCtaModule = require(UserList.Flags.FFlagUserListRowViewCta)
local MapClientActionsToRowCtaModule = if FFlagUserListRowViewCtaModule then require(UserList.Cta.mapClientActionsToRowCta) else nil
local ReportCtaActivatedModule = require(UserList.Analytics.reportCtaActivated)
local ReportViewCtaModule = require(UserList.Analytics.reportViewCta)
local NavigationCommands = require(Parent.RobloxAppNavigation).NavigationCommands
local AppPage = require(Parent.RobloxAppEnums).AppPage
local DataStatus = DataHydrationModule.DataStatus
local ButtonTypes = EnumsModule.ButtonTypes
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local MapServerActionsToRowCtaModule = require(UserList.Cta.mapServerActionsToRowCta)
local _ = require(UserList.Common.Types)
local Config = { primaryCta = nil, secondaryCta = nil, isLoading = true }

local function buildJoinCta(Tbl, p1, OnActivated) --[[ Line: 55 | Recovered 1 call inlined by the compiler ]]
	local Copy = table.clone(Tbl)
	Copy.onActivated = OnActivated
	Copy.isDisabled = not p1.isInExperience
	Copy.isLoading = p1.isLoading
	
	return Copy
end

return function(p1, NotReady, p2, Detail, p3, p4, p5)
	-- upvalues: UseDispatchFunction (copy), UseLocalUserIdFunction (copy), ReactModule (copy), AppPage (copy), FFlagGameJoinCardSourceAttribution (copy), FFlagSignalsNavP3Dispatch (copy), NavigationCommands (copy), NavigateDownFunction (copy), EnumsModule (copy), FFlagUserListViewCtaAnalyticsModule (copy), FFlagUserRowCtaAnalytics (copy), ReportViewCtaModule (copy), ButtonTypes (copy), ButtonVariant (copy), FFlagUserListRowViewCtaModule (copy), MapClientActionsToRowCtaModule (copy), FFlagUserListCanonicalCtaAnalyticsModule (copy), DataStatus (copy), Config (copy), MapServerActionsToRowCtaModule (copy), FFlagUserListCtaAnalyticsEnabled (copy), ReportCtaActivatedModule (copy), FFlagUserListSurfaceExtensions (copy), buildJoinCta (copy)
	local UseDispatchResult = UseDispatchFunction()
	local UseLocalUserIdResult = UseLocalUserIdFunction()
	local UseResult = ReactModule.useCallback(function(UserId, p6)
		-- upvalues: AppPage (upval), FFlagGameJoinCardSourceAttribution (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), UseDispatchResult (copy), NavigateDownFunction (upval)
		local Data = {
			name = AppPage.GameJoinCard,
			userId = UserId,
			joinSource = if FFlagGameJoinCardSourceAttribution then p6 else nil
		}
		
		if FFlagSignalsNavP3Dispatch then
			NavigationCommands.down(NavigationCommands.fromLegacyPage(Data))
		else
			UseDispatchResult(NavigateDownFunction(Data))
		end
	end, { UseDispatchResult })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: AppPage (upval), Detail (copy), EnumsModule (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), UseDispatchResult (copy), NavigateDownFunction (upval)
		local Data = {
			name = AppPage.ProfilePlatform,
			detail = Detail,
			extraProps = { profileType = EnumsModule.EntityType.User }
		}
		
		if FFlagSignalsNavP3Dispatch then
			NavigationCommands.down(NavigationCommands.fromLegacyPage(Data))
		else
			UseDispatchResult(NavigateDownFunction(Data))
		end
	end, { UseDispatchResult, Detail })
	
	return ReactModule.useMemo(function()
		-- upvalues: p3 (copy), Detail (copy), UseLocalUserIdResult (copy), UseResult1 (copy), FFlagUserListViewCtaAnalyticsModule (upval), FFlagUserRowCtaAnalytics (upval), ReportViewCtaModule (upval), ButtonTypes (upval), ButtonVariant (upval), FFlagUserListRowViewCtaModule (upval), MapClientActionsToRowCtaModule (upval), p2 (copy), FFlagUserListCanonicalCtaAnalyticsModule (upval), p5 (copy), NotReady (copy), DataStatus (upval), Config (upval), MapServerActionsToRowCtaModule (upval), p1 (copy), p4 (copy), FFlagUserListCtaAnalyticsEnabled (upval), ReportCtaActivatedModule (upval), FFlagUserListSurfaceExtensions (upval), UseResult (copy), FFlagGameJoinCardSourceAttribution (upval), buildJoinCta (upval)
		if p3 and p3.showSelfProfileCta and Detail == UseLocalUserIdResult then
			local OnActivated: () -> () = UseResult1
			
			if FFlagUserListViewCtaAnalyticsModule and not FFlagUserRowCtaAnalytics then
				local Analytics = p3.analytics
				
				OnActivated = function()
					-- upvalues: ReportViewCtaModule (upval), Analytics (copy), UseResult1 (upval)
					ReportViewCtaModule(Analytics)
					UseResult1()
				end
			end
			return {
				secondaryCta = nil,
				isSelfProfileCta = if FFlagUserRowCtaAnalytics then true else nil,
				primaryCta = {
					type = ButtonTypes.View,
					onActivated = OnActivated,
					variant = ButtonVariant.Standard,
					minWidth = p3.primaryCtaMinWidth,
					maxWidth = p3.primaryCtaMaxWidth
				}
			}
		else
			if FFlagUserListRowViewCtaModule then
				local MapClientActionsToRowCtaModuleResult = MapClientActionsToRowCtaModule(p2, Detail, Detail == UseLocalUserIdResult, p3, if FFlagUserListCanonicalCtaAnalyticsModule then p5 else nil)
				
				if MapClientActionsToRowCtaModuleResult ~= nil then
					return MapClientActionsToRowCtaModuleResult
				end
			end
			if NotReady == nil or NotReady == DataStatus.NotReady then
				return Config
			end
			local MapServerActionsToRowCtaModuleResult = MapServerActionsToRowCtaModule(p1, p2, Detail, p3, if FFlagUserListCanonicalCtaAnalyticsModule then p5 else nil)
			local PrimaryCta = MapServerActionsToRowCtaModuleResult.primaryCta
			
			if PrimaryCta and PrimaryCta.type == ButtonTypes.Join and p4 then
				return {
					primaryCta = buildJoinCta(PrimaryCta, p4, function()
						-- upvalues: FFlagUserListCtaAnalyticsEnabled (upval), FFlagUserRowCtaAnalytics (upval), p3 (upval), ButtonTypes (upval), Detail (upval), FFlagUserListCanonicalCtaAnalyticsModule (upval), ReportCtaActivatedModule (upval), p5 (upval), FFlagUserListSurfaceExtensions (upval), UseResult (upval), FFlagGameJoinCardSourceAttribution (upval)
						if FFlagUserListCtaAnalyticsEnabled and not FFlagUserRowCtaAnalytics then
							local OnCtaActivated: (any) -> () = if p3 then p3.onCtaActivated else nil
							
							if OnCtaActivated ~= nil then
								OnCtaActivated({ buttonType = ButtonTypes.Join, userId = Detail })
							end
						end
						local Analytics = if p3 then p3.analytics else nil
						
						if FFlagUserListCanonicalCtaAnalyticsModule and not FFlagUserRowCtaAnalytics then
							ReportCtaActivatedModule(Analytics, ButtonTypes.Join, Detail, p5)
						end
						if FFlagUserListSurfaceExtensions and p3 and p3.join then
							p3.join.onActivated(Detail)
						else
							UseResult(Detail, if FFlagGameJoinCardSourceAttribution then Analytics else nil)
						end
					end),
					secondaryCta = MapServerActionsToRowCtaModuleResult.secondaryCta
				}
			else
				return MapServerActionsToRowCtaModuleResult
			end
		end
	end, {
		p1, NotReady, p2, Detail, p3, p4, UseResult, UseLocalUserIdResult, UseResult1,
		if FFlagUserListCanonicalCtaAnalyticsModule then p5 else nil
	})
end