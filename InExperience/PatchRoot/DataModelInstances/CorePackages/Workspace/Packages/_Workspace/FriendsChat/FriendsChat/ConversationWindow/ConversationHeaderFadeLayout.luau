-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local ReactModule = require(script:FindFirstAncestor("FriendsChat").Parent.React)

return {
	getHeaderOverlapPadding = function(p1)
		return p1:map(function(p2): UDim
			return UDim.new(0, -p2)
		end)
	end,
	getHeaderVisibleHeight = function(Height, Value: number)
		-- upvalues: ReactModule (copy)
		if type(Value) == "number" then
			local A = 1 - math.clamp(Value, 0, 1)
			
			return Height:map(function(Scale)
				-- upvalues: A (copy)
				return Scale * A
			end)
		elseif Value == nil then
			return Height
		else
			return ReactModule.joinBindings({ height = Height, fade = Value }):map(function(p1)
				return p1.height * (1 - math.clamp(p1.fade, 0, 1))
			end)
		end
	end,
	getContentTopPadding = function(Height, VisibleHeight, CanvasY)
		-- upvalues: ReactModule (copy)
		return ReactModule.joinBindings({
			height = Height,
			visibleHeight = VisibleHeight,
			canvasY = CanvasY
		}):map(function(p1): number
			return p1.height - math.min(p1.height - p1.visibleHeight, (math.max(p1.height - p1.canvasY, 0)))
		end)
	end,
	getHeaderInteractable = function(A: number)
		if type(A) == "number" then
			return A < 1
		elseif A == nil then
			return true
		else
			return A:map(function(A: number): boolean
				return A < 1
			end)
		end
	end
}