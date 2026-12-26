-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local ReactModule = require(script:FindFirstAncestor("ServerDrivenUi").Parent.React)
local LuaAppSduiSlotOverlayZIndex = game:DefineFastFlag("LuaAppSduiSlotOverlayZIndex", false)
local Data = {
	topLeftSlot = {
		AnchorPoint = Vector2.zero,
		Position = UDim2.fromScale(0, 0)
	},
	topMiddleSlot = {
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.fromScale(0.5, 0)
	},
	topRightSlot = {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.fromScale(1, 0)
	},
	centerLeftSlot = {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.fromScale(0, 0.5)
	},
	centerMiddleSlot = {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5)
	},
	centerRightSlot = {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.fromScale(1, 0.5)
	},
	bottomLeftSlot = {
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.fromScale(0, 1)
	},
	bottomMiddleSlot = {
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.fromScale(0.5, 1)
	},
	bottomRightSlot = {
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.fromScale(1, 1)
	}
}

return ReactModule.memo(function(Frames)
	-- upvalues: ReactModule (copy), Data (copy), LuaAppSduiSlotOverlayZIndex (copy)
	local LayoutOrder = Frames.layoutOrder
	local AnchorPoint = Frames.anchorPoint
	local AutomaticSize = Frames.automaticSize
	local Size = Frames.size
	local Position = Frames.position
	local Padding = Frames.padding or 0
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: ReactModule (upval), Padding (copy), Data (upval), Frames (copy)
		local Data1 = {
			UIPadding = ReactModule.createElement("UIPadding", {
				PaddingLeft = UDim.new(0, Padding),
				PaddingTop = UDim.new(0, Padding),
				PaddingRight = UDim.new(0, Padding),
				PaddingBottom = UDim.new(0, Padding)
			})
		}
		
		for i, Entry in Data do
			if Frames[i] ~= nil then
				Data1[i] = ReactModule.createElement("Frame", {
					AnchorPoint = Entry.AnchorPoint,
					AutomaticSize = Enum.AutomaticSize.XY,
					Position = Entry.Position,
					BackgroundTransparency = 1,
					Size = UDim2.new(0, 0, 0, 0),
					[ReactModule.Tag] = `data-testid=--sdui-slot-{i}`
				}, { item = Frames[i] })
			end
		end
		return Data1
	end, {
		Frames.topLeftSlot, Frames.topMiddleSlot, Frames.topRightSlot,
		Frames.centerLeftSlot, Frames.centerMiddleSlot, Frames.centerRightSlot,
		Frames.bottomLeftSlot, Frames.bottomMiddleSlot, Frames.bottomRightSlot, Padding
	})
	
	return ReactModule.createElement("Frame", {
		LayoutOrder = LayoutOrder,
		AnchorPoint = AnchorPoint,
		AutomaticSize = AutomaticSize,
		Size = Size or UDim2.new(1, 0, 1, 0),
		Position = Position,
		BackgroundTransparency = 1,
		ZIndex = if LuaAppSduiSlotOverlayZIndex then Frames.zIndex else nil,
		[ReactModule.Tag] = "data-testid=--sdui-slot-overlay"
	}, UseMemoResult)
end)