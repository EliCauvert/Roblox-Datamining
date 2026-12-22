local Parent = script:FindFirstAncestor("Components").Parent.Parent
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SduiCollectionItemFrameViewModule = require(script.Parent.SduiCollectionItemFrameView)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
JestGlobalsModule.afterEach(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)
DescribeFunction("SduiCollectionItemFrame single-item layout", function()
	-- upvalues: ItFunction (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), SduiCollectionItemFrameViewModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD put the given layoutOrder, anchorPoint and position on its frame", function()
		-- upvalues: ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiCollectionItemFrameViewModule (upval), ExpectFunction (upval)
		local Frame = nil
		ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
			Subject = TypedReactModule.createElement(SduiCollectionItemFrameViewModule, {
				layoutOrder = 7,
				record = {
					index = 1,
					ref = function(p1)
						-- upvalues: Frame (ref)
						Frame = p1
					end
				},
				anchorPoint = Vector2.new(0.5, 0),
				position = UDim2.fromOffset(3, 4)
			})
		}))
		ExpectFunction(Frame.LayoutOrder).toBe(7)
		ExpectFunction(Frame.AnchorPoint).toEqual(Vector2.new(0.5, 0))
		ExpectFunction(Frame.Position).toEqual(UDim2.fromOffset(3, 4))
	end)
	ItFunction("SHOULD fire a focusRef that arrives after the first render", function()
		-- upvalues: TypedReactModule (upval), FoundationModule (upval), SduiCollectionItemFrameViewModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local v1 = nil
		local v2 = nil
		local Record = {
			index = 1,
			ref = function(p1)
				-- upvalues: v2 (ref)
				v2 = p1
			end
		}
		
		local function tree(FocusRef)
			-- upvalues: TypedReactModule (upval), FoundationModule (upval), SduiCollectionItemFrameViewModule (upval), Record (copy)
			return TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
				Subject = TypedReactModule.createElement(SduiCollectionItemFrameViewModule, { record = Record, focusRef = FocusRef })
			})
		end
		
		ReactTestingLibraryModule.render(tree(nil)).rerender(tree(function(p1)
			-- upvalues: v1 (ref)
			v1 = p1
		end))
		ExpectFunction(v1).toBe(v2)
	end)
end)