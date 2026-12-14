local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local SpatialContextsModule = require(script.Parent.SpatialContexts)
local _ = require(Foundation.Enums.TransientTier)
local ResolveTransientModule = require(script.Parent.resolveTransient)
local SpatialSpecModule = require(script.Parent.spatialSpec)

return function(p1)
	-- upvalues: ReactModule (copy), SpatialContextsModule (copy), SpatialSpecModule (copy), ResolveTransientModule (copy)
	local UseContextResult = ReactModule.useContext(SpatialContextsModule.ManagerContext)
	
	if UseContextResult == nil then
		error("useTransientSlot must be used under <SpatialProvider>")
	end
	local Owner = ReactModule.useContext(SpatialContextsModule.OwnerContext).owner
	local Tier = ReactModule.useContext(SpatialContextsModule.TetheredTierContext).tier
	local IsTethered = SpatialSpecModule.isTethered(p1.tier)
	local Tier1 = if IsTethered and Tier ~= nil then Tier else p1.tier
	local IsIsActive = p1.isActive ~= false
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseContextResult (copy)
		return UseContextResult.nextId()
	end, { UseContextResult })
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local PeekSlotResult = if IsTethered then 0 elseif UseStateResult == nil then UseContextResult.peekSlot(Tier1) else UseStateResult
	local Anchor = if IsTethered and Owner == nil then p1.anchor else nil
	local _, UseStateResult2_1 = ReactModule.useState(0)
	local Owner1 = Owner
	
	if Owner1 == nil and Anchor ~= nil then
		Owner1 = UseContextResult.findOwner(Anchor)
	end
	ReactModule.useLayoutEffect(function()
		-- upvalues: Anchor (copy), UseContextResult (copy), Owner1 (ref), UseStateResult2_1 (copy)
		if Anchor == nil then
			return nil
		end
		local SubscribeRootsResult = UseContextResult.subscribeRoots(function()
			-- upvalues: UseContextResult (upval), Anchor (upval), Owner1 (upval), UseStateResult2_1 (upval)
			if UseContextResult.findOwner(Anchor) ~= Owner1 then
				UseStateResult2_1(function(p2: number): number
					return p2 + 1
				end)
			end
		end)
		
		if UseContextResult.findOwner(Anchor) ~= Owner1 then
			UseStateResult2_1(function(p2: number): number
				return p2 + 1
			end)
		end
		return SubscribeRootsResult
	end, { UseContextResult, Anchor, Owner1 })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: ResolveTransientModule (upval), Tier1 (copy), PeekSlotResult (copy), Owner1 (ref)
		return ResolveTransientModule(Tier1, PeekSlotResult, Owner1)
	end, { Tier1, PeekSlotResult, Owner1 })
	ReactModule.useLayoutEffect(function()
		-- upvalues: IsTethered (copy), IsIsActive (copy), UseStateResult2 (copy), UseContextResult (copy), Tier1 (copy), UseMemoResult (copy)
		if IsTethered or not IsIsActive then
			return nil
		else
			UseStateResult2(UseContextResult.claimSlot(Tier1, UseMemoResult))
			
			return function()
				-- upvalues: UseContextResult (upval), UseMemoResult (upval)
				UseContextResult.releaseSlot(UseMemoResult)
			end
		end
	end, {
		UseContextResult,
		Tier1,
		UseMemoResult,
		IsTethered,
		IsIsActive
	})
	local UseStateResult1, UseStateResult2_2 = ReactModule.useState(nil)
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseStateResult1 (copy), UseContextResult (copy), UseMemoResult1 (copy)
		if UseStateResult1 == nil then
			return nil
		else
			UseContextResult.registerRoot(UseStateResult1, UseMemoResult1)
			
			return function()
				-- upvalues: UseContextResult (upval), UseStateResult1 (copy)
				UseContextResult.unregisterRoot(UseStateResult1)
			end
		end
	end, { UseContextResult, UseStateResult1, UseMemoResult1 })
	
	return ReactModule.useMemo(function()
		-- upvalues: UseMemoResult1 (copy), UseStateResult2_2 (copy)
		return {
			zIndex = UseMemoResult1.zIndex,
			owner = UseMemoResult1,
			rootRef = UseStateResult2_2
		}
	end, { UseMemoResult1 })
end