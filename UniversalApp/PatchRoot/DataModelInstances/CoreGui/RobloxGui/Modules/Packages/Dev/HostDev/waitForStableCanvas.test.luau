local JestGlobalsModule = require(script:FindFirstAncestor("HostDev").Parent.Parent.Dev.JestGlobals)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local WaitForStableCanvasModule = require(script.Parent.waitForStableCanvas)

local function createScript(Entry, Y)
	local Count = 1
	local config = {
		AbsoluteCanvasSize = Vector2.new(100, Entry[1]),
		AbsoluteWindowSize = Vector2.new(100, Y)
	}
	
	return config, function()
		-- upvalues: Count (ref), config (copy), Entry (copy)
		Count += 1
		config.AbsoluteCanvasSize = Vector2.new(100, Entry[math.min(Count, #Entry)])
	end, function()
		-- upvalues: Count (ref)
		return Count
	end
end

ItFunction("does not return while the canvas sits at 0, only after it grows past the window and settles", function()
	-- upvalues: createScript (copy), WaitForStableCanvasModule (copy), ExpectFunction (copy)
	local Script1, Script2, Script3 = createScript({
		0, 0, 0, 0, 0, 500, 900, 900, 900
	}, 300)
	WaitForStableCanvasModule(Script1, Script2)
	ExpectFunction(Script3()).toBe(8)
end)
ItFunction("returns on a short canvas only with requireContent = false", function()
	-- upvalues: createScript (copy), WaitForStableCanvasModule (copy), ExpectFunction (copy)
	local Script1, Script2 = createScript({ 100 }, 300)
	WaitForStableCanvasModule(Script1, Script2, { requireContent = false })
	ExpectFunction(function()
		-- upvalues: createScript (upval), WaitForStableCanvasModule (upval)
		local Script1, Script2 = createScript({ 100 }, 300)
		WaitForStableCanvasModule(Script1, Script2)
	end).toThrow("waitUntil timed out")
end)
ItFunction("with requireContent = false still waits for a short canvas to hold still for stableFrames frames", function()
	-- upvalues: createScript (copy), WaitForStableCanvasModule (copy), ExpectFunction (copy)
	local Script1, Script2, Script3 = createScript({ 50, 80, 120 }, 300)
	WaitForStableCanvasModule(Script1, Script2, { requireContent = false, stableFrames = 3 })
	ExpectFunction(Script3()).toBe(5)
end)
ItFunction("an options table without requireContent still waits for content", function()
	-- upvalues: createScript (copy), WaitForStableCanvasModule (copy), ExpectFunction (copy)
	local Script1, Script2, Script3 = createScript({
		0, 0, 0, 500, 900, 900, 900
	}, 300)
	WaitForStableCanvasModule(Script1, Script2, { stableFrames = 3 })
	ExpectFunction(Script3()).toBe(7)
end)
ItFunction("takes stableFrames from the options", function()
	-- upvalues: createScript (copy), WaitForStableCanvasModule (copy), ExpectFunction (copy)
	local Script1, Script2, Script3 = createScript({ 900 }, 300)
	WaitForStableCanvasModule(Script1, Script2, { stableFrames = 4 })
	ExpectFunction(Script3()).toBe(4)
end)