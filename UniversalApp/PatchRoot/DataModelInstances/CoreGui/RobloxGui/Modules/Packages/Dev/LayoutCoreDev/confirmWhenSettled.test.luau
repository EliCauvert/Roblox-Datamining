local JestGlobalsModule = require(script:FindFirstAncestor("LayoutCoreDev").Parent.Parent.Dev.JestGlobals)
local ConfirmDerivedRectModule = require(script.Parent.confirmDerivedRect)
local ConfirmWhenSettledModule = require(script.Parent.confirmWhenSettled)
local CreateFakeBreakpointModule = require(script.Parent.createFakeBreakpoint)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local config = { compact = 48, wide = 52 }
local config1 = {
	order = { "compact", "wide" },
	widths = { compact = 600, wide = 1e999 }
}
ItFunction("raises no confirm error mid-resize across 600 px or after it stops, and errors on a settled mismatch", function()
	-- upvalues: CreateFakeBreakpointModule (copy), config1 (copy), config (copy), ConfirmWhenSettledModule (copy), ConfirmDerivedRectModule (copy), ExpectFunction (copy)
	local FakeBreakpointModule = CreateFakeBreakpointModule(config1)
	local List = {}
	local v1 = 700
	local v2 = 0
	
	local function _(): Rect
		-- upvalues: v1 (ref), config (upval), FakeBreakpointModule (copy), v2 (ref)
		return Rect.new(0, 8, v1, config[FakeBreakpointModule.get()] + 8 + v2)
	end
	
	local _ = function(): Rect
		-- upvalues: v1 (ref)
		return Rect.new(0, 8, v1, 8 + (if v1 <= 600 then 48 else 52))
	end
	
	local List1 = {}
	local ConfirmWhenSettledModuleResult = ConfirmWhenSettledModule(function()
		-- upvalues: v1 (ref), config (upval), FakeBreakpointModule (copy), v2 (ref)
		return {
			drawn = Rect.new(0, 8, v1, config[FakeBreakpointModule.get()] + 8 + v2),
			derived = Rect.new(0, 8, v1, 8 + (if v1 <= 600 then config.compact else config.wide))
		}
	end, function(p1)
		-- upvalues: ConfirmDerivedRectModule (upval), List (copy)
		local Success, Result = pcall(ConfirmDerivedRectModule, "header action search", p1.drawn, p1.derived)
		
		if not Success then
			table.insert(List, (tostring(Result)))
		end
	end, function(Value)
		-- upvalues: List1 (copy)
		table.insert(List1, Value)
		
		return function()
			-- upvalues: List1 (upval), Value (copy)
			table.remove(List1, table.find(List1, Value))
		end
	end)
	local _Rect = Rect.new(0, 8, v1, config[FakeBreakpointModule.get()] + 8 + v2)
	
	local function frame(p1): number
		-- upvalues: v1 (ref), FakeBreakpointModule (copy), config (upval), v2 (ref), _Rect (ref), ConfirmWhenSettledModuleResult (copy), List1 (copy)
		if p1 ~= nil and p1 ~= v1 then
			v1 = p1
			FakeBreakpointModule.setWidth(v1)
		end
		FakeBreakpointModule.step(0.016666666666666666)
		local _Rect1 = Rect.new(0, 8, v1, config[FakeBreakpointModule.get()] + 8 + v2)
		
		if _Rect1 ~= _Rect then
			_Rect = _Rect1
			ConfirmWhenSettledModuleResult.notify()
		end
		for _, value in table.clone(List1) do
			value(0.016666666666666666)
		end
		return 0.016666666666666666
	end
	
	local _ = function(p2)
		-- upvalues: frame (copy)
		local Total = 0
		while Total < p2 do
			Total += frame(nil)
		end
	end
	
	frame(700)
	
	for i = 696, 500, -4 do
		frame(i)
	end
	ExpectFunction(List).toEqual({})
	local Total = 0
	while Total < 1 do
		Total += frame(nil)
	end
	ExpectFunction(List).toEqual({})
	
	for i1 = 540, 700, 8 do
		frame(i1)
	end
	for i2 = 692, 590, -6 do
		frame(i2)
	end
	frame(590)
	local Total1 = 0
	while Total1 < 1 do
		Total1 += frame(nil)
	end
	ExpectFunction(List).toEqual({})
	v2 = 4
	frame(nil)
	local Total11 = 0
	while Total11 < 1 do
		Total11 += frame(nil)
	end
	ConfirmWhenSettledModuleResult.cancel()
	ExpectFunction(#List).toBe(1)
	ExpectFunction(List[1]).toContain("header action search is drawn at 0, 8-590, 60, its derived rect 0, 8-590, 56")
end)