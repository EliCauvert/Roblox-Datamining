local function _(Input): boolean
	return Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch
end

local _ = function(Vector, p1): boolean
	return p1.position.X <= Vector.X and (Vector.X <= p1.position.X + p1.size.X and p1.position.Y <= Vector.Y) and Vector.Y <= p1.position.Y + p1.size.Y
end

return table.freeze({
	watch = function(Frame: Frame, p1)
		if Frame:IsA("GuiObject") then
			local InputEndedConnection = nil
			
			local function _()
				-- upvalues: InputEndedConnection (ref)
				if InputEndedConnection then
					InputEndedConnection:Disconnect()
					InputEndedConnection = nil
				end
			end
			
			local InputBeganConnection = Frame.InputBegan:Connect(function(Input)
				-- upvalues: InputEndedConnection (ref), Frame (copy), p1 (copy)
				if Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch then return end
				if InputEndedConnection then
					InputEndedConnection:Disconnect()
					InputEndedConnection = nil
				end
				InputEndedConnection = Frame.InputEnded:Connect(function(Input)
					-- upvalues: InputEndedConnection (upval), p1 (upval)
					if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
						if InputEndedConnection then
							InputEndedConnection:Disconnect()
							InputEndedConnection = nil
						end
						p1.onReleased()
					end
				end)
				p1.onPressed({
					position = Frame.AbsolutePosition,
					size = Frame.AbsoluteSize
				})
			end)
			
			return function()
				-- upvalues: InputBeganConnection (copy), InputEndedConnection (ref)
				InputBeganConnection:Disconnect()
				
				if InputEndedConnection then
					InputEndedConnection:Disconnect()
					InputEndedConnection = nil
				end
			end
		else
			return function() end
		end
	end,
	awaitRelease = function(p1, Callback)
		local Connection = nil
		
		local function stop()
			-- upvalues: Connection (ref)
			if Connection then
				Connection:Disconnect()
				Connection = nil
			end
		end
		
		Connection = game:GetService("UserInputService").InputEnded:Connect(function(Input)
			-- upvalues: Connection (ref), p1 (copy), Callback (copy)
			if Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch then return end
			if Connection then
				Connection:Disconnect()
				Connection = nil
			end
			local _Vector2 = Vector2.new(Input.Position.X, Input.Position.Y)
			
			if p1.position.X <= _Vector2.X and (_Vector2.X <= p1.position.X + p1.size.X and (p1.position.Y <= _Vector2.Y and _Vector2.Y <= p1.position.Y + p1.size.Y)) then
				Callback()
			end
		end)
		
		return stop
	end
})