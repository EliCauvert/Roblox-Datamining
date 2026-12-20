local Parent = script:FindFirstAncestor("RoseChrome").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local CreateRoseChromeViewModelModule = require(Parent.RoseChrome.createRoseChromeViewModel)
DescribeFunction("createRoseChromeViewModel keep-out areas", function()
	-- upvalues: ItFunction (copy), CreateRoseChromeViewModelModule (copy), ExpectFunction (copy)
	ItFunction("holds one area per id, replaced on a new report and dropped on removal", function()
		-- upvalues: CreateRoseChromeViewModelModule (upval), ExpectFunction (upval)
		local RoseChromeViewModelModule = CreateRoseChromeViewModelModule()
		ExpectFunction(#RoseChromeViewModelModule.keepOutAreas(false)).toBe(0)
		RoseChromeViewModelModule.reportKeepOutArea("Pill", Vector2.new(16, 8), Vector2.new(128, 40))
		RoseChromeViewModelModule.reportKeepOutArea("TopRight", Vector2.new(900, 8), Vector2.new(364, 40))
		ExpectFunction(#RoseChromeViewModelModule.keepOutAreas(false)).toBe(2)
		RoseChromeViewModelModule.reportKeepOutArea("Pill", Vector2.new(16, 8), Vector2.new(200, 40))
		local KeepOutAreasResult = RoseChromeViewModelModule.keepOutAreas(false)
		ExpectFunction(#KeepOutAreasResult).toBe(2)
		
		for _, value in KeepOutAreasResult do
			if value.id == "Pill" then
				ExpectFunction(value.size).toEqual(Vector2.new(200, 40))
			end
		end
		RoseChromeViewModelModule.removeKeepOutArea("Pill")
		ExpectFunction(#RoseChromeViewModelModule.keepOutAreas(false)).toBe(1)
		ExpectFunction(RoseChromeViewModelModule.keepOutAreas(false)[1].id).toBe("TopRight")
	end)
end)