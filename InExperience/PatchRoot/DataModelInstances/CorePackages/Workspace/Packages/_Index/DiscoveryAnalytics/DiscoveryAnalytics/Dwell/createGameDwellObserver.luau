-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.7ms ]]

local DiscoveryAnalytics = script:FindFirstAncestor("DiscoveryAnalytics")
local Parent = DiscoveryAnalytics.Parent
local CalculateRowPositionFieldsFunction = require(Parent.UnifiedLogging).calculateRowPositionFields
local DwellTrackerModule = require(script.Parent.DwellTracker)
local GameDwellItemModule = require(script.Parent.GameDwellItem)
local BuildGameDwellEventModule = require(script.Parent.buildGameDwellEvent)
local CreateDeferredDwellSenderModule = require(script.Parent.createDeferredDwellSender)
local SendGameDwellEventModule = require(DiscoveryAnalytics.Events.sendGameDwellEvent)
local FFlagLuaAppSduiGameDwellDeferSend = require(Parent.SharedFlags).FFlagLuaAppSduiGameDwellDeferSend

local function itemFromAnalytics(p1, Cell, ItemData)
	-- upvalues: CalculateRowPositionFieldsFunction (copy)
	if type(ItemData) ~= "table" then
		return nil
	end
	local Number: number? = tonumber(ItemData.universeId)
	
	if not Number or Number <= 0 or ItemData.tileType == "Blank" then
		return nil
	else
		local RowPositionFields = CalculateRowPositionFieldsFunction(Cell, p1.itemsPerRow, p1.startRowNumber)
		local Number1: number? = tonumber(ItemData.topicContentsIndex)
		local AdFlag: string = ItemData.adFlag
		local IsAdFlag: boolean = AdFlag == true or (AdFlag == 1 or type(AdFlag) == "string" and (AdFlag:lower() == "true" or AdFlag:lower() == "t"))
		
		return {
			universeId = Number,
			cell = Cell,
			rank = if Number1 and Number1 > 0 and Number1 % 1 == 0 then Number1 else -1,
			row = RowPositionFields.rowInSort,
			rowOnPage = RowPositionFields.rowOnPage,
			positionInRow = RowPositionFields.positionInRow,
			componentType = tostring(ItemData.itemComponentType or (ItemData.componentType or "unknown")),
			adFlag = if IsAdFlag then 1 else 0,
			adId = if IsAdFlag then tostring(ItemData.adId or "0") else "0"
		}
	end
end

return function(p1)
	-- upvalues: FFlagLuaAppSduiGameDwellDeferSend (copy), itemFromAnalytics (copy), GameDwellItemModule (copy), SendGameDwellEventModule (copy), BuildGameDwellEventModule (copy), DwellTrackerModule (copy), CreateDeferredDwellSenderModule (copy)
	local v1 = nil
	
	local function detach(p2)
		-- upvalues: v1 (ref), FFlagLuaAppSduiGameDwellDeferSend (upval)
		local v2 = v1
		
		if not v2 then return end
		v1 = nil
		
		for _, Connection in v2.connections do
			Connection:Disconnect()
		end
		if FFlagLuaAppSduiGameDwellDeferSend and v2.scrollConnection then
			v2.scrollConnection:disconnect()
			v2.scrollConnection = nil
		end
		v2.tracker.close(p2 or "collectionReplaced")
		
		if FFlagLuaAppSduiGameDwellDeferSend then
			v2.deferredSender.flushAll()
		end
	end
	
	local function createTracker(p3, p4: number, p5)
		-- upvalues: p1 (copy), itemFromAnalytics (upval), GameDwellItemModule (upval), FFlagLuaAppSduiGameDwellDeferSend (upval), SendGameDwellEventModule (upval), BuildGameDwellEventModule (upval), DwellTrackerModule (upval)
		local Data = {
			measurementVersion = 1,
			gameSetTypeId = tostring(p3.collectionId),
			sortPos = tonumber(p3.collectionPosition) or -1,
			collectionComponentType = tostring(p3.collectionComponentType or "unknown"),
			scanDebounceMs = math.floor(p4 * 1000)
		}
		
		if p1.collectionItemSize then
			Data.collectionItemSize = p1.collectionItemSize
		end
		local HttpService = game:GetService("HttpService")
		
		return DwellTrackerModule.new({
			now = function(): number
				return (math.floor(os.clock() * 1000))
			end,
			wallNow = function()
				return DateTime.now().UnixTimestampMillis
			end,
			newUuid = function()
				-- upvalues: HttpService (copy)
				return HttpService:GenerateGUID(false)
			end,
			getItem = function(Cell)
				-- upvalues: itemFromAnalytics (upval), p3 (copy), p1 (upval)
				return (itemFromAnalytics(p3, Cell, p1.getItemData(Cell)))
			end,
			identity = GameDwellItemModule.identity,
			sendStarts = if FFlagLuaAppSduiGameDwellDeferSend then function(p6)
				-- upvalues: p5 (copy), SendGameDwellEventModule (upval), BuildGameDwellEventModule (upval), Data (copy), p1 (upval)
				p5.enqueue(function()
					-- upvalues: SendGameDwellEventModule (upval), BuildGameDwellEventModule (upval), Data (upval), p6 (copy), p1 (upval)
					SendGameDwellEventModule("gameDwellStart", BuildGameDwellEventModule.starts(Data, p6), p1.pageContext)
				end)
			end else function(p6)
				-- upvalues: SendGameDwellEventModule (upval), BuildGameDwellEventModule (upval), Data (copy), p1 (upval)
				SendGameDwellEventModule("gameDwellStart", BuildGameDwellEventModule.starts(Data, p6), p1.pageContext)
			end,
			sendEnds = if FFlagLuaAppSduiGameDwellDeferSend then function(p6)
				-- upvalues: p5 (copy), SendGameDwellEventModule (upval), BuildGameDwellEventModule (upval), Data (copy), p1 (upval)
				p5.enqueue(function()
					-- upvalues: SendGameDwellEventModule (upval), BuildGameDwellEventModule (upval), Data (upval), p6 (copy), p1 (upval)
					SendGameDwellEventModule("gameDwellEnd", BuildGameDwellEventModule.ends(Data, p6), p1.pageContext)
				end)
			end else function(p6)
				-- upvalues: SendGameDwellEventModule (upval), BuildGameDwellEventModule (upval), Data (copy), p1 (upval)
				SendGameDwellEventModule("gameDwellEnd", BuildGameDwellEventModule.ends(Data, p6), p1.pageContext)
			end
		})
	end
	
	return {
		attach = function(Callback, p3)
			-- upvalues: detach (copy), p1 (copy), FFlagLuaAppSduiGameDwellDeferSend (upval), CreateDeferredDwellSenderModule (upval), createTracker (copy), v1 (ref)
			detach()
			local CollectionData = p1.getCollectionData()
			local CollectionId = if type(CollectionData) == "table" then CollectionData.collectionId else nil
			
			if CollectionId == nil or CollectionId == -1 then
				return function() end
			else
				local DeferredDwellSenderModule = if FFlagLuaAppSduiGameDwellDeferSend then CreateDeferredDwellSenderModule() else nil
				local Data = {
					blocked = {},
					connections = {},
					scrollConnection = if FFlagLuaAppSduiGameDwellDeferSend and p1.scrollViewPositionChangedSignal then p1.scrollViewPositionChangedSignal:connect(DeferredDwellSenderModule.recordScrollActivity) else nil,
					tracker = createTracker(table.clone(CollectionData), p3, if FFlagLuaAppSduiGameDwellDeferSend then DeferredDwellSenderModule else nil),
					deferredSender = if FFlagLuaAppSduiGameDwellDeferSend then DeferredDwellSenderModule else nil
				}
				v1 = Data
				
				local function boundary(p4, IsBlockedEntry)
					-- upvalues: v1 (upval), Data (copy), FFlagLuaAppSduiGameDwellDeferSend (upval), Callback (copy)
					if v1 ~= Data or (Data.blocked[p4] == true) == IsBlockedEntry then return end
					Data.blocked[p4] = if IsBlockedEntry then true else nil
					
					if IsBlockedEntry then
						Data.tracker.close(p4)
						
						if FFlagLuaAppSduiGameDwellDeferSend then
							Data.deferredSender.flushAll()
						end
					elseif next(Data.blocked) == nil then
						Callback()
					end
				end
				
				local AppLifecycleObserverService = game:GetService("AppLifecycleObserverService")
				local ExperienceService = game:GetService("ExperienceService")
				Data.connections = {
					AppLifecycleObserverService.OnHide:Connect(function()
						-- upvalues: v1 (upval), Data (copy), FFlagLuaAppSduiGameDwellDeferSend (upval)
						if v1 == Data then
							if Data.blocked.background == true then return end
							Data.blocked.background = true
							Data.tracker.close("background")
							
							if FFlagLuaAppSduiGameDwellDeferSend then
								Data.deferredSender.flushAll()
							end
						end
					end),
					AppLifecycleObserverService.OnUnhide:Connect(function()
						-- upvalues: v1 (upval), Data (copy), Callback (copy)
						if v1 == Data then
							if Data.blocked.background ~= true then return end
							Data.blocked.background = nil
							
							if next(Data.blocked) == nil then
								Callback()
							end
						end
					end),
					ExperienceService:RegisterForExperienceJoin(function()
						-- upvalues: v1 (upval), Data (copy), FFlagLuaAppSduiGameDwellDeferSend (upval)
						if v1 == Data then
							if Data.blocked.experience == true then return end
							Data.blocked.experience = true
							Data.tracker.close("experience")
							
							if FFlagLuaAppSduiGameDwellDeferSend then
								Data.deferredSender.flushAll()
							end
						end
					end),
					ExperienceService:RegisterForExperienceLeave(function()
						-- upvalues: v1 (upval), Data (copy), Callback (copy)
						if v1 == Data then
							if Data.blocked.experience ~= true then return end
							Data.blocked.experience = nil
							
							if next(Data.blocked) == nil then
								Callback()
							end
						end
					end)
				}
				
				return function(p4)
					-- upvalues: v1 (upval), Data (copy), detach (upval)
					if v1 == Data then
						detach(p4)
					end
				end
			end
		end,
		sample = function(p3, p4)
			-- upvalues: v1 (ref), FFlagLuaAppSduiGameDwellDeferSend (upval)
			local v3 = v1
			
			if not v3 then return end
			if not p4 then
				v3.tracker.close("detectorUnavailable")
				
				if FFlagLuaAppSduiGameDwellDeferSend then
					v3.deferredSender.flushAll()
				end
			elseif next(v3.blocked) == nil then
				v3.tracker.sample(p3)
			end
		end,
		focusChanged = function(p3)
			-- upvalues: v1 (ref), FFlagLuaAppSduiGameDwellDeferSend (upval)
			local v3 = v1
			
			if v3 and not p3 then
				v3.tracker.close("navigation")
				
				if FFlagLuaAppSduiGameDwellDeferSend then
					v3.deferredSender.flushAll()
				end
			end
		end
	}
end