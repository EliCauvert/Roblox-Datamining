-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Parent = script.Parent.Parent.Parent
local ReactGlobalsModule = require(Parent.ReactGlobals)
local _ = require(Parent.Shared)
local _ = require(script.Parent["ReactRobloxHostTypes.roblox"])
local ReactRobloxRootModule = require(script.Parent.ReactRobloxRoot)
local CreateRoot = ReactRobloxRootModule.createRoot
local CreateBlockingRoot = ReactRobloxRootModule.createBlockingRoot
local CreateLegacyRoot = ReactRobloxRootModule.createLegacyRoot
local IsValidContainerFunction = ReactRobloxRootModule.isValidContainer
local ReactReconcilerRobloxModule = require(script.Parent.Parent["ReactReconciler.roblox"])
local BatchedUpdates = ReactReconcilerRobloxModule.batchedUpdates
local FlushSync = ReactReconcilerRobloxModule.flushSync
local InjectIntoDevToolsFunction = ReactReconcilerRobloxModule.injectIntoDevTools
local FlushPassiveEffects = ReactReconcilerRobloxModule.flushPassiveEffects
local IsThisRendererActing = ReactReconcilerRobloxModule.IsThisRendererActing
local CreatePortalFunction = ReactReconcilerRobloxModule.createPortal
local ReactVersion = require(Parent.Shared).ReactVersion
local InvariantFunction = require(Parent.Shared).invariant
local EnableNewReconciler = require(Parent.Shared).ReactFeatureFlags.enableNewReconciler
local ReactRobloxComponentTreeModule = require(script.Parent.ReactRobloxComponentTree)
local GetClosestInstanceFromNode = ReactRobloxComponentTreeModule.getClosestInstanceFromNode
local Module = {
	createPortal = function(p1, p2, p3)
		-- upvalues: InvariantFunction (copy), IsValidContainerFunction (copy), CreatePortalFunction (copy)
		InvariantFunction(IsValidContainerFunction(p2), "Target container is not a Roblox Instance.")
		
		return CreatePortalFunction(p1, p2, nil, p3)
	end,
	unstable_batchedUpdates = BatchedUpdates,
	flushSync = FlushSync,
	__SECRET_INTERNALS_DO_NOT_USE_OR_YOU_WILL_BE_FIRED = {
		Events = {
			getInstanceFromNode = ReactRobloxComponentTreeModule.getInstanceFromNode,
			getNodeFromInstance = ReactRobloxComponentTreeModule.getNodeFromInstance,
			getFiberCurrentPropsFromNode = ReactRobloxComponentTreeModule.getFiberCurrentPropsFromNode,
			flushPassiveEffects = FlushPassiveEffects,
			IsThisRendererActing = IsThisRendererActing
		}
	},
	version = ReactVersion,
	createRoot = CreateRoot,
	createBlockingRoot = CreateBlockingRoot,
	createLegacyRoot = CreateLegacyRoot,
	Event = require(Parent.Shared).Event,
	Change = require(Parent.Shared).Change,
	Tag = require(Parent.Shared).Tag,
	unstable_isNewReconciler = EnableNewReconciler,
	act = function(_)
		error("ReactRoblox.act is only available in testing environments, not production. Enable the `__ROACT_17_MOCK_SCHEDULER__` global in your test configuration in order to use `act`.")
	end
}

if ReactGlobalsModule.__ROACT_17_MOCK_SCHEDULER__ then
	Module.act = ReactReconcilerRobloxModule.act
end
local _ = InjectIntoDevToolsFunction({
	rendererPackageName = "ReactRoblox",
	findFiberByHostInstance = GetClosestInstanceFromNode,
	bundleType = if ReactGlobalsModule.__DEV__ then 1 else 0,
	version = ReactVersion
})
local _ = ReactGlobalsModule.__DEV__
Module.robloxReactProfiling = ReactReconcilerRobloxModule.robloxReactProfiling
Module.schedulingProfiler = ReactReconcilerRobloxModule.schedulingProfiler

return Module