local Parent = script:FindFirstAncestor("AppPolicy").Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local GetSplitPanePolicyModule = require(script.Parent.getSplitPanePolicy)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)

local function policyWith(List)
	-- upvalues: DefaultHostFlagsModule (copy), Callback (copy), GetSplitPanePolicyModule (copy)
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FFlagSplitPaneVariantCollapsedAutoOpen = false
	DefaultHostFlagsModuleResult.FFlagSplitPaneVariantAvatarOnHomeOnly = false
	DefaultHostFlagsModuleResult.FFlagSplitPaneVariantDefaultCollapsed = false
	DefaultHostFlagsModuleResult.FFlagSplitPaneExperimentVariants1 = false
	
	for i, value in List do
		DefaultHostFlagsModuleResult[i] = value
	end
	Callback({ flags = DefaultHostFlagsModuleResult })
	
	return GetSplitPanePolicyModule()
end

DescribeFunction("getSplitPanePolicy", function()
	-- upvalues: ItFunction (copy), policyWith (copy), ExpectFunction (copy)
	ItFunction("is DefaultOpen with no arm flag on", function()
		-- upvalues: policyWith (upval), ExpectFunction (upval)
		local PolicyWithResult = policyWith({})
		ExpectFunction(PolicyWithResult.name).toBe("DefaultOpen")
		ExpectFunction(PolicyWithResult.isDefaultOpen).toBe(true)
		ExpectFunction(PolicyWithResult.shouldAutoExpandOnSupportOpen).toBe(true)
		ExpectFunction(PolicyWithResult.isSupportSlotEligible).toBe(true)
		ExpectFunction(PolicyWithResult.isSupportPaneAlwaysExpanded).toBe(false)
	end)
	ItFunction("maps DefaultCollapsed to a collapsed pane that does not auto-open", function()
		-- upvalues: policyWith (upval), ExpectFunction (upval)
		local PolicyWithResult = policyWith({ FFlagSplitPaneVariantDefaultCollapsed = true })
		ExpectFunction(PolicyWithResult.name).toBe("DefaultCollapsed")
		ExpectFunction(PolicyWithResult.isDefaultOpen).toBe(false)
		ExpectFunction(PolicyWithResult.shouldAutoExpandOnSupportOpen).toBe(false)
	end)
	ItFunction("maps CollapsedAutoOpen to a collapsed pane that opens on a support route, winning over the other arms", function()
		-- upvalues: policyWith (upval), ExpectFunction (upval)
		local PolicyWithResult = policyWith({
			FFlagSplitPaneVariantCollapsedAutoOpen = true,
			FFlagSplitPaneVariantAvatarOnHomeOnly = true,
			FFlagSplitPaneVariantDefaultCollapsed = true
		})
		ExpectFunction(PolicyWithResult.name).toBe("CollapsedAutoOpen")
		ExpectFunction(PolicyWithResult.isDefaultOpen).toBe(false)
		ExpectFunction(PolicyWithResult.shouldAutoExpandOnSupportOpen).toBe(true)
	end)
	ItFunction("keeps the support slot for AvatarOnHomeOnly until the master flag is on", function()
		-- upvalues: policyWith (upval), ExpectFunction (upval)
		local PolicyWithResult = policyWith({ FFlagSplitPaneVariantAvatarOnHomeOnly = true })
		ExpectFunction(PolicyWithResult.name).toBe("AvatarOnHomeOnly")
		ExpectFunction(PolicyWithResult.isDefaultOpen).toBe(true)
		ExpectFunction(PolicyWithResult.isSupportSlotEligible).toBe(true)
		local PolicyWithResult1 = policyWith({
			FFlagSplitPaneVariantAvatarOnHomeOnly = true,
			FFlagSplitPaneExperimentVariants1 = true
		})
		ExpectFunction(PolicyWithResult1.isSupportSlotEligible).toBe(false)
		ExpectFunction(PolicyWithResult1.isSupportPaneAlwaysExpanded).toBe(true)
		ExpectFunction(policyWith({ FFlagSplitPaneExperimentVariants1 = true }).isSupportSlotEligible).toBe(true)
	end)
	ItFunction("holds the pane expanded for an arm without the support slot, with the master flag off", function()
		-- upvalues: policyWith (upval), ExpectFunction (upval)
		local PolicyWithResult = policyWith({ FFlagSplitPaneVariantAvatarOnHomeOnly = true })
		ExpectFunction(PolicyWithResult.isSupportPaneAlwaysExpanded).toBe(true)
		ExpectFunction(PolicyWithResult.isSupportSlotEligible).toBe(true)
	end)
end)