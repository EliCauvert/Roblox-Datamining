-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local SignalsModule = require(script:FindFirstAncestor("PeopleReactView").Parent.Signals)

return function()
	-- upvalues: SignalsModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(0)
	local Signal1, Signal2_1 = SignalsModule.createSignal(0)
	local Signal3, Signal2_2 = SignalsModule.createSignal(0)
	local Signal4, Signal2_3 = SignalsModule.createSignal(0)
	local Connection = nil
	local Connection1 = nil
	local Connection2 = nil
	
	return {
		getAbsolutePositionY = Signal,
		getAbsoluteSizeY = Signal1,
		getCanvasPositionY = SignalsModule.createComputed(function(p1)
			-- upvalues: Signal3 (copy), Signal4 (copy)
			return Signal3(p1) + Signal4(p1)
		end),
		setScrollingFrame = function(Frame: Frame)
			-- upvalues: Connection (ref), Connection1 (ref), Connection2 (ref), Signal2 (copy), Signal2_1 (copy), Signal2_2 (copy)
			if Connection then
				Connection:Disconnect()
			end
			if Connection1 then
				Connection1:Disconnect()
			end
			if Connection2 then
				Connection2:Disconnect()
			end
			Signal2(Frame.AbsolutePosition.Y)
			Signal2_1(Frame.AbsoluteSize.Y)
			Signal2_2(Frame.CanvasPosition.Y)
			Connection = Frame:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()
				-- upvalues: Signal2 (upval), Frame (copy)
				Signal2(Frame.AbsolutePosition.Y)
			end)
			Connection1 = Frame:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
				-- upvalues: Signal2_1 (upval), Frame (copy)
				Signal2_1(Frame.AbsoluteSize.Y)
			end)
			Connection2 = Frame:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
				-- upvalues: Signal2_2 (upval), Frame (copy)
				Signal2_2(Frame.CanvasPosition.Y)
			end)
		end,
		setCanvasPositionYOffset = Signal2_3,
		cleanUp = function()
			-- upvalues: Connection (ref), Connection1 (ref), Connection2 (ref)
			if Connection then
				Connection:Disconnect()
			end
			if Connection1 then
				Connection1:Disconnect()
			end
			if Connection2 then
				Connection2:Disconnect()
			end
		end
	}
end