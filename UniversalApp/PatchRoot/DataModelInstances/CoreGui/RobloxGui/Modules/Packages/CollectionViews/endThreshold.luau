local IsEndReachedModule = require(script:FindFirstAncestor("CollectionViews").Parent.PageRuntime.isEndReached)

return function()
	-- upvalues: IsEndReachedModule (copy)
	local Flag = false
	
	return {
		watch = function(ScrollFrame, p1, Callback1: () -> (), Callback)
			-- upvalues: IsEndReachedModule (upval), Flag (ref)
			local function checkThreshold()
				-- upvalues: IsEndReachedModule (upval), ScrollFrame (copy), p1 (copy), Callback (copy), Flag (upval), Callback1 (copy)
				local IsEndReachedModule1 = IsEndReachedModule(ScrollFrame.CanvasPosition.X, ScrollFrame.AbsoluteWindowSize.X, ScrollFrame.AbsoluteCanvasSize.X, p1, if Callback then Callback() else nil)
				
				if not IsEndReachedModule1 and Flag then
					Flag = false
					
					return
				end
				if IsEndReachedModule1 and not Flag then
					Flag = true
					Callback1()
				end
			end
			
			local Connections = {
				ScrollFrame:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(checkThreshold),
				ScrollFrame:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(checkThreshold),
				ScrollFrame:GetPropertyChangedSignal("CanvasPosition"):Connect(checkThreshold)
			}
			local IsEndReachedModule1 = IsEndReachedModule(ScrollFrame.CanvasPosition.X, ScrollFrame.AbsoluteWindowSize.X, ScrollFrame.AbsoluteCanvasSize.X, p1, if Callback then Callback() else nil)
			
			if IsEndReachedModule1 or not Flag then
				if IsEndReachedModule1 and not Flag then
					Flag = true
					Callback1()
				end
			else
				Flag = false
			end
			return function()
				-- upvalues: Connections (copy)
				for _, connection in Connections do
					connection:Disconnect()
				end
			end
		end
	}
end