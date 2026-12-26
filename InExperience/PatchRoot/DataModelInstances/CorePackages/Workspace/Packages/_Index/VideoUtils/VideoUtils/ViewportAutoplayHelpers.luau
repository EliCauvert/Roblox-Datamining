-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.4ms ]]

local VideoUtils = script:FindFirstAncestor("VideoUtils")
local Parent = VideoUtils.Parent
local ViewportAutoplayRowSpanAttributeModule = require(VideoUtils.ViewportAutoplayRowSpanAttribute)
local ViewportAutoplayCellVerticalPaddingAttributeModule = require(VideoUtils.ViewportAutoplayCellVerticalPaddingAttribute)
local ViewportAutoplayAlignmentTypeAttributeModule = require(VideoUtils.ViewportAutoplayAlignmentTypeAttribute)
local ViewportAutoplayColSpanAttributeModule = require(VideoUtils.ViewportAutoplayColSpanAttribute)
local ViewportAutoplayCellHorizontalPaddingAttributeModule = require(VideoUtils.ViewportAutoplayCellHorizontalPaddingAttribute)
local ViewportAutoplayGridCellTagModule = require(VideoUtils.ViewportAutoplayGridCellTag)
local ReadingOrderPositionModule = require(VideoUtils.ReadingOrderPosition)
local AlignmentType = require(Parent.DiscoveryTypes).GameCollectionItemTypes.AlignmentType
local FFlagLuaAppSduiSearchResultsVideoPreview = require(Parent.SharedFlags).FFlagLuaAppSduiSearchResultsVideoPreview
local Module = {
	getTileRowSpan = function(Frame): number
		-- upvalues: ViewportAutoplayRowSpanAttributeModule (copy)
		local Attribute: number = Frame:GetAttribute(ViewportAutoplayRowSpanAttributeModule)
		
		return if typeof(Attribute) == "number" and Attribute > 0 then math.floor(Attribute) else 1
	end,
	resolveOneByOneHeight = function(Frame, A: number)
		-- upvalues: ViewportAutoplayCellVerticalPaddingAttributeModule (copy)
		local Attribute = Frame:GetAttribute(ViewportAutoplayCellVerticalPaddingAttributeModule)
		
		return if typeof(Attribute) == "number" and not (A < 2) then (Frame.AbsoluteSize.Y - Attribute * (A - 1)) / A else nil
	end,
	isTilePinnedLeft = function(Frame)
		-- upvalues: ViewportAutoplayAlignmentTypeAttributeModule (copy), AlignmentType (copy)
		local Attribute = Frame:GetAttribute(ViewportAutoplayAlignmentTypeAttributeModule)
		
		return Attribute == AlignmentType.LeftPin or Attribute ~= AlignmentType.RightPin and nil
	end,
	getReadingOrderPositions = function(Frame: Frame, p1, p2, p3: number, p4)
		-- upvalues: FFlagLuaAppSduiSearchResultsVideoPreview (copy), ReadingOrderPositionModule (copy)
		local Y = Frame.AbsolutePosition.Y
		local Y1 = Frame.AbsoluteSize.Y
		
		if p3 <= 1 or p4 == nil then
			return {
				if FFlagLuaAppSduiSearchResultsVideoPreview then ReadingOrderPositionModule.get(Y, p1, Y1, p2) else Y + p1 / p2 * Y1
			}
		end
		local YRatio = (Y1 - p4) / (p3 - 1)
		local Offset = if FFlagLuaAppSduiSearchResultsVideoPreview then ReadingOrderPositionModule.getOffset(p1, p4, p2) else p1 / p2 * p4
		local Buffer = table.create(p3)
		
		for i = 0, p3 - 1 do
			Buffer[i + 1] = Y + i * YRatio + Offset
		end
		return Buffer
	end,
	findGridCell = function(Gui, Gui1)
		-- upvalues: ViewportAutoplayGridCellTagModule (copy)
		local Gui2 = Gui
		while Gui2 and Gui2 ~= Gui1 do
			if Gui2:IsA("GuiObject") and Gui2:HasTag(ViewportAutoplayGridCellTagModule) then
				return Gui2
			end
			Gui2 = Gui2.Parent
		end
		return nil
	end,
	getTopRowReadingOrderPositions = function(Frame: Frame, p5)
		-- upvalues: ViewportAutoplayColSpanAttributeModule (copy), ViewportAutoplayCellHorizontalPaddingAttributeModule (copy), ReadingOrderPositionModule (copy)
		local Attribute: number = Frame:GetAttribute(ViewportAutoplayColSpanAttributeModule)
		local Attribute1 = Frame:GetAttribute(ViewportAutoplayCellHorizontalPaddingAttributeModule)
		
		if typeof(Attribute) ~= "number" or Attribute < 2 or typeof(Attribute1) ~= "number" then
			return nil
		end
		local FlooredAttribute = math.floor(Attribute)
		local Y = Frame.AbsoluteSize.Y
		local NewX = Frame.AbsoluteSize.X + Attribute1
		local Y1 = Frame.AbsolutePosition.Y
		local Buffer = table.create(FlooredAttribute)
		
		for i = 0, FlooredAttribute - 1 do
			local NewX1 = Frame.AbsolutePosition.X + i * NewX
			Buffer[i + 1] = {
				absoluteX = NewX1,
				readingOrderPosition = ReadingOrderPositionModule.get(Y1, NewX1, Y, p5)
			}
		end
		return Buffer
	end
}

function Module.computeRowAnchorOverrides(Frames, p6)
	-- upvalues: Module (copy), FFlagLuaAppSduiSearchResultsVideoPreview (copy), ReadingOrderPositionModule (copy)
	local NewRowTops = {}
	
	for _, Frame in Frames do
		if Module.getTileRowSpan(Frame) == 2 then
			local IsTilePinnedLeft = Module.isTilePinnedLeft(Frame)
			
			if IsTilePinnedLeft ~= nil then
				local ResolveOneByOneHeightResult = Module.resolveOneByOneHeight(Frame, 2)
				
				if ResolveOneByOneHeightResult ~= nil then
					local YDelta = Frame.AbsoluteSize.Y - ResolveOneByOneHeightResult
					local Y = Frame.AbsolutePosition.Y
					local NewY = Y + Frame.AbsoluteSize.Y
					local YRatio = (Y + NewY) / 2
					local Y1 = if IsTilePinnedLeft then Y else YRatio
					local YRatio1 = if IsTilePinnedLeft then YRatio else NewY
					local List = {
						{
							instance = Frame,
							absoluteX = Frame.AbsolutePosition.X,
							rowTop = if IsTilePinnedLeft then Y else Y + YDelta,
							naturalOffset = if FFlagLuaAppSduiSearchResultsVideoPreview then ReadingOrderPositionModule.getOffset(Frame.AbsolutePosition.X, ResolveOneByOneHeightResult, p6) else Frame.AbsolutePosition.X / p6 * ResolveOneByOneHeightResult
						}
					}
					
					for _, Frame1 in Frames do
						if Frame1 ~= Frame and Module.getTileRowSpan(Frame1) == 1 then
							local NewY1 = Frame1.AbsolutePosition.Y + Frame1.AbsoluteSize.Y / 2
							
							if Y1 <= NewY1 and NewY1 <= YRatio1 then
								table.insert(List, {
									instance = Frame1,
									absoluteX = Frame1.AbsolutePosition.X,
									rowTop = Frame1.AbsolutePosition.Y,
									naturalOffset = if FFlagLuaAppSduiSearchResultsVideoPreview then ReadingOrderPositionModule.getOffset(Frame1.AbsolutePosition.X, Frame1.AbsoluteSize.Y, p6) else Frame1.AbsolutePosition.X / p6 * Frame1.AbsoluteSize.Y
								})
							end
						end
					end
					table.sort(List, function(A, B): boolean
						return A.absoluteX < B.absoluteX
					end)
					local CountList = #List
					
					for i, Value in List do
						NewRowTops[Value.instance] = Value.rowTop + List[if IsTilePinnedLeft then (i - 2) % CountList + 1 else i % CountList + 1].naturalOffset
					end
				end
			end
		end
	end
	return NewRowTops
end

return Module