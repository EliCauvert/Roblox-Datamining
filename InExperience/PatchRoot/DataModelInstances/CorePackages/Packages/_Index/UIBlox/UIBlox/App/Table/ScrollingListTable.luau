-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Parent = script.Parent.Parent.Parent
local Core = Parent.Core
local Parent1 = Parent.Parent
local ReactModule = require(Parent1.React)
local VirtualizedList = require(Parent1.VirtualizedList).VirtualizedList
local CryoModule = require(Parent1.Cryo)
local WithStyleModule = require(Core.Style.withStyle)
local Config = { selectable = true, size = UDim2.fromScale(1, 1) }

return function(p1)
	-- upvalues: WithStyleModule (copy), CryoModule (copy), Config (copy), ReactModule (copy), VirtualizedList (copy)
	return WithStyleModule(function(p2)
		-- upvalues: CryoModule (upval), Config (upval), p1 (copy), ReactModule (upval), VirtualizedList (upval)
		local JoinResult = CryoModule.Dictionary.join(Config, p1)
		local Data = {}
		local Cells = JoinResult.cells
		
		for LayoutOrder, Cell in ipairs(Cells) do
			local Text = "Cell " .. LayoutOrder
			Data[Text] = ReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				LayoutOrder = LayoutOrder,
				Size = UDim2.fromScale(1, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				Name = Text
			}, {
				Content = Cell,
				Divider = LayoutOrder < #Cells and ReactModule.createElement("Frame", {
					BorderSizePixel = 0,
					ZIndex = 100,
					Size = UDim2.new(1, -24, 0, 1),
					Position = UDim2.new(0, 24, 1, -1),
					BackgroundColor3 = p2.Theme.Divider.Color,
					BackgroundTransparency = p2.Theme.Divider.Transparency
				}) or nil
			})
		end
		return ReactModule.createElement(VirtualizedList, {
			Size = JoinResult.size,
			data = Data,
			renderItem = function(p3)
				return p3.item
			end,
			getItemCount = function(_): number
				-- upvalues: Cells (copy)
				return #Cells
			end,
			getItem = function(p3, p4)
				return p3["Cell " .. tostring(p4)]
			end,
			keyExtractor = function(_, p3): string
				return "Cell " .. tostring(p3)
			end,
			style = {
				BackgroundTransparency = 1,
				ScrollBarThickness = 0,
				AnchorPoint = JoinResult.anchorPoint,
				Position = JoinResult.position,
				LayoutOrder = JoinResult.layoutOrder,
				Name = JoinResult.Name or "ListTable",
				Selectable = JoinResult.selectable
			},
			contentContainerStyle = { BackgroundTransparency = 1 }
		})
	end)
end