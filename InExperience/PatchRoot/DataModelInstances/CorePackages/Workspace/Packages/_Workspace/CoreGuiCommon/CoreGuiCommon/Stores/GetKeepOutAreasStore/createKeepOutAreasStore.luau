-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local GuiService = game:GetService("GuiService")
local Parent = script.Parent.Parent.Parent.Parent
local SignalsModule = require(Parent.Signals)
local CryoModule = require(Parent.Cryo)
local DisplayModule = require(Parent.Display)
local CreateSignalFunction = SignalsModule.createSignal
local CreateEffectFunction = SignalsModule.createEffect

return function()
	-- upvalues: CreateSignalFunction (copy), CryoModule (copy), GuiService (copy), DisplayModule (copy), CreateEffectFunction (copy)
	local Signal, Signal2 = CreateSignalFunction({}, CryoModule.Dictionary.equals)
	
	local function v7(Vector, Vector1, List)
		local List1 = {}
		local Y = Vector.Y
		local X: number = Vector1.X
		local YDelta = Vector1.Y - Y
		local X1 = Vector.X
		local X2 = 0
		
		for _, Value in ipairs(List) do
			local NewX = X1 + X2
			table.insert(List1, {
				Position = { X = NewX, Y = Y },
				Size = { X = Value.position.X - NewX, Y = YDelta }
			})
			X1 = Value.position.X
			X2 = Value.size.X
		end
		local NewX = X1 + X2
		table.insert(List1, {
			Position = { X = NewX, Y = Y },
			Size = { X = X - NewX, Y = YDelta }
		})
		
		return List1
	end
	
	local function v8(List): Rect
		-- upvalues: GuiService (upval), DisplayModule (upval), v7 (copy)
		local List1 = {}
		
		for _, Value in pairs(List) do
			table.insert(List1, {
				id = Value.id,
				size = Value.size,
				position = Value.position
			})
		end
		table.sort(List1, function(A, B): boolean
			return A.position.X < B.position.X and A.position.X + A.size.X < B.size.X + B.position.X
		end)
		local GuiInset, _ = GuiService:GetGuiInset()
		local _Vector2 = Vector2.new(DisplayModule.GetDisplayStore(false).getViewportSize(false).X, GuiInset.Y)
		local v1 = v7(Vector2.new(0, 0), _Vector2, List1)
		local v2: Rect? = nil
		
		for _, Value1 in ipairs(v1) do
			if not v2 or v2.Width < Value1.Size.X then
				v2 = Rect.new(Value1.Position.X, Value1.Position.Y, Value1.Position.X + Value1.Size.X, Value1.Position.Y + Value1.Size.Y)
			end
		end
		return v2
	end
	
	local function setKeepOutArea(Id, Position, Size)
		-- upvalues: Signal2 (copy), CryoModule (upval), Signal (copy)
		Signal2(CryoModule.Dictionary.join(Signal(false), { [Id] = { id = Id, position = Position, size = Size } }))
	end
	
	local function removeKeepOutArea(Key)
		-- upvalues: Signal (copy), Signal2 (copy)
		local SignalResult = Signal(false)
		SignalResult[Key] = nil
		Signal2(SignalResult)
	end
	
	local Effect = CreateEffectFunction(function(p1)
		-- upvalues: DisplayModule (upval), v8 (copy), Signal (copy), GuiService (upval)
		local _ = DisplayModule.GetDisplayStore(p1).getViewportSize(p1)
		local TopbarInset = v8(Signal(p1))
		
		if TopbarInset then
			GuiService:SetTopbarInset(TopbarInset)
		end
	end)
	
	return {
		getKeepOutAreas = Signal,
		setKeepOutArea = setKeepOutArea,
		removeKeepOutArea = removeKeepOutArea,
		cleanup = function()
			-- upvalues: Effect (copy)
			Effect()
		end
	}
end