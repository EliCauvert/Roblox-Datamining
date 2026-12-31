local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local Players = game:GetService("Players")
local AvatarInventoryModule = require(Parent.DataHydration.AvatarInventory)
local SignalsModule = require(Parent.Signals)
local CreateComputedFunction = SignalsModule.createComputed
local CreateSignalFunction = SignalsModule.createSignal
local _ = require(AvatarWorkshop.Stores.AvatarStateTypes)
local BodyPartColorsModule = require(AvatarWorkshop.Utils.BodyPartColors)
local HumanoidDescriptionAssetsModule = require(AvatarWorkshop.Utils.HumanoidDescriptionAssets)
local ApplyScalesModule = require(AvatarWorkshop.Utils.applyScales)
local CreateAvatarStateFromOutfitDetailModule = require(AvatarWorkshop.Utils.createAvatarStateFromOutfitDetail)
local EquipOutfitModule = require(AvatarWorkshop.Utils.equipOutfit)
local _ = require(AvatarWorkshop.Utils.getOutfitKind)
local IsWearingOutfitModule = require(AvatarWorkshop.Utils.isWearingOutfit)
local SaveAvatarModule = require(AvatarWorkshop.Utils.saveAvatar)
local FFlagAvatarWorkshopBuildPageModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopBuildPage)
local FFlagAvatarWorkshopTelemetryModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopTelemetry)
local TelemetryModule = require(AvatarWorkshop.Constants.Telemetry)
local SendCounterModule = if FFlagAvatarWorkshopTelemetryModule then require(AvatarWorkshop.Telemetry.sendCounter) else nil
local SendStatModule = if FFlagAvatarWorkshopTelemetryModule then require(AvatarWorkshop.Telemetry.sendStat) else nil
local AssetTypeFromId = require(AvatarWorkshop.Constants.AvatarAssetTypeMappings).assetTypeFromId

return function()
	-- upvalues: CreateSignalFunction (copy), CreateComputedFunction (copy), FFlagAvatarWorkshopBuildPageModule (copy), ApplyScalesModule (copy), AvatarInventoryModule (copy), CreateAvatarStateFromOutfitDetailModule (copy), HumanoidDescriptionAssetsModule (copy), BodyPartColorsModule (copy), AssetTypeFromId (copy), IsWearingOutfitModule (copy), EquipOutfitModule (copy), Players (copy), FFlagAvatarWorkshopTelemetryModule (copy), SendCounterModule (copy), TelemetryModule (copy), SaveAvatarModule (copy), SendStatModule (copy)
	local Signal, Signal2 = CreateSignalFunction(nil)
	local Computed = CreateComputedFunction(function(p1)
		-- upvalues: Signal (copy)
		local SignalResult = Signal(p1)
		
		return if SignalResult then SignalResult.humanoidDescription else nil
	end)
	
	local function editDescription(Callback)
		-- upvalues: Signal (copy), Signal2 (copy)
		local SignalResult = Signal(false)
		
		if SignalResult == nil then return end
		local HumanoidDescription = SignalResult.humanoidDescription:Clone()
		
		if Callback(HumanoidDescription) then
			Signal2(table.freeze({
				humanoidDescription = HumanoidDescription,
				rigType = SignalResult.rigType,
				gearId = SignalResult.gearId
			}))
			
			return
		end
	end
	
	local Signal1, Signal2_1 = CreateSignalFunction(nil)
	local Signal3 = nil
	local Callback = nil
	local GetPreviewedAvatarState = Signal
	
	if FFlagAvatarWorkshopBuildPageModule then
		Signal3, Callback = CreateSignalFunction(nil)
		GetPreviewedAvatarState = CreateComputedFunction(function(p1)
			-- upvalues: Signal (copy), Signal3 (ref)
			local SignalResult = Signal(p1)
			local SignalResult1 = Signal3(p1)
			
			if SignalResult == nil or SignalResult1 == nil then
				return SignalResult
			end
			local HumanoidDescription = SignalResult.humanoidDescription:Clone()
			
			if SignalResult1(HumanoidDescription) then
				return table.freeze({
					humanoidDescription = HumanoidDescription,
					rigType = SignalResult.rigType,
					gearId = SignalResult.gearId
				})
			else
				HumanoidDescription:Destroy()
				
				return SignalResult
			end
		end)
	end
	local function previewEdit(p1)
		-- upvalues: FFlagAvatarWorkshopBuildPageModule (upval), Callback (ref)
		if FFlagAvatarWorkshopBuildPageModule then
			if p1 then
				Callback(function()
					-- upvalues: p1 (copy)
					return p1
				end)
				
				return
			end
			Callback(nil)
		end
	end
	
	local function setScales(p1)
		-- upvalues: editDescription (copy), ApplyScalesModule (upval), FFlagAvatarWorkshopBuildPageModule (upval), Callback (ref)
		editDescription(function(p2)
			-- upvalues: ApplyScalesModule (upval), p1 (copy)
			return ApplyScalesModule(p2, p1)
		end)
		
		if FFlagAvatarWorkshopBuildPageModule then
			Callback(nil)
		end
	end
	
	local function load(p1)
		-- upvalues: FFlagAvatarWorkshopBuildPageModule (upval), Callback (ref), Signal2 (copy)
		if FFlagAvatarWorkshopBuildPageModule then
			Callback(nil)
		end
		Signal2(table.freeze({
			humanoidDescription = p1.humanoidDescription:Clone(),
			rigType = p1.rigType,
			gearId = p1.gearId
		}))
	end
	
	local Flag = false
	local Signal4, Signal2_2 = CreateSignalFunction(false)
	
	local function loadCurrentAvatar()
		-- upvalues: Flag (ref), Signal (copy), Signal2_2 (copy), AvatarInventoryModule (upval), CreateAvatarStateFromOutfitDetailModule (upval), HumanoidDescriptionAssetsModule (upval), load (copy), Signal2_1 (copy)
		if not Flag and Signal(false) == nil then
			Flag = true
			Signal2_2(false)
			AvatarInventoryModule.fetchCurrentAvatar():andThen(function(Result)
				-- upvalues: Flag (upval), Signal (upval), CreateAvatarStateFromOutfitDetailModule (upval), HumanoidDescriptionAssetsModule (upval), load (upval), Signal2_1 (upval)
				Flag = false
				
				if Signal(false) == nil then
					local AvatarStateFromOutfitDetailModule = CreateAvatarStateFromOutfitDetailModule(Result)
					HumanoidDescriptionAssetsModule.setEquippedEmotes(AvatarStateFromOutfitDetailModule.humanoidDescription, Result.emotes)
					load(AvatarStateFromOutfitDetailModule)
					Signal2_1(Signal(false))
					
					return
				end
			end, function(p1)
				-- upvalues: Flag (upval), Signal2_2 (upval)
				Flag = false
				Signal2_2(true)
				
				if typeof(p1) == "table" then
					warn("AvatarWorkshop: couldn't load the current avatar:", p1.responseCode, p1.errorMessage)
					
					return
				else
					warn("AvatarWorkshop: couldn't load the current avatar:", p1)
				end
			end)
			
			return
		end
	end
	
	local Computed1 = CreateComputedFunction(function(p1)
		-- upvalues: Signal (copy)
		local SignalResult = Signal(p1)
		
		return if SignalResult then SignalResult.rigType else nil
	end)
	
	local function setRigType(RigType)
		-- upvalues: Signal (copy), Signal2 (copy)
		local SignalResult = Signal(false)
		
		if SignalResult ~= nil and SignalResult.rigType ~= RigType then
			Signal2(table.freeze({
				humanoidDescription = SignalResult.humanoidDescription,
				rigType = RigType,
				gearId = SignalResult.gearId
			}))
			
			return
		end
	end
	
	local Computed2 = CreateComputedFunction(function(p1)
		-- upvalues: Signal (copy)
		local SignalResult = Signal(p1)
		
		return if SignalResult then SignalResult.gearId else nil
	end)
	
	local function setGearId(GearId)
		-- upvalues: Signal (copy), Signal2 (copy)
		local SignalResult = Signal(false)
		
		if SignalResult ~= nil and SignalResult.gearId ~= GearId then
			Signal2(table.freeze({
				humanoidDescription = SignalResult.humanoidDescription,
				rigType = SignalResult.rigType,
				gearId = GearId
			}))
			
			return
		end
	end
	
	local function setBodyPartColors(p1, p2)
		-- upvalues: editDescription (copy), BodyPartColorsModule (upval)
		editDescription(function(p3)
			-- upvalues: p1 (copy), BodyPartColorsModule (upval), p2 (copy)
			local SetColorResult = false
			
			for _, value in p1 do
				SetColorResult = BodyPartColorsModule.setColor(p3, value, p2) or SetColorResult
			end
			return SetColorResult
		end)
	end
	
	local Computed3 = CreateComputedFunction(function(p3)
		-- upvalues: Signal (copy), HumanoidDescriptionAssetsModule (upval)
		local t = {}
		local SignalResult = Signal(p3)
		
		if SignalResult then
			for _, value in HumanoidDescriptionAssetsModule.getEquippedAssetIds(SignalResult.humanoidDescription) do
				t[value] = true
			end
			if SignalResult.gearId then
				t[SignalResult.gearId] = true
			end
			for _, value1 in HumanoidDescriptionAssetsModule.getEquippedEmotes(SignalResult.humanoidDescription) do
				t[value1] = true
			end
		end
		return t
	end)
	
	local function toggleAsset(p4, Value, List)
		-- upvalues: Computed3 (copy), setGearId (copy), editDescription (copy), HumanoidDescriptionAssetsModule (upval)
		local IsComputedResultEntry = Computed3(false)[p4] == true
		
		if Value == Enum.AvatarAssetType.Gear then
			setGearId(if IsComputedResultEntry then nil else p4)
			
			return
		end
		if IsComputedResultEntry then
			editDescription(function(p5)
				-- upvalues: HumanoidDescriptionAssetsModule (upval), p4 (copy), Value (copy)
				return HumanoidDescriptionAssetsModule.unequipAsset(p5, p4, Value)
			end)
			
			return
		else
			editDescription(function(p5)
				-- upvalues: List (copy), Value (copy), HumanoidDescriptionAssetsModule (upval), p4 (copy)
				if List and table.find(List, Value) then
					local AvatarAssetTypes = {}
					
					for _, value in List do
						if value ~= Value then
							table.insert(AvatarAssetTypes, value)
						end
					end
					if #AvatarAssetTypes > 0 then
						HumanoidDescriptionAssetsModule.clearAssetTypes(p5, AvatarAssetTypes)
					end
				end
				return HumanoidDescriptionAssetsModule.equipAsset(p5, p4, Value)
			end)
		end
	end
	
	local Computed4 = CreateComputedFunction(function(p5)
		-- upvalues: Signal (copy), HumanoidDescriptionAssetsModule (upval)
		local SignalResult = Signal(p5)
		
		return if SignalResult then HumanoidDescriptionAssetsModule.getEquippedEmotes(SignalResult.humanoidDescription) else {}
	end)
	
	local function equipEmote(p5, p6)
		-- upvalues: editDescription (copy), HumanoidDescriptionAssetsModule (upval)
		editDescription(function(p7)
			-- upvalues: HumanoidDescriptionAssetsModule (upval), p6 (copy), p5 (copy)
			return HumanoidDescriptionAssetsModule.setEmoteSlot(p7, p6, p5)
		end)
	end
	
	local function unequipEmote(p5)
		-- upvalues: editDescription (copy), HumanoidDescriptionAssetsModule (upval)
		editDescription(function(p6)
			-- upvalues: HumanoidDescriptionAssetsModule (upval), p5 (copy)
			return HumanoidDescriptionAssetsModule.clearEmoteSlot(p6, p5)
		end)
	end
	
	local function takeOffOutfit(p5)
		-- upvalues: editDescription (copy), AssetTypeFromId (upval), HumanoidDescriptionAssetsModule (upval), Computed2 (copy), setGearId (copy)
		editDescription(function(p6): boolean
			-- upvalues: p5 (copy), AssetTypeFromId (upval), HumanoidDescriptionAssetsModule (upval)
			local Flag = false
			
			for _, asset in p5.assets do
				local AssetTypeFromIdEntry = AssetTypeFromId[asset.assetType.id]
				
				if AssetTypeFromIdEntry and HumanoidDescriptionAssetsModule.unequipAsset(p6, asset.id, AssetTypeFromIdEntry) then
					Flag = true
				end
			end
			return Flag
		end)
		
		for _, asset in p5.assets do
			if asset.assetType.id == Enum.AvatarAssetType.Gear.Value and Computed2(false) == asset.id then
				setGearId(nil)
			end
		end
	end
	
	local function toggleOutfit(p7, p8)
		-- upvalues: Signal (copy), loadCurrentAvatar (copy), IsWearingOutfitModule (upval), CreateAvatarStateFromOutfitDetailModule (upval), takeOffOutfit (copy), Signal2 (copy), EquipOutfitModule (upval)
		local SignalResult = Signal(false)
		
		if SignalResult == nil then
			loadCurrentAvatar()
			
			return
		end
		if (p8 == "DynamicHead" or (p8 == "Shoes" or p8 == "Animations")) and IsWearingOutfitModule(CreateAvatarStateFromOutfitDetailModule(p7), p8, SignalResult) then
			takeOffOutfit(p7)
			
			return
		else
			Signal2(table.freeze(EquipOutfitModule(SignalResult, p7, p8)))
		end
	end
	
	local Computed5 = CreateComputedFunction(function(p7): boolean
		-- upvalues: Signal (copy), Signal1 (copy)
		return Signal(p7) ~= Signal1(p7)
	end)
	local Signal5, Signal2_3 = CreateSignalFunction(false)
	local LocalPlayer = Players.LocalPlayer
	
	if LocalPlayer then
		LocalPlayer.CharacterAdded:Connect(function()
			-- upvalues: Signal2_3 (copy)
			Signal2_3(false)
		end)
	end
	local function getDroppedAssetIds(HumanoidDescription, p7)
		-- upvalues: HumanoidDescriptionAssetsModule (upval)
		local t = {}
		
		for _, value in HumanoidDescriptionAssetsModule.getEquippedAssetIds(p7) do
			t[value] = true
		end
		local t1 = {}
		local Flag = false
		
		for _, value1 in HumanoidDescriptionAssetsModule.getEquippedAssetIds(HumanoidDescription) do
			if not t[value1] then
				t1[value1] = true
				Flag = true
			end
		end
		return if Flag then t1 else nil
	end
	
	return {
		getAvatarState = Signal,
		getHumanoidDescription = Computed,
		getRigType = Computed1,
		getGearId = Computed2,
		getLoadCurrentAvatarFailed = Signal4,
		getEquippedAssetIds = Computed3,
		getEquippedEmotes = Computed4,
		getHasChanges = Computed5,
		getHasPendingAvatar = Signal5,
		getPreviewedAvatarState = GetPreviewedAvatarState,
		load = load,
		toggleOutfit = toggleOutfit,
		loadCurrentAvatar = loadCurrentAvatar,
		setRigType = setRigType,
		setGearId = setGearId,
		setBodyPartColors = setBodyPartColors,
		setScales = setScales,
		previewEdit = previewEdit,
		toggleAsset = toggleAsset,
		equipEmote = equipEmote,
		unequipEmote = unequipEmote,
		save = function(): boolean
			-- upvalues: Signal (copy), Signal1 (copy), FFlagAvatarWorkshopTelemetryModule (upval), SendCounterModule (upval), TelemetryModule (upval), SaveAvatarModule (upval), SendStatModule (upval), getDroppedAssetIds (copy), HumanoidDescriptionAssetsModule (upval), Signal2 (copy), editDescription (copy), Signal2_1 (copy), Signal2_3 (copy)
			local SignalResult = Signal(false)
			
			if SignalResult == nil then
				return false
			end
			if SignalResult == Signal1(false) then
				if FFlagAvatarWorkshopTelemetryModule then
					SendCounterModule(TelemetryModule.Counters.SaveAvatar, { status = TelemetryModule.Status.Unchanged })
				end
				return true
			else
				if FFlagAvatarWorkshopTelemetryModule then
					SendCounterModule(TelemetryModule.Counters.SaveAvatar, { status = TelemetryModule.Status.Request })
				end
				local ClockTime = if FFlagAvatarWorkshopTelemetryModule then os.clock() else nil
				local SaveAvatarModuleResult, SaveAvatarModuleResult2, SaveAvatarModuleResult3 = SaveAvatarModule(SignalResult)
				
				if FFlagAvatarWorkshopTelemetryModule and ClockTime then
					SendStatModule(TelemetryModule.Stats.SaveAvatarLatency, (os.clock() - ClockTime) * 1000)
				end
				if SaveAvatarModuleResult then
					local Frozen = SignalResult
					local DroppedAssetIds = if SaveAvatarModuleResult2 then getDroppedAssetIds(SignalResult.humanoidDescription, SaveAvatarModuleResult2) else nil
					
					if DroppedAssetIds then
						local HumanoidDescription = SignalResult.humanoidDescription:Clone()
						
						if HumanoidDescriptionAssetsModule.unequipAssetIds(HumanoidDescription, DroppedAssetIds) then
							Frozen = table.freeze({
								humanoidDescription = HumanoidDescription,
								rigType = SignalResult.rigType,
								gearId = SignalResult.gearId
							})
						end
						if Signal(false) == SignalResult then
							Signal2(Frozen)
						else
							editDescription(function(p8)
								-- upvalues: HumanoidDescriptionAssetsModule (upval), DroppedAssetIds (copy)
								return HumanoidDescriptionAssetsModule.unequipAssetIds(p8, DroppedAssetIds)
							end)
						end
					end
					if FFlagAvatarWorkshopTelemetryModule then
						SendCounterModule(TelemetryModule.Counters.SaveAvatar, {
							status = TelemetryModule.Status.Success,
							droppedAssets = if DroppedAssetIds then "true" else "false"
						})
					end
					Signal2_1(Frozen)
					Signal2_3(true)
					
					return true
				else
					if FFlagAvatarWorkshopTelemetryModule then
						SendCounterModule(TelemetryModule.Counters.SaveAvatar, {
							status = TelemetryModule.Status.Error,
							message = SaveAvatarModuleResult3 or "Error"
						})
					end
					return false
				end
			end
		end
	}
end