local JestGlobalsModule = require(script:FindFirstAncestor("AppChromeContributions").Parent.Dev.JestGlobals)
local StickyShortcutBarModule = require(script.Parent.stickyShortcutBar)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Tbl = {
	hasFocusSelection = false,
	preferredInput = "Directional",
	isLandscape = true,
	isSignedIn = true,
	touchEnabled = false,
	portraitHidesOnTouchOnly = false,
	isMicroGamepadPreferred = false
}

local function _(List)
	-- upvalues: Tbl (copy)
	local Copy = table.clone(Tbl)
	
	for i, value in List do
		Copy[i] = value
	end
	return Copy
end

DescribeFunction("isShown", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), StickyShortcutBarModule (copy), Tbl (copy)
	ItFunction("needs a selection or Directional input, a signed-in user and a landscape screen", function()
		-- upvalues: ExpectFunction (upval), StickyShortcutBarModule (upval), Tbl (upval)
		local IsShownFunction = StickyShortcutBarModule.isShown
		local Copy = table.clone(Tbl)
		
		for i, value in {} do
			Copy[i] = value
		end
		ExpectFunction(IsShownFunction(Copy)).toBe(true)
		local IsShownFunction1 = StickyShortcutBarModule.isShown
		local Copy1 = table.clone(Tbl)
		
		for i1, value1 in { preferredInput = "Pointer", hasFocusSelection = true } do
			Copy1[i1] = value1
		end
		ExpectFunction(IsShownFunction1(Copy1)).toBe(true)
		local IsShownFunction2 = StickyShortcutBarModule.isShown
		local Copy2 = table.clone(Tbl)
		
		for i2, value2 in { preferredInput = "Pointer" } do
			Copy2[i2] = value2
		end
		ExpectFunction(IsShownFunction2(Copy2)).toBe(false)
		local IsShownFunction3 = StickyShortcutBarModule.isShown
		local Copy3 = table.clone(Tbl)
		
		for i3, value3 in { isSignedIn = false } do
			Copy3[i3] = value3
		end
		ExpectFunction(IsShownFunction3(Copy3)).toBe(false)
		local IsShownFunction4 = StickyShortcutBarModule.isShown
		local Copy4 = table.clone(Tbl)
		
		for i4, value4 in { isLandscape = false } do
			Copy4[i4] = value4
		end
		ExpectFunction(IsShownFunction4(Copy4)).toBe(false)
	end)
end)
DescribeFunction("isShown with a MicroGamepad preferred input", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), StickyShortcutBarModule (copy), Tbl (copy)
	ItFunction("hides the whole bar, whatever else holds (useIsStickyShortcutBarEnabled.lua:46-58)", function()
		-- upvalues: ExpectFunction (upval), StickyShortcutBarModule (upval), Tbl (upval)
		local IsShownFunction = StickyShortcutBarModule.isShown
		local Copy = table.clone(Tbl)
		
		for i, value in { isMicroGamepadPreferred = true } do
			Copy[i] = value
		end
		ExpectFunction(IsShownFunction(Copy)).toBe(false)
		local IsShownFunction1 = StickyShortcutBarModule.isShown
		local Copy1 = table.clone(Tbl)
		
		for i1, value1 in { isMicroGamepadPreferred = true, hasFocusSelection = true } do
			Copy1[i1] = value1
		end
		ExpectFunction(IsShownFunction1(Copy1)).toBe(false)
	end)
end)
DescribeFunction("isShown in portrait", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), StickyShortcutBarModule (copy), Tbl (copy)
	ItFunction("hides on touch and on a non-touch device with the flag off (UnifyShortcutBarQA)", function()
		-- upvalues: ExpectFunction (upval), StickyShortcutBarModule (upval), Tbl (upval)
		local IsShownFunction = StickyShortcutBarModule.isShown
		local Copy = table.clone(Tbl)
		
		for i, value in { isLandscape = false, touchEnabled = true } do
			Copy[i] = value
		end
		ExpectFunction(IsShownFunction(Copy)).toBe(false)
		local IsShownFunction1 = StickyShortcutBarModule.isShown
		local Copy1 = table.clone(Tbl)
		
		for i1, value1 in { isLandscape = false, touchEnabled = false } do
			Copy1[i1] = value1
		end
		ExpectFunction(IsShownFunction1(Copy1)).toBe(false)
	end)
	ItFunction("hides on touch but shows on a non-touch device with the flag on", function()
		-- upvalues: ExpectFunction (upval), StickyShortcutBarModule (upval), Tbl (upval)
		local config = { isLandscape = false, portraitHidesOnTouchOnly = true }
		local IsShownFunction = StickyShortcutBarModule.isShown
		local Copy = table.clone(Tbl)
		
		for i, value in {
			isLandscape = false,
			portraitHidesOnTouchOnly = true,
			touchEnabled = true
		} do
			Copy[i] = value
		end
		ExpectFunction(IsShownFunction(Copy)).toBe(false)
		local IsShownFunction1 = StickyShortcutBarModule.isShown
		local Copy1 = table.clone(Tbl)
		
		for i1, value1 in config do
			Copy1[i1] = value1
		end
		ExpectFunction(IsShownFunction1(Copy1)).toBe(true)
	end)
end)