local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local FoundationCloudAssetsModule = require(Parent.FoundationCloudAssets)
local FoundationImagesModule = require(Parent.FoundationImages)
local ReactModule = require(Parent.React)
local ReactIsModule = require(Parent.ReactIs)
local UseOnLoadedModule = require(script.Parent.useOnLoaded)
local Assets = FoundationCloudAssetsModule.Assets
local InteractableModule = require(Foundation.Components.Interactable)
local Images = FoundationImagesModule.Images
local IconImagesDEPRECATED = FoundationImagesModule.IconImages_DEPRECATED
local GetScaledSliceModule = require(script.Parent.ImageSet.getScaledSlice)
local IsCloudAssetModule = require(script.Parent.CloudAsset.isCloudAsset)
local IsFoundationImageModule = require(script.Parent.ImageSet.isFoundationImage)
local GuiObjectChildrenModule = require(Foundation.Utility.GuiObjectChildren)
local _ = require(Foundation.Components.Types)
local IndexBindableModule = require(Foundation.Utility.indexBindable)
local UseDefaultTagsModule = require(Foundation.Utility.useDefaultTags)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local WithGuiObjectPropsModule = require(Foundation.Utility.withGuiObjectProps)
local UseStyleTagsModule = require(Foundation.Providers.Style.useStyleTags)
local config = {
	AutoLocalize = false,
	AutoButtonColor = false,
	BorderSizePixel = 0,
	isDisabled = false
}

local function _(Vector)
	return Vector.X / Vector.Y
end

local IsDEV = _G.__DEV__ == true

local _ = function(p1)
	-- upvalues: IconImagesDEPRECATED (copy), IsDEV (copy), Images (copy)
	local IconImagesDEPRECATEDEntry = IconImagesDEPRECATED[p1]
	
	return if IconImagesDEPRECATEDEntry then IconImagesDEPRECATEDEntry elseif IsDEV then Images[p1] else rawget(Images, p1)
end

local _ = function(p1)
	-- upvalues: IsFoundationImageModule (copy), IsCloudAssetModule (copy), IconImagesDEPRECATED (copy), IsDEV (copy), Images (copy)
	if not IsFoundationImageModule(p1) then
		return false
	end
	local IsCloudAssetModule1 = IsCloudAssetModule(p1)
	
	if not IsCloudAssetModule1 then
		local IconImagesDEPRECATEDEntry = IconImagesDEPRECATED[p1]
		IsCloudAssetModule1 = (if IconImagesDEPRECATEDEntry then IconImagesDEPRECATEDEntry elseif IsDEV then Images[p1] else rawget(Images, p1)) ~= nil
	end
	return IsCloudAssetModule1
end

local list = {
	function(p1)
		return p1.center
	end,
	function(p1)
		return p1.scale
	end,
	function(p1)
		-- upvalues: IsFoundationImageModule (copy), IsCloudAssetModule (copy), IconImagesDEPRECATED (copy), IsDEV (copy), Images (copy)
		if not IsFoundationImageModule(p1) then
			return false
		end
		local v1 = IsCloudAssetModule(p1)
		
		if not v1 then
			local v2 = IconImagesDEPRECATED[p1]
			v1 = (if v2 then v2 elseif IsDEV then Images[p1] else rawget(Images, p1)) ~= nil
		end
		return v1
	end
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), ReactModule (copy), ReactIsModule (copy), IsCloudAssetModule (copy), IsFoundationImageModule (copy), Assets (copy), IconImagesDEPRECATED (copy), IsDEV (copy), Images (copy), GetScaledSliceModule (copy), list (copy), UseStyleTagsModule (copy), UseDefaultTagsModule (copy), UseOnLoadedModule (copy), IndexBindableModule (copy), WithGuiObjectPropsModule (copy), InteractableModule (copy), GuiObjectChildrenModule (copy)
	local Button = nil
	local AspectRatio = nil
	local UseStateResult = nil
	local UseStateResult2 = nil
	local CResult = ReactCompilerRuntimeModule.c(23)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	Button = WithDefaultsModuleResult
	local HasOnStateChanged: boolean = Button.onStateChanged ~= nil or Button.onActivated ~= nil or Button.onSecondaryActivated ~= nil
	AspectRatio = Button.aspectRatio
	UseStateResult, UseStateResult2 = ReactModule.useState(false)
	ReactModule.useEffect(function()
		-- upvalues: ReactIsModule (upval), Button (ref), UseStateResult2 (ref), IsCloudAssetModule (upval), ReactModule (upval)
		if not ReactIsModule.isBinding(Button.Image) then return end
		local Image = Button.Image
		UseStateResult2(IsCloudAssetModule(Image:getValue()))
		local SubscribeToBindingResult = ReactModule.__subscribeToBinding(Image, function(p2)
			-- upvalues: UseStateResult2 (upval), IsCloudAssetModule (upval)
			UseStateResult2(IsCloudAssetModule(p2))
		end)
		
		return function()
			-- upvalues: SubscribeToBindingResult (copy)
			SubscribeToBindingResult()
		end
	end, { Button.Image, AspectRatio })
	local UseMemoResult, UseMemoResult2, UseMemoResult3, UseMemoResult4 = ReactModule.useMemo(function()
		-- upvalues: Button (ref), AspectRatio (ref), ReactIsModule (upval), IsFoundationImageModule (upval), IsCloudAssetModule (upval), Assets (upval), IconImagesDEPRECATED (upval), IsDEV (upval), Images (upval), UseStateResult (ref)
		local Image = Button.Image
		local Offset = if Button.imageRect then Button.imageRect.offset else nil
		local Size = if Button.imageRect then Button.imageRect.size else nil
		local MapResult = AspectRatio
		
		if ReactIsModule.isBinding(Button.Image) then
			local function _(p2)
				-- upvalues: Button (upval), IsFoundationImageModule (upval), IsCloudAssetModule (upval), Assets (upval), IconImagesDEPRECATED (upval), IsDEV (upval), Images (upval), AspectRatio (upval)
				return Button.Image:map(function(p3)
					-- upvalues: IsFoundationImageModule (upval), IsCloudAssetModule (upval), Assets (upval), p2 (copy), IconImagesDEPRECATED (upval), IsDEV (upval), Images (upval), AspectRatio (upval), Button (upval)
					if not IsFoundationImageModule(p3) then
						return if p2 == "Image" then p3 elseif p2 == "ImageRectOffset" and Button.imageRect then Button.imageRect.offset elseif p2 == "ImageRectSize" and Button.imageRect then Button.imageRect.size else nil
					elseif not IsCloudAssetModule(p3) then
						local IconImagesDEPRECATEDEntry = IconImagesDEPRECATED[p3]
						local IconImagesDEPRECATEDEntry1 = if IconImagesDEPRECATEDEntry then IconImagesDEPRECATEDEntry elseif IsDEV then Images[p3] else rawget(Images, p3)
						
						return if p2 == "AspectRatio" then AspectRatio elseif IconImagesDEPRECATEDEntry1 then IconImagesDEPRECATEDEntry1[p2] elseif p2 == "Image" then p3 else nil
					else
						local Asset = Assets[p3]
						
						if p2 == "Image" then
							return Asset.assetId
						elseif p2 == "AspectRatio" then
							local Size = Asset.size
							
							return Size.X / Size.Y
						else
							return nil
						end
					end
				end)
			end
			
			if UseStateResult then
				local v1 = "AspectRatio"
				MapResult = Button.Image:map(function(p2)
					-- upvalues: IsFoundationImageModule (upval), IsCloudAssetModule (upval), Assets (upval), v1 (copy), IconImagesDEPRECATED (upval), IsDEV (upval), Images (upval), AspectRatio (upval), Button (upval)
					if not IsFoundationImageModule(p2) then
						return if v1 == "Image" then p2 elseif v1 == "ImageRectOffset" and Button.imageRect then Button.imageRect.offset elseif v1 == "ImageRectSize" and Button.imageRect then Button.imageRect.size else nil
					elseif not IsCloudAssetModule(p2) then
						local IconImagesDEPRECATEDEntry = IconImagesDEPRECATED[p2]
						local IconImagesDEPRECATEDEntry1 = if IconImagesDEPRECATEDEntry then IconImagesDEPRECATEDEntry elseif IsDEV then Images[p2] else rawget(Images, p2)
						
						return if v1 == "AspectRatio" then AspectRatio elseif IconImagesDEPRECATEDEntry1 then IconImagesDEPRECATEDEntry1[v1] elseif v1 == "Image" then p2 else nil
					else
						local Asset = Assets[p2]
						
						if v1 == "Image" then
							return Asset.assetId
						elseif v1 == "AspectRatio" then
							local Size = Asset.size
							
							return Size.X / Size.Y
						else
							return nil
						end
					end
				end)
			else
				MapResult = AspectRatio
			end
			local v2 = "Image"
			Image = Button.Image:map(function(p2)
				-- upvalues: IsFoundationImageModule (upval), IsCloudAssetModule (upval), Assets (upval), v2 (copy), IconImagesDEPRECATED (upval), IsDEV (upval), Images (upval), AspectRatio (upval), Button (upval)
				if not IsFoundationImageModule(p2) then
					return if v2 == "Image" then p2 elseif v2 == "ImageRectOffset" and Button.imageRect then Button.imageRect.offset elseif v2 == "ImageRectSize" and Button.imageRect then Button.imageRect.size else nil
				elseif not IsCloudAssetModule(p2) then
					local IconImagesDEPRECATEDEntry = IconImagesDEPRECATED[p2]
					local IconImagesDEPRECATEDEntry1 = if IconImagesDEPRECATEDEntry then IconImagesDEPRECATEDEntry elseif IsDEV then Images[p2] else rawget(Images, p2)
					
					return if v2 == "AspectRatio" then AspectRatio elseif IconImagesDEPRECATEDEntry1 then IconImagesDEPRECATEDEntry1[v2] elseif v2 == "Image" then p2 else nil
				else
					local Asset = Assets[p2]
					
					if v2 == "Image" then
						return Asset.assetId
					elseif v2 == "AspectRatio" then
						local Size = Asset.size
						
						return Size.X / Size.Y
					else
						return nil
					end
				end
			end)
			local v3 = "ImageRectOffset"
			Offset = Button.Image:map(function(p2)
				-- upvalues: IsFoundationImageModule (upval), IsCloudAssetModule (upval), Assets (upval), v3 (copy), IconImagesDEPRECATED (upval), IsDEV (upval), Images (upval), AspectRatio (upval), Button (upval)
				if not IsFoundationImageModule(p2) then
					return if v3 == "Image" then p2 elseif v3 == "ImageRectOffset" and Button.imageRect then Button.imageRect.offset elseif v3 == "ImageRectSize" and Button.imageRect then Button.imageRect.size else nil
				elseif not IsCloudAssetModule(p2) then
					local IconImagesDEPRECATEDEntry = IconImagesDEPRECATED[p2]
					local IconImagesDEPRECATEDEntry1 = if IconImagesDEPRECATEDEntry then IconImagesDEPRECATEDEntry elseif IsDEV then Images[p2] else rawget(Images, p2)
					
					return if v3 == "AspectRatio" then AspectRatio elseif IconImagesDEPRECATEDEntry1 then IconImagesDEPRECATEDEntry1[v3] elseif v3 == "Image" then p2 else nil
				else
					local Asset = Assets[p2]
					
					if v3 == "Image" then
						return Asset.assetId
					elseif v3 == "AspectRatio" then
						local Size = Asset.size
						
						return Size.X / Size.Y
					else
						return nil
					end
				end
			end)
			local v4 = "ImageRectSize"
			Size = Button.Image:map(function(p2)
				-- upvalues: IsFoundationImageModule (upval), IsCloudAssetModule (upval), Assets (upval), v4 (copy), IconImagesDEPRECATED (upval), IsDEV (upval), Images (upval), AspectRatio (upval), Button (upval)
				if not IsFoundationImageModule(p2) then
					return if v4 == "Image" then p2 elseif v4 == "ImageRectOffset" and Button.imageRect then Button.imageRect.offset elseif v4 == "ImageRectSize" and Button.imageRect then Button.imageRect.size else nil
				elseif not IsCloudAssetModule(p2) then
					local IconImagesDEPRECATEDEntry = IconImagesDEPRECATED[p2]
					local IconImagesDEPRECATEDEntry1 = if IconImagesDEPRECATEDEntry then IconImagesDEPRECATEDEntry elseif IsDEV then Images[p2] else rawget(Images, p2)
					
					return if v4 == "AspectRatio" then AspectRatio elseif IconImagesDEPRECATEDEntry1 then IconImagesDEPRECATEDEntry1[v4] elseif v4 == "Image" then p2 else nil
				else
					local Asset = Assets[p2]
					
					if v4 == "Image" then
						return Asset.assetId
					elseif v4 == "AspectRatio" then
						local Size = Asset.size
						
						return Size.X / Size.Y
					else
						return nil
					end
				end
			end)
			
			return Image, Offset, Size, MapResult
		else
			if typeof(Button.Image) == "string" and IsFoundationImageModule(Button.Image) then
				if IsCloudAssetModule(Button.Image) then
					local Asset = Assets[Button.Image]
					Image = Asset.assetId
					local Size1 = Asset.size
					MapResult = Size1.X / Size1.Y
					
					return Image, Offset, Size, MapResult
				end
				local Image1 = Button.Image
				local IconImagesDEPRECATEDEntry = IconImagesDEPRECATED[Image1]
				local IconImagesDEPRECATEDEntry1 = if IconImagesDEPRECATEDEntry then IconImagesDEPRECATEDEntry elseif IsDEV then Images[Image1] else rawget(Images, Image1)
				
				if IconImagesDEPRECATEDEntry1 then
					Image = IconImagesDEPRECATEDEntry1.Image
					Offset = IconImagesDEPRECATEDEntry1.ImageRectOffset
					Size = IconImagesDEPRECATEDEntry1.ImageRectSize
				end
			end
			return Image, Offset, Size, MapResult
		end
	end, {
		Button.Image,
		Button.imageRect,
		UseStateResult,
		AspectRatio,
		Images
	})
	local ScaleType = Button.ScaleType
	local ScaleType1 = nil
	local SliceCenter = nil
	local SliceScale = nil
	
	if Button.slice then
		local MapResult1 = nil
		local MapResult2 = nil
		if ReactIsModule.isBinding(Button.Image) then
			local Image = Button.Image
			local MapResult = Image.map(Image, function(p2)
				-- upvalues: IsFoundationImageModule (upval), IsCloudAssetModule (upval), IconImagesDEPRECATED (upval), IsDEV (upval), Images (upval), GetScaledSliceModule (upval), Button (ref)
				local v1 = nil
				if IsFoundationImageModule(p2) then
					v1 = IsCloudAssetModule(p2)
					
					if not v1 then
						local IconImagesDEPRECATEDEntry = IconImagesDEPRECATED[p2]
						v1 = (if IconImagesDEPRECATEDEntry then IconImagesDEPRECATEDEntry elseif IsDEV then Images[p2] else rawget(Images, p2)) ~= nil
					end
				else
					v1 = false
				end
				return if v1 then GetScaledSliceModule(Button.slice.center, Button.slice.scale) else Button.slice
			end)
			MapResult1 = MapResult.map(MapResult, list[1])
			MapResult2 = MapResult.map(MapResult, list[2])
		elseif typeof(Button.Image) == "string" then
			local Center = nil
			local Scale = nil
			if list[3](Button.Image) then
				local ScaledSliceModule = GetScaledSliceModule(Button.slice.center, Button.slice.scale)
				Center = ScaledSliceModule.center
				Scale = ScaledSliceModule.scale
			else
				Center = Button.slice.center
				Scale = Button.slice.scale
			end
			MapResult1 = Center
			MapResult2 = Scale
		else
			MapResult1 = nil
			MapResult2 = nil
		end
		SliceCenter = MapResult1
		SliceScale = MapResult2
		ScaleType1 = Enum.ScaleType.Slice
	else
		SliceCenter = nil
		SliceScale = nil
		ScaleType1 = ScaleType
	end
	Button.aspectRatio = UseMemoResult4
	local UseStyleTagsModuleResult = UseStyleTagsModule((UseDefaultTagsModule(Button.tag, if Button.backgroundStyle == nil then "gui-object-defaults" else "gui-object-defaults x-default-transparency")))
	UseOnLoadedModule(UseMemoResult, Button.onLoaded)
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: ReactIsModule (upval), Button (ref)
		return if ReactIsModule.isBinding(Button.ImageContent) then Button.ImageContent:map(function(p2)
			return if typeof(p2) == "string" then Content.fromUri(p2) else p2
		end) elseif typeof(Button.ImageContent) == "string" then Content.fromUri(Button.ImageContent) else Button.ImageContent
	end, { Button.ImageContent })
	local ImageButton1: string = if HasOnStateChanged then "ImageButton" else "ImageLabel"
	local CResultEntry1 = CResult[13]
	local CResultEntry2 = CResult[14]
	local ImageButton = CResult[15]
	
	if CResult[1] ~= Ref or CResult[2] ~= WithDefaultsModuleResult or (CResult[3] ~= HasOnStateChanged or CResult[4] ~= UseMemoResult or CResult[5] ~= UseMemoResult2 or CResult[6] ~= UseMemoResult3 or (CResult[7] ~= UseStyleTagsModuleResult or CResult[8] ~= UseMemoResult1 or CResult[9] ~= ImageButton1 or CResult[10] ~= SliceCenter or CResult[11] ~= SliceScale or CResult[12] ~= ScaleType1)) then
		local AutoButtonColor = if ImageButton1 == "ImageButton" then Button.AutoButtonColor else nil
		local ImageColor3 = nil
		
		if Button.imageStyle then
			local ImageStyle = WithDefaultsModuleResult.imageStyle
			local CResultEntry = CResult[17]
			
			if CResult[16] ~= ImageStyle then
				CResultEntry = IndexBindableModule(Button.imageStyle, "Color3")
				CResult[16] = ImageStyle
				CResult[17] = CResultEntry
			end
			ImageColor3 = CResultEntry
		else
			ImageColor3 = nil
		end
		local ImageTransparency = nil
		if Button.imageStyle then
			local ImageStyle = WithDefaultsModuleResult.imageStyle
			local Transparency = CResult[19]
			
			if CResult[18] ~= ImageStyle then
				Transparency = IndexBindableModule(Button.imageStyle, "Transparency")
				CResult[18] = ImageStyle
				CResult[19] = Transparency
			end
			ImageTransparency = Transparency
		else
			ImageTransparency = nil
		end
		CResultEntry1 = WithGuiObjectPropsModule(Button, {
			AutoButtonColor = AutoButtonColor,
			Image = UseMemoResult,
			ImageContent = UseMemoResult1,
			ImageColor3 = ImageColor3,
			ImageTransparency = ImageTransparency,
			ImageRectOffset = UseMemoResult2,
			ImageRectSize = UseMemoResult3,
			ResampleMode = Button.ResampleMode,
			ScaleType = ScaleType1,
			SliceCenter = SliceCenter,
			SliceScale = SliceScale,
			TileSize = Button.TileSize,
			ref = Ref,
			[ReactModule.Tag] = UseStyleTagsModuleResult
		})
		
		if HasOnStateChanged then
			CResultEntry2 = InteractableModule
			CResultEntry1.component = ImageButton1
			CResultEntry1.onActivated = Button.onActivated
			CResultEntry1.onSecondaryActivated = Button.onSecondaryActivated
			CResultEntry1.onStateChanged = Button.onStateChanged
			CResultEntry1.stateLayer = Button.stateLayer
			CResultEntry1.isDisabled = Button.isDisabled
			CResultEntry1.cursor = Button.cursor
			ImageButton = CResultEntry2
		else
			ImageButton = ImageButton1
		end
		CResult[1] = Ref
		CResult[2] = WithDefaultsModuleResult
		CResult[3] = HasOnStateChanged
		CResult[4] = UseMemoResult
		CResult[5] = UseMemoResult2
		CResult[6] = UseMemoResult3
		CResult[7] = UseStyleTagsModuleResult
		CResult[8] = UseMemoResult1
		CResult[9] = ImageButton1
		CResult[10] = SliceCenter
		CResult[11] = SliceScale
		CResult[12] = ScaleType1
		CResult[13] = CResultEntry1
		CResult[14] = CResultEntry2
		CResult[15] = ImageButton
	end
	local Packed = table.pack(GuiObjectChildrenModule(Button))
	local Element = CResult[23]
	
	if CResult[20] ~= WithDefaultsModuleResult or (CResult[21] ~= CResultEntry1 or CResult[22] ~= ImageButton) then
		Element = ReactModule.createElement(ImageButton, CResultEntry1, table.unpack(Packed, 1, Packed.n))
		CResult[20] = WithDefaultsModuleResult
		CResult[21] = CResultEntry1
		CResult[22] = ImageButton
		CResult[23] = Element
	end
	return Element
end))