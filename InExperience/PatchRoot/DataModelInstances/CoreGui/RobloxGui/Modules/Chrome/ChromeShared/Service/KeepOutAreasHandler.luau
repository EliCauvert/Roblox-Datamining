-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local ReactModule = require(CorePackages.Packages.React)
local UseSelectorFunction = require(CorePackages.Workspace.Packages.RoactUtils).Hooks.RoactRodux.useSelector

local function v3(Vector, Vector1, List)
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

local function v4(p1, List): Rect
	-- upvalues: GuiService (copy), v3 (copy)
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
	local _Vector2 = Vector2.new(p1.X, GuiInset.Y)
	local v1 = v3(Vector2.new(0, 0), _Vector2, List1)
	local v2: Rect? = nil
	
	for _, Value1 in ipairs(v1) do
		if not v2 or v2.Width < Value1.Size.X then
			v2 = Rect.new(Value1.Position.X, Value1.Position.Y, Value1.Position.X + Value1.Size.X, Value1.Position.Y + Value1.Size.Y)
		end
	end
	return v2
end

local function v5(p2, p3) --[[ Line: 117 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: v4 (copy), GuiService (copy)
	local TopbarInset = v4(p2, p3)
	
	if TopbarInset then
		GuiService:SetTopbarInset(TopbarInset)
	end
end

function KeepOutAreasHandler(_)
	-- upvalues: UseSelectorFunction (copy), ReactModule (copy), v4 (copy), GuiService (copy), v5 (copy)
	local UseSelectorResult = UseSelectorFunction(function(p2)
		return p2.displayOptions.screenSize
	end)
	local UseSelectorResult1 = UseSelectorFunction(function(p2)
		return p2.displayOptions.keepOutAreas
	end)
	ReactModule.useEffect(function()
		-- upvalues: UseSelectorResult (copy), UseSelectorResult1 (copy), v4 (upval), GuiService (upval), v5 (upval)
		v5(UseSelectorResult, UseSelectorResult1)
	end, { UseSelectorResult, UseSelectorResult1 })
end

return KeepOutAreasHandler