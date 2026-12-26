-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local BehaviorsModule = require(script.Parent.Behaviors)
local _ = require(script.Parent.Corner)
local GeometryModule = require(script.Parent.Geometry)
local _ = require(script.Parent.Stash)

local function freeSpot(Center, p1)
	-- upvalues: GeometryModule (copy)
	return {
		center = Center,
		normalizedPosition = GeometryModule.normalizedCenter(Center, p1)
	}
end

local function cornerSpot(Corner, p1, p2)
	-- upvalues: GeometryModule (copy)
	return {
		center = GeometryModule.cornerTarget(p1, p2, Corner),
		corner = Corner,
		normalizedPosition = GeometryModule.normalizedCornerPosition(Corner)
	}
end

local function cornerFor(p1) --[[ Line: 31 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: GeometryModule (copy)
	return p1.dock.corner or GeometryModule.nearestCorner(p1.center, p1.boundsSize)
end

return {
	[BehaviorsModule.Contained] = {
		animateRelease = false,
		release = function(p1)
			-- upvalues: GeometryModule (copy)
			local ClampCenterResult = GeometryModule.clampCenter(p1.center, p1.boundsSize, p1.windowSize)
			
			return {
				center = ClampCenterResult,
				normalizedPosition = GeometryModule.normalizedCenter(ClampCenterResult, p1.boundsSize)
			}
		end,
		rest = function(p1)
			-- upvalues: GeometryModule (copy)
			local ClampCenterResult = GeometryModule.clampCenter(p1.desiredCenter, p1.boundsSize, p1.windowSize)
			
			return {
				center = ClampCenterResult,
				normalizedPosition = GeometryModule.normalizedCenter(ClampCenterResult, p1.boundsSize)
			}
		end
	},
	[BehaviorsModule.CornerDock] = {
		animateRelease = true,
		release = function(p1)
			-- upvalues: GeometryModule (copy), cornerFor (copy)
			local FixedAxisCornerResult = GeometryModule.fixedAxisCorner(p1.center, p1.boundsSize, p1.windowSize, cornerFor(p1))
			
			return {
				center = GeometryModule.cornerTarget(p1.boundsSize, p1.windowSize, FixedAxisCornerResult),
				corner = FixedAxisCornerResult,
				normalizedPosition = GeometryModule.normalizedCornerPosition(FixedAxisCornerResult)
			}
		end,
		rest = function(p1)
			-- upvalues: GeometryModule (copy), cornerFor (copy)
			local CornerForResult = cornerFor(p1)
			
			return {
				center = GeometryModule.cornerTarget(p1.boundsSize, p1.windowSize, CornerForResult),
				corner = CornerForResult,
				normalizedPosition = GeometryModule.normalizedCornerPosition(CornerForResult)
			}
		end
	}
}