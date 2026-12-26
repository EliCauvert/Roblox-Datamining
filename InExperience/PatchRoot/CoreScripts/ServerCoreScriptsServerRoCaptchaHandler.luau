-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 10.0ms ]]

local HttpService = game:GetService("HttpService")
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local Players = game:GetService("Players")
local ServerStorage = game:GetService("ServerStorage")
local TeleportService = game:GetService("TeleportService")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local Url = require(CorePackages.Workspace.Packages.CoreScriptsCommon).Url
local PromiseModule = require(CorePackages.Packages.Promise)
local RoCaptchaTraceModule = require(RobloxGui.Modules.Server.RoCaptcha.RoCaptchaTrace)
local RoCaptchaUtilsModule = require(RobloxGui.Modules.Server.RoCaptcha.RoCaptchaUtils)
local FFlagRoCaptchaTraceModule = require(RobloxGui.Modules.Server.RoCaptcha.FFlagRoCaptchaTrace)
local FStringRoCaptchaUniverseIdsModule = require(RobloxGui.Modules.Common.Flags.FStringRoCaptchaUniverseIds)
local RoCaptchaExperienceValidate = game:DefineFastFlag("RoCaptchaExperienceValidate", false)
local RoCaptchaExperienceValidate1 = game:DefineFastFlag("RoCaptchaExperienceKick", false) and RoCaptchaExperienceValidate

if game:GetService("RunService"):IsStudio() then return end
if not RoCaptchaUtilsModule.isUniverseAllowed(FStringRoCaptchaUniverseIdsModule, game.GameId) then return end
local Text = Url.APIS_URL .. "rocaptcha-service/v1/challenge/"
local Text1 = Url.APIS_URL .. "challenge/v1/continue"
local Set = {
	[Enum.TeleportResult.Failure] = true,
	[Enum.TeleportResult.Flooded] = true,
	[Enum.TeleportResult.IsTeleporting] = true
}
local Set1 = {
	[Enum.TeleportResult.GameEnded] = true,
	[Enum.TeleportResult.GameFull] = true
}

local function postJson(ApiUrl, ChallengeInfo)
	-- upvalues: HttpRbxApiService (copy), HttpService (copy)
	local Data = HttpService:JSONDecode((HttpRbxApiService:PostAsyncFullUrl(ApiUrl, HttpService:JSONEncode(ChallengeInfo), Enum.ThrottlingPriority.Default, Enum.HttpContentType.ApplicationJson)))
	
	if type(Data) ~= "table" then
		error("unexpected response body")
	end
	return Data
end

local function withRetry(p1, p2)
	local v1 = nil
	local Result = nil
	
	for i = 1, 3 do
		local Success
		Success, Result = pcall(p2)
		
		if Success then
			return true, Result
		end
		v1 = Result
		warn(string.format("[RoCaptcha] %s failed (attempt %d/%d): %s", p1, i, 3, (tostring(Result))))
		
		if i < 3 then
			task.wait(2 ^ (i - 1) * 0.5)
		end
	end
	return false, v1
end

local function callValidate(ChallengeId, UserId)
	-- upvalues: withRetry (copy), postJson (copy), Text (copy)
	return withRetry("validate", function()
		-- upvalues: postJson (upval), Text (upval), ChallengeId (copy), UserId (copy)
		return (postJson(Text .. "validate", {
			challengeId = ChallengeId,
			userId = UserId,
			placeId = game.PlaceId
		}))
	end)
end

local function callVerify(ChallengeId, SolvingUserId)
	-- upvalues: withRetry (copy), postJson (copy), Text (copy)
	return withRetry("verify", function()
		-- upvalues: postJson (upval), Text (upval), ChallengeId (copy), SolvingUserId (copy)
		return (postJson(Text .. "verify", {
			challengeId = ChallengeId,
			solvingUserId = SolvingUserId,
			placeId = game.PlaceId
		}))
	end)
end

local function callGcsContinue(ChallengeId)
	-- upvalues: withRetry (copy), postJson (copy), Text1 (copy)
	return withRetry("continue", function()
		-- upvalues: postJson (upval), Text1 (upval), ChallengeId (copy)
		return (postJson(Text1, {
			challengeType = "rocaptcha",
			challengeMetadata = "",
			challengeId = ChallengeId
		}))
	end)
end

local T = {}
local MountResult = if FFlagRoCaptchaTraceModule then RoCaptchaTraceModule.mount({
	ServerStorage = ServerStorage,
	traceUrl = Text .. "trace",
	postTrace = function(p3, p4): number
		-- upvalues: HttpRbxApiService (copy)
		local Success, Result = pcall(HttpRbxApiService.PostAsyncFullUrl, HttpRbxApiService, p3, p4, Enum.ThrottlingPriority.Default, Enum.HttpContentType.ApplicationJson)
		
		return if Success then 200 else tonumber(string.match(tostring(Result), "HTTP (%d%d%d)"))
	end,
	getJobId = function()
		return game.JobId
	end,
	getPlaceId = function()
		return game.PlaceId
	end,
	bindToClose = function(Function)
		game:BindToClose(Function)
	end
}) else nil

local function createSession(Player: Player)
	-- upvalues: RoCaptchaUtilsModule (copy)
	local JoinData = Player:GetJoinData()
	local ParseLaunchDataResult = RoCaptchaUtilsModule.parseLaunchData(JoinData and JoinData.LaunchData)
	
	return if ParseLaunchDataResult then {
		state = "Validating",
		teleportInitRetries = 0,
		teleportStartedAt = nil,
		retryPending = false,
		challengeId = ParseLaunchDataResult.challengeId,
		desiredPlaceId = ParseLaunchDataResult.desiredPlaceId,
		serverInstanceId = ParseLaunchDataResult.serverInstanceId
	} else nil
end

local function kick(Player: Player, Str) --[[ Line: 237 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: T (copy)
	warn("[RoCaptcha] Kicking player, reason:", Str)
	T[Player] = nil
	
	if Player.Parent then
		Player:Kick()
	end
end

local T1 = {}

local function reject(Key, Reason, Detail) --[[ Line: 254 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: T (copy), T1 (copy)
	warn("[RoCaptcha] Rejecting player, reason:", Reason, Detail)
	T[Key] = nil
	
	if Key.Parent then
		T1[Key] = { reason = Reason, detail = Detail }
	end
end

local function onPlayerAdded(Player: Player)
	-- upvalues: createSession (copy), RoCaptchaExperienceValidate1 (copy), T (copy), T1 (copy), withRetry (copy), postJson (copy), Text (copy), FFlagRoCaptchaTraceModule (copy), MountResult (copy), kick (copy)
	local Session = createSession(Player)
	
	if Session then
		T[Player] = Session
		local ChallengeId = Session.challengeId
		local UserId = Player.UserId
		local Validate, Validate2 = withRetry("validate", function()
			-- upvalues: postJson (upval), Text (upval), ChallengeId (copy), UserId (copy)
			return (postJson(Text .. "validate", {
				challengeId = ChallengeId,
				userId = UserId,
				placeId = game.PlaceId
			}))
		end)
		
		if T[Player] ~= Session then return end
		if not Validate then
			warn("[RoCaptcha] validate unavailable - deferring to verify")
			Session.state = "Ready"
			
			if FFlagRoCaptchaTraceModule and MountResult then
				MountResult.startSession(Player, Session.challengeId)
			end
		elseif Validate2.valid == true then
			Session.state = "Ready"
			
			if FFlagRoCaptchaTraceModule and MountResult then
				MountResult.startSession(Player, Session.challengeId)
			end
		elseif RoCaptchaExperienceValidate1 then
			local FailureReason = Validate2.failureReason
			warn("[RoCaptcha] Rejecting player, reason:", "validate_failed", FailureReason)
			T[Player] = nil
			
			if Player.Parent then
				T1[Player] = { reason = "validate_failed", detail = FailureReason }
				
				return
			end
		else
			kick(Player, "validate_failed:" .. tostring(Validate2.failureReason))
		end
	elseif RoCaptchaExperienceValidate1 then
		warn("[RoCaptcha] Rejecting player, reason:", "invalid_launch_data", nil)
		T[Player] = nil
		
		if Player.Parent then
			T1[Player] = { reason = "invalid_launch_data", detail = nil }
			
			return
		end
	else
		kick(Player, "invalid_launch_data")
	end
end

local NewResults = {}

local function startValidation(Player) --[[ Line: 314 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: NewResults (copy), PromiseModule (copy), onPlayerAdded (copy), T (copy), T1 (copy)
	local NewResult = NewResults[Player]
	
	if not NewResult then
		NewResult = PromiseModule.new(function(Callback: (any) -> ())
			-- upvalues: onPlayerAdded (upval), Player (copy), T (upval), T1 (upval)
			onPlayerAdded(Player)
			local v2 = T[Player]
			local v3 = T1[Player]
			
			if v2 and v2.state == "Ready" then
				Callback({ valid = true })
				
				return
			end
			if v3 then
				Callback({ valid = false, reason = v3.reason, detail = v3.detail })
			else
				Callback({ valid = false, reason = "no_session" })
			end
		end)
		NewResults[Player] = NewResult
	end
	return NewResult
end

local function onPlayerJoined(Player: Player)
	-- upvalues: RoCaptchaExperienceValidate (copy), NewResults (copy), PromiseModule (copy), onPlayerAdded (copy), T (copy), T1 (copy)
	if not RoCaptchaExperienceValidate then
		onPlayerAdded(Player)
	elseif not NewResults[Player] then
		NewResults[Player] = PromiseModule.new(function(Callback: (any) -> ())
			-- upvalues: onPlayerAdded (upval), Player (copy), T (upval), T1 (upval)
			onPlayerAdded(Player)
			local v2 = T[Player]
			local v3 = T1[Player]
			
			if v2 and v2.state == "Ready" then
				Callback({ valid = true })
				
				return
			end
			if v3 then
				Callback({ valid = false, reason = v3.reason, detail = v3.detail })
			else
				Callback({ valid = false, reason = "no_session" })
			end
		end)
	end
end

Players.PlayerAdded:Connect(onPlayerJoined)

for _, Player in Players:GetPlayers() do
	task.spawn(onPlayerJoined, Player)
end
Players.PlayerRemoving:Connect(function(Player)
	-- upvalues: T (copy), NewResults (copy), T1 (copy), FFlagRoCaptchaTraceModule (copy), MountResult (copy)
	T[Player] = nil
	NewResults[Player] = nil
	T1[Player] = nil
	
	if FFlagRoCaptchaTraceModule and MountResult then
		MountResult.endSession(Player)
	end
end)

local function teleportBack(Player, p3)
	-- upvalues: TeleportService (copy)
	p3.teleportStartedAt = os.clock()
	local TeleportOptions = nil
	local ServerInstanceId = p3.serverInstanceId
	
	if ServerInstanceId then
		local TeleportOptions1 = Instance.new("TeleportOptions")
		TeleportOptions1.ServerInstanceId = ServerInstanceId
		TeleportOptions = TeleportOptions1
	end
	local Success, Result = pcall(function()
		-- upvalues: TeleportService (upval), p3 (copy), Player (copy), TeleportOptions (ref)
		TeleportService:TeleportAsync(p3.desiredPlaceId, { Player }, TeleportOptions)
	end)
	
	if not Success then
		p3.teleportStartedAt = nil
		warn("[RoCaptcha] TeleportAsync failed:", Result)
	end
	return Success
end

local function isTeleporting(p3): boolean --[[ Line: 381 | Recovered 2 calls inlined by the compiler ]]
	local TeleportStartedAt = p3.teleportStartedAt
	
	return TeleportStartedAt ~= nil and os.clock() - TeleportStartedAt < 30
end

local function giveUpTeleport(p3, p4) --[[ Line: 388 | Recovered 2 calls inlined by the compiler ]]
	p3.teleportStartedAt = nil
	warn("[RoCaptcha] Teleport back failed, reason:", p4)
end

TeleportService.TeleportInitFailed:Connect(function(Player: Player, TeleportResult, ErrorMessage)
	-- upvalues: T (copy), Set1 (copy), Set (copy), teleportBack (copy), isTeleporting (copy), giveUpTeleport (copy)
	if not Player:IsA("Player") then return end
	local Entry = T[Player]
	
	if Entry and Entry.state == "Done" then
		if isTeleporting(Entry) and not Entry.retryPending then
			warn("[RoCaptcha] TeleportInitFailed:", TeleportResult, ErrorMessage)
			local IsEntry: boolean = Entry.serverInstanceId ~= nil and Set1[TeleportResult] == true
			
			if IsEntry then
				warn("[RoCaptcha] Target server unavailable - falling back to any server:", TeleportResult)
				Entry.serverInstanceId = nil
			end
			if not Set[TeleportResult] and not IsEntry then
				giveUpTeleport(Entry, "teleport_failed:" .. tostring(TeleportResult))
				
				return
			end
			if Entry.teleportInitRetries >= 3 then
				giveUpTeleport(Entry, "teleport_retries_exhausted:" .. tostring(TeleportResult))
				
				return
			end
			Entry.teleportInitRetries += 1
			Entry.retryPending = true
			task.wait(2 ^ (Entry.teleportInitRetries - 1) * 0.5)
			Entry.retryPending = false
			
			if Player.Parent and T[Player] == Entry then
				teleportBack(Player, Entry)
			end
		end
	end
end)
local RoCaptchaVerify = Instance.new("BindableFunction")
RoCaptchaVerify.Name = "RoCaptchaVerify"

function RoCaptchaVerify.OnInvoke(Player: Player)
	-- upvalues: T (copy), teleportBack (copy), withRetry (copy), postJson (copy), Text (copy), RoCaptchaExperienceValidate1 (copy), T1 (copy), Text1 (copy), kick (copy), reject (copy), isTeleporting (copy)
	if typeof(Player) ~= "Instance" or not Player:IsA("Player") then
		return { success = false, reason = "invalid_player" }
	end
	local Entry = T[Player]
	
	if not Entry then
		return { success = false, reason = "no_session" }
	end
	if Entry.state == "Validating" then
		return { success = false, reason = "not_validated" }
	end
	if Entry.state == "Done" then
		local IsTeleporting: boolean = isTeleporting(Entry)
		
		return if IsTeleporting then { success = false, reason = "teleport_in_progress" } elseif teleportBack(Player, Entry) then { success = true } else { success = false, reason = "teleport_error" }
	end
	if Entry.state ~= "Ready" then
		return { success = false, reason = "already_in_progress" }
	end
	Entry.state = "Verifying"
	local ChallengeId = Entry.challengeId
	local UserId = Player.UserId
	local Verify, Verify2 = withRetry("verify", function()
		-- upvalues: postJson (upval), Text (upval), ChallengeId (copy), UserId (copy)
		return (postJson(Text .. "verify", {
			challengeId = ChallengeId,
			solvingUserId = UserId,
			placeId = game.PlaceId
		}))
	end)
	
	if not Verify then
		Entry.state = "Ready"
		
		return { success = false, reason = "verify_error" }
	end
	if Verify2.verified == true then
		if not withRetry("continue", function()
			-- upvalues: postJson (upval), Text1 (upval), ChallengeId (copy)
			return (postJson(Text1, {
				challengeType = "rocaptcha",
				challengeMetadata = "",
				challengeId = ChallengeId
			}))
		end) then
			warn("[RoCaptcha] continue failed - teleporting anyway")
		end
		Entry.state = "Done"
		
		return if Player.Parent then if teleportBack(Player, Entry) then { success = true } else { success = false, reason = "teleport_error" } else { success = true }
	else
		if RoCaptchaExperienceValidate1 then
			local FailureReason = Verify2.failureReason
			reject(Player, "verify_failed", FailureReason)
		else
			kick(Player, "verify_failed:" .. tostring(Verify2.failureReason))
		end
		return {
			success = false,
			reason = "verify_failed",
			detail = Verify2.failureReason
		}
	end
end

RoCaptchaVerify.Parent = ServerStorage

if RoCaptchaExperienceValidate then
	local RoCaptchaValidate = Instance.new("BindableFunction")
	RoCaptchaValidate.Name = "RoCaptchaValidate"
	
	function RoCaptchaValidate.OnInvoke(Player: Player)
		-- upvalues: NewResults (copy), PromiseModule (copy), onPlayerAdded (copy), T (copy), T1 (copy), startValidation (copy)
		if typeof(Player) ~= "Instance" or not Player:IsA("Player") then
			return { valid = false, reason = "invalid_player" }
		end
		if not Player.Parent then
			return { valid = false, reason = "no_session" }
		end
		local v2, v3 = startValidation(Player):await()
		
		return if v2 then v3 else { valid = false, reason = "no_session" }
	end
	
	RoCaptchaValidate.Parent = ServerStorage
end