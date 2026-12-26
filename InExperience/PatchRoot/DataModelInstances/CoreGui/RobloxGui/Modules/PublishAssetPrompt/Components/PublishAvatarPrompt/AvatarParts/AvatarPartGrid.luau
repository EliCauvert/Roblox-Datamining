-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.1ms ]]

local CorePackages = game:GetService("CorePackages")
local ReactModule = require(CorePackages.Packages.React)
local UIBloxModule = require(CorePackages.Packages.UIBlox)
local GridMetrics = UIBloxModule.App.Grid.GridMetrics
local DefaultMetricsGridView = UIBloxModule.App.Grid.DefaultMetricsGridView
local ConstantsModule = require(script.Parent.Parent.Parent.Parent.Constants)
local AvatarItemCardModule = require(script.Parent.AvatarItemCard)
local ItemTile = UIBloxModule.Tile.ItemTile
local _Vector2 = Vector2.new(20, 20)

local function createObjectsFolder(List) --[[ Line: 33 | Recovered 5 calls inlined by the compiler ]]
	local R15ArtistIntent = Instance.new("Folder")
	R15ArtistIntent.Name = "R15ArtistIntent"
	
	for _, Value in List do
		Value.Parent = R15ArtistIntent
	end
	return { [1] = R15ArtistIntent }
end

local function getPart(Object, ChildName) --[[ Line: 43 | Recovered 15 calls inlined by the compiler ]]
	return (Object:FindFirstChild(ChildName))
end

local function getItems(HumanoidModel, _)
	-- upvalues: createObjectsFolder (copy), getPart (copy)
	local Asset = nil
	local Asset1 = nil
	local Asset2 = nil
	
	for _, Accessory in ipairs(HumanoidModel:GetChildren()) do
		if Accessory:IsA("Accessory") then
			if Accessory.AccessoryType == Enum.AccessoryType.Eyebrow then
				Asset1 = Accessory
			elseif Accessory.AccessoryType == Enum.AccessoryType.Eyelash then
				Asset = Accessory
			elseif Accessory.AccessoryType == Enum.AccessoryType.Hair then
				Asset2 = Accessory
			end
		end
	end
	local List = {}
	local Data = {
		partName = "Head",
		asset = getPart(HumanoidModel, "Head")
	}
	local Config = { partName = "Torso" }
	Config.asset = createObjectsFolder({
		getPart(HumanoidModel, "UpperTorso"),
		getPart(HumanoidModel, "LowerTorso")
	})
	local Config1 = { partName = "Left Arm" }
	Config1.asset = createObjectsFolder({
		getPart(HumanoidModel, "LeftUpperArm"),
		getPart(HumanoidModel, "LeftLowerArm"),
		getPart(HumanoidModel, "LeftHand")
	})
	local Config2 = { partName = "Left Leg" }
	Config2.asset = createObjectsFolder({
		getPart(HumanoidModel, "LeftUpperLeg"),
		getPart(HumanoidModel, "LeftLowerLeg"),
		getPart(HumanoidModel, "LeftFoot")
	})
	local Config3 = { partName = "Right Arm" }
	Config3.asset = createObjectsFolder({
		getPart(HumanoidModel, "RightUpperArm"),
		getPart(HumanoidModel, "RightLowerArm"),
		getPart(HumanoidModel, "RightHand")
	})
	local Config4 = { partName = "Right Leg" }
	Config4.asset = createObjectsFolder({
		getPart(HumanoidModel, "RightUpperLeg"),
		getPart(HumanoidModel, "RightLowerLeg"),
		getPart(HumanoidModel, "RightFoot")
	})
	List[1] = Data
	List[2] = Config
	List[3] = Config1
	List[4] = Config2
	List[5] = Config3
	List[6] = Config4
	
	if Asset1 then
		table.insert(List, { partName = "Eyebrows", asset = Asset1 })
	end
	if Asset then
		table.insert(List, { partName = "Eyelashes", asset = Asset })
	end
	if Asset2 then
		table.insert(List, { partName = "Hair", asset = Asset2 })
	end
	return List
end

return function(Frame)
	-- upvalues: ReactModule (copy), getItems (copy), ConstantsModule (copy), AvatarItemCardModule (copy), ItemTile (copy), DefaultMetricsGridView (copy), GridMetrics (copy), _Vector2 (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState({})
	ReactModule.useEffect(function()
		-- upvalues: Frame (copy), UseStateResult2 (copy), getItems (upval)
		if Frame.humanoidModel then
			UseStateResult2((getItems(Frame.humanoidModel:Clone(), Frame.name)))
			
			return
		end
		local T = {}
		
		for i = 1, 6 do
			T[i] = {}
		end
		UseStateResult2(T)
	end, { Frame.humanoidModel })
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult (copy), UseStateResult2 (copy)
		if UseStateResult[1] and UseStateResult[1].asset then
			local T = {}
			
			for i, Value in UseStateResult do
				T[i] = { asset = Value.asset, partName = Value.partName }
			end
			UseStateResult2(T)
		end
	end, { Frame.name })
	local IsXBelow = Frame.screenSize.X < Frame.screenSize.Y
	local ItemCardWidthPortrait = if IsXBelow then ConstantsModule.ItemCardWidthPortrait else ConstantsModule.ItemCardWidthLandscape
	local UseResult = ReactModule.useCallback(function(p1)
		-- upvalues: ReactModule (upval), AvatarItemCardModule (upval), Frame (copy), ItemCardWidthPortrait (copy), ItemTile (upval)
		if p1.asset then
			return ReactModule.createElement(AvatarItemCardModule, {
				asset = p1.asset,
				bodyName = Frame.name,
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