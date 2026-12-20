local Parent = script:FindFirstAncestor("RoseChrome").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local TopbarInsetOfModule = require(Parent.RoseChrome.topbarInsetOf)
DescribeFunction("topbarInsetOf", function()
	-- upvalues: ItFunction (copy), TopbarInsetOfModule (copy), ExpectFunction (copy)
	ItFunction("is the widest gap between the keep-out areas, as tall as the gui inset", function()
		-- upvalues: TopbarInsetOfModule (upval), ExpectFunction (upval)
		ExpectFunction((TopbarInsetOfModule({
			{
				id = "TopRight",
				position = Vector2.new(900, 8),
				size = Vector2.new(364, 40)
			},
			{
				id = "Pill",
				position = Vector2.new(16, 8),
				size = Vector2.new(128, 40)
			}
		}, 1280, 58))).toEqual(Rect.new(144, 0, 900, 58))
	end)
	ItFunction("is the whole width with no keep-out area, and keeps the first of two equal gaps", function()
		-- upvalues: ExpectFunction (upval), TopbarInsetOfModule (upval)
		ExpectFunction(TopbarInsetOfModule({}, 1280, 36)).toEqual(Rect.new(0, 0, 1280, 36))
		ExpectFunction(TopbarInsetOfModule({
			{
				id = "Middle",
				position = Vector2.new(400, 0),
				size = Vector2.new(200, 40)
			}
		}, 1000, 36)).toEqual(Rect.new(0, 0, 400, 36))
	end)
end)