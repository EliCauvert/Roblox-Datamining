-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.6ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local PopoverAlignModule = require(Foundation.Enums.PopoverAlign)
local PopoverSideModule = require(Foundation.Enums.PopoverSide)

return {
	isOnScreen = function(p1, p2): boolean
		return not (p2.Max.X < p1.Min.X or p1.Max.X < p2.Min.X or p2.Max.Y < p1.Min.Y or p1.Max.Y < p2.Min.Y)
	end,
	clampRectToScreen = function(p1, p2): Rect
		local MaxDelta = p1.Max - p1.Min
		local _Vector2 = Vector2.new(math.max(p2.Min.X, (math.min(p1.Min.X, p2.Max.X - MaxDelta.X))), (math.max(p2.Min.Y, (math.min(p1.Min.Y, p2.Max.Y - MaxDelta.Y)))))
		
		return Rect.new(_Vector2, _Vector2 + MaxDelta)
	end,
	calculateSide = function(Bottom, p1, p2, Vector)
		-- upvalues: PopoverSideModule (copy)
		if Bottom == PopoverSideModule.Top then
			if p1.Min.Y - Vector.Y < p2.Min.Y and p1.Max.Y + Vector.Y < p2.Max.Y then
				return PopoverSideModule.Bottom
			end
		elseif Bottom == PopoverSideModule.Bottom then
			if p2.Max.Y < p1.Max.Y + Vector.Y and p2.Min.Y < p1.Min.Y - Vector.Y then
				return PopoverSideModule.Top
			end
		elseif Bottom == PopoverSideModule.Left then
			if p1.Min.X - Vector.X < p2.Min.X and p1.Max.X + Vector.X < p2.Max.X then
				return PopoverSideModule.Right
			end
		elseif Bottom == PopoverSideModule.Right and p2.Max.X < p1.Max.X + Vector.X and p2.Min.X < p1.Min.X - Vector.X then
			return PopoverSideModule.Left
		end
		return Bottom
	end,
	calculatePositions = function(Top, p1: number, Center, p2: number, p3, p4, p5: number, Vector)
		-- upvalues: PopoverSideModule (copy), PopoverAlignModule (copy)
		local Vector1 = { X = 0, Y = 0 }
		local Config = { X = 0, Y = 0 }
		local Config1 = { X = 0, Y = 0 }
		local IsTopMatch: boolean = Top == PopoverSideModule.Top or Top == PopoverSideModule.Left
		local Str = "X"
		local Str1 = "Y"
		local Height = p3.Height
		local X = p3.Min.X
		local Y = p3.Min.Y
		local Y1 = Vector.Y
		local X1 = Vector.X
		local X2 = p3.Max.X
		local Y2 = p3.Max.Y
		local Y3 = p4.Min.Y
		local Y4 = p4.Max.Y
		local X3 = p4.Min.X
		local X4 = p4.Max.X
		
		if Top == PopoverSideModule.Top or Top == PopoverSideModule.Bottom then
			Str = "Y"
			Str1 = "X"
			Height = p3.Width
			X = p3.Min.Y
			Y = p3.Min.X
			Y1 = Vector.X
			X1 = Vector.Y
			X2 = p3.Max.Y
			Y2 = p3.Max.X
			Y3 = p4.Min.X
			Y4 = p4.Max.X
			X3 = p4.Min.Y
			X4 = p4.Max.Y
		end
		local A = p1 + p5
		
		if IsTopMatch then
			Vector1[Str] = X - A - X1
			Config[Str] = X1
		else
			Vector1[Str] = X2 + A
			Config[Str] = 0
		end
		if Center == PopoverAlignModule.Start then
			Vector1[Str1] = Y + p2
		elseif Center == PopoverAlignModule.Center then
			Vector1[Str1] = Y + Height / 2 - Y1 / 2 + p2
		else
			Vector1[Str1] = Y2 + -p2
			Config1[Str1] = 1
		end
		local VectorEntryDelta = Vector1[Str1] - Config1[Str1] * Y1
		local NewVectorEntryDelta = VectorEntryDelta + Y1
		
		if VectorEntryDelta < Y3 then
			Config1[Str1] = 0
			Vector1[Str1] = Y3
		elseif Y4 < NewVectorEntryDelta then
			Config1[Str1] = 1
			Vector1[Str1] = Y4
		end
		local VectorEntryDelta1 = Vector1[Str1] - Config1[Str1] * Y1
		local NewVectorEntryDelta1 = VectorEntryDelta1 + Y1
		local Largest = math.max(Y, VectorEntryDelta1)
		local Smallest = math.min(Y2, NewVectorEntryDelta1)
		Config[Str1] = (if Largest <= Smallest then (Largest + Smallest) / 2 elseif NewVectorEntryDelta1 < Y then NewVectorEntryDelta1 - p5 else VectorEntryDelta1 + p5) - Vector1[Str1]
		Vector1[Str] = math.clamp(Vector1[Str], X3, (math.max(X4 - X1 - A, X3)))
		Vector1.X -= p4.Min.X
		Vector1.Y -= p4.Min.Y
		
		return Vector2.new(Vector1.X, Vector1.Y), Vector2.new(Config.X, Config.Y), Vector2.new(Config1.X, Config1.Y)
	end,
	calculatePopoverBounds = function(Bottom, p1, X, p2, NewVector)
		-- upvalues: PopoverSideModule (copy)
		local NewVector1 = NewVector
		
		if Bottom == PopoverSideModule.Top or Bottom == PopoverSideModule.Bottom then
			NewVector1 += Vector2.new(X, p1 + p2)
			
			return NewVector1
		else
			return NewVector1 + Vector2.new(p1 + p2, X)
		end
	end,
	calculateAlign = function(Bottom, End, p1, p2, Vector)
		-- upvalues: PopoverSideModule (copy), PopoverAlignModule (copy)
		if Bottom == PopoverSideModule.Top or Bottom == PopoverSideModule.Bottom then
			if End == PopoverAlignModule.Start then
				if p2.Max.X < p1.Min.X + Vector.X then
					return PopoverAlignModule.End
				end
			elseif End == PopoverAlignModule.End and p1.Max.X - Vector.X < p2.Min.X then
				return PopoverAlignModule.Start
			end
		elseif End == PopoverAlignModule.Start then
			if p2.Max.Y < p1.Min.Y + Vector.Y then
				return PopoverAlignModule.End
			end
		elseif End == PopoverAlignModule.End and p1.Max.Y - Vector.Y < p2.Min.Y then
			return PopoverAlignModule.Start
		end
		return End
	end
}