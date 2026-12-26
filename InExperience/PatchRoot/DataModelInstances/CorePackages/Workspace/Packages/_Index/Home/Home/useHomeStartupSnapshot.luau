-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local GuiService = game:GetService("GuiService")
local TelemetryService = game:GetService("TelemetryService")
local Home = script:FindFirstAncestor("Home")
local Parent = Home.Parent
local ReactModule = require(Parent.React)
local GetSduiApiStoreFunction = require(Parent.SduiSharedUtilities).getSduiApiStore
local HomeConstantsModule = require(Home.HomeConstants)
local Delays = { 3, 10 }
local Data = {
	eventName = "sduiHomeStartupSnapshot",
	description = "SDUI Home feed, mount and selection state shortly after Home mounts",
	backends = { "EventIngest", "Points" },
	throttlingPercentage = game:DefineFastInt("SduiHomeStartupSnapshotHundredthsPercent", 10000),
	lastUpdated = { 26, 11, 12 }
}

local function getSelectionBucket(Ancestor): string --[[ Line: 27 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: GuiService (copy)
	local SelectedCoreObject = GuiService.SelectedCoreObject or GuiService.SelectedObject
	
	return if SelectedCoreObject == nil then "none" elseif Ancestor and SelectedCoreObject:IsDescendantOf(Ancestor) then "home" else "outside"
end

local function getSelectableBucket(Object): string
	if Object == nil then
		return "noFrame"
	end
	local Count = 0
	
	for _, Gui in Object:GetDescendants() do
		if Gui:IsA("GuiObject") and Gui.Selectable and Gui.Visible then
			Count += 1
			
			if Count >= 6 then
				return "6+"
			end
		end
	end
	return if Count == 0 then "0" else "1-5"
end

local function logSnapshot(Stage, p1, p2)
	-- upvalues: GetSduiApiStoreFunction (copy), HomeConstantsModule (copy), TelemetryService (copy), Data (copy), GuiService (copy), getSelectableBucket (copy), getSelectionBucket (copy)
	local SduiApiStore = GetSduiApiStoreFunction()
	local ConfigKey = HomeConstantsModule.ConfigKey
	local StatusResult = SduiApiStore.getData(ConfigKey).status(false)
	TelemetryService:LogEvent(Data, {
		customFields = {
			stage = Stage,
			status = if StatusResult == "Ready" or StatusResult == "NotReady" or StatusResult == "Failed" then StatusResult else "unknown",
			hasRoot = tostring(SduiApiStore.getRootConfig(ConfigKey, false, HomeConstantsModule.FeedEntryCacheKey) ~= nil),
			inFlight = tostring(SduiApiStore.isInFlight(ConfigKey)),
			navFocused = if p2 then tostring(p2.isFocused()) else "unknown",
			selection = getSelectionBucket(p1),
			selectables = getSelectableBucket(p1)
		},
		standardizedFields = {
			Enum.TelemetryStandardizedField.AddSessionInfo,
			Enum.TelemetryStandardizedField.AddOsInfo
		}
	})
end

return function(Current, Current1)
	-- upvalues: ReactModule (copy), Delays (copy), logSnapshot (copy)
	local UseRefResult = ReactModule.useRef(Current)
	UseRefResult.current = Current
	local UseRefResult1 = ReactModule.useRef(Current1)
	UseRefResult1.current = Current1
	ReactModule.useEffect(function()
		-- upvalues: Delays (upval), logSnapshot (upval), UseRefResult (copy), UseRefResult1 (copy)
		local DelayedThreads = {}
		
		for i, Delay in Delays do
			DelayedThreads[i] = task.delay(Delay, function()
				-- upvalues: DelayedThreads (copy), i (copy), logSnapshot (upval), Delay (copy), UseRefResult (upval), UseRefResult1 (upval)
				DelayedThreads[i] = nil
				pcall(logSnapshot, `{Delay}s`, UseRefResult.current, UseRefResult1.current)
			end)
		end
		return function()
			-- upvalues: DelayedThreads (copy)
			for _, DelayedThread in DelayedThreads do
				task.cancel(DelayedThread)
			end
		end
	end, {})
end