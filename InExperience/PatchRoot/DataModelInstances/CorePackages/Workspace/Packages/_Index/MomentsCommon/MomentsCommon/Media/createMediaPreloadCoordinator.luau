-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 9.1ms ]]

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local SignalsModule = require(MomentsCommon.Parent.Signals)
local _ = require(MomentsCommon.Media.MediaTypes)
local _ = require(MomentsCommon.Media.Preload.selectPreloadPolicy)
local _ = require(MomentsCommon.Media.Telemetry.mediaTelemetry)
local CreateMomentMediaControllerModule = require(MomentsCommon.Media.createMomentMediaController)
local DefaultMediaNodeRegistryModule = require(MomentsCommon.Media.defaultMediaNodeRegistry)
local _ = require(MomentsCommon.Media.mediaNodeRegistry)
local GetFFlagMomentsRenderPostAssetsModule = require(MomentsCommon.Flags.GetFFlagMomentsRenderPostAssets)
local CreateSignalFunction = SignalsModule.createSignal
local CreateEffectFunction = SignalsModule.createEffect

local function indexInWindow(p1, ActiveIndex, DecodeWindow): boolean --[[ Line: 100 | Recovered 2 calls inlined by the compiler ]]
	return ActiveIndex - DecodeWindow.back <= p1 and p1 <= ActiveIndex + DecodeWindow.forward
end

return function(p1, p2, p3, AudioDeviceOutput, Services, p4)
	-- upvalues: GetFFlagMomentsRenderPostAssetsModule (copy), DefaultMediaNodeRegistryModule (copy), CreateMomentMediaControllerModule (copy), CreateSignalFunction (copy), CreateEffectFunction (copy), indexInWindow (copy)
	local p5 = p4 or {}
	local FFlagMomentsRenderPostAssetsModule = GetFFlagMomentsRenderPostAssetsModule()
	local Now = Services.now or os.clock
	local Registry = p5.registry or DefaultMediaNodeRegistryModule()
	local CreateController = p5.createController or function(p6)
		-- upvalues: CreateMomentMediaControllerModule (upval), Services (copy), AudioDeviceOutput (copy), Registry (copy), p5 (copy)
		return CreateMomentMediaControllerModule(p6, {
			services = Services,
			audioDeviceOutput = AudioDeviceOutput,
			registry = Registry,
			parent = p5.parent,
			masterVolume = p5.masterVolume
		})
	end
	local Tbl = {}
	local MomentId = nil
	local v1 = nil
	local Flag = false
	local Signal, Signal2 = CreateSignalFunction({})
	
	local function publishControllerMap() --[[ Line: 140 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Tbl (copy), Signal2 (copy)
		local Controllers = {}
		
		for i, Value in Tbl do
			Controllers[i] = Value.controller
		end
		Signal2(Controllers)
	end
	
	local function scheduleDecodeRetry(p6, p7)
		-- upvalues: p2 (copy), Flag (ref), Tbl (copy), v1 (ref), p1 (copy), scheduleDecodeRetry (copy)
		if not (p7.retryScheduled or p2.maxDecodeRetries <= p7.decodeRetries) then
			p7.retryScheduled = true
			task.delay(p2.decodeRetryDelayMs / 1000, function()
				-- upvalues: p7 (copy), Flag (upval), Tbl (upval), p6 (copy), v1 (upval), p1 (upval), scheduleDecodeRetry (upval)
				p7.retryScheduled = false
				
				if Flag or Tbl[p6] ~= p7 or v1 ~= p6 or not p7.decoded then return end
				if not p1.getPlaybackActive(false) then return end
				local Readiness = p7.controller.getState(false).readiness
				
				if Readiness ~= "Ready" and Readiness ~= "Failed" then
					p7.decodeRetries += 1
					p7.controller.releaseDecoder()
					p7.controller.decode()
					scheduleDecodeRetry(p6, p7)
				end
			end)
		end
	end
	
	local GetUserMuted = p5.getUserMuted
	
	local function applyUserMute(p6, Callback, MomentId) --[[ Line: 179 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Tbl (copy)
		local Entry = if MomentId == nil then nil else Tbl[MomentId]
		
		if Entry == nil then return end
		local CallbackResult = Callback(p6)
		
		if Entry.userMuted ~= CallbackResult then
			Entry.controller.audio.setMasterMuted(CallbackResult)
			Entry.userMuted = CallbackResult
		end
	end
	
	local function reconcile(p6)
		-- upvalues: p1 (copy), v1 (ref), p2 (copy), FFlagMomentsRenderPostAssetsModule (copy), Tbl (copy), MomentId (ref), CreateController (copy), Flag (ref), scheduleDecodeRetry (copy), Signal2 (copy), Now (copy), GetUserMuted (copy), p3 (copy), publishControllerMap (copy), applyUserMute (copy), indexInWindow (upval)
		local Items = p1.getItems(p6)
		local ActiveIndex = p1.getActiveIndex(p6)
		local PlaybackActive = p1.getPlaybackActive(p6)
		local CanAutoPlay = p1.getCanAutoPlay(p6)
		local Item = Items[ActiveIndex]
		local MomentId1 = if Item == nil then nil else Item.momentId
		v1 = MomentId1
		local T = {}
		local T1 = {}
		local ResolveResults = {}
		
		for i, Item1 in Items do
			local DownloadWindow = p2.downloadWindow
			
			if indexInWindow(i, ActiveIndex, DownloadWindow) then
				local ResolveResult = FFlagMomentsRenderPostAssetsModule and Item1.resolve ~= nil and Item1.resolve(p6) or Item1
				T[ResolveResult.momentId] = true
				ResolveResults[ResolveResult.momentId] = ResolveResult
				local DecodeWindow = p2.decodeWindow
				
				if indexInWindow(i, ActiveIndex, DecodeWindow) then
					T1[ResolveResult.momentId] = true
				end
			end
		end
		local Flag1 = false
		
		for i, Value in Tbl do
			local ResolveResult = ResolveResults[i]
			
			if not T[i] or FFlagMomentsRenderPostAssetsModule and ResolveResult ~= nil and Value.sourceKey ~= ResolveResult.sourceKey then
				if MomentId == i then
					MomentId = nil
				end
				Value.controller.dispose()
				Tbl[i] = nil
				Flag1 = true
			end
		end
		for i in T do
			if Tbl[i] == nil then
				local Controller = CreateController(ResolveResults[i])
				local Data = {
					active = nil,
					userMuted = nil,
					decoded = false,
					recordedTtff = false,
					decodeStartedAt = nil,
					decodeRetries = 0,
					retryScheduled = false,
					controller = Controller,
					sourceKey = if FFlagMomentsRenderPostAssetsModule then ResolveResults[i].sourceKey else nil
				}
				Tbl[i] = Data
				Flag1 = true
				task.spawn(function()
					-- upvalues: Flag (upval), Tbl (upval), i (copy), Data (copy), Controller (copy), p2 (upval), v1 (upval), p1 (upval), scheduleDecodeRetry (upval)
					if Flag or Tbl[i] ~= Data then return end
					Controller.download()
					
					if not Flag and Tbl[i] == Data and not Data.retryScheduled then
						if p2.maxDecodeRetries <= Data.decodeRetries then return end
						Data.retryScheduled = true
						task.delay(p2.decodeRetryDelayMs / 1000, function()
							-- upvalues: Data (copy), Flag (upval), Tbl (upval), i (copy), v1 (upval), p1 (upval), scheduleDecodeRetry (upval)
							Data.retryScheduled = false
							
							if Flag or Tbl[i] ~= Data or v1 ~= i or not Data.decoded then return end
							if not p1.getPlaybackActive(false) then return end
							local Readiness = Data.controller.getState(false).readiness
							
							if Readiness ~= "Ready" and Readiness ~= "Failed" then
								Data.decodeRetries += 1
								Data.controller.releaseDecoder()
								Data.controller.decode()
								scheduleDecodeRetry(i, Data)
							end
						end)
					end
				end)
			end
		end
		if Flag1 then
			publishControllerMap()
		end
		for i2, Value1 in Tbl do
			local IsEntry = T1[i2] == true
			
			if IsEntry and not Value1.decoded then
				Value1.decodeStartedAt = Now()
				Value1.controller.decode()
				Value1.decoded = true
			elseif not IsEntry and Value1.decoded then
				Value1.controller.releaseDecoder()
				Value1.decoded = false
			end
		end
		for i1, Value in Tbl do
			local IsIMatch = i1 == MomentId1
			
			if Value.active ~= IsIMatch then
				Value.controller.setActive(IsIMatch)
				Value.active = IsIMatch
				
				if GetUserMuted ~= nil then
					Value.userMuted = nil
				end
			end
		end
		if GetUserMuted ~= nil then
			applyUserMute(p6, GetUserMuted, MomentId1)
		end
		local Entry = if MomentId1 == nil then nil else Tbl[MomentId1]
		local IsReady: boolean = Entry ~= nil and Entry.controller.getState(p6).readiness == "Ready"
		
		if MomentId ~= nil and MomentId ~= MomentId1 then
			if Tbl[MomentId] ~= nil then
				Tbl[MomentId].controller.pause()
			end
			MomentId = nil
		end
		if Entry ~= nil and Entry.controller.getState(p6).isPlaying then
			MomentId = MomentId1
		end
		if PlaybackActive and Entry ~= nil and IsReady then
			if CanAutoPlay and MomentId ~= MomentId1 then
				if MomentId ~= nil and Tbl[MomentId] ~= nil then
					Tbl[MomentId].controller.pause()
				end
				MomentId = MomentId1
				Entry.controller.play()
				
				if not Entry.recordedTtff then
					Entry.recordedTtff = true
					local DecodeStartedAt = Entry.decodeStartedAt
					
					if DecodeStartedAt ~= nil and MomentId1 ~= nil then
						p3.recordTimeToFirstFrame({
							momentId = MomentId1,
							durationSeconds = Now() - DecodeStartedAt
						})
					end
				end
			end
		elseif MomentId ~= nil then
			if Tbl[MomentId] ~= nil then
				Tbl[MomentId].controller.pause()
			end
			MomentId = nil
		end
	end
	
	local Effect = CreateEffectFunction(function(p7)
		-- upvalues: Flag (ref), reconcile (copy)
		if not Flag then
			reconcile(p7)
		end
	end)
	
	return {
		getControllerFor = function(p7)
			-- upvalues: Tbl (copy)
			local Entry = Tbl[p7]
			
			return if Entry == nil then nil else Entry.controller
		end,
		getControllerMap = Signal,
		dispose = function()
			-- upvalues: Flag (ref), Effect (copy), Tbl (copy), MomentId (ref), Signal2 (copy)
			if Flag then return end
			Flag = true
			Effect()
			
			for _, Value in Tbl do
				Value.controller.dispose()
			end
			table.clear(Tbl)
			MomentId = nil
			Signal2({})
		end
	}
end