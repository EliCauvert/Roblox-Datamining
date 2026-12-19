local JestGlobalsModule = require(script:FindFirstAncestor("AppShell").Parent.Dev.JestGlobals)
local TransientWidthModule = require(script.Parent.transientWidth)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Tokens = {
	Config = { UI = { Scale = 1 } },
	Padding = { Small = 4, Medium = 8, Large = 12, XLarge = 16 },
	Size = { Size_1200 = 48 }
}

local function inputWith(SheetWidthMedium, SheetWidthLarge, DrawerWidthMedium)
	-- upvalues: Tokens (copy)
	return {
		viewport = Vector2.new(1920, 1080),
		displaySize = Enum.DisplaySize.Large,
		tokens = Tokens,
		transientWidths = {
			sheetWidthMedium = SheetWidthMedium,
			sheetWidthLarge = SheetWidthLarge,
			drawerWidthMedium = DrawerWidthMedium
		}
	}
end

DescribeFunction("transientWidth reads the active set's widths", function()
	-- upvalues: ItFunction (copy), inputWith (copy), ExpectFunction (copy), TransientWidthModule (copy), Tokens (copy)
	ItFunction("a Center sheet's width follows sheet-width-medium and sheet-width-large", function()
		-- upvalues: inputWith (upval), ExpectFunction (upval), TransientWidthModule (upval)
		local InputWithResult = inputWith(480, 640, 320)
		local InputWithResult1 = inputWith(500, 700, 320)
		ExpectFunction(TransientWidthModule.sheet(InputWithResult, { size = "Medium", preferCenterSheet = true })).toBe(440)
		ExpectFunction(TransientWidthModule.sheet(InputWithResult1, { size = "Medium", preferCenterSheet = true })).toBe(460)
		ExpectFunction(TransientWidthModule.sheet(InputWithResult1, { size = "Large", preferCenterSheet = true })).toBe(660)
	end)
	ItFunction("a Dialog's width follows the Medium and Large tiers", function()
		-- upvalues: ExpectFunction (upval), TransientWidthModule (upval), inputWith (upval)
		ExpectFunction(TransientWidthModule.dialog(inputWith(480, 640, 320), { size = "Large" })).toBe(608)
		ExpectFunction(TransientWidthModule.dialog(inputWith(480, 700, 320), { size = "Large" })).toBe(668)
	end)
	ItFunction("the drawer's width follows drawer-width-medium", function()
		-- upvalues: ExpectFunction (upval), TransientWidthModule (upval), inputWith (upval)
		ExpectFunction(TransientWidthModule.drawer((inputWith(480, 640, 320)))).toBe(304)
		ExpectFunction(TransientWidthModule.drawer((inputWith(480, 640, 360)))).toBe(344)
	end)
	
	local function fractional(X)
		-- upvalues: inputWith (upval), Tokens (upval)
		local InputWithResult = inputWith(480, 640, 320)
		InputWithResult.viewport = Vector2.new(X, 1080)
		InputWithResult.tokens = {
			Config = { UI = { Scale = 1.0667 } },
			Padding = Tokens.Padding,
			Size = Tokens.Size
		}
		
		return InputWithResult
	end
	
	ItFunction("a route's width replaces drawer-width-medium", function()
		-- upvalues: ExpectFunction (upval), TransientWidthModule (upval), fractional (copy)
		ExpectFunction(TransientWidthModule.drawer(fractional(1920), { width = 400 })).toBe(410)
		ExpectFunction(TransientWidthModule.drawer(fractional(1920), {})).toBe(325)
	end)
	ItFunction("FullBleed draws no body padding (RoseSideSheet: width 300, FullBleed, footer)", function()
		-- upvalues: ExpectFunction (upval), TransientWidthModule (upval), fractional (copy)
		ExpectFunction(TransientWidthModule.drawer(fractional(1920), { width = 300, layout = "FullBleed", hasFooter = true })).toBe(320)
		ExpectFunction(TransientWidthModule.drawer(fractional(1920), { layout = "FullBleed" })).toBe(341)
		ExpectFunction(TransientWidthModule.drawer(fractional(1920), { width = 300, layout = "Inset" })).toBe(304)
	end)
	ItFunction("a narrow viewport clamps the panel to the screen less Size_1200 for both layouts", function()
		-- upvalues: ExpectFunction (upval), TransientWidthModule (upval), fractional (copy)
		ExpectFunction(TransientWidthModule.drawer(fractional(300), { width = 300 })).toBe(236)
		ExpectFunction(TransientWidthModule.drawer(fractional(300), { width = 300, layout = "FullBleed" })).toBe(252)
	end)
end)