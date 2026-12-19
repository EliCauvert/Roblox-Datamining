local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local GetAppActiveModule = require(Parent.AppLifecycle.getAppActive)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local SignalsModule = require(Parent.Signals)
local CreateDwellTrackerModule = require(Parent.Impressions.createDwellTracker)
local BuildGameDwellEventModule = require(script.Parent.buildGameDwellEvent)

local function identity(p1): string
	return `{if p1.rank > 0 then `rank:{p1.rank}` else `cell:{p1.cell}`}/{p1.universeId}/{p1.adFlag}/{p1.adId}`
end

local function itemFromAnalytics(p2, Cell, ItemData)
	-- upvalues: Parent (copy)
	local Number: number? = tonumber(ItemData.universeId)
	
	if Number and Number > 0 and ItemData.tileType ~= "Blank" then
		local v1 = require(Parent.DiscoveryAnalytics.calculateRowPositionFields)(Cell, p2.itemsPerRow, p2.startRowNumber)
		local Number1: number? = tonumber(ItemData.topicContentsIndex)
		local AdFlag: string = ItemData.adFlag
		local IsAdFlag: boolean = AdFlag == true or (AdFlag == 1 or type(AdFlag) == "string" and (AdFlag:lower() == "true" or AdFlag:lower() == "t"))
		
		return {
			universeId = Number,
			cell = Cell,
			rank = if Number1 and Number1 > 0 and Number1 % 1 == 0 then Number1 else -1,
			row = v1.rowInSort,
			rowOnPage = v1.rowOnPage,
			positionInRow = v1.positionInRow,
			componentType = tostring(ItemData.itemComponentType or (ItemData.componentType or "unknown")),
			adFlag = if IsAdFlag then 1 else 0,
			adId = if IsAdFlag then tostring(ItemData.adId or "0") else "0"
		}
	else
		return nil
	end
end

return function(p2)
	-- upvalues: GetAppActiveModule (copy), GetRuntimeHostFunction (copy), itemFromAnalytics (copy), identity (copy), BuildGameDwellEventModule (copy), CreateDwellTrackerModule (copy), SignalsModule (copy)
	local v1 = nil
	local AppActiveModule = GetAppActiveModule()
	
	local function _(p3)
		-- upvalues: v1 (ref)
		local v2 = v1
		
		if not v2 then return end
		v1 = nil
		
		for _, connection in v2.connections do
			connection()
		end
		v2.tracker.close(p3 or "collectionReplaced")
	end
	
	local function createTracker(p4, p5: number)
		-- upvalues: p2 (copy), GetRuntimeHostFunction (upval), itemFromAnalytics (upval), identity (upval), BuildGameDwellEventModule (upval), CreateDwellTrackerModule (upval)
		local config = {
			measurementVersion = 1,
			gameSetTypeId = tostring(p4.collectionId),
			sortPos = tonumber(p4.collectionPosition) or -1,
			collectionComponentType = tostring(p4.collectionComponentType or "unknown"),
			scanDebounceMs = math.floor(p5 * 1000),
			collectionItemSize = p2.collectionItemSize
		}
		local Clock = GetRuntimeHostFunction().clock
		local GameDwellAnalyticsModule = require(script.Parent.GameDwellAnalytics)
		
		return CreateDwellTrackerModule({
			now = function(): number
				-- upvalues: Clock (copy)
				return (math.floor(Clock.now() * 1000))
			end,
			wallNow = function()
				-- upvalues: Clock (copy)
				return Clock.wallTimeMillis()
			end,
			newUuid = function()
				return game:GetService("HttpService"):GenerateGUID(false)
			end,
			getItem = function(Cell)
				-- upvalues: p2 (upval), itemFromAnalytics (upval), p4 (copy)
				local ItemData = p2.getItemData(Cell)
				
				return if ItemData == nil then nil else itemFromAnalytics(p4, Cell, ItemData)
			end,
			identity = identity,
			sendStarts = function(p6)
				-- upvalues: GameDwellAnalyticsModule (copy), p2 (upval), BuildGameDwellEventModule (upval), config (copy)
				GameDwellAnalyticsModule.sendGameDwellStart(p2.pageContext, BuildGameDwellEventModule.starts(config, p6))
			end,
			sendEnds = function(p6)
				-- upvalues: GameDwellAnalyticsModule (copy), p2 (upval), BuildGameDwellEventModule (upval), config (copy)
				GameDwellAnalyticsModule.sendGameDwellEnd(p2.pageContext, BuildGameDwellEventModule.ends(config, p6))
			end
		})
	end
	
	return {
		attach = function(Callback, p4)
			-- upvalues: v1 (ref), p2 (copy), createTracker (copy), GetRuntimeHostFunction (upval), AppActiveModule (copy), SignalsModule (upval)
			local v3 = v1
			
			if v3 then
				v1 = nil
				
				for _, connection in v3.connections do
					connection()
				end
				v3.tracker.close("collectionReplaced")
			end
			local CollectionData = p2.getCollectionData()
			local CollectionId = if CollectionData == nil then nil else CollectionData.collectionId
			
			if CollectionData == nil or CollectionId == nil or CollectionId == -1 then
				return function() end
			else
				local config = {
					connections = {},
					tracker = createTracker(table.clone(CollectionData), p4)
				}
				v1 = config
				
				local function _(p5)
					-- upvalues: v1 (upval), config (copy)
					if v1 == config then
						config.tracker.close(p5)
					end
				end
				
				local Lifecycle = GetRuntimeHostFunction().lifecycle
				local AppActiveModuleResult = AppActiveModule(false)
				config.connections = {
					Lifecycle.onHide(function()
						-- upvalues: v1 (upval), config (copy)
						if v1 == config then
							config.tracker.close("background")
						end
					end),
					Lifecycle.onExperienceJoin(function()
						-- upvalues: v1 (upval), config (copy)
						if v1 == config then
							config.tracker.close("experience")
						end
					end),
					SignalsModule.createEffect(function(p5)
						-- upvalues: AppActiveModule (upval), AppActiveModuleResult (ref), v1 (upval), config (copy), Callback (copy)
						local AppActiveModuleResult1 = AppActiveModule(p5)
						
						if AppActiveModuleResult1 and not AppActiveModuleResult and v1 == config then
							Callback()
						end
						AppActiveModuleResult = AppActiveModuleResult1
					end)
				}
				
				return function(p5)
					-- upvalues: v1 (upval), config (copy)
					if v1 == config then
						local v4 = v1
						
						if not v4 then return end
						v1 = nil
						
						for _, connection in v4.connections do
							connection()
						end
						v4.tracker.close(p5 or "collectionReplaced")
					end
				end
			end
		end,
		sample = function(p5, p6)
			-- upvalues: v1 (ref), AppActiveModule (copy)
			local v4 = v1
			
			if not v4 then return end
			if not p6 then
				v4.tracker.close("detectorUnavailable")
				
				return
			end
			if AppActiveModule(false) then
				v4.tracker.sample(p5)
			end
		end,
		focusChanged = function(p5)
			-- upvalues: v1 (ref)
			local v4 = v1
			
			if v4 and not p5 then
				v4.tracker.close("navigation")
			end
		end,
		dispose = function(p5)
			-- upvalues: v1 (ref)
			local v4 = v1
			
			if not v4 then return end
			v1 = nil
			
			for _, connection in v4.connections do
				connection()
			end
			v4.tracker.close(p5 or "collectionReplaced")
		end
	}
end