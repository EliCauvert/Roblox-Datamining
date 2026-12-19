return function(Input, Signal, p1)
	local Position = Input.Position
	local Flag = false
	local Connection = nil
	local Connection1 = nil
	
	local function finish()
		-- upvalues: Flag (ref), Connection (ref), Connection1 (ref), p1 (copy)
		if not Flag then
			Flag = true
			Connection:Disconnect()
			Connection1:Disconnect()
			p1.onEnd()
			
			return
		end
	end
	
	Connection = Signal:Connect(function(Input)
		-- upvalues: Position (ref), p1 (copy)
		if Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch then
			local PositionDelta = Input.Position - Position
			Position = Input.Position
			p1.onDrag(Vector2.new(PositionDelta.X, PositionDelta.Y))
			
			return
		end
	end)
	Connection1 = Input.Changed:Connect(function(p2)
		-- upvalues: Input (copy), Flag (ref), Connection (ref), Connection1 (ref), p1 (copy)
		if p2 == "UserInputState" and (Input.UserInputState == Enum.UserInputState.End or Input.UserInputState == Enum.UserInputState.Cancel) then
			if Flag then return end
			Flag = true
			Connection:Disconnect()
			Connection1:Disconnect()
			p1.onEnd()
		end
	end)
	
	return finish
end