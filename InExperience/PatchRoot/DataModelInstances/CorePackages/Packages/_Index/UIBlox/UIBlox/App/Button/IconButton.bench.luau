-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent.Parent
local Parent2 = Parent1.Parent
local ReactModule = require(Parent2.React)
local IconButtonModule = require(Parent.IconButton)
local DescribeFunction: (any, any) -> () = require(Parent2.Dev.JestGlobals).describe
local BenchmarksModule = require(Parent1.Utility.benchmarks)
local MountComponentTimesFunction = BenchmarksModule.mountComponentTimes
local ScrollComponentTimesFunction = BenchmarksModule.scrollComponentTimes
local Element = ReactModule.createElement(IconButtonModule, {
	icon = "rbxassetid://7173696656978",
	onActivated = function() end
})
DescribeFunction("IconButton", function()
	-- upvalues: MountComponentTimesFunction (copy), Element (copy), ScrollComponentTimesFunction (copy)
	MountComponentTimesFunction(Element, 1000, "IconButton")
	ScrollComponentTimesFunction(Element, 1000, "IconButton")
end)