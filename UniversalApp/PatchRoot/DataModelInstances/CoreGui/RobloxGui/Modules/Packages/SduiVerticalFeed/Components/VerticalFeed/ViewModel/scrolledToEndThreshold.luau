local Parent = script:FindFirstAncestor("SduiVerticalFeed").Parent
local IsEndReachedModule = require(Parent.PageRuntime.isEndReached)
local SignalsModule = require(Parent.Signals)

return function(p1)
	-- upvalues: IsEndReachedModule (copy), SignalsModule (copy)
	local config = { current = false }
	p1.whileAttached(function(p2)
		-- upvalues: p1 (copy), IsEndReachedModule (upval), config (copy), SignalsModule (upval)
		p2.effectOnChange(function(p3)
			-- upvalues: p1 (upval)
			return p1.getMounted(p3), if p1.getOnReachedThreshold(p3) == nil then nil else p1.getThresholdFromEnd(p3), p1.getScrollingFrameRef(p3).current
		end, function(p3, p4, ScrollFrame)
			-- upvalues: IsEndReachedModule (upval), p1 (upval), config (upval), SignalsModule (upval)
			if p3 and p4 ~= nil and ScrollFrame ~= nil then
				local List = {}
				local Callback = nil
				local Y = ScrollFrame.AbsoluteCanvasSize.Y
				local Y1 = ScrollFrame.AbsoluteWindowSize.Y
				
				local function evaluate()
					-- upvalues: IsEndReachedModule (upval), ScrollFrame (copy), Y1 (ref), Y (ref), p4 (copy), p1 (upval), config (upval)
					local IsEndReachedModule1 = IsEndReachedModule(ScrollFrame.CanvasPosition.Y, Y1, Y, p4, p1.getRealContentEnd(false))
					
					if not IsEndReachedModule1 and config.current then
						config.current = false
						
						return
					end
					if IsEndReachedModule1 and not config.current then
						config.current = true
						local OnReachedThreshold: () -> () = p1.getOnReachedThreshold(false)
						
						if OnReachedThreshold then
							OnReachedThreshold()
						end
					end
				end
				
				local function refreshSizesAndEvaluate()
					-- upvalues: Y (ref), ScrollFrame (copy), Y1 (ref), evaluate (copy)
					Y = ScrollFrame.AbsoluteCanvasSize.Y
					Y1 = ScrollFrame.AbsoluteWindowSize.Y
					evaluate()
				end
				
				table.insert(List, ScrollFrame:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(refreshSizesAndEvaluate))
				table.insert(List, ScrollFrame:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(refreshSizesAndEvaluate))
				table.insert(List, ScrollFrame:GetPropertyChangedSignal("CanvasPosition"):Connect(evaluate))
				Callback = refreshSizesAndEvaluate
				local Flag = false
				local Effect = SignalsModule.createEffect(function(p5)
					-- upvalues: p1 (upval), Flag (ref), evaluate (copy)
					p1.getRealContentEnd(p5)
					
					if Flag then
						evaluate()
					end
				end)
				Flag = true
				local Flag1 = false
				task.defer(function()
					-- upvalues: Flag1 (ref), Callback (ref)
					if not Flag1 then
						Callback()
					end
				end)
				
				return function()
					-- upvalues: Flag1 (ref), Effect (copy), List (copy)
					Flag1 = true
					Effect()
					
					for _, Connection in List do
						Connection:Disconnect()
					end
				end
			else
				return nil
			end
		end)
	end)
end