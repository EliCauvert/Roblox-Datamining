local Parent = script:FindFirstAncestor("AppChromeContributions").Parent
local CreateRenderersModule = require(Parent.AppChromeContributions.View.React.createRenderers)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
require(Parent.Foundation)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
JestGlobalsModule.describe("createRenderers", function()
	-- upvalues: ItFunction (copy), SignalsModule (copy), CreateRenderersModule (copy), ExpectFunction (copy)
	ItFunction("has a renderer for every Affixed position, the Studio CTA included: it draws nothing until its ViewModel exists", function()
		-- upvalues: SignalsModule (upval), CreateRenderersModule (upval), ExpectFunction (upval)
		local List = {}
		
		for i in CreateRenderersModule({}, function()
			return nil
		end, {
			items = SignalsModule.createComputed(function()
				return { back = nil, right = {} }
			end),
			press = function() end,
			holdProgress = function()
				return nil
			end
		}) do
			table.insert(List, i)
		end
		table.sort(List)
		ExpectFunction(List).toEqual({
			"headerBelowRow", "navigationLeading", "navigationTrailing", "screenBottom",
			"screenTop", "subtab"
		})
	end)
end)