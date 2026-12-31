local GuiServiceModule = require(script.Parent.Parent.Services.GuiService)

return {
	MAX_FIELD_OF_VIEW_DEGREES = 120,
	guiToViewportPosition = function(Frame)
		-- upvalues: GuiServiceModule (copy)
		return Frame.AbsolutePosition + GuiServiceModule:GetGuiInset()
	end,
	holeRect = function(Frame: Frame)
		-- upvalues: GuiServiceModule (copy)
		return {
			position = Frame.AbsolutePosition + GuiServiceModule:GetGuiInset(),
			size = Frame.AbsoluteSize
		}
	end,
	aimForHole = function(Degrees: number, p1, Vector: number, Vector1)
		if Vector1.X < 2 or Vector1.Y < 2 or Vector.X < 2 or Vector.Y < 2 then
			return CFrame.new(), Degrees
		end
		local Y: number = Vector1.Y
		local Smallest = math.min(math.atan(math.tan(math.rad(Degrees) / 2) * (Y / Vector.Y)) * 2, 2.0943951023931953)
		local Tangent = math.tan(Smallest / 2)
		local NewVector = p1 + Vector / 2
		local Direction = Vector3.new((NewVector.X - Vector1.X / 2) / (Vector1.X / 2) * Tangent * (Vector1.X / Y), (Vector1.Y / 2 - NewVector.Y) / (Y / 2) * Tangent, -1).Unit
		local CrossProduct = Direction:Cross(vector.create(0, 0, -1))
		
		if CrossProduct.Magnitude < 0.000001 then
			return CFrame.new(), (math.deg(Smallest))
		else
			return CFrame.fromAxisAngle(CrossProduct.Unit, (math.acos((math.clamp(Direction:Dot(vector.create(0, 0, -1)), -1, 1))))), (math.deg(Smallest))
		end
	end,
	cropZoom = function(Degrees: number, Vector, Vector1): number
		return if Vector1.Y < 2 or Vector.Y < 2 then 1 else math.max(1, math.tan(math.rad(Degrees) / 2) * (Vector1.Y / Vector.Y) / 1.7320508075688767)
	end,
	bandsAround = function(p1, p2)
		if p2 == nil then
			return { p1 }
		else
			local NewPosition = p1.position + p1.size
			local Position = p2.position
			local NewPosition1 = p2.position + p2.size
			local MinResult = Vector2.new(math.ceil(Position.X), (math.ceil(Position.Y))):Max(p1.position):Min(NewPosition)
			local MinResult1 = Vector2.new(math.floor(NewPosition1.X), (math.floor(NewPosition1.Y))):Max(MinResult):Min(NewPosition)
			
			return {
				{
					position = p1.position,
					size = Vector2.new(p1.size.X, MinResult.Y - p1.position.Y)
				},
				{
					position = Vector2.new(p1.position.X, MinResult1.Y),
					size = Vector2.new(p1.size.X, NewPosition.Y - MinResult1.Y)
				},
				{
					position = Vector2.new(p1.position.X, MinResult.Y),
					size = Vector2.new(MinResult.X - p1.position.X, MinResult1.Y - MinResult.Y)
				},
				{
					position = Vector2.new(MinResult1.X, MinResult.Y),
					size = Vector2.new(NewPosition.X - MinResult1.X, MinResult1.Y - MinResult.Y)
				}
			}
		end
	end
}