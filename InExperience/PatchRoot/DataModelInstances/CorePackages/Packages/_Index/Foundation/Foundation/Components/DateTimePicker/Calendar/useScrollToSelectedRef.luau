-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local _ = require(Foundation.Components.Dropdown)

return function(p1, Id)
	-- upvalues: ReactModule (copy)
	local UseRefResult = ReactModule.useRef(nil)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy)
		if UseRefResult.current then
			for _, Connection in UseRefResult.current do
				Connection:Disconnect()
			end
			UseRefResult.current = nil
		end
	end, {})
	local UseResult1 = ReactModule.useCallback(function(ScrollFrame)
		-- upvalues: UseResult (copy), p1 (copy), Id (copy), UseRefResult (copy)
		UseResult()
		
		if not ScrollFrame then return end
		local function scrollToSelected(): boolean
			-- upvalues: p1 (upval), ScrollFrame (copy), Id (upval)
			local CountP0 = #p1
			local Y: number = ScrollFrame.AbsoluteCanvasSize.Y
			local Y1: number = ScrollFrame.AbsoluteWindowSize.Y
			
			if CountP0 == 0 or Y1 <= 0 or Y <= Y1 then
				return false
			end
			local YRatio = Y / CountP0
			local A = 0
			
			for i, Value in p1 do
				if Value.id == Id then
					A = i - 1
					break
				end
			end
			ScrollFrame.CanvasPosition = Vector2.new(0, (math.clamp(A * YRatio - Y1 / 2 + YRatio / 2, 0, Y - Y1)))
			
			return true
		end
		
		if not scrollToSelected() then
			local function onSizeChanged()
				-- upvalues: scrollToSelected (copy), UseResult (upval)
				if scrollToSelected() then
					UseResult()
				end
			end
			
			UseRefResult.current = {
				ScrollFrame:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(onSizeChanged),
				ScrollFrame:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(onSizeChanged)
			}
		end
	end, { p1, Id, UseResult })
	ReactModule.useEffect(function()
		-- upvalues: UseResult (copy)
		return UseResult
	end, { UseResult })
	
	return UseResult1
end