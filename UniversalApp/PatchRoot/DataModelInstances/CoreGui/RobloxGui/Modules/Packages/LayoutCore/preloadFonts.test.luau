local Parent = script:FindFirstAncestor("LayoutCore").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Jest = JestGlobalsModule.jest
local v1 = nil
Jest.mock(Parent.DesignTokens.tokensAt, function()
	-- upvalues: Jest (copy), Parent (copy), v1 (ref)
	local RequireActualResult = Jest.requireActual(Parent.DesignTokens.tokensAt)
	
	return function(...)
		-- upvalues: v1 (upval), RequireActualResult (copy)
		return if v1 == nil then RequireActualResult(...) else v1
	end
end)
local PreloadFontsModule = require(Parent.LayoutCore.preloadFonts)
local AwaitFontsPreloadedModule = require(Parent.Dev.LayoutCoreDev.awaitFontsPreloaded)
local SignalsModule = require(Parent.Signals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(JestGlobalsModule.afterEach)
local t = {}

local function awaitReady(Callback)
	-- upvalues: SignalsModule (copy), t (copy)
	if not Callback(false) then
		local CurrentThread = coroutine.running()
		local Effect: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: Callback (copy), CurrentThread (copy)
			if Callback(p1) then
				task.spawn(CurrentThread)
			end
		end)
		t[Effect] = true
		coroutine.yield()
		t[Effect] = nil
		Effect()
		
		return
	end
end

local function reportedErrors(p1)
	local List = {}
	
	for _, call in p1.calls do
		if call.hostInterface == "analytics" and call.method == "reportError" then
			table.insert(List, call.arguments)
		end
	end
	return List
end

DescribeFunction("LayoutCore.preloadFonts", function()
	-- upvalues: ItFunction (copy), Callback (copy), AwaitFontsPreloadedModule (copy), ExpectFunction (copy), PreloadFontsModule (copy), reportedErrors (copy), v1 (ref), awaitReady (copy)
	ItFunction("SHOULD be ready once every token face has loaded, and at once on a later call", function()
		-- upvalues: Callback (upval), AwaitFontsPreloadedModule (upval), ExpectFunction (upval), PreloadFontsModule (upval), reportedErrors (upval)
		local CallbackResult, CallbackResult2 = Callback()
		AwaitFontsPreloadedModule(CallbackResult2, CallbackResult)
		ExpectFunction(PreloadFontsModule(CallbackResult2, CallbackResult)(false)).toBe(true)
		ExpectFunction((reportedErrors(CallbackResult))).toEqual({})
	end)
	ItFunction("SHOULD report a face that fails to load and still be ready", function()
		-- upvalues: Callback (upval), v1 (upval), awaitReady (upval), PreloadFontsModule (upval), reportedErrors (upval), ExpectFunction (upval)
		local CallbackResult, CallbackResult2 = Callback()
		v1 = {
			Typography = {
				Missing = {
					FontSize = 12,
					Font = Font.new("rbxasset://fonts/families/NoSuchFamily.json")
				}
			}
		}
		awaitReady(PreloadFontsModule(CallbackResult2, CallbackResult))
		v1 = nil
		local ReportedErrorsResult = reportedErrors(CallbackResult)
		ExpectFunction(#ReportedErrorsResult).toBe(1)
		ExpectFunction(ReportedErrorsResult[1][2]).toEqual({
			source = "LayoutCore.preloadFonts",
			face = "rbxasset://fonts/families/NoSuchFamily.json|Regular|Normal"
		})
		ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(1)
	end)
end)