local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local _ = require(Foundation.Enums.TransientTier)
local _ = require(script.Parent.createSpatialManager)
local _ = require(script.Parent.resolveTransient)
local Frozen = table.freeze({})
local Frozen1 = table.freeze({})

return {
	ManagerContext = ReactModule.createContext(nil),
	OwnerContext = ReactModule.createContext(Frozen),
	TetheredTierContext = ReactModule.createContext(Frozen1),
	NO_OWNER = Frozen,
	NO_TIER_OVERRIDE = Frozen1
}