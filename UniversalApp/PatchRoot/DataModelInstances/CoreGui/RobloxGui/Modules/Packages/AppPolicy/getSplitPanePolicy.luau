local HostFlagsModule = require(script:FindFirstAncestor("AppPolicy").Parent.PlatformFlags.hostFlags)

local function _(Name, IsDefaultOpen, ShouldAutoExpandOnSupportOpen, HasSupportSlot)
	return table.freeze({
		name = Name,
		isDefaultOpen = IsDefaultOpen,
		shouldAutoExpandOnSupportOpen = ShouldAutoExpandOnSupportOpen,
		hasSupportSlot = HasSupportSlot
	})
end

local Frozen = table.freeze({
	DefaultOpen = table.freeze({
		name = "DefaultOpen",
		isDefaultOpen = true,
		shouldAutoExpandOnSupportOpen = true,
		hasSupportSlot = true
	}),
	DefaultCollapsed = table.freeze({
		name = "DefaultCollapsed",
		isDefaultOpen = false,
		shouldAutoExpandOnSupportOpen = false,
		hasSupportSlot = true
	}),
	AvatarOnHomeOnly = table.freeze({
		name = "AvatarOnHomeOnly",
		isDefaultOpen = true,
		shouldAutoExpandOnSupportOpen = true,
		hasSupportSlot = false
	}),
	CollapsedAutoOpen = table.freeze({
		name = "CollapsedAutoOpen",
		isDefaultOpen = false,
		shouldAutoExpandOnSupportOpen = true,
		hasSupportSlot = true
	})
})

return function()
	-- upvalues: HostFlagsModule (copy), Frozen (copy)
	local HostFlagsModuleResult = HostFlagsModule()
	local CollapsedAutoOpen = if HostFlagsModuleResult.FFlagSplitPaneVariantCollapsedAutoOpen then Frozen.CollapsedAutoOpen elseif HostFlagsModuleResult.FFlagSplitPaneVariantAvatarOnHomeOnly then Frozen.AvatarOnHomeOnly elseif HostFlagsModuleResult.FFlagSplitPaneVariantDefaultCollapsed then Frozen.DefaultCollapsed else Frozen.DefaultOpen
	
	return table.freeze({
		name = CollapsedAutoOpen.name,
		isDefaultOpen = CollapsedAutoOpen.isDefaultOpen,
		shouldAutoExpandOnSupportOpen = CollapsedAutoOpen.shouldAutoExpandOnSupportOpen,
		isSupportSlotEligible = not HostFlagsModuleResult.FFlagSplitPaneExperimentVariants1 or CollapsedAutoOpen.hasSupportSlot,
		isSupportPaneAlwaysExpanded = not CollapsedAutoOpen.hasSupportSlot
	})
end