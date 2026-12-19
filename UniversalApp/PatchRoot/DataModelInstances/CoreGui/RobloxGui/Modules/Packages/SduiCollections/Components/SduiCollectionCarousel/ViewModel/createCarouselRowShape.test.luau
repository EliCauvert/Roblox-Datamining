local Parent = script:FindFirstAncestor("Components").Parent.Parent
local FakeRuntimeHostsWithDisplayModule: (any) -> () = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateCarouselRowShapeModule = require(script.Parent.createCarouselRowShape)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
FakeRuntimeHostsWithDisplayModule(JestGlobalsModule.afterEach)

local function createShape(p1, p2)
	-- upvalues: CreateCarouselRowShapeModule (copy)
	local Count = 0
	local CarouselRowShapeModule = CreateCarouselRowShapeModule({
		inputs = function()
			return { headerComponent = nil }
		end
	}, {
		isAutoHeight = function()
			-- upvalues: p1 (copy)
			return p1
		end,
		isUniform = function()
			-- upvalues: p2 (copy)
			return p2
		end
	})
	
	return CarouselRowShapeModule, CarouselRowShapeModule.createEstimate(function()
		-- upvalues: Count (ref)
		Count += 1
		
		return {
			itemSize = function()
				return function(): Vector2
					return Vector2.new(100, 140)
				end
			end
		}
	end), function()
		-- upvalues: Count (ref)
		return Count
	end
end

DescribeFunction("createCarouselRowShape", function()
	-- upvalues: ItFunction (copy), createShape (copy), ExpectFunction (copy)
	ItFunction("SHOULD size the items automatically and estimate nothing in auto height mode", function()
		-- upvalues: createShape (upval), ExpectFunction (upval)
		local Shape, Shape2, Shape3 = createShape(true, false)
		ExpectFunction(Shape.automaticSize(false)).toBe(Enum.AutomaticSize.Y)
		ExpectFunction(Shape2(false)).toBeNil()
		ExpectFunction(Shape3()).toBe(0)
	end)
	ItFunction("SHOULD size the items automatically and estimate nothing in uniform height mode", function()
		-- upvalues: createShape (upval), ExpectFunction (upval)
		local Shape, Shape2, Shape3 = createShape(false, true)
		ExpectFunction(Shape.automaticSize(false)).toBe(Enum.AutomaticSize.Y)
		ExpectFunction(Shape2(false)).toBeNil()
		ExpectFunction(Shape3()).toBe(0)
	end)
	ItFunction("SHOULD leave the items' size alone and estimate the item row at a fixed height", function()
		-- upvalues: createShape (upval), ExpectFunction (upval)
		local Shape, Shape2 = createShape(false, false)
		ExpectFunction(Shape.automaticSize(false)).toBeNil()
		ExpectFunction(Shape2(false)).toBe(140)
	end)
end)