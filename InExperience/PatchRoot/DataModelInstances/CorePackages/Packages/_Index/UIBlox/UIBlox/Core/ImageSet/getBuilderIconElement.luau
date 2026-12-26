-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.7ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent.Parent.Parent
local RoactModule = require(Parent1.Roact)
local _ = require(Parent1.React)
local BuilderIconsModule = require(Parent1.BuilderIcons)
local MigrationSizeExceptionsModule = require(Parent.migrationSizeExceptions)
local Config = { ImageLabel = "TextLabel", ImageButton = "TextButton" }
local Map = {
	["icons/common/goldrobux"] = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.new(0.97, 0.93, 0.72)),
		ColorSequenceKeypoint.new(0.6, Color3.new(0.67, 0.58, 0.36)),
		ColorSequenceKeypoint.new(1, Color3.new(0.99, 0.88, 0.64))
	}),
	["icons/common/goldrobux_small"] = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.new(0.78, 0.71, 0.43)),
		ColorSequenceKeypoint.new(0.5, Color3.new(0.65, 0.55, 0.32)),
		ColorSequenceKeypoint.new(1, Color3.new(0.83, 0.71, 0.44))
	})
}

local function v8(Vector): boolean --[[ Line: 28 | Recovered 4 calls inlined by the compiler ]]
	return not Vector or (if Vector.X.Offset == 0 then Vector.Y.Offset ~= 0 and Vector.X.Scale ~= 0 else Vector.Y.Scale ~= 0 or Vector.Y.Offset ~= 0 and Vector.X.Scale ~= 0)
end

local function v9(Vector: UDim2): UDim2
	-- upvalues: v8 (copy)
	if v8(Vector) or Vector.X.Offset == Vector.Y.Offset and Vector.X.Scale == Vector.Y.Scale or Vector.X.Offset == 0 then
		return Vector
	else
		local Smallest = math.min(Vector.X.Offset, Vector.Y.Offset)
		Vector = UDim2.fromOffset(Smallest, Smallest)
		
		return Vector
	end
end

local function v10(Vector): boolean
	-- upvalues: v8 (copy)
	local Flag: boolean = v8(Vector)
	
	if not Flag and Vector.X.Offset == 0 then
		Flag = true
	end
	return Flag
end

local function _(p1, p2, p3, p4, Scale: number)
	-- upvalues: MigrationSizeExceptionsModule (copy)
	local Offset = p1.Y.Offset
	
	if Offset ~= 0 and not p2 and not MigrationSizeExceptionsModule[p4.name] then
		local Size100 = p3.Size.Size_100
		local Size600 = p3.Size.Size_600
		
		if Size600 <= Offset and Offset <= Scale * 38 then
			Offset = Size600
			
			return Offset
		end
		Offset = math.round(Offset / Size100) * Size100
	end
	return Offset
end

return function(Tbl, Text, p1, p2, p3, p4: number, p5)
	-- upvalues: v9 (copy), v10 (copy), MigrationSizeExceptionsModule (copy), BuilderIconsModule (copy), Config (copy), RoactModule (copy), Map (copy), v8 (copy)
	assert(Tbl.ImageRectOffset == nil and Tbl.ImageRectSize == nil, "ImageRect props not supported for migration icons")
	assert(Tbl.SliceCenter == nil and Tbl.SliceScale == nil, "Image slices not supported for migration icons")
	local Copy = table.clone(Tbl)
	
	if typeof(Copy.Size) == "table" then
		local Size = Copy.Size
		Copy.Size = Size:map(v9)
		Copy.TextScaled = Size:map(v10)
		Copy.TextSize = Size:map(function(Vector)
			-- upvalues: p3 (copy), p1 (copy), p5 (copy), MigrationSizeExceptionsModule (upval), v8 (upval)
			local Flag: boolean = v8(Vector)
			
			if not Flag and Vector.X.Offset == 0 then
				Flag = true
			end
			local p6 = p5 or 1
			local Offset = Vector.Y.Offset
			
			if Offset ~= 0 and not Flag and not MigrationSizeExceptionsModule[p1.name] then
				local Size100 = p3.Size.Size_100
				local Size600 = p3.Size.Size_600
				
				if Size600 <= Offset and Offset <= p6 * 38 then
					Offset = Size600
					
					return Offset
				end
				Offset = math.round(Offset / Size100) * Size100
			end
			return Offset
		end)
	else
		local Size = Copy.Size
		Copy.Size = v9(Size)
		local TextScaled: boolean = v8(Size)
		
		if not TextScaled and Size.X.Offset == 0 then
			TextScaled = true
		end
		Copy.TextScaled = TextScaled
		local p6 = p5 or 1
		local Offset = Size.Y.Offset
		
		if Offset ~= 0 and not TextScaled and not MigrationSizeExceptionsModule[p1.name] then
			local Size100 = p3.Size.Size_100
			local Size600 = p3.Size.Size_600
			
			if Size600 <= Offset and Offset <= p6 * 38 then
				Offset = Size600
			else
				Offset = math.round(Offset / Size100) * Size100
			end
		end
		Copy.TextSize = Offset
	end
	Copy.Text = p1.name
	Copy.FontFace = BuilderIconsModule.Font[p1.variant]
	Copy.TextColor3 = Copy.ImageColor3 or p3.Color.Content.Emphasis.Color3
	Copy.TextTransparency = Copy.ImageTransparency or p3.Color.Content.Emphasis.Transparency
	Copy.ImageColor3 = nil
	Copy.ImageTransparency = nil
	Copy.ResampleMode = nil
	Copy.ScaleType = nil
	Copy.TileSize = nil
	Copy.Image = nil
	local Setting = Config[Text]
	
	if Setting == nil then
		error("Unsupported inner component for image set icon migration: " .. Text)
	end
	local T = nil
	
	if p4 > 0 then
		if T == nil then
			T = {}
		end
		T.UITextSizeConstraint = RoactModule.createElement("UITextSizeConstraint", { MaxTextSize = Copy.TextSize })
	end
	local Entry = Map[p2]
	
	if Entry then
		if T == nil then
			T = {}
		end
		Copy.TextColor3 = Color3.new(1, 1, 1)
		T.UIGradient = RoactModule.createElement("UIGradient", { Rotation = 90, Color = Entry })
	end
	if T == nil then
		return RoactModule.createElement(Setting, Copy)
	else
		T.Children = RoactModule.createFragment(Tbl[RoactModule.Children])
		
		return RoactModule.createElement(Setting, Copy, T)
	end
end