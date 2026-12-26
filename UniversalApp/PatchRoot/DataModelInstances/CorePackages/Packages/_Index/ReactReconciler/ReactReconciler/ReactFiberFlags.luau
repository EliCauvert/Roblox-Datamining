-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Module = {
	NoFlags = 0,
	PerformedWork = 1,
	Placement = 2,
	Update = 4,
	PlacementAndUpdate = 6,
	Deletion = 8,
	ContentReset = 16,
	Callback = 32,
	DidCapture = 64,
	Ref = 128,
	Snapshot = 256,
	Passive = 512,
	PassiveUnmountPendingDev = 8192,
	Hydrating = 1024,
	HydratingAndUpdate = 1028,
	HostUpdate = 262144,
	LifecycleEffectMask = 932,
	HostEffectMask = 2047,
	Incomplete = 2048,
	ShouldCapture = 4096,
	ForceUpdateForLegacySuspense = 16384,
	PassiveStatic = 32768
}

if require(script.Parent.Parent.Shared).ReactFeatureFlags.enableCommitTraversalTrims then
	Module.BeforeMutationMask = 266
	Module.MutationMask = 263326
else
	Module.BeforeMutationMask = 778
	Module.MutationMask = 1182
end
Module.LayoutMask = 164
Module.PassiveMask = 520
Module.StaticMask = 32768
Module.MountLayoutDev = 65536
Module.MountPassiveDev = 131072

return Module