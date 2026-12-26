-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.6ms ]]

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
local IconImagesDeprecated = FoundationImagesModule.IconImages_DEPRECATED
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
local Config = {
	AutoLocalize = false,
	AutoButtonColor = false,
	BorderSizePixel = 0,
	isDisabled = false
}

local function getAspectRatio(Size) --[[ Line: 71 | Recovered 2 calls inlined by the compiler ]]
	return Size.X / Size.Y
end

local IsDev = _G.__DEV__ == true

local function getFoundationImageAsset(Image) --[[ Line: 77 | Recovered 5 calls inlined by the compiler ]]
	-- upvalues: IconImagesDeprecated (copy), IsDev (copy), Images (copy)
	local IconImagesDeprecatedEntry = IconImagesDeprecated[Image]
	
	return if IconImagesDeprecatedEntry then IconImagesDeprecatedEntry elseif IsDev then Images[Image] else rawget(Images, Image)
end

local function shouldUseFoundationSlice(p1)
	-- upvalues: IsFoundationImageModule (copy), IsCloudAssetModule (copy), IconImagesDeprecated (copy), IsDev (copy), Images (copy), getFoundationImageAsset (copy)
	if not IsFoundationImageModule(p1) then
		return false
	end
	local IsCloudAssetModule1 = IsCloudAssetModule(p1)
	
	if not IsCloudAssetModule1 then
		IsCloudAssetModule1 = getFoundationImageAsset(p1) ~= nil
	end
	return IsCloudAssetModule1
end

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: WithDefaultsModule (copy), Config (copy), ReactModule (copy), ReactIsModule (copy), IsCloudAssetModule (copy), IsFoundationImageModule (copy), Assets (copy), IconImagesDeprecated (copy), IsDev (copy), Images (copy), GetScaledSliceModule (copy), UseDefaultTagsModule (copy), UseStyleTagsModule (copy), UseOnLoadedModule (copy), WithGuiObjectPropsModule (copy), IndexBindableModule (copy), InteractableModule (copy), GuiObjectChildrenModule (copy), getFoundationImageAsset (copy), getAspectRatio (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, Config)
	local HasOnStateChanged: boolean = WithDefaultsModuleResult.onStateChanged ~= nil or WithDefaultsModuleResult.onActivated ~= nil or WithDefaultsModuleResult.onSecondaryActivated ~= nil
	local AspectRatio = WithDefaultsModuleResult.aspectRatio
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	ReactModule.useEffect(function()
		-- upvalues: ReactIsModule (upval), WithDefaultsModuleResult (copy), UseStateResult2 (copy), IsCloudAssetModule (upval), ReactModule (upval)
		if not ReactIsModule.isBinding(WithDefaultsModuleResult.Image) then return end
		local Image = WithDefaultsModuleResult.Image
		UseStateResult2(IsCloudAssetModule(Image:getValue()))
		local SubscribeToBindingResult = ReactModule.__subscribeToBinding(Image, function(p2)
			-- upvalues: UseStateResult2 (upval), IsCloudAssetModule (upval)
			UseStateResult2(IsCloudAssetModule(p2))
		end)
		
		return function()
			-- upvalues: SubscribeToBindingResult (copy)
			SubscribeToBindingResult()
		end
	end, { WithDefaultsModuleResult.Image, AspectRatio })
	local UseMemoResult, UseMemoResult2, UseMemoResult3, UseMemoResult4 = ReactModule.useMemo(function()
		-- upvalues: WithDefaultsModuleResult (copy), AspectRatio (copy), ReactIsModule (upval), IsFoundationImageModule (upval), IsCloudAssetModule (upval), Assets (upval), IconImagesDeprecated (upval), IsDev (upval), Images (upval), UseStateResult (copy), getFoundationImageAsset (upval), getAspectRatio (upval)
		local Image = WithDefaultsModuleResult.Image
		local Offset = if WithDefaultsModuleResult.imageRect then WithDefaultsModuleResult.imageRect.offset else nil
		local Size = if WithDefaultsModuleResult.imageRect then WithDefaultsModuleResult.imageRect.size else nil
		local MapResult = AspectRatio
		
		if ReactIsModule.isBinding(WithDefaultsModuleResult.Image) then
			local function getImageBindingValue(p2)
				-- upvalues: WithDefaultsModuleResult (upval), IsFoundationImageModule (upval), IsCloudAssetModule (upval), Assets (upval), IconImagesDeprecated (upval), IsDev (upval), Images (upval), AspectRatio (upval), getFoundationImageAsset (upval), getAspectRatio (upval)
				return WithDefaultsModuleResult.Image:map(function(p3)
					-- upvalues: IsFoundationImageModule (upval), IsCloudAssetModule (upval), Assets (upval), p2 (copy), IconImagesDeprecated (upval), IsDev (upval), Images (upval), AspectRatio (upval), WithDefaultsModuleResult (upval), getFoundationImageAsset (upval), getAspectRatio (upval)
					if not IsFoundationImageModule(p3) then
						return if p2 == "Image" then p3 elseif p2 == "ImageRectOffset" and WithDefaultsModuleResult.imageRect then WithDefaultsModuleResult.imageRect.offset elseif p2 == "ImageRectSize" and WithDefaultsModuleResult.imageRect then WithDefaultsModuleResult.imageRect.size else nil
					elseif not IsCloudAssetModule(p3) then
						local FoundationImageAsset = getFoundationImageAsset(p3)
						
						return if p2 == "AspectRatio" then AspectRatio elseif FoundationImageAsset then FoundationImageAsset[p2] elseif p2 == "Image" then p3 else nil
					else
						local Asset = Assets[p3]
						
						if p2 == "Image" then
							return Asset.assetId
						elseif p2 == "AspectRatio" then
							local Size = Asset.size
							
							return getAspectRatio(Size)
						else
							return nil
						end
					end
				end)
			end
			
			if UseStateResult then
				local Str = "AspectRatio"
				MapResult = WithDefaultsModuleResult.Image:map(function(p2)
					-- upvalues: IsFoundationImageModule (upval), IsCloudAssetModule (upval), Assets (upval), Str (copy), IconImagesDeprecated (upval), IsDev (upval), Images (upval), AspectRatio (upval), WithDefaultsModuleResult (upval)
					if not IsFoundationImageModule(p2) then
						return if Str == "Image" then p2 elseif Str == "ImageRectOffset" and WithDefaultsModuleResult.imageRect then WithDefaultsModuleResult.imageRect.offset elseif Str == "ImageRectSize" and WithDefaultsModuleResult.imageRect then WithDefaultsModuleResult.imageRect.size else nil
					elseif not IsCloudAssetModule(p2) then
						local FoundationImageAsset = getFoundationImageAsset(p2)
						
						return if Str == "AspectRatio" then AspectRatio elseif FoundationImageAsset then FoundationImageAsset[Str] elseif Str == "Image" then p2 else nil
					else
						local Asset = Assets[p2]
						
						if Str == "Image" then
							return Asset.assetId
						elseif Str == "AspectRatio" then
							local Size = Asset.size
							
							return getAspectRatio(Size)
						else
							return nil
						end
					end
				end)
			else
				MapResult = AspectRatio
			end
			local Str1 = "Image"
			Image = WithDefaultsModuleResult.Image:map(function(p2)
				-- upvalues: IsFoundationImageModule (upval), IsCloudAssetModule (upval), Assets (upval), Str1 (copy), IconImagesDeprecated (upval), IsDev (upval), Images (upval), AspectRatio (upval), WithDefaultsModuleResult (upval)
				if not IsFoundationImageModule(p2) then
					return if Str1 == "Image" then p2 elseif Str1 == "ImageRectOffset" and WithDefaultsModuleResult.imageRect then WithDefaultsModuleResult.imageRect.offset elseif Str1 == "ImageRectSize" and WithDefaultsModuleResult.imageRect then WithDefaultsModuleResult.imageRect.size else nil
				elseif not IsCloudAssetModule(p2) then
					local FoundationImageAsset = getFoundationImageAsset(p2)
					
					return if Str1 == "AspectRatio" then AspectRatio elseif FoundationImageAsset then FoundationImageAsset[Str1] elseif Str1 == "Image" then p2 else nil
				else
					local Asset = Assets[p2]
					
					if Str1 == "Image" then
						return Asset.assetId
					elseif Str1 == "AspectRatio" then
						local Size = Asset.size
						
						return getAspectRatio(Size)
					else
						return nil
					end
				end
			end)
			local Str2 = "ImageRectOffset"
			Offset = WithDefaultsModuleResult.Image:map(function(p2)
				-- upvalues: IsFoundationImageModule (upval), IsCloudAssetModule (upval), Assets (upval), Str2 (copy), IconImagesDeprecated (upval), IsDev (upval), Images (upval), AspectRatio (upval), WithDefaultsModuleResult (upval)
				if not IsFoundationImageModule(p2) then
					return if Str2 == "Image" then p2 elseif Str2 == "ImageRectOffset" and WithDefaultsModuleResult.imageRect then WithDefaultsModuleResult.imageRect.offset elseif Str2 == "ImageRectSize" and WithDefaultsModuleResult.imageRect then WithDefaultsModuleResult.imageRect.size else nil
				elseif not IsCloudAssetModule(p2) then
					local FoundationImageAsset = getFoundationImageAsset(p2)
					
					return if Str2 == "AspectRatio" then AspectRatio elseif FoundationImageAsset then FoundationImageAsset[Str2] elseif Str2 == "Image" then p2 else nil
				else
					local Asset = Assets[p2]
					
					if Str2 == "Image" then
						return Asset.assetId
					elseif Str2 == "AspectRatio" then
						local Size = Asset.size
						
						return getAspectRatio(Size)
					else
						return nil
					end
				end
			end)
			local Str3 = "ImageRectSize"
			Size = WithDefaultsModuleResult.Image:map(function(p2)
				-- upvalues: IsFoundationImageModule (upval), IsCloudAssetModule (upval), Assets (upval), Str3 (copy), IconImagesDeprecated (upval), IsDev (upval), Images (upval), AspectRatio (upval), WithDefaultsModuleResult (upval)
				if not IsFoundationImageModule(p2) then
					return if Str3 == "Image" then p2 elseif Str3 == "ImageRectOffset" and WithDefaultsModuleResult.imageRect then WithDefaultsModuleResult.imageRect.offset elseif Str3 == "ImageRectSize" and WithDefaultsModuleResult.imageRect then WithDefaultsModuleResult.imageRect.size else nil
				elseif not IsCloudAssetModule(p2) then
					local FoundationImageAsset = getFoundationImageAsset(p2)
					
					return if Str3 == "AspectRatio" then AspectRatio elseif FoundationImageAsset then FoundationImageAsset[Str3] elseif Str3 == "Image" then p2 else nil
				else
					local Asset = Assets[p2]
					
					if Str3 == "Image" then
						return Asset.assetId
					elseif Str3 == "AspectRatio" then
						local Size = Asset.size
						
						return getAspectRatio(Size)
					else
						return nil
					end
				end
			end)
			
			return Image, Offset, Size, MapResult
		else
			if typeof(WithDefaultsModuleResult.Image) == "string" and IsFoundationImageModule(WithDefaultsModuleResult.Image) then
				if IsCloudAssetModule(WithDefaultsModuleResult.Image) then
					local Asset = Assets[WithDefaultsModuleResult.Image]
					Image = Asset.assetId
					local Size1 = Asset.size
					MapResult = getAspectRatio(Size1)
					
					return Image, Offset, Size, MapResult
				end
				local Image1 = WithDefaultsModuleResult.Image
				local FoundationImageAsset = getFoundationImageAsset(Image1)
				
				if FoundationImageAsset then
					Image = FoundationImageAsset.Image
					Offset = FoundationImageAsset.ImageRectOffset
					Size = FoundationImageAsset.ImageRectSize
				end
			end
			return Image, Offset, Size, MapResult
		end
	end, {
		WithDefaultsModuleResult.Image,
		WithDefaultsModuleResult.imageRect,
		UseStateResult,
		AspectRatio,
		Images
	})
	local Center = nil
	local Scale = nil
	local ScaleType = WithDefaultsModuleResult.ScaleType
	
	if WithDefaultsModuleResult.slice then
		if ReactIsModule.isBinding(WithDefaultsModuleResult.Image) then
			local MapResult = WithDefaultsModuleResult.Image:map(function(p2)
				-- upvalues: IsFoundationImageModule (upval), IsCloudAssetModule (upval), IconImagesDeprecated (upval), IsDev (upval), Images (upval), GetScaledSliceModule (upval), WithDefaultsModuleResult (copy), getFoundationImageAsset (upval)
				local v1 = nil
				if IsFoundationImageModule(p2) then
					v1 = IsCloudAssetModule(p2)
					
					if not v1 then
						v1 = getFoundationImageAsset(p2) ~= nil
					end
				else
					v1 = false
				end
				if v1 then
					return GetScaledSliceModule(WithDefaultsModuleResult.slice.center, WithDefaultsModuleResult.slice.scale)
				else
					return WithDefaultsModuleResult.slice
				end
			end)
			Center = MapResult:map(function(p2)
				return p2.center
			end)
			Scale = MapResult:map(function(p2)
				return p2.scale
			end)
		elseif typeof(WithDefaultsModuleResult.Image) == "string" then
			local Image = WithDefaultsModuleResult.Image
			local v1 = nil
			
			if IsFoundationImageModule(Image) then
				v1 = IsCloudAssetModule(Image)
				
				if not v1 then
					v1 = getFoundationImageAsset(Image) ~= nil
				end
			else
				v1 = false
			end
			if v1 then
				local ScaledSliceModule = GetScaledSliceModule(WithDefaultsModuleResult.slice.center, WithDefaultsModuleResult.slice.scale)
				Center = ScaledSliceModule.center
				Scale = ScaledSliceModule.scale
			else
				Center = WithDefaultsModuleResult.slice.center
				Scale = WithDefaultsModuleResult.slice.scale
			end
		end
		ScaleType = Enum.ScaleType.Slice
	end
	WithDefaultsModuleResult.aspectRatio = UseMemoResult4
	local UseStyleTagsModuleResult = UseStyleTagsModule((UseDefaultTagsModule(WithDefaultsModuleResult.tag, if WithDefaultsModuleResult.backgroundStyle == nil then "gui-object-defaults" else "gui-object-defaults x-default-transparency")))
	UseOnLoadedModule(UseMemoResult, WithDefaultsModuleResult.onLoaded)
	local ImageButton: string = if HasOnStateChanged then "ImageButton" else "ImageLabel"
	local WithGuiObjectPropsModuleResult = WithGuiObjectPropsModule(WithDefaultsModuleResult, {
		AutoButtonColor = if ImageButton == "ImageButton" then WithDefaultsModuleResult.AutoButtonColor else nil,
		Image = UseMemoResult,
		ImageContent = ReactModule.useMemo(function()
			-- upvalues: ReactIsModule (upval), WithDefaultsModuleResult (copy)
			if ReactIsModule.isBinding(WithDefaultsModuleResult.ImageContent) then
				return WithDefaultsModuleResult.ImageContent:map(function(p2)
					if typeof(p2) == "string" then
						return Content.fromUri(p2)
					else
						return p2
					end
				end)
			elseif typeof(WithDefaultsModuleResult.ImageContent) == "string" then
				return Content.fromUri(WithDefaultsModuleResult.ImageContent)
			else
				return WithDefaultsModuleResult.ImageContent
			end
		end, { WithDefaultsModuleResult.ImageContent }),
		ImageColor3 = if WithDefaultsModuleResult.imageStyle then IndexBindableModule(WithDefaultsModuleResult.imageStyle, "Color3") else nil,
		ImageTransparency = if WithDefaultsModuleResult.imageStyle then IndexBindableModule(WithDefaultsModuleResult.imageStyle, "Transparency") else nil,
		ImageRectOffset = UseMemoResult2,
		ImageRectSize = UseMemoResult3,
		ResampleMode = WithDefaultsModuleResult.ResampleMode,
		ScaleType = ScaleType,
		SliceCenter = Center,
		SliceScale = Scale,
		TileSize = WithDefaultsModuleResult.TileSize,
		ref = Ref,
		[ReactModule.Tag] = UseStyleTagsModuleResult
	})
	local ImageButton1: string = ImageButton
	
	if HasOnStateChanged then
		ImageButton1 = InteractableModule
		WithGuiObjectPropsModuleResult.component = ImageButton
		WithGuiObjectPropsModuleResult.onActivated = WithDefaultsModuleResult.onActivated
		WithGuiObjectPropsModuleResult.onSecondaryActivated = WithDefaultsModuleResult.onSecondaryActivated
		WithGuiObjectPropsModuleResult.onStateChanged = WithDefaultsModuleResult.onStateChanged
		WithGuiObjectPropsModuleResult.stateLayer = WithDefaultsModuleResult.stateLayer
		WithGuiObjectPropsModuleResult.isDisabled = WithDefaultsModuleResult.isDisabled
		WithGuiObjectPropsModuleResult.cursor = WithDefaultsModuleResult.cursor
	end
	return ReactModule.createElement(ImageButton1, WithGuiObjectPropsModuleResult, GuiObjectChildrenModule(WithDefaultsModuleResult))
end))