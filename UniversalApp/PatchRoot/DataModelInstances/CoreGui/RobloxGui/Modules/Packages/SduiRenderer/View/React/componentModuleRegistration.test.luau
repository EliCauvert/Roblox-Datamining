local Parent = script:FindFirstAncestor("SduiRenderer").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local CreateSduiNodeModule = require(Parent.SduiRenderer.createSduiNode)
local DefineComponentModule = require(Parent.PageRuntime.defineComponent)
local GetSduiComponentViewsModule = require(Parent.SduiRenderer.View.React.getSduiComponentViews)
local GetSduiNodeDefinitionsModule = require(Parent.SduiRenderer.getSduiNodeDefinitions)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)

local function RowsView(_)
	-- upvalues: TypedReactModule (copy)
	return TypedReactModule.createElement("Frame")
end

local function RowView(_)
	-- upvalues: TypedReactModule (copy)
	return TypedReactModule.createElement("Frame")
end

local Rows = DefineComponentModule({ name = "Rows" }, {
	viewModel = function(p1)
		return {
			title = function(p2)
				-- upvalues: p1 (copy)
				return p1.inputs(p2).title
			end
		}
	end,
	extensions = {},
	view = {
		react = function()
			-- upvalues: RowsView (copy)
			return RowsView
		end
	}
})
DescribeFunction("a defineComponent module as an SDUI registration", function()
	-- upvalues: ItFunction (copy), Callback (copy), GetSduiNodeDefinitionsModule (copy), CreateSduiNodeModule (copy), Rows (copy), RowView (copy), GetSduiComponentViewsModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD register its definition and its View with the type's row Views, each loaded once", function()
		-- upvalues: Callback (upval), GetSduiNodeDefinitionsModule (upval), CreateSduiNodeModule (upval), Rows (upval), RowView (upval), GetSduiComponentViewsModule (upval), ExpectFunction (upval)
		Callback()
		local Count = 0
		GetSduiNodeDefinitionsModule().register("Rows", function()
			-- upvalues: CreateSduiNodeModule (upval), Rows (upval)
			return {
				mapping = CreateSduiNodeModule.inputsMapping({
					component = Rows.definition,
					inputs = function()
						return { title = "Rows" }
					end
				})
			}
		end)
		local ListRowViews = { row = RowView }
		GetSduiComponentViewsModule().register("Rows", function()
			-- upvalues: Count (ref), Rows (upval), ListRowViews (copy)
			Count += 1
			
			return { component = Rows.react(), listRowViews = ListRowViews }
		end)
		local Rows1 = GetSduiNodeDefinitionsModule().get("Rows")
		local Rows2 = GetSduiComponentViewsModule().get("Rows")
		GetSduiComponentViewsModule().get("Rows")
		ExpectFunction(Rows1 and Rows1.mapping).never.toBeNil()
		ExpectFunction(Rows2 and Rows2.component).toBe(Rows.react())
		ExpectFunction(Rows2 and (Rows2.listRowViews and Rows2.listRowViews.row)).toBe(RowView)
		ExpectFunction(Count).toBe(1)
	end)
end)