local JestGlobalsModule = require(script:FindFirstAncestor("AppShell").Parent.Dev.JestGlobals)
local PageMotionKindModule = require(script.Parent.pageMotionKind)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Motion = { kind = "lateral" }
local Motion1 = { kind = "sequential", direction = "forward" }
local Motion2 = { kind = "sequential", direction = "backward" }
local Motion3 = { kind = "contextual" }

local function kind(Motion, p1)
	-- upvalues: PageMotionKindModule (copy)
	local P1 = p1 or {}
	
	return PageMotionKindModule({
		motion = Motion,
		isNavigation = P1.isNavigation ~= false,
		isResizing = P1.isResizing == true,
		isReducedMotion = P1.isReducedMotion == true,
		isWideLayout = P1.isWideLayout == true
	})
end

DescribeFunction("pageMotionKind", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), kind (copy), Motion1 (copy), Motion2 (copy), Motion (copy), Motion3 (copy)
	ItFunction("fades a sequential change through the cover without the slide in a wide layout, at either direction", function()
		-- upvalues: ExpectFunction (upval), kind (upval), Motion1 (upval), Motion2 (upval)
		ExpectFunction(kind(Motion1, { isWideLayout = true })).toBe("fade")
		ExpectFunction(kind(Motion2, { isWideLayout = true })).toBe("fade")
		ExpectFunction(kind(Motion1, { isWideLayout = false })).toBe("forward")
		ExpectFunction(kind(Motion2, { isWideLayout = false })).toBe("backward")
	end)
	ItFunction("leaves lateral, contextual and the instant cases unchanged by the layout's width", function()
		-- upvalues: ExpectFunction (upval), kind (upval), Motion (upval), Motion3 (upval), Motion1 (upval)
		ExpectFunction(kind(Motion, { isWideLayout = true })).toBe("fade")
		ExpectFunction(kind(Motion, { isWideLayout = false })).toBe("fade")
		ExpectFunction(kind(Motion3, { isWideLayout = true })).toBe("none")
		ExpectFunction(kind(Motion1, { isWideLayout = true, isReducedMotion = true })).toBe("none")
		ExpectFunction(kind(Motion1, { isWideLayout = true, isResizing = true })).toBe("none")
	end)
	ItFunction("fades lateral changes, slides sequential ones by direction, and leaves contextual ones alone", function()
		-- upvalues: ExpectFunction (upval), kind (upval), Motion (upval), Motion1 (upval), Motion2 (upval), Motion3 (upval)
		ExpectFunction(kind(Motion)).toBe("fade")
		ExpectFunction(kind(Motion1)).toBe("forward")
		ExpectFunction(kind(Motion2)).toBe("backward")
		ExpectFunction(kind(Motion3)).toBe("none")
		ExpectFunction(kind(nil)).toBe("none")
	end)
	ItFunction("is instant under reduced motion, while the viewport resizes, and when no navigation caused the page", function()
		-- upvalues: ExpectFunction (upval), kind (upval), Motion1 (upval)
		ExpectFunction(kind(Motion1, { isReducedMotion = true })).toBe("none")
		ExpectFunction(kind(Motion1, { isResizing = true })).toBe("none")
		ExpectFunction(kind(Motion1, { isNavigation = false })).toBe("none")
	end)
end)