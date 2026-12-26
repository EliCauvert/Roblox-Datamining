-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.ViewRecycler)

local function distanceFromEnd(ScrollFrame) --[[ Line: 9 | Recovered 2 calls inlined by the compiler ]]
	return ScrollFrame.AbsoluteCanvasSize.Y - ScrollFrame.AbsoluteWindowSize.Y - ScrollFrame.CanvasPosition.Y
end

return function(ScrollFrame, p1)
	-- upvalues: ReactModule (copy), distanceFromEnd (copy)
	ReactModule.useEffect(function()
		-- upvalues: ScrollFrame (copy), p1 (copy), distanceFromEnd (upval)
		if ScrollFrame == nil then
			return nil
		else
			local Y = ScrollFrame.AbsoluteWindowSize.Y
			local IsDistanceFromEndResultBelow = distanceFromEnd(ScrollFrame) <= 1
			local DeferredThread = nil
			local Connection = ScrollFrame:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
				-- upvalues: ScrollFrame (copy), Y (ref), DeferredThread (ref), IsDistanceFromEndResultBelow (ref), distanceFromEnd (upval)
				if ScrollFrame.AbsoluteWindowSize.Y == Y and DeferredThread == nil then
					IsDistanceFromEndResultBelow = distanceFromEnd(ScrollFrame) <= 1
				end
			end)
			local Connection1 = ScrollFrame:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(function()
				-- upvalues: ScrollFrame (copy), Y (ref), IsDistanceFromEndResultBelow (ref), DeferredThread (ref), p1 (upval)
				local Y1 = ScrollFrame.AbsoluteWindowSize.Y
				
				if Y1 == Y then return end
				Y = Y1
				
				if IsDistanceFromEndResultBelow and DeferredThread == nil then
					DeferredThread = task.defer(function()
						-- upvalues: DeferredThread (upval), p1 (upval)
						DeferredThread = nil
						local Current = p1.current
						
						if Current ~= nil then
							Current.scrollToEnd()
						end
					end)
				end
			end)
			
			return function()
				-- upvalues: Connection (copy), Connection1 (copy), DeferredThread (ref)
				Connection:Disconnect()
				Connection1:Disconnect()
				
				if DeferredThread ~= nil then
					task.cancel(DeferredThread)
				end
			end
		end
	end, { ScrollFrame, p1 })
end