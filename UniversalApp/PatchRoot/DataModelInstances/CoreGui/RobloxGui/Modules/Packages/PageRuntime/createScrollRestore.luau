return function(p1)
	local Flag = false
	local ClampedValue = 0
	local Connection = nil
	
	local function _()
		-- upvalues: Connection (ref)
		if Connection then
			Connection:Disconnect()
			Connection = nil
		end
	end
	
	return {
		attach = function(ScrollFrame)
			-- upvalues: Connection (ref), Flag (ref), ClampedValue (ref), p1 (copy)
			if Connection then
				Connection:Disconnect()
				Connection = nil
			end
			Flag = false
			
			if ScrollFrame == nil then return end
			ClampedValue = p1.getOffset()
			
			if ScrollFrame.AbsoluteWindowSize.X > 0 then
				ClampedValue = math.clamp(ClampedValue, 0, (math.max(0, ScrollFrame.CanvasSize.X.Offset - ScrollFrame.AbsoluteWindowSize.X)))
				ScrollFrame.CanvasPosition = Vector2.new(ClampedValue, 0)
				Flag = true
				
				return
			end
			if ClampedValue > 0 then
				ScrollFrame.CanvasPosition = Vector2.new(ClampedValue, 0)
				Flag = true
				Connection = ScrollFrame:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(function()
					-- upvalues: Flag (upval), ScrollFrame (copy), Connection (upval), ClampedValue (upval), p1 (upval)
					if not Flag or ScrollFrame.AbsoluteWindowSize.X <= 0 then return end
					Flag = false
					
					if Connection then
						Connection:Disconnect()
						Connection = nil
					end
					ScrollFrame.CanvasPosition = Vector2.new(ClampedValue, 0)
					p1.onScroll(ScrollFrame)
				end)
				
				return
			end
		end,
		onCanvasPositionChanged = function(ScrollFrame)
			-- upvalues: Flag (ref), ClampedValue (ref), p1 (copy)
			if Flag then
				if ScrollFrame.AbsoluteWindowSize.X <= 0 then return end
				if ScrollFrame.CanvasPosition.X == ClampedValue then return end
				Flag = false
				
				if ScrollFrame.CanvasPosition.X == 0 then
					ScrollFrame.CanvasPosition = Vector2.new(ClampedValue, 0)
					
					return
				end
			end
			p1.onScroll(ScrollFrame)
		end,
		dispose = function()
			-- upvalues: Connection (ref), Flag (ref)
			if Connection then
				Connection:Disconnect()
				Connection = nil
			end
			Flag = false
		end
	}
end