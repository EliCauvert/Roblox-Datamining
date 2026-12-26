-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent.Parent
local Parent2 = Parent1.Parent
local RoactModule = require(Parent2.Roact)
local Uiblox = require(Parent2.BuilderIcons).Migration.uiblox
local FoundationModule = require(Parent2.Foundation)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UseTextSizeOffsetFunction = FoundationModule.Hooks.useTextSizeOffset
local ScaleSliceToResolutionModule = require(Parent1.App.ImageSet.scaleSliceToResolution)
local ImagesInverseModule = require(Parent1.App.ImageSet.ImagesInverse)
local GetBuilderIconElementModule = require(Parent.getBuilderIconElement)

return function(p1, p2: number)
	-- upvalues: RoactModule (copy), Uiblox (copy), UseTokensFunction (copy), UseTextSizeOffsetFunction (copy), ImagesInverseModule (copy), GetBuilderIconElementModule (copy), ScaleSliceToResolutionModule (copy)
	assert(p2 > 0, "resolutionScale for ImageSet must be greater than 0! got " .. tostring(p2))
	
	return RoactModule.forwardRef(function(List, p3)
		-- upvalues: RoactModule (upval), Uiblox (upval), UseTokensFunction (upval), UseTextSizeOffsetFunction (upval), ImagesInverseModule (upval), GetBuilderIconElementModule (upval), p1 (copy), p2 (copy), ScaleSliceToResolutionModule (upval)
		local Map = {
			[RoactModule.Ref] = p3,
			[RoactModule.Children] = List[RoactModule.Children]
		}
		local v1 = nil
		local Image = nil
		local Flag = false
		local Flag1 = false
		
		for i, Value in pairs(List) do
			if i ~= "Image" or typeof(Value) ~= "table" then
				Map[i] = Value
				continue
			end
			if Uiblox[Value.Image] then
				Flag1 = true
				Image = Value.Image
			else
				Flag = true
				v1 = Value
			end
		end
		local UseTokensResult = UseTokensFunction()
		local UseTextSizeOffsetResult = UseTextSizeOffsetFunction()
		
		if Flag or Flag1 then
			local Image1 = if Flag1 then Image else ImagesInverseModule[v1]
			
			if Image1 and Uiblox[Image1] then
				if not UseTokensResult.Stroke then
					error(`No StyleProvider in tree for migrated icon ImageSetComponent.\n UIBlox Icon: {Image1}, BuilderIcon: {Uiblox[Image1]}`)
				end
				return GetBuilderIconElementModule(Map, p1, Uiblox[Image1], Image1, UseTokensResult, UseTextSizeOffsetResult, UseTokensResult.Stroke.Standard)
			end
		end
		if Flag then
			for i, Value in pairs(v1) do
				if not Map[i] then
					Map[i] = Value
					continue
				end
				if i == "ImageRectOffset" then
					Map[i] = Value + Map[i] * p2
				elseif i == "ImageRectSize" then
					Map[i] *= p2
				end
			end
		end
		if Flag then
			Map = ScaleSliceToResolutionModule(Map, p2)
		end
		return RoactModule.createElement(p1, Map)
	end)
end