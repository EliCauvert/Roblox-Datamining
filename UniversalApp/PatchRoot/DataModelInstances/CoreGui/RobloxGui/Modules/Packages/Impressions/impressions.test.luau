local Parent = script:FindFirstAncestor("Impressions").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local CreateViewportBoundsStoreModule = require(script.Parent.createViewportBoundsStore)
local DetectorGeometryModule = require(script.Parent.detectorGeometry)
local Callback = FakeRuntimeHostsModule(AfterEach)
local ViewPortBounds = { min = Vector2.new(0, 100), max = Vector2.new(1000, 900) }

local function _(X, Y, X1, Y1)
	return {
		AbsolutePosition = Vector2.new(X, Y),
		AbsoluteSize = Vector2.new(X1, Y1)
	}
end

DescribeFunction("tag detector visibility", function()
	-- upvalues: ViewPortBounds (copy), BeforeEachFunction (copy), Callback (copy), ItFunction (copy), ExpectFunction (copy), DetectorGeometryModule (copy)
	local config = { viewFillPercent = 0.25, viewPortBounds = ViewPortBounds }
	BeforeEachFunction(function()
		-- upvalues: Callback (upval)
		Callback()
	end)
	ItFunction("counts an item whose midpoint is inside, and not one only partly inside", function()
		-- upvalues: ExpectFunction (upval), DetectorGeometryModule (upval), config (copy)
		ExpectFunction(DetectorGeometryModule.isInstanceVisible({
			AbsolutePosition = Vector2.new(100, 800),
			AbsoluteSize = Vector2.new(100, 150)
		}, config)).toBe(true)
		ExpectFunction(DetectorGeometryModule.isInstanceVisible({
			AbsolutePosition = Vector2.new(100, 860),
			AbsoluteSize = Vector2.new(100, 150)
		}, config)).toBe(false)
		ExpectFunction(DetectorGeometryModule.isInstanceVisible({
			AbsolutePosition = Vector2.new(100, 950),
			AbsoluteSize = Vector2.new(100, 100)
		}, config)).toBe(false)
	end)
	ItFunction("counts a large item whose midpoint is off screen when it fills 25% along the other axis", function()
		-- upvalues: ExpectFunction (upval), DetectorGeometryModule (upval), config (copy), ViewPortBounds (upval)
		ExpectFunction(DetectorGeometryModule.isInstanceVisible({
			AbsolutePosition = Vector2.new(400, 600),
			AbsoluteSize = Vector2.new(100, 2000)
		}, config)).toBe(true)
		ExpectFunction(DetectorGeometryModule.isInstanceVisible({
			AbsolutePosition = Vector2.new(400, 750),
			AbsoluteSize = Vector2.new(100, 2000)
		}, config)).toBe(false)
		ExpectFunction(DetectorGeometryModule.isInstanceVisible({
			AbsolutePosition = Vector2.new(400, 750),
			AbsoluteSize = Vector2.new(100, 2000)
		}, {
			viewFillPercent = 0.25,
			viewPortBounds = ViewPortBounds,
			viewPortFillBounds = { min = Vector2.zero, max = Vector2.new(1000, 400) }
		})).toBe(true)
	end)
	ItFunction("follows lua-apps at the edges and in the fill branches", function()
		-- upvalues: ExpectFunction (upval), DetectorGeometryModule (upval), config (copy)
		ExpectFunction(DetectorGeometryModule.isInstanceVisible({
			AbsolutePosition = Vector2.new(100, 900),
			AbsoluteSize = Vector2.new(100, 100)
		}, config)).toBe(false)
		ExpectFunction(DetectorGeometryModule.isInstanceVisible({
			AbsolutePosition = Vector2.new(100, 850),
			AbsoluteSize = Vector2.new(100, 100)
		}, config)).toBe(false)
		ExpectFunction(DetectorGeometryModule.isInstanceVisible({
			AbsolutePosition = Vector2.new(750, 300),
			AbsoluteSize = Vector2.new(2000, 100)
		}, config)).toBe(true)
		ExpectFunction(DetectorGeometryModule.isInstanceVisible({
			AbsolutePosition = Vector2.new(751, 300),
			AbsoluteSize = Vector2.new(2000, 100)
		}, config)).toBe(false)
		ExpectFunction(DetectorGeometryModule.isInstanceVisible({
			AbsolutePosition = Vector2.new(700, 600),
			AbsoluteSize = Vector2.new(2000, 2000)
		}, config)).toBe(true)
		ExpectFunction(DetectorGeometryModule.isInstanceVisible({
			AbsolutePosition = Vector2.new(800, 600),
			AbsoluteSize = Vector2.new(2000, 2000)
		}, config)).toBe(false)
	end)
	ItFunction("skips zero sizes only when asked", function()
		-- upvalues: ViewPortBounds (upval), ExpectFunction (upval), DetectorGeometryModule (upval), config (copy)
		local config1 = {
			viewFillPercent = 0.25,
			shouldSkipZeroSizes = true,
			viewPortBounds = ViewPortBounds
		}
		ExpectFunction(DetectorGeometryModule.isInstanceVisible({
			AbsolutePosition = Vector2.new(100, 300),
			AbsoluteSize = Vector2.new(10, 0)
		}, config)).toBe(true)
		ExpectFunction(DetectorGeometryModule.isInstanceVisible({
			AbsolutePosition = Vector2.new(100, 300),
			AbsoluteSize = Vector2.new(10, 0)
		}, config1)).toBe(false)
	end)
end)
DescribeFunction("screen bounds", function()
	-- upvalues: ItFunction (copy), Callback (copy), SignalsModule (copy), CreateViewportBoundsStoreModule (copy), ExpectFunction (copy)
	ItFunction("ignores content bounds size changes under the threshold", function()
		-- upvalues: Callback (upval), SignalsModule (upval), CreateViewportBoundsStoreModule (upval), ExpectFunction (upval)
		Callback()
		local Signal, Signal2 = SignalsModule.createSignal({ min = Vector2.new(0, 100), max = Vector2.new(1000, 960) })
		local ViewportBoundsStoreModule = CreateViewportBoundsStoreModule(Signal)
		ExpectFunction(ViewportBoundsStoreModule.getScreenBounds(false)).toEqual({ min = Vector2.new(0, 100), max = Vector2.new(1000, 960) })
		Signal2({ min = Vector2.new(0, 100), max = Vector2.new(1030, 960) })
		ExpectFunction(ViewportBoundsStoreModule.getScreenBounds(false).max).toEqual(Vector2.new(1000, 960))
		Signal2({ min = Vector2.new(0, 100), max = Vector2.new(1100, 960) })
		ExpectFunction(ViewportBoundsStoreModule.getScreenBounds(false).max).toEqual(Vector2.new(1100, 960))
		ViewportBoundsStoreModule.destroy()
	end)
end)