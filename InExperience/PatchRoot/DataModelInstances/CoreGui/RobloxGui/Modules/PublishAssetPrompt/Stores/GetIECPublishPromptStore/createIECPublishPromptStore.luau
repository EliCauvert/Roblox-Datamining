local CorePackages = game:GetService("CorePackages")
local SignalsModule = require(CorePackages.Packages.Signals)
local SignalsExperimentalModule = require(CorePackages.Packages.SignalsExperimental)
local PromptTypeModule = require(script.Parent.Parent.Parent.PromptType)

return function()
	-- upvalues: SignalsModule (copy), SignalsExperimentalModule (copy), PromptTypeModule (copy)
	local List = {}
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local Signal1, Signal2_1 = SignalsModule.createSignal(nil)
	local Signal3, Signal2_2 = SignalsModule.createSignal(nil)
	local Signal4, Signal2_3 = SignalsModule.createSignal(nil)
	local Signal5, Signal2_4 = SignalsModule.createSignal(nil)
	local Signal6, Signal2_5 = SignalsModule.createSignal(nil)
	local Signal7, Signal2_6 = SignalsModule.createSignal(nil)
	local Signal8, Signal2_7 = SignalsModule.createSignal(nil)
	local Signal9, Signal2_8 = SignalsModule.createSignal(nil)
	local Signal10, Signal2_9 = SignalsModule.createSignal(nil)
	local Signal11, Signal2_10 = SignalsModule.createSignal(nil)
	local Signal12, Signal2_11 = SignalsModule.createSignal(nil)
	local Signal13, Signal2_12 = SignalsModule.createSignal(nil)
	local Signal14, Signal2_13 = SignalsModule.createSignal(nil)
	
	local function setPromptInfo(Removed)
		-- upvalues: Signal2 (copy), Signal2_1 (copy), Signal2_2 (copy), Signal2_3 (copy), Signal2_4 (copy), Signal2_5 (copy), Signal2_6 (copy), Signal2_7 (copy), Signal2_8 (copy), Signal2_9 (copy), Signal2_10 (copy), Signal2_11 (copy), Signal2_12 (copy)
		Signal2(Removed.promptType)
		Signal2_1(Removed.guid)
		Signal2_2(Removed.scopes)
		Signal2_3(Removed.assetInstance)
		Signal2_4(Removed.assetType)
		Signal2_5(Removed.accessoryType)
		Signal2_6(Removed.makeupEntries)
		Signal2_7(Removed.humanoidModel)
		Signal2_8(Removed.accessoryInstance)
		Signal2_9(Removed.priceInRobux)
		Signal2_10(Removed.errorMessage)
		Signal2_11(Removed.isTimeout)
		Signal2_12(Removed.promptVisible)
	end
	
	local function _(p1)
		-- upvalues: Signal (copy), List (copy), SignalsExperimentalModule (upval), setPromptInfo (copy)
		if Signal(false) then
			table.insert(List, p1)
			
			return
		else
			SignalsExperimentalModule.batch(function()
				-- upvalues: setPromptInfo (upval), p1 (copy)
				setPromptInfo(p1)
			end)
		end
	end
	
	return {
		getPromptType = Signal,
		getGuid = Signal1,
		getScopes = Signal3,
		getAssetInstance = Signal4,
		getAssetType = Signal5,
		getAccessoryType = Signal6,
		getMakeupEntries = Signal7,
		getHumanoidModel = Signal8,
		getAccessoryInstance = Signal9,
		getPriceInRobux = Signal10,
		getErrorMessage = Signal11,
		getIsTimeout = Signal12,
		getPromptVisible = Signal13,
		getResultModalType = Signal14,
		openPublishAssetPrompt = function(Accessory: Accessory, AssetType, Guid, Scopes)
			-- upvalues: PromptTypeModule (upval), Signal (copy), List (copy), SignalsExperimentalModule (upval), setPromptInfo (copy)
			if Accessory:IsA("Accessory") then
				local Model = Instance.new("Model")
				Model.Parent = Accessory.Parent
				Accessory.Parent = Model
				local BasePart = Accessory:FindFirstChildWhichIsA("BasePart", true)
				
				if BasePart == nil then
					print("Error: accessory to be published does not contain a BasePart")
				else
					Model.PrimaryPart = BasePart
					Accessory = Model
				end
			end
			local config = {
				promptType = PromptTypeModule.PublishAssetSingleStep,
				assetInstance = Accessory,
				assetType = AssetType,
				guid = Guid,
				scopes = Scopes
			}
			
			if Signal(false) then
				table.insert(List, config)
				
				return
			else
				SignalsExperimentalModule.batch(function()
					-- upvalues: setPromptInfo (upval), config (copy)
					setPromptInfo(config)
				end)
			end
		end,
		openPublishAvatarPrompt = function(Guid, Scopes)
			-- upvalues: PromptTypeModule (upval), Signal (copy), List (copy), SignalsExperimentalModule (upval), setPromptInfo (copy)
			local config = {
				promptType = PromptTypeModule.PublishAvatar,
				guid = Guid,
				scopes = Scopes
			}
			
			if Signal(false) then
				table.insert(List, config)
				
				return
			else
				SignalsExperimentalModule.batch(function()
					-- upvalues: setPromptInfo (upval), config (copy)
					setPromptInfo(config)
				end)
			end
		end,
		openPublishAvatarAssetPrompt = function(AccessoryType, Guid, Scopes)
			-- upvalues: PromptTypeModule (upval), Signal (copy), List (copy), SignalsExperimentalModule (upval), setPromptInfo (copy)
			local config = {
				promptType = PromptTypeModule.PublishAvatarAsset,
				accessoryType = AccessoryType,
				guid = Guid,
				scopes = Scopes
			}
			
			if Signal(false) then
				table.insert(List, config)
				
				return
			else
				SignalsExperimentalModule.batch(function()
					-- upvalues: setPromptInfo (upval), config (copy)
					setPromptInfo(config)
				end)
			end
		end,
		openPublishMakeupLookPrompt = function(Guid, Scopes, MakeupEntries)
			-- upvalues: PromptTypeModule (upval), Signal (copy), List (copy), SignalsExperimentalModule (upval), setPromptInfo (copy)
			local config = {
				promptType = PromptTypeModule.PublishMakeupLook,
				guid = Guid,
				scopes = Scopes,
				makeupEntries = MakeupEntries
			}
			
			if Signal(false) then
				table.insert(List, config)
				
				return
			else
				SignalsExperimentalModule.batch(function()
					-- upvalues: setPromptInfo (upval), config (copy)
					setPromptInfo(config)
				end)
			end
		end,
		closeOpenPrompt = function()
			-- upvalues: SignalsExperimentalModule (upval), List (copy), setPromptInfo (copy), Signal2_13 (copy)
			SignalsExperimentalModule.batch(function()
				-- upvalues: List (upval), setPromptInfo (upval), Signal2_13 (upval)
				if #List == 0 then
					setPromptInfo({})
					Signal2_13(nil)
					
					return
				else
					setPromptInfo((table.remove(List, 1)))
				end
			end)
		end,
		reset = function()
			-- upvalues: SignalsExperimentalModule (upval), List (copy), setPromptInfo (copy), Signal2_13 (copy)
			SignalsExperimentalModule.batch(function()
				-- upvalues: List (upval), setPromptInfo (upval), Signal2_13 (upval)
				table.clear(List)
				setPromptInfo({})
				Signal2_13(nil)
			end)
		end,
		openResultModal = function(p1)
			-- upvalues: Signal2_13 (copy)
			if p1 ~= nil then
				Signal2_13(p1)
			end
		end,
		closeResultModal = function()
			-- upvalues: Signal2_13 (copy)
			Signal2_13(nil)
		end,
		setHumanoidModel = function(p1)
			-- upvalues: Signal2_7 (copy)
			if p1 ~= nil then
				Signal2_7(p1)
			end
		end,
		setAccessoryInstance = function(p1)
			-- upvalues: Signal2_8 (copy)
			if p1 ~= nil then
				Signal2_8(p1)
			end
		end,
		setPriceInRobux = function(p1)
			-- upvalues: Signal2_9 (copy)
			if p1 ~= nil then
				Signal2_9(p1)
			end
		end,
		setPromptVisibility = function(p1)
			-- upvalues: Signal2_12 (copy)
			if p1 ~= nil then
				Signal2_12(p1)
			end
		end,
		openValidationErrorModal = function(p1, p2)
			-- upvalues: SignalsExperimentalModule (upval), Signal2_10 (copy), Signal2_11 (copy)
			if p1 ~= nil then
				SignalsExperimentalModule.batch(function()
					-- upvalues: Signal2_10 (upval), p1 (copy), Signal2_11 (upval), p2 (copy)
					Signal2_10(p1)
					Signal2_11(p2)
				end)
			end
		end
	}
end