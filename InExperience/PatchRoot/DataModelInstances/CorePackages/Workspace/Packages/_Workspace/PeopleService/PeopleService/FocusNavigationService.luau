-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.4ms ]]

local GuiService = game:GetService("GuiService")
local Parent = script.Parent
local PeopleListStoreModule = require(Parent.PeopleListStore)
local PeopleUtilityModule = require(Parent.PeopleUtility)
local SettingsHubServiceModule = require(Parent.Integration.SettingsHubService)

local function createFocusNavigationService()
	-- upvalues: SettingsHubServiceModule (copy), GuiService (copy), PeopleListStoreModule (copy), PeopleUtilityModule (copy)
	local T = {}
	local Keys = {}
	local T1 = {}
	local T2 = {}
	local T3 = {}
	local Connection = nil
	local v1 = nil
	local CanvasPosition = nil
	local BlockingModalRestoreMode = false
	
	local function restoreScrollPosition() --[[ Line: 68 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: CanvasPosition (ref), SettingsHubServiceModule (upval), BlockingModalRestoreMode (ref)
		if CanvasPosition then
			local HubRefResult = SettingsHubServiceModule.hubRef()
			
			if HubRefResult and HubRefResult.PageView then
				HubRefResult.PageView.CanvasPosition = CanvasPosition
				CanvasPosition = nil
				BlockingModalRestoreMode = false
			end
		end
	end
	
	local function getFirstPersonButton()
		-- upvalues: T (copy), T1 (copy)
		local v2 = nil
		local Best = math.huge
		
		for i, Value in pairs(T) do
			if i ~= -1 then
				local Entry = T1[i]
				
				if Entry < Best then
					local v3 = nil
					local LayoutOrder = math.huge
					
					for _, Frame in pairs(Value) do
						if Frame.LayoutOrder and Frame.LayoutOrder < LayoutOrder then
							LayoutOrder = Frame.LayoutOrder
							v3 = Frame
						end
					end
					if v3 then
						Best = Entry
						v2 = v3
					end
				end
			end
		end
		return v2
	end
	
	local function handleSelectionChange()
		-- upvalues: GuiService (upval), v1 (ref), Keys (copy), getFirstPersonButton (copy), BlockingModalRestoreMode (ref), CanvasPosition (ref), SettingsHubServiceModule (upval), T3 (copy), T2 (copy), restoreScrollPosition (copy)
		local SelectedCoreObject = GuiService.SelectedCoreObject
		
		if v1 and SelectedCoreObject then
			local Key: number = Keys[v1]
			local Key1: number = Keys[SelectedCoreObject]
			
			if Key and Key < 0 and Key1 and Key1 >= 0 then
				local FirstPersonButton = getFirstPersonButton()
				
				if FirstPersonButton then
					task.defer(function()
						-- upvalues: GuiService (upval), FirstPersonButton (copy)
						GuiService.SelectedCoreObject = FirstPersonButton
					end)
				end
			end
		end
		if SelectedCoreObject then
			local Key = Keys[SelectedCoreObject]
			
			if Key then
				if not BlockingModalRestoreMode or not CanvasPosition then
					local Entry: () -> () = T3[Key]
					
					if Entry then
						Entry()
					else
						local Entry1 = T2[Key]
						
						if Entry1 then
							local HubRefResult = SettingsHubServiceModule.hubRef()
							
							if HubRefResult then
								task.defer(function()
									-- upvalues: HubRefResult (copy), Entry1 (copy)
									HubRefResult:ScrollToFrame(Entry1, true)
								end)
							end
						end
					end
				else
					restoreScrollPosition()
					return
				end
			end
		end
		v1 = SelectedCoreObject
	end
	
	local function initializeSelectionListener() --[[ Line: 160 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Connection (ref), GuiService (upval), handleSelectionChange (copy)
		if not Connection then
			Connection = GuiService:GetPropertyChangedSignal("SelectedCoreObject"):Connect(handleSelectionChange)
		end
	end
	
	local function disconnectSelectionListener()
		-- upvalues: Connection (ref)
		if Connection then
			Connection:Disconnect()
			Connection = nil
		end
	end
	
	local function getFocusedPersonInfo()
		-- upvalues: GuiService (upval), Keys (copy)
		local SelectedCoreObject = GuiService.SelectedCoreObject
		
		if SelectedCoreObject then
			local Key = Keys[SelectedCoreObject]
			local Name = SelectedCoreObject.Name
			
			if Key and Name then
				return Key, Name
			end
		end
		return nil, nil
	end
	
	local function findButtonForUser(UserId, p1)
		-- upvalues: T (copy)
		local Entry = T[UserId]
		
		if not Entry then
			return nil
		end
		local Entry1 = Entry[p1]
		
		if Entry1 then
			return Entry1
		end
		local Frame = nil
		
		for _, Frame1 in pairs(Entry) do
			if not Frame or Frame1.LayoutOrder < Frame.LayoutOrder then
				Frame = Frame1
			end
		end
		return Frame
	end
	
	local function findNearestPerson(UserId, Entry) --[[ Line: 252 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: T1 (copy)
		if #Entry == 0 then
			return nil
		else
			local Entry1: number = T1[UserId]
			
			return if Entry1 then if Entry[Entry1] then Entry[Entry1].UserId elseif Entry1 > 1 and Entry[Entry1 - 1] then Entry[Entry1 - 1].UserId else Entry[1].UserId else Entry[1].UserId
		end
	end
	
	return {
		registerButtonRow = function(Key, List, p2)
			-- upvalues: T (copy), T1 (copy), Keys (copy), Connection (ref), GuiService (upval), handleSelectionChange (copy), initializeSelectionListener (copy)
			if not T[Key] then
				T[Key] = {}
			end
			T1[Key] = p2
			
			for _, Value in ipairs(List) do
				T[Key][Value.Name] = Value
				Keys[Value] = Key
			end
			initializeSelectionListener()
		end,
		unregisterButtonRow = function(Key)
			-- upvalues: T (copy), Keys (copy), T1 (copy), T3 (copy), Connection (ref)
			local Entry = T[Key]
			
			if Entry then
				for _, Value in pairs(Entry) do
					Keys[Value] = nil
				end
			end
			T[Key] = nil
			T1[Key] = nil
			T3[Key] = nil
			
			if not next(T) and Connection then
				Connection:Disconnect()
				Connection = nil
			end
		end,
		registerFrame = function(p3, Key)
			-- upvalues: T2 (copy)
			T2[Key] = p3
		end,
		unregisterFrame = function(Key)
			-- upvalues: T2 (copy)
			T2[Key] = nil
		end,
		registerScrollCallback = function(Key, p3)
			-- upvalues: T3 (copy)
			T3[Key] = p3
		end,
		unregisterScrollCallback = function(Key)
			-- upvalues: T3 (copy)
			T3[Key] = nil
		end,
		handlePersonRemoved = function(UserId)
			-- upvalues: PeopleListStoreModule (upval), GuiService (upval), Keys (copy), T1 (copy), T (copy), findButtonForUser (copy), findNearestPerson (copy)
			local PeopleResult = PeopleListStoreModule.people(false)
			
			for _, Player in ipairs(PeopleResult) do
				if Player.UserId == UserId then return end
			end
			local SelectedCoreObject = GuiService.SelectedCoreObject
			local Flag = false
			local UserId1 = nil
			local v4 = nil
			
			if SelectedCoreObject then
				local Key = Keys[SelectedCoreObject]
				local Name = SelectedCoreObject.Name
				
				if Key and Name then
					UserId1 = Key
					v4 = Name
				else
					Flag = true
				end
			else
				Flag = true
			end
			if Flag then
				UserId1 = nil
				v4 = nil
			end
			if UserId1 ~= UserId or not v4 then return end
			local NearestPerson = findNearestPerson(UserId, PeopleResult)
			if NearestPerson and T[NearestPerson] then
				local ButtonForUser = findButtonForUser(NearestPerson, v4)
				
				if ButtonForUser then
					task.defer(function()
						-- upvalues: GuiService (upval), ButtonForUser (copy)
						GuiService.SelectedCoreObject = ButtonForUser
					end)
					
					return
				end
			end
			local ButtonForUser1 = nil
			for i, _ in pairs(T) do
				if i ~= UserId then
					ButtonForUser1 = findButtonForUser(i, v4)
					
					if ButtonForUser1 then
						task.defer(function()
							-- upvalues: GuiService (upval), ButtonForUser1 (copy)
							GuiService.SelectedCoreObject = ButtonForUser1
						end)
						break
					end
				end
			end
		end,
		hasSelectablePlatformButton = function(p3)
			-- upvalues: PeopleListStoreModule (upval), PeopleUtilityModule (upval)
			if p3 then
				local PlatformName = PeopleListStoreModule.getPlatformName(p3)
				local PlatformProfileId = PeopleListStoreModule.getPlatformProfileId(p3)
				local Text: string = PlatformName(false)
				local PlatformProfileIdResult = PlatformProfileId(false)
				local IsLengthAbove: boolean = type(Text) == "string" and string.len(Text) > 0
				local CanShowPlatformProfile = PeopleUtilityModule.canShowPlatformProfile(PlatformProfileIdResult or "")
				
				return IsLengthAbove and CanShowPlatformProfile
			else
				return false
			end
		end,
		saveScrollPosition = function()
			-- upvalues: SettingsHubServiceModule (upval), CanvasPosition (ref)
			local HubRefResult = SettingsHubServiceModule.hubRef()
			
			if HubRefResult and HubRefResult.PageView then
				CanvasPosition = HubRefResult.PageView.CanvasPosition
			end
		end,
		setBlockingModalRestoreMode = function(Value)
			-- upvalues: BlockingModalRestoreMode (ref)
			BlockingModalRestoreMode = Value
		end,
		getFirstPersonButton = getFirstPersonButton
	}
end

return (createFocusNavigationService())