local Parent = script:FindFirstAncestor("SponsoredTile").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local WaitForLayoutModule = require(Parent.Dev.LayoutCoreDev.waitForLayout)
local VideoAutoplayTagsModule = require(Parent.VideoAutoplay.VideoAutoplayTags)
local CreateOneByTwoTileScoringModule = require(script.Parent.createOneByTwoTileScoring)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for _, value in List do
		value()
	end
	table.clear(List)
end)

local function mountRow()
	-- upvalues: List (copy), VideoAutoplayTagsModule (copy), WaitForLayoutModule (copy)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = game:GetService("CoreGui")
	table.insert(List, function()
		-- upvalues: ScreenGui (copy)
		ScreenGui:Destroy()
	end)
	local Frame = Instance.new("Frame")
	Frame.Size = UDim2.fromOffset(500, 800)
	Frame.Parent = ScreenGui
	local Frame1 = Instance.new("Frame")
	Frame1.Size = UDim2.fromOffset(200, 408)
	Frame1:SetAttribute(VideoAutoplayTagsModule.rowSpanAttribute, 2)
	Frame1:SetAttribute(VideoAutoplayTagsModule.cellVerticalPaddingAttribute, 8)
	Frame1:SetAttribute(VideoAutoplayTagsModule.alignmentTypeAttribute, "LeftPin")
	Frame1.Parent = Frame
	local Frame2 = Instance.new("Frame")
	Frame2.Size = UDim2.fromOffset(200, 200)
	Frame2.Position = UDim2.fromOffset(250, 0)
	Frame2.Parent = Frame
	WaitForLayoutModule(Frame)
	
	return Frame1, Frame2
end

ItFunction("uses its own visibility percent for a tile two rows tall only", function()
	-- upvalues: mountRow (copy), CreateOneByTwoTileScoringModule (copy), ExpectFunction (copy)
	local MountRowResult, MountRowResult2 = mountRow()
	local OneByTwoTileScoringModule = CreateOneByTwoTileScoringModule(35)
	ExpectFunction(OneByTwoTileScoringModule.getVisiblePercent(MountRowResult)).toBe(35)
	ExpectFunction(OneByTwoTileScoringModule.getVisiblePercent(MountRowResult2)).toBe(nil)
end)
ItFunction("scores a pinned 1x2 at one position per row, rotated against the 1x1 beside it", function()
	-- upvalues: mountRow (copy), CreateOneByTwoTileScoringModule (copy), ExpectFunction (copy)
	local MountRowResult, MountRowResult2 = mountRow()
	local PrepareResult = CreateOneByTwoTileScoringModule(35).prepare({ MountRowResult, MountRowResult2 }, { left = 0, width = 500 })
	ExpectFunction(PrepareResult(MountRowResult)).toEqual({ 100, 208 })
	ExpectFunction(PrepareResult(MountRowResult2)).toEqual({ 0 })
end)
ItFunction("leaves a 1x1 with no pinned 1x2 beside it to the election's own score", function()
	-- upvalues: mountRow (copy), CreateOneByTwoTileScoringModule (copy), ExpectFunction (copy)
	local _, MountRowResult2 = mountRow()
	ExpectFunction(CreateOneByTwoTileScoringModule(35).prepare({ MountRowResult2 }, { left = 0, width = 500 })(MountRowResult2)).toBe(nil)
end)