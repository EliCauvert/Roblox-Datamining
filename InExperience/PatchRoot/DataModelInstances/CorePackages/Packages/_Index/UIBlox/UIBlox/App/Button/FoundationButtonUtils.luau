-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent
local Parent2 = Parent1.Parent
local Parent3 = Parent2.Parent
local Core = Parent2.Core
local FoundationModule = require(Parent3.Foundation)
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local InputSize = FoundationModule.Enums.InputSize
local GetTextSizeModule = require(Core.Text.GetTextSize)
local Uiblox = require(Parent3.BuilderIcons).Migration.uiblox
local ButtonTypeModule = require(Parent.Enum.ButtonType)
local StandardButtonSizeModule = require(Core.Button.Enum.StandardButtonSize)
local ImagesInverseModule = require(Parent1.ImageSet.ImagesInverse)
local Map = {
	[ButtonTypeModule.Alert] = ButtonVariant.Alert,
	[ButtonTypeModule.PrimaryContextual] = ButtonVariant.Emphasis,
	[ButtonTypeModule.PrimarySystem] = ButtonVariant.SubEmphasis,
	[ButtonTypeModule.Secondary] = ButtonVariant.Subtle
}
local Map1 = {
	[StandardButtonSizeModule.Regular] = InputSize.Large,
	[StandardButtonSizeModule.Small] = InputSize.Small,
	[StandardButtonSizeModule.XSmall] = InputSize.XSmall
}
local Map2 = {
	[StandardButtonSizeModule.Regular] = false,
	[StandardButtonSizeModule.Small] = false,
	[StandardButtonSizeModule.XSmall] = true
}
local Map3 = {
	[InputSize.XSmall] = {
		padding = "Small",
		typography = "Small",
		height = "Size_600"
	},
	[InputSize.Small] = {
		padding = "Small",
		typography = "Small",
		height = "Size_800"
	},
	[InputSize.Medium] = {
		padding = "Medium",
		typography = "Medium",
		height = "Size_1000"
	},
	[InputSize.Large] = {
		padding = "Medium",
		typography = "Large",
		height = "Size_1200"
	}
}
local _Vector2 = Vector2.new(10000, 10000)

return {
	buttonMapping = Map,
	sizeMapping = Map1,
	findIcon = function(p1)
		-- upvalues: Uiblox (copy), ImagesInverseModule (copy)
		if not p1 then
			return nil
		end
		local HasUibloxEntry: boolean = p1.Image and Uiblox[p1.Image] ~= nil
		local Image = if HasUibloxEntry then p1.Image else ImagesInverseModule[p1]
		
		if Image == nil then
			warn("Icon not found")
		end
		return Image
	end,
	getSizeMapping = function(p1, Vector, p2)
		-- upvalues: Map1 (copy), InputSize (copy)
		return if p1 then Map1[p1] elseif Vector then if p2.Size.Size_1200 <= Vector.Y.Offset then InputSize.Large elseif Vector.Y.Scale > 0 then InputSize.Medium elseif p2.Size.Size_1000 <= Vector.Y.Offset then InputSize.Medium elseif p2.Size.Size_800 <= Vector.Y.Offset then InputSize.Small else InputSize.XSmall else nil
	end,
	getWidth = function(p1, p2, p3)
		-- upvalues: Map2 (copy)
		if p1 then
			local Entry = Map2[p1]
			
			if p3 == nil then
				p3 = Entry
			end
			if p3 then
				return nil
			else
				return UDim.new(1, 0)
			end
		elseif p2 then
			return p2.X
		elseif p3 then
			return nil
		else
			return UDim.new(1, 0)
		end
	end,
	getMaxWidth = function(p1, p2)
		return if p1 == nil then nil elseif p2 == nil then 640 else p2
	end,
	getFitContentSize = function(p1, p2, p3): Vector2?
		-- upvalues: Map1 (copy), Map3 (copy), GetTextSizeModule (copy), _Vector2 (copy)
		local Entry = if p2 then Map1[p2] else nil
		local Entry1 = if Entry then Map3[Entry] else nil
		
		if Entry1 then
			local TypographyEntry = p3.Typography["Label" .. Entry1.typography]
			
			return Vector2.new(math.ceil(GetTextSizeModule(p1, TypographyEntry.FontSize, TypographyEntry.Font, _Vector2).X) + p3.Padding[Entry1.padding] * 2, p3.Size[Entry1.height])
		else
			return nil
		end
	end,
	getTestId = function(p1)
		if p1 and #p1 ~= 0 then
			return p1:match("data%-testid=([^%s]+)")
		else
			return nil
		end
	end
}