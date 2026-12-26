-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.3ms ]]

local Parent = script:FindFirstAncestor("SplitPane").Parent
local SharedFlagsModule = require(Parent.SharedFlags)
local AppSplitViewModule = require(Parent.AppSplitView)
local SplitPaneSlot = AppSplitViewModule.Enums.SplitPaneSlot
local FFlagSplitPaneExperimentVariants = SharedFlagsModule.FFlagSplitPaneExperimentVariants
local FFlagSplitPaneVariantDefaultCollapsed = SharedFlagsModule.FFlagSplitPaneVariantDefaultCollapsed
local FFlagSplitPaneVariantAvatarOnHomeOnly = SharedFlagsModule.FFlagSplitPaneVariantAvatarOnHomeOnly
local FFlagSplitPaneVariantCollapsedAutoOpen = SharedFlagsModule.FFlagSplitPaneVariantCollapsedAutoOpen
local FFlagSplitPaneAvatarOnlyAlwaysExpanded = SharedFlagsModule.FFlagSplitPaneAvatarOnlyAlwaysExpanded
local DefaultOpenInfo = {
	name = "DefaultOpen",
	defaultOpen = true,
	autoExpandOnSupportOpen = true,
	avatarOnHome = true,
	supportSlotEligible = true,
	profileSupportSlotEligibleWhenCollapsed = true,
	educationModal = true
}
local DefaultCollapsedInfo = {
	name = "DefaultCollapsed",
	defaultOpen = false,
	autoExpandOnSupportOpen = false,
	avatarOnHome = true,
	supportSlotEligible = true,
	profileSupportSlotEligibleWhenCollapsed = false,
	educationModal = true
}
local AvatarOnHomeOnlyInfo = {
	name = "AvatarOnHomeOnly",
	defaultOpen = true,
	autoExpandOnSupportOpen = true,
	avatarOnHome = true,
	supportSlotEligible = false,
	profileSupportSlotEligibleWhenCollapsed = true,
	educationModal = true
}
local CollapsedAutoOpenInfo = {
	name = "CollapsedAutoOpen",
	defaultOpen = false,
	autoExpandOnSupportOpen = true,
	avatarOnHome = false,
	supportSlotEligible = true,
	profileSupportSlotEligibleWhenCollapsed = true,
	educationModal = false
}
local Flag = false
local DefaultOpenInfo1 = DefaultOpenInfo

local function resolveVariant()
	-- upvalues: DefaultOpenInfo (copy), FFlagSplitPaneVariantCollapsedAutoOpen (copy), CollapsedAutoOpenInfo (copy), FFlagSplitPaneVariantAvatarOnHomeOnly (copy), AvatarOnHomeOnlyInfo (copy), FFlagSplitPaneVariantDefaultCollapsed (copy), DefaultCollapsedInfo (copy), Flag (ref), DefaultOpenInfo1 (ref)
	local CollapsedAutoOpenInfo1 = if FFlagSplitPaneVariantCollapsedAutoOpen then CollapsedAutoOpenInfo elseif FFlagSplitPaneVariantAvatarOnHomeOnly then AvatarOnHomeOnlyInfo elseif FFlagSplitPaneVariantDefaultCollapsed then DefaultCollapsedInfo else DefaultOpenInfo
	Flag = true
	DefaultOpenInfo1 = CollapsedAutoOpenInfo1
	
	return CollapsedAutoOpenInfo1
end

return {
	getVariantConfig = function()
		-- upvalues: Flag (ref), DefaultOpenInfo (copy), FFlagSplitPaneVariantCollapsedAutoOpen (copy), CollapsedAutoOpenInfo (copy), FFlagSplitPaneVariantAvatarOnHomeOnly (copy), AvatarOnHomeOnlyInfo (copy), FFlagSplitPaneVariantDefaultCollapsed (copy), DefaultCollapsedInfo (copy), DefaultOpenInfo1 (ref)
		if not Flag then
			Flag = true
			DefaultOpenInfo1 = if FFlagSplitPaneVariantCollapsedAutoOpen then CollapsedAutoOpenInfo elseif FFlagSplitPaneVariantAvatarOnHomeOnly then AvatarOnHomeOnlyInfo elseif FFlagSplitPaneVariantDefaultCollapsed then DefaultCollapsedInfo else DefaultOpenInfo
		end
		return DefaultOpenInfo1
	end,
	isPaneCollapsedByDefault = function(): boolean
		-- upvalues: Flag (ref), DefaultOpenInfo (copy), FFlagSplitPaneVariantCollapsedAutoOpen (copy), CollapsedAutoOpenInfo (copy), FFlagSplitPaneVariantAvatarOnHomeOnly (copy), AvatarOnHomeOnlyInfo (copy), FFlagSplitPaneVariantDefaultCollapsed (copy), DefaultCollapsedInfo (copy), DefaultOpenInfo1 (ref)
		if not Flag then
			Flag = true
			DefaultOpenInfo1 = if FFlagSplitPaneVariantCollapsedAutoOpen then CollapsedAutoOpenInfo elseif FFlagSplitPaneVariantAvatarOnHomeOnly then AvatarOnHomeOnlyInfo elseif FFlagSplitPaneVariantDefaultCollapsed then DefaultCollapsedInfo else DefaultOpenInfo
		end
		return not DefaultOpenInfo1.defaultOpen
	end,
	shouldAutoExpandOnSupportOpen = function()
		-- upvalues: Flag (ref), DefaultOpenInfo (copy), FFlagSplitPaneVariantCollapsedAutoOpen (copy), CollapsedAutoOpenInfo (copy), FFlagSplitPaneVariantAvatarOnHomeOnly (copy), AvatarOnHomeOnlyInfo (copy), FFlagSplitPaneVariantDefaultCollapsed (copy), DefaultCollapsedInfo (copy), DefaultOpenInfo1 (ref)
		if not Flag then
			Flag = true
			DefaultOpenInfo1 = if FFlagSplitPaneVariantCollapsedAutoOpen then CollapsedAutoOpenInfo elseif FFlagSplitPaneVariantAvatarOnHomeOnly then AvatarOnHomeOnlyInfo elseif FFlagSplitPaneVariantDefaultCollapsed then DefaultCollapsedInfo else DefaultOpenInfo
		end
		return DefaultOpenInfo1.autoExpandOnSupportOpen
	end,
	isSupportPaneAlwaysExpanded = function(): boolean
		-- upvalues: Flag (ref), DefaultOpenInfo (copy), FFlagSplitPaneVariantCollapsedAutoOpen (copy), CollapsedAutoOpenInfo (copy), FFlagSplitPaneVariantAvatarOnHomeOnly (copy), AvatarOnHomeOnlyInfo (copy), FFlagSplitPaneVariantDefaultCollapsed (copy), DefaultCollapsedInfo (copy), DefaultOpenInfo1 (ref)
		if not Flag then
			Flag = true
			DefaultOpenInfo1 = if FFlagSplitPaneVariantCollapsedAutoOpen then CollapsedAutoOpenInfo elseif FFlagSplitPaneVariantAvatarOnHomeOnly then AvatarOnHomeOnlyInfo elseif FFlagSplitPaneVariantDefaultCollapsed then DefaultCollapsedInfo else DefaultOpenInfo
		end
		return not DefaultOpenInfo1.supportSlotEligible
	end,
	shouldCollapseOnSupportClose = function(): boolean
		-- upvalues: Flag (ref), DefaultOpenInfo (copy), FFlagSplitPaneVariantCollapsedAutoOpen (copy), CollapsedAutoOpenInfo (copy), FFlagSplitPaneVariantAvatarOnHomeOnly (copy), AvatarOnHomeOnlyInfo (copy), FFlagSplitPaneVariantDefaultCollapsed (copy), DefaultCollapsedInfo (copy), DefaultOpenInfo1 (ref)
		if not Flag then
			Flag = true
			DefaultOpenInfo1 = if FFlagSplitPaneVariantCollapsedAutoOpen then CollapsedAutoOpenInfo elseif FFlagSplitPaneVariantAvatarOnHomeOnly then AvatarOnHomeOnlyInfo elseif FFlagSplitPaneVariantDefaultCollapsed then DefaultCollapsedInfo else DefaultOpenInfo
		end
		return not DefaultOpenInfo1.avatarOnHome
	end,
	shouldShowAvatarOnHome = function()
		-- upvalues: Flag (ref), DefaultOpenInfo (copy), FFlagSplitPaneVariantCollapsedAutoOpen (copy), CollapsedAutoOpenInfo (copy), FFlagSplitPaneVariantAvatarOnHomeOnly (copy), AvatarOnHomeOnlyInfo (copy), FFlagSplitPaneVariantDefaultCollapsed (copy), DefaultCollapsedInfo (copy), DefaultOpenInfo1 (ref)
		if not Flag then
			Flag = true
			DefaultOpenInfo1 = if FFlagSplitPaneVariantCollapsedAutoOpen then CollapsedAutoOpenInfo elseif FFlagSplitPaneVariantAvatarOnHomeOnly then AvatarOnHomeOnlyInfo elseif FFlagSplitPaneVariantDefaultCollapsed then DefaultCollapsedInfo else DefaultOpenInfo
		end
		return DefaultOpenInfo1.avatarOnHome
	end,
	isEducationModalEnabled = function()
		-- upvalues: Flag (ref), DefaultOpenInfo (copy), FFlagSplitPaneVariantCollapsedAutoOpen (copy), CollapsedAutoOpenInfo (copy), FFlagSplitPaneVariantAvatarOnHomeOnly (copy), AvatarOnHomeOnlyInfo (copy), FFlagSplitPaneVariantDefaultCollapsed (copy), DefaultCollapsedInfo (copy), DefaultOpenInfo1 (ref)
		if not Flag then
			Flag = true
			DefaultOpenInfo1 = if FFlagSplitPaneVariantCollapsedAutoOpen then CollapsedAutoOpenInfo elseif FFlagSplitPaneVariantAvatarOnHomeOnly then AvatarOnHomeOnlyInfo elseif FFlagSplitPaneVariantDefaultCollapsed then DefaultCollapsedInfo else DefaultOpenInfo
		end
		return DefaultOpenInfo1.educationModal
	end,
	getGameDetailsSplitPaneEligibility = function()
		-- upvalues: FFlagSplitPaneExperimentVariants (copy), Flag (ref), DefaultOpenInfo (copy), FFlagSplitPaneVariantCollapsedAutoOpen (copy), CollapsedAutoOpenInfo (copy), FFlagSplitPaneVariantAvatarOnHomeOnly (copy), AvatarOnHomeOnlyInfo (copy), FFlagSplitPaneVariantDefaultCollapsed (copy), DefaultCollapsedInfo (copy), DefaultOpenInfo1 (ref), SplitPaneSlot (copy)
		if FFlagSplitPaneExperimentVariants then
			if not Flag then
				Flag = true
				DefaultOpenInfo1 = if FFlagSplitPaneVariantCollapsedAutoOpen then CollapsedAutoOpenInfo elseif FFlagSplitPaneVariantAvatarOnHomeOnly then AvatarOnHomeOnlyInfo elseif FFlagSplitPaneVariantDefaultCollapsed then DefaultCollapsedInfo else DefaultOpenInfo
			end
			if not DefaultOpenInfo1.supportSlotEligible then
				return nil
			end
		end
		return SplitPaneSlot.Support
	end,
	getProfileSplitPaneEligibility = function(Collapsed)
		-- upvalues: FFlagSplitPaneExperimentVariants (copy), Flag (ref), DefaultOpenInfo (copy), FFlagSplitPaneVariantCollapsedAutoOpen (copy), CollapsedAutoOpenInfo (copy), FFlagSplitPaneVariantAvatarOnHomeOnly (copy), AvatarOnHomeOnlyInfo (copy), FFlagSplitPaneVariantDefaultCollapsed (copy), DefaultCollapsedInfo (copy), DefaultOpenInfo1 (ref), AppSplitViewModule (copy), SplitPaneSlot (copy)
		if FFlagSplitPaneExperimentVariants then
			if not Flag then
				Flag = true
				DefaultOpenInfo1 = if FFlagSplitPaneVariantCollapsedAutoOpen then CollapsedAutoOpenInfo elseif FFlagSplitPaneVariantAvatarOnHomeOnly then AvatarOnHomeOnlyInfo elseif FFlagSplitPaneVariantDefaultCollapsed then DefaultCollapsedInfo else DefaultOpenInfo
			end
			local DefaultOpenInfo2 = DefaultOpenInfo1
			
			if not DefaultOpenInfo2.supportSlotEligible then
				return nil
			elseif Collapsed == AppSplitViewModule.Enums.SupportPaneMode.Collapsed and not DefaultOpenInfo2.profileSupportSlotEligibleWhenCollapsed then
				return nil
			end
		end
		return SplitPaneSlot.Support
	end,
	getProfileRoutePresentation = function(Collapsed)
		-- upvalues: FFlagSplitPaneExperimentVariants (copy), SplitPaneSlot (copy), Flag (ref), DefaultOpenInfo (copy), FFlagSplitPaneVariantCollapsedAutoOpen (copy), CollapsedAutoOpenInfo (copy), FFlagSplitPaneVariantAvatarOnHomeOnly (copy), AvatarOnHomeOnlyInfo (copy), FFlagSplitPaneVariantDefaultCollapsed (copy), DefaultCollapsedInfo (copy), DefaultOpenInfo1 (ref), AppSplitViewModule (copy)
		if not FFlagSplitPaneExperimentVariants then
			return {
				rendersAboveSplitPane = false,
				splitPaneEligibility = if Collapsed == nil then nil else SplitPaneSlot.Support,
				rendersOverlay = Collapsed == nil
			}
		end
		local Support = nil
		if Collapsed == nil then
			Support = nil
		else
			local Flag1 = false
			
			if FFlagSplitPaneExperimentVariants then
				if not Flag then
					Flag = true
					DefaultOpenInfo1 = if FFlagSplitPaneVariantCollapsedAutoOpen then CollapsedAutoOpenInfo elseif FFlagSplitPaneVariantAvatarOnHomeOnly then AvatarOnHomeOnlyInfo elseif FFlagSplitPaneVariantDefaultCollapsed then DefaultCollapsedInfo else DefaultOpenInfo
				end
				local DefaultOpenInfo2 = DefaultOpenInfo1
				
				if DefaultOpenInfo2.supportSlotEligible then
					if Collapsed == AppSplitViewModule.Enums.SupportPaneMode.Collapsed and not DefaultOpenInfo2.profileSupportSlotEligibleWhenCollapsed then
						Support = nil
					else
						Flag1 = true
					end
				else
					Support = nil
				end
			else
				Flag1 = true
			end
			if Flag1 then
				Support = SplitPaneSlot.Support
			end
		end
		local HasSupport = Support ~= nil
		local NoHasSupport = not HasSupport
		
		if NoHasSupport then
			NoHasSupport = true
			
			if Collapsed ~= nil then
				if not Flag then
					Flag = true
					DefaultOpenInfo1 = if FFlagSplitPaneVariantCollapsedAutoOpen then CollapsedAutoOpenInfo elseif FFlagSplitPaneVariantAvatarOnHomeOnly then AvatarOnHomeOnlyInfo elseif FFlagSplitPaneVariantDefaultCollapsed then DefaultCollapsedInfo else DefaultOpenInfo
				end
				NoHasSupport = not DefaultOpenInfo1.defaultOpen
				
				if NoHasSupport then
					if not Flag then
						Flag = true
						DefaultOpenInfo1 = if FFlagSplitPaneVariantCollapsedAutoOpen then CollapsedAutoOpenInfo elseif FFlagSplitPaneVariantAvatarOnHomeOnly then AvatarOnHomeOnlyInfo elseif FFlagSplitPaneVariantDefaultCollapsed then DefaultCollapsedInfo else DefaultOpenInfo
					end
					NoHasSupport = not DefaultOpenInfo1.autoExpandOnSupportOpen
				end
			end
		end
		return {
			splitPaneEligibility = Support,
			rendersOverlay = NoHasSupport,
			rendersAboveSplitPane = not HasSupport and not NoHasSupport
		}
	end,
	getExperienceDetailSplitPaneEligibility = function()
		-- upvalues: FFlagSplitPaneExperimentVariants (copy), FFlagSplitPaneAvatarOnlyAlwaysExpanded (copy), Flag (ref), DefaultOpenInfo (copy), FFlagSplitPaneVariantCollapsedAutoOpen (copy), CollapsedAutoOpenInfo (copy), FFlagSplitPaneVariantAvatarOnHomeOnly (copy), AvatarOnHomeOnlyInfo (copy), FFlagSplitPaneVariantDefaultCollapsed (copy), DefaultCollapsedInfo (copy), DefaultOpenInfo1 (ref), SplitPaneSlot (copy)
		if FFlagSplitPaneExperimentVariants and not FFlagSplitPaneAvatarOnlyAlwaysExpanded then
			if not Flag then
				Flag = true
				DefaultOpenInfo1 = if FFlagSplitPaneVariantCollapsedAutoOpen then CollapsedAutoOpenInfo elseif FFlagSplitPaneVariantAvatarOnHomeOnly then AvatarOnHomeOnlyInfo elseif FFlagSplitPaneVariantDefaultCollapsed then DefaultCollapsedInfo else DefaultOpenInfo
			end
			if not DefaultOpenInfo1.supportSlotEligible then
				return nil
			end
		end
		return SplitPaneSlot.Support
	end,
	getDevStoreSeeAllSplitPaneEligibility = function()
		-- upvalues: FFlagSplitPaneExperimentVariants (copy), Flag (ref), DefaultOpenInfo (copy), FFlagSplitPaneVariantCollapsedAutoOpen (copy), CollapsedAutoOpenInfo (copy), FFlagSplitPaneVariantAvatarOnHomeOnly (copy), AvatarOnHomeOnlyInfo (copy), FFlagSplitPaneVariantDefaultCollapsed (copy), DefaultCollapsedInfo (copy), DefaultOpenInfo1 (ref), SplitPaneSlot (copy)
		if FFlagSplitPaneExperimentVariants then
			if not Flag then
				Flag = true
				DefaultOpenInfo1 = if FFlagSplitPaneVariantCollapsedAutoOpen then CollapsedAutoOpenInfo elseif FFlagSplitPaneVariantAvatarOnHomeOnly then AvatarOnHomeOnlyInfo elseif FFlagSplitPaneVariantDefaultCollapsed then DefaultCollapsedInfo else DefaultOpenInfo
			end
			if not DefaultOpenInfo1.supportSlotEligible then
				return nil
			end
		end
		return SplitPaneSlot.Support
	end,
	getBadgesSeeAllSplitPaneEligibility = function()
		-- upvalues: FFlagSplitPaneExperimentVariants (copy), Flag (ref), DefaultOpenInfo (copy), FFlagSplitPaneVariantCollapsedAutoOpen (copy), CollapsedAutoOpenInfo (copy), FFlagSplitPaneVariantAvatarOnHomeOnly (copy), AvatarOnHomeOnlyInfo (copy), FFlagSplitPaneVariantDefaultCollapsed (copy), DefaultCollapsedInfo (copy), DefaultOpenInfo1 (ref), SplitPaneSlot (copy)
		if FFlagSplitPaneExperimentVariants then
			if not Flag then
				Flag = true
				DefaultOpenInfo1 = if FFlagSplitPaneVariantCollapsedAutoOpen then CollapsedAutoOpenInfo elseif FFlagSplitPaneVariantAvatarOnHomeOnly then AvatarOnHomeOnlyInfo elseif FFlagSplitPaneVariantDefaultCollapsed then DefaultCollapsedInfo else DefaultOpenInfo
			end
			if not DefaultOpenInfo1.supportSlotEligible then
				return nil
			end
		end
		return SplitPaneSlot.Support
	end,
	getLeaderboardSeeAllSplitPaneEligibility = function()
		-- upvalues: FFlagSplitPaneExperimentVariants (copy), Flag (ref), DefaultOpenInfo (copy), FFlagSplitPaneVariantCollapsedAutoOpen (copy), CollapsedAutoOpenInfo (copy), FFlagSplitPaneVariantAvatarOnHomeOnly (copy), AvatarOnHomeOnlyInfo (copy), FFlagSplitPaneVariantDefaultCollapsed (copy), DefaultCollapsedInfo (copy), DefaultOpenInfo1 (ref), SplitPaneSlot (copy)
		if FFlagSplitPaneExperimentVariants then
			if not Flag then
				Flag = true
				DefaultOpenInfo1 = if FFlagSplitPaneVariantCollapsedAutoOpen then CollapsedAutoOpenInfo elseif FFlagSplitPaneVariantAvatarOnHomeOnly then AvatarOnHomeOnlyInfo elseif FFlagSplitPaneVariantDefaultCollapsed then DefaultCollapsedInfo else DefaultOpenInfo
			end
			if not DefaultOpenInfo1.supportSlotEligible then
				return nil
			end
		end
		return SplitPaneSlot.Support
	end,
	variantConfigs = {
		DefaultOpenInfo,
		DefaultCollapsedInfo,
		AvatarOnHomeOnlyInfo,
		CollapsedAutoOpenInfo
	}
}