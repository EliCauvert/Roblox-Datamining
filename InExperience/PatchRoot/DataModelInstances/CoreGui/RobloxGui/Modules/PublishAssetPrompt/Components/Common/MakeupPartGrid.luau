-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.2ms ]]

local CorePackages = game:GetService("CorePackages")
local ReactModule = require(CorePackages.Packages.React)
local UIBloxModule = require(CorePackages.Packages.UIBlox)
local GridMetrics = UIBloxModule.App.Grid.GridMetrics
local DefaultMetricsGridView = UIBloxModule.App.Grid.DefaultMetricsGridView
local ItemTile = UIBloxModule.Tile.ItemTile
local ConstantsModule = require(script.Parent.Parent.Parent.Constants)
local AvatarItemCardModule = require(script.Parent.Parent.PublishAvatarPrompt.AvatarParts.AvatarItemCard)
local _Vector2 = Vector2.new(20, 20)
local Map = {
	[Enum.AvatarAssetType.FaceMakeup] = "Face Makeup",
	[Enum.AvatarAssetType.LipMakeup] = "Lip Makeup",
	[Enum.AvatarAssetType.EyeMakeup] = "Eye Makeup",
	[Enum.AvatarAssetType.EyebrowAccessory] = "Eyebrow",
	[Enum.AvatarAssetType.EyelashAccessory] = "Eyelash"
}

local function getItemsFromFolder(MakeupFolder, Name, MakeupEntries, NoShowAssetTypeInLabel)
	-- upvalues: Map (copy)
	local List = {}
	
	for i, Child in ipairs((MakeupFolder:GetChildren())) do
		if Child:IsA("Decal") or Child:IsA("Accessory") then
			local PartName: string = Name
			local AssetType = if MakeupEntries and MakeupEntries[i] then MakeupEntries[i].assetType else nil
			
			if NoShowAssetTypeInLabel then
				PartName = Name .. " - " .. (if AssetType and Map[AssetType] then Map[AssetType] else Child.Name)
			end
			table.insert(List, {
				bodyName = nil,
				asset = Child,
				assetType = AssetType,
				partName = PartName,
				LayoutOrder = if MakeupEntries and MakeupEntries[i] and MakeupEntries[i].sortOrder then MakeupEntries[i].sortOrder else i
			})
		end
	end
	table.sort(List, function(A, B): boolean
		return (A.LayoutOrder or 0) < (B.LayoutOrder or 0)
	end)
	
	return List
end

return function(Frame)
	-- upvalues: ReactModule (copy), getItemsFromFolder (copy), Map (copy), ConstantsModule (copy), AvatarItemCardModule (copy), ItemTile (copy), DefaultMetricsGridView (copy), GridMetrics (copy), _Vector2 (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState({})
	local NoShowAssetTypeInLabel = Frame.showAssetTypeInLabel == nil or Frame.showAssetTypeInLabel
	ReactModule.useEffect(function()
		-- upvalues: Frame (copy), UseStateResult2 (copy), getItemsFromFolder (upval), NoShowAssetTypeInLabel (copy), Map (upval)
		if Frame.makeupFolder then
			UseStateResult2((getItemsFromFolder(Frame.makeupFolder, Frame.name, Frame.makeupEntries, NoShowAssetTypeInLabel)))
			
			return
		end
		if not Frame.singleDecal then
			UseStateResult2({ [1] = {}, [2] = {} })
			
			return
		end
		local Name = nil
		local Name1 = Frame.name
		local SingleAssetType = Frame.singleAssetType
		
		if NoShowAssetTypeInLabel then
			Name = Frame.name
			Name1 = if SingleAssetType and Map[SingleAssetType] then Map[SingleAssetType] else Frame.singleDecal.Name
		end
		UseStateResult2({
			{
				LayoutOrder = 1,
				asset = Frame.singleDecal,
				assetType = SingleAssetType,
				bodyName = Name,
				partName = Name1
			}
		})
	end, { Frame.makeupFolder, Frame.singleDecal })
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult (copy), NoShowAssetTypeInLabel (copy), Map (upval), Frame (copy), UseStateResult2 (copy)
		if UseStateResult[1] and UseStateResult[1].asset then
			local T = {}
			
			for i, Frame1 in UseStateResult do
				local _ = Frame1.bodyName
				local _ = Frame1.partName
				T[i] = {
					asset = Frame1.asset,
					assetType = Frame1.assetType,
					bodyName = nil,
					partName = if NoShowAssetTypeInLabel then Frame.name .. " - " .. (Frame1.assetType and Map[Frame1.assetType] or "") else Frame.name,
					LayoutOrder = Frame1.LayoutOrder
				}
			end
			UseStateResult2(T)
		end
	end, { Frame.name })
	local IsXBelow = Frame.screenSize.X < Frame.screenSize.Y
	local ItemCardWidthPortrait = if IsXBelow then ConstantsModule.ItemCardWidthPortrait else ConstantsModule.ItemCardWidthLandscape
	local UseResult = ReactModule.useCallback(function(p1)
		-- upvalues: ReactModule (upval), AvatarItemCardModule (upval), ItemCardWidthPortrait (copy), ItemTile (upval)
		if p1.asset then
			return ReactModule.createElement(AvatarItemCardModule, {
				asset = p1.asset,
				assetType = p1.assetType,
				bodyName = p1.bodyName,
				partName = p1.partName,
				viewportSize = ItemCardWidthPortrait
			})
		else
			return ReactModule.createElement(ItemTile)
		end
	end, { ItemCardWidthPortrait, Frame.name })
	
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = Frame.LayoutOrder
	}, {
		Grid = ReactModule.createElement(DefaultMetricsGridView, {
			getItemHeight = function(Scale: number): number
				return Scale * 1.3333333333333333
			end,
			getItemMetrics = GridMetrics.makeCustomMetricsGetter({
				minimumItemsPerRow = 2,
				minimumItemWidth = ItemCardWidthPortrait
			}),
			renderItem = UseResult,
			itemPadding = _Vector2,
			items = UseStateResult
		})
	})
end