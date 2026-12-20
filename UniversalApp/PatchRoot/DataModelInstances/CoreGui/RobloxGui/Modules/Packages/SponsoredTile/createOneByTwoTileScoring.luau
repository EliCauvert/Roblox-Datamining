local Parent = script:FindFirstAncestor("SponsoredTile").Parent
local ViewportAutoplayHelpersModule = require(Parent.VideoAutoplay.viewportAutoplayHelpers)
local VideoAutoplayTagsModule = require(Parent.VideoAutoplay.VideoAutoplayTags)
local GetReadingOrderOffsetFunction = ViewportAutoplayHelpersModule.getReadingOrderOffset
local GetReadingOrderPositionFunction = ViewportAutoplayHelpersModule.getReadingOrderPosition

local function _(Object): number
	-- upvalues: VideoAutoplayTagsModule (copy)
	local Attribute: number = Object:GetAttribute(VideoAutoplayTagsModule.rowSpanAttribute)
	
	return if typeof(Attribute) == "number" and Attribute > 0 then math.floor(Attribute) else 1
end

local _ = function(Frame, p1: number)
	-- upvalues: VideoAutoplayTagsModule (copy)
	local Attribute = Frame:GetAttribute(VideoAutoplayTagsModule.cellVerticalPaddingAttribute)
	
	return if typeof(Attribute) == "number" and p1 >= 2 then (Frame.AbsoluteSize.Y - Attribute * (p1 - 1)) / p1 else nil
end

local _ = function(Object)
	-- upvalues: VideoAutoplayTagsModule (copy)
	local Attribute = Object:GetAttribute(VideoAutoplayTagsModule.alignmentTypeAttribute)
	
	return Attribute == "LeftPin" or Attribute ~= "RightPin" and nil
end

local function getReadingOrderPositions(Frame: Frame, X, p1, Floored: number, YRatio)
	-- upvalues: GetReadingOrderPositionFunction (copy), GetReadingOrderOffsetFunction (copy)
	local Y = Frame.AbsolutePosition.Y
	local Y1 = Frame.AbsoluteSize.Y
	
	if Floored <= 1 or YRatio == nil then
		return { GetReadingOrderPositionFunction(Y, X, Y1, p1) }
	end
	local YRatio1 = (Y1 - YRatio) / (Floored - 1)
	local ReadingOrderOffset = GetReadingOrderOffsetFunction(X, YRatio, p1)
	local t = {}
	
	for i = 0, Floored - 1 do
		t[i + 1] = Y + i * YRatio1 + ReadingOrderOffset
	end
	return t
end

local function computeRowAnchorOverrides(Frames, p2)
	-- upvalues: VideoAutoplayTagsModule (copy), GetReadingOrderOffsetFunction (copy)
	local NewRowTops = {}
	
	for _, frame in Frames do
		local Attribute: number = frame:GetAttribute(VideoAutoplayTagsModule.rowSpanAttribute)
		
		if (if typeof(Attribute) == "number" and Attribute > 0 then math.floor(Attribute) else 1) == 2 then
			local Attribute1 = frame:GetAttribute(VideoAutoplayTagsModule.alignmentTypeAttribute)
			local IsLeftPin = Attribute1 == "LeftPin" or Attribute1 ~= "RightPin" and nil
			local NoIsLeftPin = IsLeftPin == nil
			local YRatio = nil
			
			if not NoIsLeftPin then
				local Attribute2: number = frame:GetAttribute(VideoAutoplayTagsModule.cellVerticalPaddingAttribute)
				YRatio = if typeof(Attribute2) == "number" then (frame.AbsoluteSize.Y - Attribute2 * 1) / 2 else nil
				NoIsLeftPin = YRatio == nil
			end
			if not NoIsLeftPin then
				local Y = frame.AbsoluteSize.Y
				local Y1 = frame.AbsolutePosition.Y
				local X = frame.AbsolutePosition.X
				local YDelta = Y - YRatio
				local NewY = Y1 + Y
				local YRatio1 = (Y1 + NewY) / 2
				local Y2 = if IsLeftPin then Y1 else YRatio1
				local YRatio2 = if IsLeftPin then YRatio1 else NewY
				local List = {
					{
						instance = frame,
						absoluteX = X,
						rowTop = if IsLeftPin then Y1 else Y1 + YDelta,
						naturalOffset = GetReadingOrderOffsetFunction(X, YRatio, p2)
					}
				}
				
				for _, frame1 in Frames do
					if frame1 ~= frame then
						local Attribute3: number = frame1:GetAttribute(VideoAutoplayTagsModule.rowSpanAttribute)
						
						if (if typeof(Attribute3) == "number" and Attribute3 > 0 then math.floor(Attribute3) else 1) == 1 then
							local Y21 = frame1.AbsolutePosition.Y
							local Y3: number = frame1.AbsoluteSize.Y
							local X1 = frame1.AbsolutePosition.X
							local NewY1 = Y21 + Y3 / 2
							
							if Y2 <= NewY1 and NewY1 <= YRatio2 then
								table.insert(List, {
									instance = frame1,
									absoluteX = X1,
									rowTop = Y21,
									naturalOffset = GetReadingOrderOffsetFunction(X1, Y3, p2)
								})
							end
						end
					end
				end
				table.sort(List, function(A, B): boolean
					return A.absoluteX < B.absoluteX
				end)
				local CountList = #List
				
				for i, value in List do
					NewRowTops[value.instance] = value.rowTop + List[if IsLeftPin then (i - 2) % CountList + 1 else i % CountList + 1].naturalOffset
				end
			end
		end
	end
	return NewRowTops
end

return function(p3)
	-- upvalues: VideoAutoplayTagsModule (copy), computeRowAnchorOverrides (copy), getReadingOrderPositions (copy)
	return table.freeze({
		getVisiblePercent = function(Object)
			-- upvalues: VideoAutoplayTagsModule (upval), p3 (copy)
			local Attribute: number = Object:GetAttribute(VideoAutoplayTagsModule.rowSpanAttribute)
			local Floored: number = if typeof(Attribute) == "number" and Attribute > 0 then math.floor(Attribute) else 1
			
			return if Floored == 2 then p3 else nil
		end,
		prepare = function(Frames, p4)
			-- upvalues: computeRowAnchorOverrides (upval), VideoAutoplayTagsModule (upval), getReadingOrderPositions (upval)
			local RowAnchorOverrides = computeRowAnchorOverrides(Frames, p4)
			
			return function(Frame: Frame)
				-- upvalues: VideoAutoplayTagsModule (upval), RowAnchorOverrides (copy), getReadingOrderPositions (upval), p4 (copy)
				local Attribute: number = Frame:GetAttribute(VideoAutoplayTagsModule.rowSpanAttribute)
				local Floored: number = if typeof(Attribute) == "number" and Attribute > 0 then math.floor(Attribute) else 1
				local RowAnchorOverride = RowAnchorOverrides[Frame]
				
				if Floored ~= 2 then
					return if RowAnchorOverride == nil then nil else { RowAnchorOverride }
				end
				local Attribute1 = Frame:GetAttribute(VideoAutoplayTagsModule.cellVerticalPaddingAttribute)
				local ReadingOrderPositions = getReadingOrderPositions(Frame, Frame.AbsolutePosition.X, p4, Floored, if typeof(Attribute1) == "number" and Floored >= 2 then (Frame.AbsoluteSize.Y - Attribute1 * (Floored - 1)) / Floored else nil)
				
				if RowAnchorOverride ~= nil then
					local Attribute2 = Frame:GetAttribute(VideoAutoplayTagsModule.alignmentTypeAttribute)
					local IsLeftPin = Attribute2 == "LeftPin" or Attribute2 ~= "RightPin" and nil
					ReadingOrderPositions[if IsLeftPin then 1 else Floored] = RowAnchorOverride
				end
				return ReadingOrderPositions
			end
		end
	})
end