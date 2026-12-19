local Parent = script:FindFirstAncestor("LayoutCore").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AwaitThemeFontsLoadedModule = require(Parent.Dev.LayoutCoreDev.awaitThemeFontsLoaded)
local DrawnTextWidthModule = require(Parent.Dev.LayoutCoreDev.drawnTextWidth)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local TokensAtModule = require(Parent.DesignTokens.tokensAt)
local TextWidthModule = require(script.Parent.textWidth)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local config = { name = "Classic", colorMode = "Dark" }
local Object = nil
AfterEachFunction(function()
	-- upvalues: Object (ref)
	if Object then
		Object:Destroy()
		Object = nil
	end
end)

local function reportedErrors(p1)
	local List = {}
	
	for _, call in p1.calls do
		if call.hostInterface == "analytics" and call.method == "reportError" then
			table.insert(List, call.arguments)
		end
	end
	return List
end

DescribeFunction("LayoutCore.textWidth for a face with no Enum.Font", function()
	-- upvalues: ItFunction (copy), Callback (copy), AwaitThemeFontsLoadedModule (copy), config (copy), TokensAtModule (copy), Object (ref), ExpectFunction (copy), TextWidthModule (copy), DrawnTextWidthModule (copy), reportedErrors (copy)
	ItFunction("SHOULD be the width a label draws a loaded Classic face at, one line and wrapped", function()
		-- upvalues: Callback (upval), AwaitThemeFontsLoadedModule (upval), config (upval), TokensAtModule (upval), Object (upval), ExpectFunction (upval), TextWidthModule (upval), DrawnTextWidthModule (upval)
		local _, CallbackResult2 = Callback()
		AwaitThemeFontsLoadedModule(config, CallbackResult2)
		local BodyLarge = TokensAtModule(config, CallbackResult2.getDevice(false), CallbackResult2.getTokenScale(false)).Typography.BodyLarge
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = game:GetService("CoreGui")
		Object = ScreenGui
		local Floored = math.floor(BodyLarge.FontSize)
		ExpectFunction(TextWidthModule("A line of text that wraps at the cap and draws over more than one line", BodyLarge, 1e999)).toBe(DrawnTextWidthModule(ScreenGui, BodyLarge.Font, "A line of text that wraps at the cap and draws over more than one line", Floored, nil))
		local ALineOfTextThatWrapsAtTheCapAndDrawsOverMoreThanOneLine = TextWidthModule("A line of text that wraps at the cap and draws over more than one line", BodyLarge, 120)
		ExpectFunction(ALineOfTextThatWrapsAtTheCapAndDrawsOverMoreThanOneLine).never.toBeNil()
		ExpectFunction((math.abs(ALineOfTextThatWrapsAtTheCapAndDrawsOverMoreThanOneLine - DrawnTextWidthModule(ScreenGui, BodyLarge.Font, "A line of text that wraps at the cap and draws over more than one line", Floored, 120)))).toBeLessThanOrEqual(1)
	end)
	ItFunction("SHOULD be 0 for an empty text, whatever the face", function()
		-- upvalues: Callback (upval), ExpectFunction (upval), TextWidthModule (upval)
		Callback()
		ExpectFunction(TextWidthModule("", {
			FontSize = 16,
			Font = Font.new("rbxasset://fonts/families/NoSuchGuardFamilyEmpty.json")
		}, 1e999)).toBe(0)
	end)
	ItFunction("SHOULD be nil at once for a face that is not loaded, reported once per face, and never yield", function()
		-- upvalues: Callback (upval), TextWidthModule (upval), ExpectFunction (upval), reportedErrors (upval)
		local CallbackResult = Callback()
		local config = {
			FontSize = 16,
			Font = Font.new("rbxasset://fonts/families/NoSuchGuardFamily.json")
		}
		local Flag = false
		local Home = 1
		task.spawn(function()
			-- upvalues: Home (ref), TextWidthModule (upval), config (copy), Flag (ref)
			Home = TextWidthModule("Home", config, 1e999)
			Flag = true
		end)
		ExpectFunction(Flag).toBe(true)
		ExpectFunction(Home).toBeNil()
		task.wait()
		task.wait()
		ExpectFunction(TextWidthModule("Home", config, 1e999)).toBeNil()
		local ReportedErrorsResult = reportedErrors(CallbackResult)
		ExpectFunction(#ReportedErrorsResult).toBe(1)
		ExpectFunction(ReportedErrorsResult[1][2]).toEqual({
			source = "LayoutCore.textWidth",
			face = "rbxasset://fonts/families/NoSuchGuardFamily.json|Regular|Normal"
		})
		ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(1)
	end)
end)