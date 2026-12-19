local JestGlobalsModule = require(script:FindFirstAncestor("SduiCollections").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local SduiCollectionCarouselModule = require(script.Parent.SduiCollectionCarousel)

local function fakeNode(p1, p2)
	return {
		props = function()
			-- upvalues: p1 (copy)
			return p1
		end,
		component = function()
			-- upvalues: p2 (copy)
			return p2
		end
	}
end

DescribeFunction("CollectionCarousel mapping", function()
	-- upvalues: ItFunction (copy), fakeNode (copy), SduiCollectionCarouselModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD give the header its position and no side margin, and the focus actions the container frame", function()
		-- upvalues: fakeNode (upval), SduiCollectionCarouselModule (upval), ExpectFunction (upval)
		local Frame = Instance.new("Frame")
		local NestedChildPropsResult = SduiCollectionCarouselModule.nestedChildProps((fakeNode({ index = 1, startRow = 4 }, {
			containerFrame = function()
				-- upvalues: Frame (copy)
				return Frame
			end
		})))
		local HeaderComponent = NestedChildPropsResult.headerComponent
		ExpectFunction(HeaderComponent.index(false)).toBe(1)
		ExpectFunction(HeaderComponent.startRow(false)).toBe(4)
		ExpectFunction(HeaderComponent.sideMargin(false)).toBe(0)
		ExpectFunction(NestedChildPropsResult.focusNavActionsComponent.guiObject(false)).toBe(Frame)
		Frame:Destroy()
	end)
end)