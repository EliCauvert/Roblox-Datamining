-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 10.1ms ]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local StatsService = game:GetService("Stats")
local UserInputService = game:GetService("UserInputService")
local ReactModule = require(script.Parent.Parent.React)
local FormatModule = require(script.Parent.format)
local GameplayModule = require(script.Parent.gameplay)
local IsToggleChordModule = require(script.Parent.isToggleChord)
local List = {
	"RRakRecvToAppPop",
	"RAppPopToDeserialize",
	"RDeserializeToPBQ",
	"RQToS",
	"RBscQ"
}
local List1 = {
	"LQToS",
	"LBcsQ",
	"LRakRecvToAppPop",
	"LAppPopToSerialize",
	"LDeserializeToProcess"
}

local function stageValue(StatsService, ChildName) --[[ Line: 31 | Recovered 8 calls inlined by the compiler ]]
	local ChildName1 = StatsService:FindFirstChild(ChildName)
	
	if ChildName1 then
		local Success, Result = pcall(function()
			-- upvalues: ChildName1 (copy)
			return ChildName1:GetValue()
		end)
		
		return if Success and typeof(Result) == "number" then Result else nil
	else
		return nil
	end
end

local function sumStages(p1, List, MeasuredTotal): number
	-- upvalues: stageValue (copy)
	local Total = 0
	
	for _, Value in List do
		local StageValueResult = stageValue(p1, Value)
		if StageValueResult and StageValueResult >= 0 and StageValueResult <= MeasuredTotal then
			Total += StageValueResult
		end
	end
	return Total
end

local function readSplit(p2)
	-- upvalues: sumStages (copy), List (copy), List1 (copy), stageValue (copy)
	local Success, Result = pcall(function()
		-- upvalues: p2 (copy)
		return p2.Network.ServerStatsItem.DataPingDetails
	end)
	
	if not Success or not Result then
		return nil, nil, nil, nil
	end
	local MeasuredTotal = stageValue(Result, "MeasuredTotal")
	if not MeasuredTotal or MeasuredTotal <= 0 then
		return nil, nil, nil, nil
	end
	local MeasuredTotal1: number = MeasuredTotal
	local SumStagesResult = sumStages(Result, List, MeasuredTotal)
	local SumStagesResult1 = sumStages(Result, List1, MeasuredTotal)
	local RakPing = Result:FindFirstChild("RakPing")
	
	if not RakPing then
		return MeasuredTotal1, SumStagesResult, SumStagesResult1, nil
	end
	local Success1, Result1 = pcall(function()
		-- upvalues: RakPing (copy)
		return RakPing:GetValue()
	end)
	
	if Success1 and typeof(Result1) == "number" then
		return MeasuredTotal1, SumStagesResult, SumStagesResult1, Result1
	else
		return MeasuredTotal1, SumStagesResult, SumStagesResult1, nil
	end
end

local function readPings(Stats)
	-- upvalues: readSplit (copy), Players (copy), GameplayModule (copy), stageValue (copy)
	local Success, Result = pcall(function()
		-- upvalues: Stats (copy)
		return Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
	end)
	local Split, Split2, Split3, Split4 = readSplit(Stats)
	local Success1, Result1 = pcall(function()
		-- upvalues: Players (upval)
		return Players.LocalPlayer:GetNetworkPing()
	end)
	local ServerStatsItem = Stats.Network:FindFirstChild("ServerStatsItem")
	local StatsService = if ServerStatsItem then ServerStatsItem:FindFirstChild("Stats") else nil
	local IsLimitedByCongestionControl = nil
	
	if StatsService then
		IsLimitedByCongestionControl = stageValue(StatsService, "isLimitedByCongestionControl")
	else
		IsLimitedByCongestionControl = nil
	end
	local PacketlossLastSecond = nil
	if StatsService then
		PacketlossLastSecond = stageValue(StatsService, "packetlossLastSecond")
	else
		PacketlossLastSecond = nil
	end
	local MessagesInResendQueue = nil
	if StatsService then
		MessagesInResendQueue = stageValue(StatsService, "messagesInResendQueue")
	else
		MessagesInResendQueue = nil
	end
	local PeerStatsPlausibleResult = GameplayModule.peerStatsPlausible(PacketlossLastSecond, MessagesInResendQueue)
	local Data = {
		dataMs = if Success and typeof(Result) == "number" then Result else nil,
		rakMs = if Success1 and typeof(Result1) == "number" and Result1 >= 0 then Result1 * 1000 else nil,
		lastMs = Split,
		serverMs = Split2,
		clientMs = Split3,
		splitRakMs = if PeerStatsPlausibleResult then Split4 else nil,
		loss = if PeerStatsPlausibleResult then PacketlossLastSecond else nil,
		resendMsgs = if PeerStatsPlausibleResult then MessagesInResendQueue else nil
	}
	local BytesInResendQueue = nil
	
	if StatsService and PeerStatsPlausibleResult then
		BytesInResendQueue = stageValue(StatsService, "bytesInResendQueue")
	else
		BytesInResendQueue = nil
	end
	Data.resendBytes = BytesInResendQueue
	local SendKBps = nil
	
	if ServerStatsItem then
		SendKBps = stageValue(ServerStatsItem, "Send kBps")
	else
		SendKBps = nil
	end
	Data.sendKbps = SendKBps
	local ReceiveKBps = nil
	
	if ServerStatsItem then
		ReceiveKBps = stageValue(ServerStatsItem, "Receive kBps")
	else
		ReceiveKBps = nil
	end
	Data.receiveKbps = ReceiveKBps
	Data.congested = if IsLimitedByCongestionControl and PeerStatsPlausibleResult then IsLimitedByCongestionControl ~= 0 else nil
	Data.peerStatsInvalid = not PeerStatsPlausibleResult
	
	return Data
end

local function readAuthorityMode()
	local Success, Result = pcall(function()
		return workspace.AuthorityMode
	end)
	
	return if Success and typeof(Result) == "EnumItem" then Result.Name else nil
end

return function(p2)
	-- upvalues: UserInputService (copy), StatsService (copy), RunService (copy), ReactModule (copy), IsToggleChordModule (copy), readPings (copy), GameplayModule (copy), FormatModule (copy)
	local ExperienceService = p2.experienceService
	local AuthorizeToggleFunction = p2.authorizeToggle
	local AuthorizationVersion = p2.authorizationVersion
	local UserInputService1 = p2.userInputService or UserInputService
	local Stats = p2.stats or StatsService
	local RunService1 = p2.runService or RunService
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState("")
	ReactModule.useEffect(function()
		-- upvalues: UserInputService1 (copy), IsToggleChordModule (upval), UseStateResult2 (copy), AuthorizeToggleFunction (copy)
		local InputBeganConnection = UserInputService1.InputBegan:Connect(function(Input)
			-- upvalues: IsToggleChordModule (upval), UserInputService1 (upval), UseStateResult2 (upval), AuthorizeToggleFunction (upval)
			if not IsToggleChordModule(Input, UserInputService1) or UserInputService1:GetFocusedTextBox() ~= nil then return end
			local function toggle()
				-- upvalues: UseStateResult2 (upval)
				UseStateResult2(function(p3): boolean
					return not p3
				end)
			end
			
			if AuthorizeToggleFunction then
				task.spawn(function()
					-- upvalues: AuthorizeToggleFunction (upval), UseStateResult2 (upval)
					if AuthorizeToggleFunction() then
						UseStateResult2(function(p3): boolean
							return not p3
						end)
					end
				end)
			else
				UseStateResult2(function(p3): boolean
					return not p3
				end)
			end
		end)
		
		return function()
			-- upvalues: InputBeganConnection (copy)
			InputBeganConnection:Disconnect()
		end
	end, { AuthorizeToggleFunction, UserInputService1 })
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(false)
	end, { AuthorizationVersion })
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult (copy), RunService1 (copy), readPings (upval), Stats (copy), ExperienceService (copy), GameplayModule (upval), FormatModule (upval), UseStateResult2_1 (copy)
		if not UseStateResult then return end
		local Flag = true
		local Count = 0
		local Largest = 0
		local HeartbeatConnection = RunService1.Heartbeat:Connect(function(DeltaTime: number)
			-- upvalues: Count (ref), Largest (ref)
			Count += 1
			Largest = math.max(Largest, DeltaTime)
		end)
		local T = {}
		local List = {}
		local Elapsed = os.clock() - 1
		task.spawn(function()
			-- upvalues: readPings (upval), Stats (upval), ExperienceService (upval), GameplayModule (upval), T (copy), List (copy), FormatModule (upval), Elapsed (ref), Flag (ref), Count (ref), Largest (ref), UseStateResult2_1 (upval)
			local function poll()
				-- upvalues: readPings (upval), Stats (upval), ExperienceService (upval), GameplayModule (upval), T (upval), List (upval), FormatModule (upval), Elapsed (upval), Flag (upval), Count (upval), Largest (upval), UseStateResult2_1 (upval)
				local ClockTime = os.clock()
				local Pings = readPings(Stats)
				local Success, Result = pcall(function()
					-- upvalues: ExperienceService (upval)
					return ExperienceService:GetConnectedServerInfo()
				end)
				local Success1, Result1 = pcall(function()
					-- upvalues: ExperienceService (upval)
					return ExperienceService:GetConnectedServerProbeSnapshot()
				end)
				local Result2 = if Success then Result else nil
				
				if Result2 and Result2.popCode then
					pcall(function()
						-- upvalues: ExperienceService (upval)
						ExperienceService:SetConnectedServerProbingActive(true)
					end)
				end
				local Result3 = if Success1 and Result1 then Result1 else {}
				local CurrentRegionResult = GameplayModule.currentRegion(Result2)
				local RecentProbeResult = if CurrentRegionResult then GameplayModule.recentProbe(Result3, CurrentRegionResult, 5) else nil
				Pings.probeLoss = if RecentProbeResult then RecentProbeResult.loss else nil
				Pings.probeSilentPops = if RecentProbeResult then RecentProbeResult.silentPops else nil
				Pings.probeDown = if RecentProbeResult then RecentProbeResult.allSilent else nil
				local ProbeTargets = {}
				
				for _, Value in Result3 do
					local PopCode: string = Value.popCode
					
					if CurrentRegionResult and typeof(PopCode) == "string" and string.upper((string.sub(PopCode, 1, 3))) == CurrentRegionResult then
						table.insert(ProbeTargets, PopCode)
						local LastSampleEpochMs: number = Value.lastSampleEpochMs
						local Entry: number = T[PopCode]
						
						if typeof(LastSampleEpochMs) == "number" and LastSampleEpochMs > 0 and LastSampleEpochMs ~= Entry then
							if Entry and Entry < LastSampleEpochMs then
								table.insert(List, LastSampleEpochMs - Entry)
								
								if #List > 20 then
									table.remove(List, 1)
								end
							end
							T[PopCode] = LastSampleEpochMs
						end
					end
				end
				Pings.probeIntervalMs = FormatModule.historyMedian(List)
				Pings.probeTargets = ProbeTargets
				local ClockTimeDelta = ClockTime - Elapsed
				
				if Flag and ClockTimeDelta >= 1 then
					Pings.fps = if Count > 0 then Count / ClockTimeDelta else nil
					Pings.worstFrameMs = if Count > 0 then Largest * 1000 else nil
					Count = 0
					Largest = 0
					Elapsed = ClockTime
					local RenderFunction = GameplayModule.render
					local Success2, Result4 = pcall(function()
						return workspace.AuthorityMode
					end)
					UseStateResult2_1(RenderFunction(Result2, Result3, Pings, if Success2 and typeof(Result4) == "EnumItem" then Result4.Name else nil))
				end
			end
			
			local Flag1 = false
			while Flag do
				local Success, Result = pcall(poll)
				
				if not Success and not Flag1 then
					Flag1 = true
					warn("[GameplayPopOverlay] poll failed: " .. tostring(Result))
				end
				task.wait(0.2)
			end
		end)
		
		return function()
			-- upvalues: Flag (ref), HeartbeatConnection (copy), ExperienceService (upval)
			Flag = false
			HeartbeatConnection:Disconnect()
			pcall(function()
				-- upvalues: ExperienceService (upval)
				ExperienceService:SetConnectedServerProbingActive(false)
			end)
		end
	end, { UseStateResult })
	
	if UseStateResult then
		return ReactModule.createElement("Frame", {
			Name = "GameplayPopOverlay",
			BackgroundTransparency = 0.15,
			BorderSizePixel = 0,
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.new(1, -12, 0, 64),
			Size = UDim2.fromOffset(460, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundColor3 = FormatModule.COLOR_BG
		}, {
			Corner = ReactModule.createElement("UICorner", { CornerRadius = UDim.new(0, 6) }),
			Stroke = ReactModule.createElement("UIStroke", { Thickness = 1, Color = FormatModule.COLOR_BORDER }),
			Padding = ReactModule.createElement("UIPadding", {
				PaddingTop = UDim.new(0, 8),
				PaddingBottom = UDim.new(0, 8),
				PaddingLeft = UDim.new(0, 10),
				PaddingRight = UDim.new(0, 10)
			}),
			Panel = ReactModule.createElement("TextLabel", {
				BackgroundTransparency = 1,
				RichText = true,
				TextWrapped = true,
				Size = UDim2.fromScale(1, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				Font = Enum.Font.Code,
				TextSize = FormatModule.TEXT_SIZE,
				TextColor3 = FormatModule.COLOR_HEADER,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextYAlignment = Enum.TextYAlignment.Top,
				Text = UseStateResult1
			})
		})
	else
		return nil
	end
end