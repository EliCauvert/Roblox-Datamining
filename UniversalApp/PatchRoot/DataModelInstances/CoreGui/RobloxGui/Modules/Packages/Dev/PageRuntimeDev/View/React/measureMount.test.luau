local Parent = script:FindFirstAncestor("PageRuntimeDev").Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local MeasureMountModule = require(script.Parent.measureMount)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
JestGlobalsModule.afterEach(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)
DescribeFunction("measureMount", function()
	-- upvalues: ItFunction (copy), TypedReactModule (copy), MeasureMountModule (copy), SignalsModule (copy), ReactTestingLibraryModule (copy), ExpectFunction (copy)
	ItFunction("counts the draws of a View and of a memoized Container, and the nodes the mount creates", function()
		-- upvalues: TypedReactModule (upval), MeasureMountModule (upval), SignalsModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local CreateElement = TypedReactModule.createElement
		local MeasureMountFixtureViewModule = require(script.Parent.measureMountFixtureView)
		local MeasureMountModuleResult = MeasureMountModule(function()
			-- upvalues: SignalsModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), MeasureMountFixtureViewModule (copy)
			SignalsModule.createSignal(0)
			local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(MeasureMountFixtureViewModule, { value = 1, held = 1 }))
			RenderResult.rerender(TypedReactModule.createElement(MeasureMountFixtureViewModule, { value = 2, held = 1 }))
			RenderResult.rerender(TypedReactModule.createElement(MeasureMountFixtureViewModule, { value = 3, held = 2 }))
		end)
		ExpectFunction(MeasureMountModuleResult.renders.measureMountFixtureView).toBe(3)
		ExpectFunction(MeasureMountModuleResult.renders.measureMountFixtureContainer).toBe(2)
		ExpectFunction(MeasureMountModuleResult.nodes.signals).toBe(1)
		MeasureMountModuleResult.stop()
		ExpectFunction(TypedReactModule.createElement).toBe(CreateElement)
	end)
	ItFunction("counts the hook slots one draw of a View takes, a child's hooks stay with the child, and an extra hook changes the count", function()
		-- upvalues: TypedReactModule (upval), MeasureMountModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local UseRef = TypedReactModule.useRef
		
		local function _(p1)
			-- upvalues: MeasureMountModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval)
			local MeasureMountModuleResult = MeasureMountModule(function()
				-- upvalues: ReactTestingLibraryModule (upval), TypedReactModule (upval), p1 (copy)
				ReactTestingLibraryModule.render(TypedReactModule.createElement(p1, { value = 1 })).rerender(TypedReactModule.createElement(p1, { value = 2 }))
			end)
			local Copy = table.clone(MeasureMountModuleResult.hookSlots)
			MeasureMountModuleResult.stop()
			ReactTestingLibraryModule.cleanup()
			
			return Copy
		end
		
		local MeasureMountFixtureSlotsViewModule = require(script.Parent.measureMountFixtureSlotsView)
		local MeasureMountModuleResult = MeasureMountModule(function()
			-- upvalues: ReactTestingLibraryModule (upval), TypedReactModule (upval), MeasureMountFixtureSlotsViewModule (copy)
			ReactTestingLibraryModule.render(TypedReactModule.createElement(MeasureMountFixtureSlotsViewModule, { value = 1 })).rerender(TypedReactModule.createElement(MeasureMountFixtureSlotsViewModule, { value = 2 }))
		end)
		local Copy = table.clone(MeasureMountModuleResult.hookSlots)
		MeasureMountModuleResult.stop()
		ReactTestingLibraryModule.cleanup()
		local MeasureMountFixtureMoreSlotsViewModule = require(script.Parent.measureMountFixtureMoreSlotsView)
		local MeasureMountModuleResult1 = MeasureMountModule(function()
			-- upvalues: ReactTestingLibraryModule (upval), TypedReactModule (upval), MeasureMountFixtureMoreSlotsViewModule (copy)
			ReactTestingLibraryModule.render(TypedReactModule.createElement(MeasureMountFixtureMoreSlotsViewModule, { value = 1 })).rerender(TypedReactModule.createElement(MeasureMountFixtureMoreSlotsViewModule, { value = 2 }))
		end)
		local Copy1 = table.clone(MeasureMountModuleResult1.hookSlots)
		MeasureMountModuleResult1.stop()
		ReactTestingLibraryModule.cleanup()
		ExpectFunction(Copy.measureMountFixtureSlotsView).toBe(2)
		ExpectFunction(Copy1.measureMountFixtureMoreSlotsView).toBe(Copy.measureMountFixtureSlotsView + 1)
		ExpectFunction(Copy.measureMountFixtureView).toBe(1)
		ExpectFunction(TypedReactModule.useRef).toBe(UseRef)
	end)
	ItFunction("SHOULD report the slots of a complete draw, not an average with a draw that threw", function()
		-- upvalues: MeasureMountModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), ExpectFunction (upval)
		local MeasureMountFixtureThrowViewModule = require(script.Parent.measureMountFixtureThrowView)
		local MeasureMountModuleResult = MeasureMountModule(function()
			-- upvalues: ReactTestingLibraryModule (upval), TypedReactModule (upval), MeasureMountFixtureThrowViewModule (copy)
			local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(MeasureMountFixtureThrowViewModule, { value = 1 }))
			pcall(RenderResult.rerender, TypedReactModule.createElement(MeasureMountFixtureThrowViewModule, { value = 2 }))
			RenderResult.rerender(TypedReactModule.createElement(MeasureMountFixtureThrowViewModule, { value = 3 }))
		end)
		local MeasureMountFixtureThrowView = MeasureMountModuleResult.hookSlots.measureMountFixtureThrowView
		MeasureMountModuleResult.stop()
		ExpectFunction(MeasureMountFixtureThrowView).toBe(2)
	end)
	ItFunction("SHOULD count the draws of a component named in the second argument, a memo's inner function included", function()
		-- upvalues: TypedReactModule (upval), MeasureMountModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local function Plain()
			-- upvalues: TypedReactModule (upval)
			return TypedReactModule.createElement("Frame")
		end
		
		local MemoResult = TypedReactModule.memo(function()
			-- upvalues: TypedReactModule (upval)
			return TypedReactModule.createElement("Frame")
		end)
		local MeasureMountModuleResult = MeasureMountModule(function()
			-- upvalues: ReactTestingLibraryModule (upval), TypedReactModule (upval), Plain (copy), MemoResult (copy)
			ReactTestingLibraryModule.render(TypedReactModule.createElement(Plain)).rerender(TypedReactModule.createElement(Plain))
			ReactTestingLibraryModule.render(TypedReactModule.createElement(MemoResult))
		end, { [Plain] = "Plain", [MemoResult] = "Memoized" })
		local Copy = table.clone(MeasureMountModuleResult.renders)
		MeasureMountModuleResult.stop()
		ExpectFunction(Copy.Plain).toBe(2)
		ExpectFunction(Copy.Memoized).toBe(1)
	end)
	ItFunction("SHOULD count every draw of the components of a module named in the second argument", function()
		-- upvalues: MeasureMountModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), ExpectFunction (upval)
		local MeasureMountFixtureRowModule = require(script.Parent.measureMountFixtureRow)
		local MeasureMountModuleResult = MeasureMountModule(function()
			-- upvalues: ReactTestingLibraryModule (upval), TypedReactModule (upval), MeasureMountFixtureRowModule (copy)
			local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(MeasureMountFixtureRowModule, { value = 1 }))
			RenderResult.rerender(TypedReactModule.createElement(MeasureMountFixtureRowModule, { value = 2 }))
			RenderResult.rerender(TypedReactModule.createElement(MeasureMountFixtureRowModule, { value = 3 }))
		end, { measureMountFixtureRow = "Row" })
		local Copy = table.clone(MeasureMountModuleResult.renders)
		MeasureMountModuleResult.stop()
		ExpectFunction(Copy.Row).toBe(3)
	end)
	ItFunction("SHOULD count the draws of a function component named by its function name in the second argument", function()
		-- upvalues: TypedReactModule (upval), MeasureMountModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local function Counted()
			-- upvalues: TypedReactModule (upval)
			return TypedReactModule.createElement("Frame")
		end
		
		local MeasureMountModuleResult = MeasureMountModule(function()
			-- upvalues: ReactTestingLibraryModule (upval), TypedReactModule (upval), Counted (copy)
			ReactTestingLibraryModule.render(TypedReactModule.createElement(Counted)).rerender(TypedReactModule.createElement(Counted))
		end, { Counted = "Counted" })
		local Copy = table.clone(MeasureMountModuleResult.renders)
		MeasureMountModuleResult.stop()
		ExpectFunction(Copy.Counted).toBe(2)
	end)
	ItFunction("SHOULD report the context providers a counted draw created and the effects it ran, none for a draw that made neither", function()
		-- upvalues: TypedReactModule (upval), MeasureMountModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local Context = TypedReactModule.createContext(0)
		
		local function Binds()
			-- upvalues: TypedReactModule (upval), Context (copy)
			TypedReactModule.useEffect(function() end, {})
			
			return TypedReactModule.createElement(Context.Provider, { value = 1 }, TypedReactModule.createElement("Frame"))
		end
		
		local function Plain()
			-- upvalues: TypedReactModule (upval)
			return TypedReactModule.createElement("Frame")
		end
		
		local MeasureMountModuleResult = MeasureMountModule(function()
			-- upvalues: ReactTestingLibraryModule (upval), TypedReactModule (upval), Binds (copy), Plain (copy)
			ReactTestingLibraryModule.render(TypedReactModule.createElement("Frame", nil, {
				A = TypedReactModule.createElement(Binds),
				B = TypedReactModule.createElement(Plain)
			}))
		end, { Binds = "Binds", Plain = "Plain" })
		local Copy = table.clone(MeasureMountModuleResult.providers)
		local Copy1 = table.clone(MeasureMountModuleResult.effects)
		MeasureMountModuleResult.stop()
		ExpectFunction(Copy.Binds).toBe(1)
		ExpectFunction(Copy1.Binds).toBe(1)
		ExpectFunction(Copy.Plain).toBeNil()
		ExpectFunction(Copy1.Plain).toBeNil()
	end)
	ItFunction("SHOULD count the event and change listeners the host elements of a counted draw declare, a child's own left to the child", function()
		-- upvalues: TypedReactModule (upval), MeasureMountModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local function Child()
			-- upvalues: TypedReactModule (upval)
			return TypedReactModule.createElement("TextButton", {
				[TypedReactModule.Event.Activated] = function() end
			})
		end
		
		local function Root()
			-- upvalues: TypedReactModule (upval), Child (copy)
			return TypedReactModule.createElement("TextButton", {
				Text = "plain prop",
				[TypedReactModule.Event.Activated] = function() end,
				[TypedReactModule.Event.MouseEnter] = function() end,
				[TypedReactModule.Change.GuiState] = function() end
			}, { Child = TypedReactModule.createElement(Child) })
		end
		
		local function Quiet()
			-- upvalues: TypedReactModule (upval)
			return TypedReactModule.createElement("Frame", { Name = "no listeners" })
		end
		
		local MeasureMountModuleResult = MeasureMountModule(function()
			-- upvalues: ReactTestingLibraryModule (upval), TypedReactModule (upval), Root (copy), Quiet (copy)
			ReactTestingLibraryModule.render(TypedReactModule.createElement("Frame", nil, {
				A = TypedReactModule.createElement(Root),
				B = TypedReactModule.createElement(Quiet)
			}))
		end, { Root = "Root", Child = "Child", Quiet = "Quiet" })
		local Copy = table.clone(MeasureMountModuleResult.listeners)
		MeasureMountModuleResult.stop()
		ExpectFunction(Copy.Root).toBe(3)
		ExpectFunction(Copy.Child).toBe(1)
		ExpectFunction(Copy.Quiet).toBeNil()
	end)
	ItFunction("SHOULD count the elements a counted draw made that subscribe to their size, host or component, a child's own left to the child", function()
		-- upvalues: TypedReactModule (upval), MeasureMountModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local function Box()
			-- upvalues: TypedReactModule (upval)
			return TypedReactModule.createElement("Frame")
		end
		
		local function Quiet()
			-- upvalues: TypedReactModule (upval)
			return TypedReactModule.createElement("Frame", { Name = "no subscription" })
		end
		
		local function Root()
			-- upvalues: TypedReactModule (upval), Box (copy)
			return TypedReactModule.createElement("Frame", {
				[TypedReactModule.Change.AbsoluteSize] = function() end
			}, {
				ByChange = TypedReactModule.createElement(Box, {
					[TypedReactModule.Change.AbsoluteSize] = function() end
				}),
				ByProp = TypedReactModule.createElement(Box, { onAbsoluteSizeChanged = function() end }),
				Other = TypedReactModule.createElement(Box, {
					[TypedReactModule.Change.AbsolutePosition] = function() end
				})
			})
		end
		
		local MeasureMountModuleResult = MeasureMountModule(function()
			-- upvalues: ReactTestingLibraryModule (upval), TypedReactModule (upval), Root (copy), Quiet (copy)
			ReactTestingLibraryModule.render(TypedReactModule.createElement("Frame", nil, {
				A = TypedReactModule.createElement(Root),
				B = TypedReactModule.createElement(Quiet)
			}))
		end, { Root = "Root", Quiet = "Quiet" })
		local Copy = table.clone(MeasureMountModuleResult.sizeSubscriptions)
		MeasureMountModuleResult.stop()
		ExpectFunction(Copy.Root).toBe(3)
		ExpectFunction(Copy.Quiet).toBeNil()
	end)
	ItFunction("SHOULD count the distinct style tables the elements a counted draw made were given, a table reused across draws counted once", function()
		-- upvalues: TypedReactModule (upval), MeasureMountModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local Style = { Color3 = Color3.new(1, 0, 0) }
		
		local function Box()
			-- upvalues: TypedReactModule (upval)
			return TypedReactModule.createElement("Frame")
		end
		
		local function Fresh()
			-- upvalues: TypedReactModule (upval), Box (copy)
			return TypedReactModule.createElement(Box, { style = { Color3 = Color3.new(1, 0, 0) } })
		end
		
		local function Reused()
			-- upvalues: TypedReactModule (upval), Box (copy), Style (copy)
			return TypedReactModule.createElement(Box, { style = Style })
		end
		
		local MeasureMountModuleResult = MeasureMountModule(function()
			-- upvalues: ReactTestingLibraryModule (upval), TypedReactModule (upval), Fresh (copy), Reused (copy)
			ReactTestingLibraryModule.render(TypedReactModule.createElement("Frame", nil, {
				A = TypedReactModule.createElement(Fresh),
				B = TypedReactModule.createElement(Reused)
			})).rerender(TypedReactModule.createElement("Frame", nil, {
				A = TypedReactModule.createElement(Fresh),
				B = TypedReactModule.createElement(Reused)
			}))
		end, { Fresh = "Fresh", Reused = "Reused" })
		local Copy = table.clone(MeasureMountModuleResult.styleTables)
		MeasureMountModuleResult.stop()
		ExpectFunction(Copy.Fresh).toBe(2)
		ExpectFunction(Copy.Reused).toBe(1)
	end)
	ItFunction("SHOULD record the props table a counted component's element was created with, before React copies it", function()
		-- upvalues: TypedReactModule (upval), MeasureMountModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local function Counted()
			-- upvalues: TypedReactModule (upval)
			return TypedReactModule.createElement("Frame")
		end
		
		local config = { value = 1 }
		local MeasureMountModuleResult = MeasureMountModule(function()
			-- upvalues: ReactTestingLibraryModule (upval), TypedReactModule (upval), Counted (copy), config (copy)
			ReactTestingLibraryModule.render(TypedReactModule.createElement(Counted, config))
		end, { Counted = "Counted" })
		local Counted1 = MeasureMountModuleResult.elementProps.Counted
		MeasureMountModuleResult.stop()
		ExpectFunction(Counted1).toBe(config)
	end)
	ItFunction("puts createElement back when two measurements stop in the order they started", function()
		-- upvalues: TypedReactModule (upval), MeasureMountModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local CreateElement = TypedReactModule.createElement
		local MeasureMountFixtureViewModule = require(script.Parent.measureMountFixtureView)
		local MeasureMountModuleResult = MeasureMountModule(function() end)
		local MeasureMountModuleResult1 = MeasureMountModule(function() end)
		ReactTestingLibraryModule.render(TypedReactModule.createElement(MeasureMountFixtureViewModule, { value = 1, held = 1 }))
		MeasureMountModuleResult.stop()
		ReactTestingLibraryModule.render(TypedReactModule.createElement(MeasureMountFixtureViewModule, { value = 1, held = 1 }))
		ExpectFunction(MeasureMountModuleResult1.renders.measureMountFixtureView).toBe(2)
		MeasureMountModuleResult1.stop()
		ExpectFunction(TypedReactModule.createElement).toBe(CreateElement)
	end)
end)