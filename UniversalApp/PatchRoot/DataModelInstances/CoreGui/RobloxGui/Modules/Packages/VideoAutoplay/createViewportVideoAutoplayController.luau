local Parent = script:FindFirstAncestor("VideoAutoplay").Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local SignalsModule = require(Parent.Signals)
local VideoAutoplayErrorsModule = require(script.Parent.Generated.VideoAutoplayErrors)
local GetIsInstanceVisibleModule = require(script.Parent.getIsInstanceVisible)
local VideoAutoplayTagsModule = require(script.Parent.VideoAutoplayTags)
local ViewportAutoplayHelpersModule = require(script.Parent.viewportAutoplayHelpers)
local CollectionService = game:GetService("CollectionService")

local function winnerStateEquals(p1, p2): boolean
	return p1.instance == p2.instance and p1.shouldUseDwell == p2.shouldUseDwell and p1.isUserIntentWinner == p2.isUserIntentWinner
end

local function _(p1)
	-- upvalues: GetRuntimeHostFunction (copy)
	return GetRuntimeHostFunction().clock.delay(0, p1)
end

local function reportCandidateOverlap(p1, Frame: Frame, X)
	-- upvalues: VideoAutoplayErrorsModule (copy)
	local AbsoluteSize = Frame.AbsoluteSize
	VideoAutoplayErrorsModule.report("candidateOverlap", "Two visible autoplay candidates share one reading-order position and X", {
		candidateA = p1.Name,
		candidateB = Frame.Name,
		absolutePositionX = X,
		absolutePositionY = Frame.AbsolutePosition.Y,
		absoluteSizeX = AbsoluteSize.X,
		absoluteSizeY = AbsoluteSize.Y
	})
end

return function(p1, p2, Enabled, p3, p4)
	-- upvalues: SignalsModule (copy), winnerStateEquals (copy), VideoAutoplayTagsModule (copy), reportCandidateOverlap (copy), CollectionService (copy), GetIsInstanceVisibleModule (copy), ViewportAutoplayHelpersModule (copy), GetRuntimeHostFunction (copy)
	local config = {
		instance = nil,
		shouldUseDwell = true,
		isUserIntentWinner = false
	}
	local Signal, Signal2 = SignalsModule.createSignal(config, winnerStateEquals)
	local Signal1, Signal2_1 = SignalsModule.createSignal(false)
	local Signal3, Signal2_2 = SignalsModule.createSignal(0)
	local IsUserIntentWithSelectiveAutoplay = p2 == "UserIntentWithSelectiveAutoplay"
	local IsEnabled = Enabled == true
	local Flag = false
	local Paused = false
	local SuppressDetectorsDuringScroll = false
	local Flag1 = false
	local DelayResult: (() -> ())? = nil
	local DelayResult1: (() -> ())? = nil
	local DelayResult2: (() -> ())? = nil
	local ViewPortBounds = nil
	local Config = nil
	local CandidateUserIntent = nil
	local t = {}
	local Config1 = nil
	
	local function _(p5)
		-- upvalues: p4 (copy)
		local TileScoring = p4.tileScoring
		local VisiblePercent = if TileScoring then TileScoring.getVisiblePercent(p5) else nil
		
		return if VisiblePercent == nil then p4.tileVisiblePercent else VisiblePercent
	end
	
	local _ = function(p5): boolean
		-- upvalues: p4 (copy)
		return p4.isOverlayTakeoverSuppressingReelection and p5 == "overlayTakeover"
	end
	
	local _ = function(p5): boolean
		-- upvalues: p4 (copy)
		return p5 == "tileClicked" or (p5 == "experienceLaunched" or (p5 == "appBackgrounded" or p4.isOverlayTakeoverSuppressingReelection and p5 == "overlayTakeover"))
	end
	
	local _ = function()
		-- upvalues: p4 (copy), IsEnabled (copy)
		return if p4.isFeedElection then IsEnabled or p4.isElectingOnNewCandidate else false
	end
	
	local _ = function()
		-- upvalues: DelayResult (ref)
		if DelayResult then
			DelayResult()
			DelayResult = nil
		end
	end
	
	local _ = function()
		-- upvalues: DelayResult1 (ref)
		if DelayResult1 then
			DelayResult1()
			DelayResult1 = nil
		end
	end
	
	local _ = function()
		-- upvalues: DelayResult2 (ref)
		if DelayResult2 then
			DelayResult2()
			DelayResult2 = nil
		end
	end
	
	local _ = function(): boolean
		-- upvalues: ViewPortBounds (ref)
		local ViewPortBounds1 = ViewPortBounds
		
		return ViewPortBounds1 ~= nil and (ViewPortBounds1.min.X < ViewPortBounds1.max.X and ViewPortBounds1.min.Y < ViewPortBounds1.max.Y)
	end
	
	local _ = function()
		-- upvalues: Config (ref)
		return if Config then Config.current else nil
	end
	
	local _ = function(p5)
		-- upvalues: p3 (copy), Config (ref), p4 (copy)
		local GetWinnerLineOffsetPx = if p3 then p3.getWinnerLineOffsetPx else nil
		local Current = if Config then Config.current else nil
		
		return p5.min.Y + ((if GetWinnerLineOffsetPx and Current then GetWinnerLineOffsetPx(p5, Current) else nil) or p4.winnerLineOffsetFromTopBarPx)
	end
	
	local function getVisibilityBounds(ViewPortBounds)
		-- upvalues: p3 (copy)
		local GetVisibleTopY = if p3 then p3.getVisibleTopY else nil
		local Y = if GetVisibleTopY then GetVisibleTopY() else nil
		
		return if Y == nil then ViewPortBounds else {
			min = Vector2.new(ViewPortBounds.min.X, Y),
			max = ViewPortBounds.max
		}
	end
	
	local _ = function(Object)
		-- upvalues: VideoAutoplayTagsModule (upval)
		local Attribute = if Object then Object:GetAttribute(VideoAutoplayTagsModule.videoKeyAttribute) else nil
		
		return if typeof(Attribute) == "string" then Attribute else nil
	end
	
	local function selectWinner(p5, p6, UserIntentCandidateTag, p7)
		-- upvalues: ViewPortBounds (ref), Paused (ref), Config (ref), p3 (copy), p4 (copy), getVisibilityBounds (copy), reportCandidateOverlap (upval), VideoAutoplayTagsModule (upval), t (copy), CollectionService (upval), GetIsInstanceVisibleModule (upval), ViewportAutoplayHelpersModule (upval)
		local ViewPortBounds1 = ViewPortBounds
		
		if not ViewPortBounds1 or Paused then
			return nil
		end
		local Current = if p5 == "X" and p6 then p6.current elseif Config then Config.current else nil
		
		if not Current then
			return nil
		end
		local GetWinnerLineOffsetPx = if p3 then p3.getWinnerLineOffsetPx else nil
		local Current1 = if Config then Config.current else nil
		local NewY = ViewPortBounds1.min.Y + ((if GetWinnerLineOffsetPx and Current1 then GetWinnerLineOffsetPx(ViewPortBounds1, Current1) else nil) or p4.winnerLineOffsetFromTopBarPx)
		local config = {
			left = ViewPortBounds1.min.X,
			width = math.max(ViewPortBounds1.max.X - ViewPortBounds1.min.X, 1)
		}
		local ScaledY = (ViewPortBounds1.max.Y - ViewPortBounds1.min.Y) * (p4.maxDistanceToWinnerLinePercent / 100)
		local VisibilityBounds = getVisibilityBounds(ViewPortBounds1)
		local v1 = nil
		local Magnitude = 1e999
		local X = 1e999
		local Flag = false
		
		local function _(Frame, AbsolutePositionX, p8)
			-- upvalues: NewY (copy), Magnitude (ref), X (ref), Flag (ref), v1 (ref), reportCandidateOverlap (upval)
			local Magnitude1 = math.abs(p8 - NewY)
			local IsMagnitudeBelow = Magnitude1 < Magnitude
			
			if Magnitude1 == Magnitude then
				if AbsolutePositionX < X then
					IsMagnitudeBelow = true
				elseif AbsolutePositionX == X and not Flag and v1 then
					Flag = true
					reportCandidateOverlap(v1, Frame, AbsolutePositionX)
				end
			end
			if IsMagnitudeBelow then
				Magnitude = Magnitude1
				X = AbsolutePositionX
				v1 = Frame
			end
		end
		
		local _ = function(Object): boolean
			-- upvalues: p7 (copy), VideoAutoplayTagsModule (upval), t (upval)
			if p7 then
				local Attribute = if Object then Object:GetAttribute(VideoAutoplayTagsModule.videoKeyAttribute) else nil
				local Attribute1 = if typeof(Attribute) == "string" then Attribute else nil
				
				return Attribute1 ~= nil and not t[Attribute1]
			else
				return true
			end
		end
		
		local ScoreWideTilesByTopRow = if p3 then p3.scoreWideTilesByTopRow else nil
		local Guis = {}
		
		for _, Gui in CollectionService:GetTagged(UserIntentCandidateTag or VideoAutoplayTagsModule.candidateTag) do
			if Gui:IsA("GuiObject") and Gui:IsDescendantOf(Current) then
				local Inverted = nil
				if p7 then
					local Attribute = if Gui then Gui:GetAttribute(VideoAutoplayTagsModule.videoKeyAttribute) else nil
					local Attribute1 = if typeof(Attribute) == "string" then Attribute else nil
					Inverted = Attribute1 ~= nil and not t[Attribute1]
				else
					Inverted = true
				end
				if Inverted then
					table.insert(Guis, Gui)
				end
			end
		end
		local TileScoring = p4.tileScoring
		local PrepareResult = if TileScoring then TileScoring.prepare(Guis, config) else nil
		for _, gui in Guis do
			local TileScoring1 = p4.tileScoring
			local VisiblePercent = if TileScoring1 then TileScoring1.getVisiblePercent(gui) else nil
			
			if GetIsInstanceVisibleModule(gui, VisibilityBounds, if VisiblePercent == nil then p4.tileVisiblePercent else VisiblePercent) then
				local X1 = gui.AbsolutePosition.X
				local PrepareResultResult = if PrepareResult then PrepareResult(gui) else nil
				local GridCell = if ScoreWideTilesByTopRow then ViewportAutoplayHelpersModule.findGridCell(gui, Current) else nil
				local TopRowReadingOrderPositions = if GridCell then ViewportAutoplayHelpersModule.getTopRowReadingOrderPositions(GridCell, config) else nil
				
				if TopRowReadingOrderPositions then
					for _, value in TopRowReadingOrderPositions do
						local AbsoluteX = value.absoluteX
						local Magnitude1 = math.abs(value.readingOrderPosition - NewY)
						local IsMagnitudeAbove = Magnitude > Magnitude1
						
						if Magnitude1 == Magnitude then
							if AbsoluteX < X then
								IsMagnitudeAbove = true
							elseif AbsoluteX == X and not Flag and v1 then
								Flag = true
								reportCandidateOverlap(v1, gui, AbsoluteX)
							end
						end
						if IsMagnitudeAbove then
							Magnitude = Magnitude1
							X = AbsoluteX
							v1 = gui
						end
					end
				else
					if PrepareResultResult then
						for _, value1 in PrepareResultResult do
							local Magnitude3 = math.abs(value1 - NewY)
							local IsMagnitudeAbove = Magnitude > Magnitude3
							
							if Magnitude3 == Magnitude then
								if X1 < X then
									IsMagnitudeAbove = true
								elseif X1 == X and not Flag and v1 then
									Flag = true
									reportCandidateOverlap(v1, gui, X1)
								end
							end
							if IsMagnitudeAbove then
								Magnitude = Magnitude3
								X = X1
								v1 = gui
							end
						end
					else
						local Magnitude2 = math.abs(ViewportAutoplayHelpersModule.getReadingOrderPosition(gui.AbsolutePosition.Y, X1, gui.AbsoluteSize.Y, config) - NewY)
						local IsMagnitudeAbove1 = Magnitude > Magnitude2
						
						if Magnitude2 == Magnitude then
							if X1 < X then
								IsMagnitudeAbove1 = true
							elseif X1 == X and not Flag and v1 then
								Flag = true
								reportCandidateOverlap(v1, gui, X1)
							end
						end
						if IsMagnitudeAbove1 then
							Magnitude = Magnitude2
							X = X1
							v1 = gui
						end
					end
				end
			end
		end
		return if ScaledY < Magnitude then nil else v1
	end
	
	local function selectPairedWinner()
		-- upvalues: Config1 (ref), ViewPortBounds (ref), Config (ref), Paused (ref), p3 (copy), p4 (copy), getVisibilityBounds (copy), CollectionService (upval), GetIsInstanceVisibleModule (upval), ViewportAutoplayHelpersModule (upval), reportCandidateOverlap (upval)
		local Config2 = Config1
		local ViewPortBounds1 = ViewPortBounds
		local Current = if Config then Config.current else nil
		
		if not Config2 or not ViewPortBounds1 or not Current or Paused then
			return nil
		end
		local GetWinnerLineOffsetPx = if p3 then p3.getWinnerLineOffsetPx else nil
		local Current1 = if Config then Config.current else nil
		local NewY = ViewPortBounds1.min.Y + ((if GetWinnerLineOffsetPx and Current1 then GetWinnerLineOffsetPx(ViewPortBounds1, Current1) else nil) or p4.winnerLineOffsetFromTopBarPx)
		local config = {
			left = ViewPortBounds1.min.X,
			width = math.max(ViewPortBounds1.max.X - ViewPortBounds1.min.X, 1)
		}
		local VisibilityBounds = getVisibilityBounds(ViewPortBounds1)
		local v2 = nil
		local Magnitude = 1e999
		local X = 1e999
		local Flag = false
		
		for _, Frame in CollectionService:GetTagged(Config2.candidateTag) do
			if Frame:IsA("GuiObject") and Frame:IsDescendantOf(Current) and GetIsInstanceVisibleModule(Frame, VisibilityBounds, p4.pairedTileVisiblePercent) then
				local X1 = Frame.AbsolutePosition.X
				local Magnitude1 = math.abs(ViewportAutoplayHelpersModule.getReadingOrderPosition(Frame.AbsolutePosition.Y, X1, Frame.AbsoluteSize.Y, config) - NewY)
				local IsMagnitudeAbove = Magnitude > Magnitude1
				
				if Magnitude1 == Magnitude then
					if X1 < X then
						IsMagnitudeAbove = true
					elseif X1 == X and not Flag and v2 then
						Flag = true
						reportCandidateOverlap(v2, Frame, X1)
					end
				end
				if IsMagnitudeAbove then
					Magnitude = Magnitude1
					X = X1
					v2 = Frame
				end
			end
		end
		return v2
	end
	
	local _ = function()
		-- upvalues: CandidateUserIntent (ref), Config (ref), CollectionService (upval), VideoAutoplayTagsModule (upval)
		local CandidateUserIntent1 = CandidateUserIntent
		local Current = if Config then Config.current else nil
		
		return if CandidateUserIntent1 == nil or Current == nil or not CandidateUserIntent1:IsDescendantOf(Current) or not CollectionService:HasTag(CandidateUserIntent1, VideoAutoplayTagsModule.candidateTag) then nil else CandidateUserIntent1
	end
	
	local function selectCurrentIdleWinner(PlayingVideoKey)
		-- upvalues: ViewPortBounds (ref), Config (ref), CollectionService (upval), VideoAutoplayTagsModule (upval), t (copy), GetIsInstanceVisibleModule (upval), getVisibilityBounds (copy), p4 (copy)
		local ViewPortBounds1 = ViewPortBounds
		local Current = if Config then Config.current else nil
		
		if Current == nil or ViewPortBounds1 == nil then
			return nil
		end
		for _, Gui in CollectionService:GetTagged(VideoAutoplayTagsModule.userIntentCandidateTag) do
			if Gui:IsA("GuiObject") then
				local Attribute = if Gui then Gui:GetAttribute(VideoAutoplayTagsModule.videoKeyAttribute) else nil
				
				if (if typeof(Attribute) == "string" then Attribute else nil) == PlayingVideoKey and not t[PlayingVideoKey] and Gui:IsDescendantOf(Current) then
					local TileScoring = p4.tileScoring
					local VisiblePercent = if TileScoring then TileScoring.getVisiblePercent(Gui) else nil
					
					if GetIsInstanceVisibleModule(Gui, getVisibilityBounds(ViewPortBounds1), if VisiblePercent == nil then p4.tileVisiblePercent else VisiblePercent) then
						return Gui
					end
				end
			end
		end
		return nil
	end
	
	local _ = function(p8, p9)
		-- upvalues: Paused (ref), CandidateUserIntent (ref), Config (ref), CollectionService (upval), VideoAutoplayTagsModule (upval), p1 (copy), selectCurrentIdleWinner (copy), Flag (ref), selectWinner (copy)
		if Paused then
			return nil, false
		end
		local CandidateUserIntent1 = CandidateUserIntent
		local Current = if Config then Config.current else nil
		local CandidateUserIntent2 = if CandidateUserIntent1 == nil or Current == nil or not CandidateUserIntent1:IsDescendantOf(Current) or not CollectionService:HasTag(CandidateUserIntent1, VideoAutoplayTagsModule.candidateTag) then nil else CandidateUserIntent1
		
		if CandidateUserIntent2 then
			return CandidateUserIntent2, true
		end
		local PlayingVideoKey = p1.state(false).playingVideoKey
		
		if PlayingVideoKey ~= nil then
			return selectCurrentIdleWinner(PlayingVideoKey), false
		elseif Flag then
			return nil, false
		else
			return selectWinner(p8, p9, VideoAutoplayTagsModule.userIntentCandidateTag, true), false
		end
	end
	
	local function applyPairedWinner(ShouldUseDwell, p8)
		-- upvalues: Config1 (ref), selectPairedWinner (copy)
		local Config = Config1
		
		if not Config then return end
		local _Instance = Config.winnerState(false).instance
		local SelectPairedWinnerResult = selectPairedWinner()
		
		if SelectPairedWinnerResult ~= _Instance and _Instance ~= nil then
			Config.coordinator:reset(p8)
		end
		Config.setWinnerState({
			isUserIntentWinner = false,
			instance = SelectPairedWinnerResult,
			shouldUseDwell = ShouldUseDwell
		})
	end
	
	local _ = function()
		-- upvalues: DelayResult1 (ref), Flag (ref), Config1 (ref), applyPairedWinner (copy), GetRuntimeHostFunction (upval)
		if DelayResult1 then
			DelayResult1()
			DelayResult1 = nil
		end
		DelayResult1 = GetRuntimeHostFunction().clock.delay(0, function()
			-- upvalues: DelayResult1 (upval), Flag (upval), Config1 (upval), applyPairedWinner (upval)
			DelayResult1 = nil
			
			if not Flag and Config1 then
				applyPairedWinner(true, "exitViewport")
				
				return
			end
		end)
	end
	
	local _ = function(p8)
		-- upvalues: Config1 (ref)
		local Config = Config1
		
		if Config then
			Config.coordinator:reset(p8)
			Config.setWinnerState({
				instance = nil,
				shouldUseDwell = false,
				isUserIntentWinner = false
			})
			
			return
		end
	end
	
	local function refreshPairedWinnerForViewportChange()
		-- upvalues: Config1 (ref), Flag (ref), ViewPortBounds (ref), selectPairedWinner (copy)
		local Config = Config1
		
		if Config and not Flag then
			local ViewPortBounds1 = ViewPortBounds
			
			if ViewPortBounds1 ~= nil and (ViewPortBounds1.min.X < ViewPortBounds1.max.X and ViewPortBounds1.max.Y > ViewPortBounds1.min.Y) then
				local WinnerStateResult = Config.winnerState(false)
				local SelectPairedWinnerResult = selectPairedWinner()
				local ShouldUseDwell = WinnerStateResult.shouldUseDwell
				
				if SelectPairedWinnerResult ~= WinnerStateResult.instance and WinnerStateResult.instance ~= nil then
					Config.coordinator:reset("viewportResized")
					ShouldUseDwell = true
				end
				Config.setWinnerState({
					isUserIntentWinner = false,
					instance = SelectPairedWinnerResult,
					shouldUseDwell = ShouldUseDwell
				})
				
				return
			end
		end
	end
	
	local function updateWinner(p8, p9, ShouldUseDwell)
		-- upvalues: IsUserIntentWithSelectiveAutoplay (copy), Signal (copy), Paused (ref), CandidateUserIntent (ref), Config (ref), CollectionService (upval), VideoAutoplayTagsModule (upval), p1 (copy), selectCurrentIdleWinner (copy), Flag (ref), selectWinner (copy), t (copy), Signal2 (copy), p4 (copy), IsEnabled (copy), applyPairedWinner (copy)
		if IsUserIntentWithSelectiveAutoplay then
			local SignalResult = Signal(false)
			local SignalResultInstance = SignalResult.instance
			local Object = nil
			local Flag1 = nil
			
			if Paused then
				Object = nil
				Flag1 = false
			else
				local CandidateUserIntent1 = CandidateUserIntent
				local Current = if Config then Config.current else nil
				local CandidateUserIntent2 = if CandidateUserIntent1 == nil or Current == nil or not CandidateUserIntent1:IsDescendantOf(Current) or not CollectionService:HasTag(CandidateUserIntent1, VideoAutoplayTagsModule.candidateTag) then nil else CandidateUserIntent1
				
				if CandidateUserIntent2 then
					Object = CandidateUserIntent2
					Flag1 = true
				else
					local PlayingVideoKey = p1.state(false).playingVideoKey
					
					if PlayingVideoKey == nil then
						if Flag then
							Object = nil
							Flag1 = false
						else
							Object = selectWinner(p8, p9, VideoAutoplayTagsModule.userIntentCandidateTag, true)
							Flag1 = false
						end
					else
						Object = selectCurrentIdleWinner(PlayingVideoKey)
						Flag1 = false
					end
				end
			end
			if Object == SignalResultInstance and Flag1 == SignalResult.isUserIntentWinner then return end
			local PlayingVideoKey = p1.state(false).playingVideoKey
			local Attribute = if Object then Object:GetAttribute(VideoAutoplayTagsModule.videoKeyAttribute) else nil
			local Attribute1 = if typeof(Attribute) == "string" then Attribute else nil
			local Attribute2 = if SignalResultInstance then SignalResultInstance:GetAttribute(VideoAutoplayTagsModule.videoKeyAttribute) else nil
			local Attribute21 = if typeof(Attribute2) == "string" then Attribute2 else nil
			
			if PlayingVideoKey ~= nil and Attribute1 ~= PlayingVideoKey and (Flag1 or Attribute21 == PlayingVideoKey) then
				local HasTag = SignalResultInstance ~= nil and CollectionService:HasTag(SignalResultInstance, VideoAutoplayTagsModule.userIntentCandidateTag)
				p1:reset(if Flag1 then "hoverTakeover" elseif SignalResultInstance and (not HasTag or Attribute21 ~= nil and t[Attribute21]) then "unhovered" else "exitViewport")
			end
			Signal2({
				shouldUseDwell = false,
				instance = Object,
				isUserIntentWinner = Flag1
			})
			
			return
		else
			local _Instance = Signal(false).instance
			local SelectWinnerResult = selectWinner(p8, p9, nil, nil)
			
			if _Instance ~= nil and SelectWinnerResult ~= _Instance and (if p4.isFeedElection then IsEnabled or p4.isElectingOnNewCandidate else false) then
				p1:reset("exitViewport")
			end
			Signal2({
				isUserIntentWinner = false,
				instance = SelectWinnerResult,
				shouldUseDwell = ShouldUseDwell
			})
			applyPairedWinner(ShouldUseDwell, "exitViewport")
		end
	end
	
	local _ = function(p8, p9, ShouldUseDwell)
		-- upvalues: DelayResult (ref), Flag (ref), updateWinner (copy), GetRuntimeHostFunction (upval)
		if DelayResult == nil then
			DelayResult = GetRuntimeHostFunction().clock.delay(0, function()
				-- upvalues: DelayResult (upval), Flag (upval), updateWinner (upval), p8 (copy), p9 (copy), ShouldUseDwell (copy)
				DelayResult = nil
				
				if not Flag then
					updateWinner(p8, p9, ShouldUseDwell)
					
					return
				end
			end)
			
			return
		end
	end
	
	local _ = function()
		-- upvalues: DelayResult2 (ref), Flag (ref), IsUserIntentWithSelectiveAutoplay (copy), GetRuntimeHostFunction (upval), p4 (copy), updateWinner (copy)
		if DelayResult2 == nil and Flag and IsUserIntentWithSelectiveAutoplay then
			DelayResult2 = GetRuntimeHostFunction().clock.delay(p4.scrollUpdateIntervalMs / 1000, function()
				-- upvalues: DelayResult2 (upval), Flag (upval), updateWinner (upval)
				DelayResult2 = nil
				
				if Flag then
					updateWinner("Y", nil, false)
					
					return
				end
			end)
			
			return
		end
	end
	
	local _ = function()
		-- upvalues: Signal (copy), Flag (ref), ViewPortBounds (ref), DelayResult (ref), updateWinner (copy), GetRuntimeHostFunction (upval)
		if Signal(false).instance == nil and not Flag then
			local ViewPortBounds1 = ViewPortBounds
			
			if ViewPortBounds1 ~= nil and (ViewPortBounds1.min.X < ViewPortBounds1.max.X and ViewPortBounds1.max.Y > ViewPortBounds1.min.Y) then
				if DelayResult == nil then
					local v3 = "Y"
					local v4 = nil
					local ShouldUseDwell = true
					DelayResult = GetRuntimeHostFunction().clock.delay(0, function()
						-- upvalues: DelayResult (upval), Flag (upval), updateWinner (upval), v3 (copy), v4 (copy), ShouldUseDwell (copy)
						DelayResult = nil
						
						if not Flag then
							updateWinner(v3, v4, ShouldUseDwell)
							
							return
						end
					end)
					
					return
				end
				return
			end
		end
	end
	
	local function resetOrganicPlayback(p8)
		-- upvalues: DelayResult (ref), DelayResult2 (ref), Flag (ref), Signal2_1 (copy), p1 (copy), Signal2 (copy), IsUserIntentWithSelectiveAutoplay (copy)
		if DelayResult then
			DelayResult()
			DelayResult = nil
		end
		if DelayResult2 then
			DelayResult2()
			DelayResult2 = nil
		end
		Flag = false
		Signal2_1(false)
		p1:reset(p8)
		Signal2({
			instance = nil,
			shouldUseDwell = false,
			isUserIntentWinner = not IsUserIntentWithSelectiveAutoplay and nil
		})
	end
	
	local function resetPairedFromHook(Coordinator, p8, p9)
		-- upvalues: Flag1 (ref), p4 (copy), DelayResult (ref), DelayResult1 (ref), p1 (copy), Config1 (ref)
		if Flag1 or p8 ~= "tileClicked" and p8 ~= "experienceLaunched" and (not p4.isOverlayTakeoverSuppressingReelection or p8 ~= "overlayTakeover") then return end
		Flag1 = true
		
		if DelayResult then
			DelayResult()
			DelayResult = nil
		end
		if DelayResult1 then
			DelayResult1()
			DelayResult1 = nil
		end
		if Coordinator == p1 then
			if Config1 then
				Config1.coordinator:reset(p8, p9)
			end
		else
			p1:reset(p8, p9)
		end
		Flag1 = false
	end
	
	local Callback = nil
	
	if p4.isPairedConcurrentPlaybackEnabled then
		p1:setResetHook(function(p8, p9)
			-- upvalues: resetPairedFromHook (copy), p1 (copy)
			resetPairedFromHook(p1, p8, p9)
		end)
	end
	if IsUserIntentWithSelectiveAutoplay then
		local Flag2 = true
		Callback = SignalsModule.createEffect(function(p8)
			-- upvalues: p1 (copy), Flag2 (ref), Signal (copy), Signal2 (copy), config (copy), p4 (copy), DelayResult (ref), DelayResult2 (ref), Flag (ref), updateWinner (copy), GetRuntimeHostFunction (upval), VideoAutoplayTagsModule (upval)
			local StateResult = p1.state(p8)
			
			if Flag2 then
				Flag2 = false
				
				return
			end
			local PlayingVideoKey = StateResult.playingVideoKey
			local _Instance = Signal(false).instance
			
			if PlayingVideoKey == nil then
				if _Instance ~= nil then
					Signal2(config)
				end
				local EndReason = StateResult.endReason
				
				if EndReason == "tileClicked" or (EndReason == "experienceLaunched" or (EndReason == "appBackgrounded" or p4.isOverlayTakeoverSuppressingReelection and EndReason == "overlayTakeover")) then
					if DelayResult then
						DelayResult()
						DelayResult = nil
					end
					if DelayResult2 then
						DelayResult2()
						DelayResult2 = nil
					end
					return
				elseif DelayResult == nil then
					local v3 = "Y"
					local v4 = nil
					local ShouldUseDwell = false
					DelayResult = GetRuntimeHostFunction().clock.delay(0, function()
						-- upvalues: DelayResult (upval), Flag (upval), updateWinner (upval), v3 (copy), v4 (copy), ShouldUseDwell (copy)
						DelayResult = nil
						
						if not Flag then
							updateWinner(v3, v4, ShouldUseDwell)
							
							return
						end
					end)
					
					return
				else
					return
				end
			else
				local Attribute = if _Instance then _Instance:GetAttribute(VideoAutoplayTagsModule.videoKeyAttribute) else nil
				
				if (if typeof(Attribute) == "string" then Attribute else nil) ~= PlayingVideoKey then
					Signal2(config)
				end
			end
		end)
	end
	local _ = function(p8)
		-- upvalues: resetOrganicPlayback (copy), DelayResult1 (ref), Config1 (ref)
		resetOrganicPlayback(p8)
		
		if DelayResult1 then
			DelayResult1()
			DelayResult1 = nil
		end
		local Config = Config1
		
		if Config then
			Config.coordinator:reset(p8)
			Config.setWinnerState({
				instance = nil,
				shouldUseDwell = false,
				isUserIntentWinner = false
			})
			
			return
		end
	end
	
	return {
		winnerState = Signal,
		detectorsSuspended = Signal1,
		isUserIntentWithSelectiveAutoplay = function(_)
			-- upvalues: IsUserIntentWithSelectiveAutoplay (copy)
			return IsUserIntentWithSelectiveAutoplay
		end,
		setCandidateUserIntent = function(_, Value, p8)
			-- upvalues: IsUserIntentWithSelectiveAutoplay (copy), CandidateUserIntent (ref), Flag (ref), DelayResult2 (ref), GetRuntimeHostFunction (upval), p4 (copy), updateWinner (copy), DelayResult (ref)
			if not IsUserIntentWithSelectiveAutoplay then return end
			if p8 then
				if CandidateUserIntent == Value then return end
				CandidateUserIntent = Value
			else
				if CandidateUserIntent ~= Value then return end
				CandidateUserIntent = nil
			end
			if Flag then
				if DelayResult2 == nil and Flag then
					if IsUserIntentWithSelectiveAutoplay then
						DelayResult2 = GetRuntimeHostFunction().clock.delay(p4.scrollUpdateIntervalMs / 1000, function()
							-- upvalues: DelayResult2 (upval), Flag (upval), updateWinner (upval)
							DelayResult2 = nil
							
							if Flag then
								updateWinner("Y", nil, false)
								
								return
							end
						end)
						
						return
					end
					return
				end
			elseif DelayResult ~= nil then return end
			local v3 = "Y"
			local v4 = nil
			local ShouldUseDwell = false
			DelayResult = GetRuntimeHostFunction().clock.delay(0, function()
				-- upvalues: DelayResult (upval), Flag (upval), updateWinner (upval), v3 (copy), v4 (copy), ShouldUseDwell (copy)
				DelayResult = nil
				
				if not Flag then
					updateWinner(v3, v4, ShouldUseDwell)
					
					return
				end
			end)
		end,
		clearUserIntentCandidate = function(_)
			-- upvalues: CandidateUserIntent (ref)
			CandidateUserIntent = nil
		end,
		requestWinnerPlayback = function(_, Object, Callback: (any) -> ())
			-- upvalues: Signal (copy), IsUserIntentWithSelectiveAutoplay (copy), VideoAutoplayTagsModule (upval), t (copy), p1 (copy)
			local SignalResult = Signal(false)
			
			if SignalResult.instance ~= Object then return end
			if not IsUserIntentWithSelectiveAutoplay then
				Callback(SignalResult.shouldUseDwell)
				
				return
			end
			if SignalResult.isUserIntentWinner then
				Callback(false)
				
				return
			end
			local Attribute = if Object then Object:GetAttribute(VideoAutoplayTagsModule.videoKeyAttribute) else nil
			local Attribute1 = if typeof(Attribute) == "string" then Attribute else nil
			
			if Attribute1 ~= nil and not t[Attribute1] and p1.state(false).playingVideoKey == nil then
				Callback(false)
			end
		end,
		onVideoCompleted = function(_, CandidateUserIntent1)
			-- upvalues: IsUserIntentWithSelectiveAutoplay (copy), VideoAutoplayTagsModule (upval), p1 (copy), CandidateUserIntent (ref), t (copy)
			if not IsUserIntentWithSelectiveAutoplay then return end
			local Attribute = if CandidateUserIntent1 then CandidateUserIntent1:GetAttribute(VideoAutoplayTagsModule.videoKeyAttribute) else nil
			local Attribute1 = if typeof(Attribute) == "string" then Attribute else nil
			
			if Attribute1 ~= nil and p1.state(false).playingVideoKey == Attribute1 and CandidateUserIntent ~= CandidateUserIntent1 then
				t[Attribute1] = true
				p1:reset("completed")
				
				return
			end
		end,
		resetIfActiveInstance = function(_, p8, p9)
			-- upvalues: Signal (copy), resetOrganicPlayback (copy), Flag (ref), ViewPortBounds (ref), DelayResult (ref), updateWinner (copy), GetRuntimeHostFunction (upval), Config1 (ref), DelayResult1 (ref), applyPairedWinner (copy)
			if Signal(false).instance == p8 then
				resetOrganicPlayback(p9)
				
				if Signal(false).instance == nil and not Flag then
					local ViewPortBounds1 = ViewPortBounds
					
					if ViewPortBounds1 == nil or (ViewPortBounds1.min.X >= ViewPortBounds1.max.X or ViewPortBounds1.max.Y <= ViewPortBounds1.min.Y) then return end
					if DelayResult == nil then
						local v3 = "Y"
						local v4 = nil
						local ShouldUseDwell = true
						DelayResult = GetRuntimeHostFunction().clock.delay(0, function()
							-- upvalues: DelayResult (upval), Flag (upval), updateWinner (upval), v3 (copy), v4 (copy), ShouldUseDwell (copy)
							DelayResult = nil
							
							if not Flag then
								updateWinner(v3, v4, ShouldUseDwell)
								
								return
							end
						end)
						
						return
					end
					return
				end
			else
				local Config = Config1
				
				if Config and Config.winnerState(false).instance == p8 then
					local Config1 = Config1
					
					if Config1 then
						Config1.coordinator:reset(p9)
						Config1.setWinnerState({
							instance = nil,
							shouldUseDwell = false,
							isUserIntentWinner = false
						})
					end
					if not Flag then
						local ViewPortBounds2 = ViewPortBounds
						
						if ViewPortBounds2 ~= nil and (ViewPortBounds2.min.X < ViewPortBounds2.max.X and ViewPortBounds2.max.Y > ViewPortBounds2.min.Y) then
							if DelayResult1 then
								DelayResult1()
								DelayResult1 = nil
							end
							DelayResult1 = GetRuntimeHostFunction().clock.delay(0, function()
								-- upvalues: DelayResult1 (upval), Flag (upval), Config1 (upval), applyPairedWinner (upval)
								DelayResult1 = nil
								
								if not Flag and Config1 then
									applyPairedWinner(true, "exitViewport")
									
									return
								end
							end)
						end
					end
				end
			end
		end,
		isKeptPlayingThroughScroll = function(_)
			-- upvalues: SuppressDetectorsDuringScroll (ref), Flag (ref)
			return SuppressDetectorsDuringScroll and Flag
		end,
		reset = function(_, HoverTakeover)
			-- upvalues: resetOrganicPlayback (copy), DelayResult1 (ref), Config1 (ref)
			resetOrganicPlayback(HoverTakeover)
			
			if DelayResult1 then
				DelayResult1()
				DelayResult1 = nil
			end
			local Config = Config1
			
			if Config then
				Config.coordinator:reset(HoverTakeover)
				Config.setWinnerState({
					instance = nil,
					shouldUseDwell = false,
					isUserIntentWinner = false
				})
				
				return
			end
		end,
		onScrollStart = function(_)
			-- upvalues: DelayResult (ref), Flag (ref), IsUserIntentWithSelectiveAutoplay (copy), SuppressDetectorsDuringScroll (ref), Signal2_1 (copy), p1 (copy), Config1 (ref)
			if DelayResult then
				DelayResult()
				DelayResult = nil
			end
			Flag = true
			
			if IsUserIntentWithSelectiveAutoplay then return end
			if SuppressDetectorsDuringScroll then
				Signal2_1(true)
				p1:cancelPendingDwells()
				
				if Config1 then
					Config1.coordinator:cancelPendingDwells()
				end
			end
		end,
		onScrollSettled = function(_, p8, _, p9)
			-- upvalues: DelayResult (ref), Flag (ref), DelayResult2 (ref), Signal2_1 (copy), IsUserIntentWithSelectiveAutoplay (copy), updateWinner (copy), Signal (copy), selectWinner (copy), SuppressDetectorsDuringScroll (ref), p1 (copy), Signal2 (copy), applyPairedWinner (copy), GetRuntimeHostFunction (upval)
			if DelayResult then
				DelayResult()
				DelayResult = nil
			end
			Flag = false
			
			if DelayResult2 then
				DelayResult2()
				DelayResult2 = nil
			end
			Signal2_1(false)
			
			if IsUserIntentWithSelectiveAutoplay then
				updateWinner(p8, p9, false)
				
				return
			end
			local _Instance = Signal(false).instance
			local SelectWinnerResult = selectWinner(p8, p9, nil, nil)
			
			if SuppressDetectorsDuringScroll and SelectWinnerResult == nil and _Instance ~= nil then
				DelayResult = GetRuntimeHostFunction().clock.delay(0, function()
					-- upvalues: DelayResult (upval), Flag (upval), selectWinner (upval), p8 (copy), p9 (copy), Signal (upval), p1 (upval), Signal2 (upval), applyPairedWinner (upval)
					DelayResult = nil
					
					if Flag then return end
					local SelectWinnerResult = selectWinner(p8, p9, nil, nil)
					local _Instance = Signal(false).instance
					
					if SelectWinnerResult ~= _Instance and _Instance ~= nil then
						p1:reset("scrollSettled")
					end
					Signal2({
						shouldUseDwell = false,
						isUserIntentWinner = false,
						instance = SelectWinnerResult
					})
					applyPairedWinner(false, "scrollSettled")
				end)
				
				return
			end
			if _Instance ~= SelectWinnerResult and _Instance ~= nil then
				p1:reset("scrollSettled")
			end
			Signal2({
				shouldUseDwell = false,
				isUserIntentWinner = false,
				instance = SelectWinnerResult
			})
			applyPairedWinner(false, "scrollSettled")
		end,
		setViewPortBounds = function(_, Value)
			-- upvalues: ViewPortBounds (ref), Signal (copy), Flag (ref), DelayResult (ref), updateWinner (copy), GetRuntimeHostFunction (upval), IsUserIntentWithSelectiveAutoplay (copy), Paused (ref), CandidateUserIntent (ref), Config (ref), CollectionService (upval), VideoAutoplayTagsModule (upval), p1 (copy), selectCurrentIdleWinner (copy), selectWinner (copy), Signal2 (copy), refreshPairedWinnerForViewportChange (copy)
			ViewPortBounds = Value
			
			if Signal(false).instance == nil and not Flag then
				local ViewPortBounds1 = ViewPortBounds
				
				if ViewPortBounds1 ~= nil and (ViewPortBounds1.min.X < ViewPortBounds1.max.X and ViewPortBounds1.max.Y > ViewPortBounds1.min.Y) and DelayResult == nil then
					local v3 = "Y"
					local v4 = nil
					local ShouldUseDwell = true
					DelayResult = GetRuntimeHostFunction().clock.delay(0, function()
						-- upvalues: DelayResult (upval), Flag (upval), updateWinner (upval), v3 (copy), v4 (copy), ShouldUseDwell (copy)
						DelayResult = nil
						
						if not Flag then
							updateWinner(v3, v4, ShouldUseDwell)
							
							return
						end
					end)
				end
			end
			local SignalResult = Signal(false)
			local SignalResultInstance = SignalResult.instance
			
			if SignalResultInstance ~= nil and not Flag then
				local ViewPortBounds2 = ViewPortBounds
				
				if ViewPortBounds2 ~= nil and (ViewPortBounds2.min.X < ViewPortBounds2.max.X and ViewPortBounds2.max.Y > ViewPortBounds2.min.Y) then
					if DelayResult then
						DelayResult()
						DelayResult = nil
					end
					local v5: boolean? = nil
					local Y = nil
					
					if IsUserIntentWithSelectiveAutoplay then
						local Y1 = nil
						local Flag1 = nil
						if Paused then
							Y1 = nil
							Flag1 = false
						else
							local CandidateUserIntent1 = CandidateUserIntent
							local Current = if Config then Config.current else nil
							local CandidateUserIntent2 = if CandidateUserIntent1 == nil or Current == nil or not CandidateUserIntent1:IsDescendantOf(Current) or not CollectionService:HasTag(CandidateUserIntent1, VideoAutoplayTagsModule.candidateTag) then nil else CandidateUserIntent1
							
							if CandidateUserIntent2 then
								Y1 = CandidateUserIntent2
								Flag1 = true
							else
								local PlayingVideoKey = p1.state(false).playingVideoKey
								
								if PlayingVideoKey == nil then
									if Flag then
										Y1 = nil
										Flag1 = false
									else
										Y1 = selectWinner("Y", nil, VideoAutoplayTagsModule.userIntentCandidateTag, true)
										Flag1 = false
									end
								else
									Y1 = selectCurrentIdleWinner(PlayingVideoKey)
									Flag1 = false
								end
							end
						end
						Y = Y1
						v5 = Flag1
					else
						Y = selectWinner("Y", nil, nil, nil)
					end
					local ShouldUseDwell1 = SignalResult.shouldUseDwell
					
					if Y ~= SignalResultInstance then
						p1:reset("viewportResized")
						ShouldUseDwell1 = true
					end
					Signal2({
						instance = Y,
						shouldUseDwell = ShouldUseDwell1,
						isUserIntentWinner = if IsUserIntentWithSelectiveAutoplay then v5 else false
					})
				end
			end
			refreshPairedWinnerForViewportChange()
		end,
		clearFeedScopeRef = function(_, FeedScopeRef): boolean
			-- upvalues: Config (ref)
			if Config == FeedScopeRef then
				Config = { current = nil }
				
				return true
			else
				return false
			end
		end,
		setFeedScopeRef = function(_, Value)
			-- upvalues: Config (ref), Signal (copy), Flag (ref), ViewPortBounds (ref), DelayResult (ref), updateWinner (copy), GetRuntimeHostFunction (upval)
			Config = Value
			
			if Signal(false).instance == nil and not Flag then
				local ViewPortBounds1 = ViewPortBounds
				
				if ViewPortBounds1 == nil or (ViewPortBounds1.min.X >= ViewPortBounds1.max.X or ViewPortBounds1.max.Y <= ViewPortBounds1.min.Y) then return end
				if DelayResult ~= nil then return end
				local v3 = "Y"
				local v4 = nil
				local ShouldUseDwell = true
				DelayResult = GetRuntimeHostFunction().clock.delay(0, function()
					-- upvalues: DelayResult (upval), Flag (upval), updateWinner (upval), v3 (copy), v4 (copy), ShouldUseDwell (copy)
					DelayResult = nil
					
					if not Flag then
						updateWinner(v3, v4, ShouldUseDwell)
						
						return
					end
				end)
			end
		end,
		attachPairedCoordinator = function(_, Coordinator, CandidateTag)
			-- upvalues: Config1 (ref), SignalsModule (upval), config (copy), winnerStateEquals (upval), resetPairedFromHook (copy)
			if not Config1 then
				local Signal, Signal2 = SignalsModule.createSignal(config, winnerStateEquals)
				Config1 = {
					coordinator = Coordinator,
					candidateTag = CandidateTag,
					winnerState = Signal,
					setWinnerState = Signal2,
					completedVideoKeys = {},
					handedOffInstances = setmetatable({}, { __mode = "k" })
				}
				Coordinator:setResetHook(function(p8, p9)
					-- upvalues: resetPairedFromHook (upval), Coordinator (copy)
					resetPairedFromHook(Coordinator, p8, p9)
				end)
				
				return
			end
		end,
		isPairedPlaybackEnabled = function(_)
			-- upvalues: p4 (copy)
			return p4.isPairedConcurrentPlaybackEnabled
		end,
		getPairedCoordinator = function(_)
			-- upvalues: Config1 (ref)
			return if Config1 then Config1.coordinator else nil
		end,
		onPairedCandidateRegistered = function(_, Object)
			-- upvalues: Config1 (ref), Config (ref), Flag (ref), ViewPortBounds (ref), DelayResult1 (ref), applyPairedWinner (copy), GetRuntimeHostFunction (upval)
			if not Config1 then return end
			local Current = if Config then Config.current else nil
			
			if not Current or not Object:IsDescendantOf(Current) then return end
			if not Flag then
				local ViewPortBounds1 = ViewPortBounds
				
				if ViewPortBounds1 ~= nil and (ViewPortBounds1.min.X < ViewPortBounds1.max.X and ViewPortBounds1.max.Y > ViewPortBounds1.min.Y) then
					if DelayResult1 then
						DelayResult1()
						DelayResult1 = nil
					end
					DelayResult1 = GetRuntimeHostFunction().clock.delay(0, function()
						-- upvalues: DelayResult1 (upval), Flag (upval), Config1 (upval), applyPairedWinner (upval)
						DelayResult1 = nil
						
						if not Flag and Config1 then
							applyPairedWinner(true, "exitViewport")
							
							return
						end
					end)
					
					return
				end
			end
		end,
		completePairedPlayback = function(_, p8, p9)
			-- upvalues: Config1 (ref), Signal2_2 (copy), Signal3 (copy)
			local Config = Config1
			
			if not Config then return end
			Config.completedVideoKeys[p9] = true
			Config.handedOffInstances[p8] = true
			
			if Config.winnerState(false).instance == p8 then
				Config.coordinator:reset("completed")
				Config.setWinnerState({
					instance = nil,
					shouldUseDwell = false,
					isUserIntentWinner = false
				})
			end
			Signal2_2(Signal3(false) + 1)
		end,
		hasCompletedPairedPlayback = function(_, p8, p9): boolean
			-- upvalues: Signal3 (copy), Config1 (ref)
			Signal3(p9)
			
			return Config1 ~= nil and Config1.completedVideoKeys[p8] == true
		end,
		getWinnerStateForCoordinator = function(_, Coordinator)
			-- upvalues: Config1 (ref), Signal (copy)
			local Config = Config1
			
			return if Config and Config.coordinator == Coordinator then Config.winnerState else Signal
		end,
		onCandidateRegistered = function(_, Object)
			-- upvalues: IsUserIntentWithSelectiveAutoplay (copy), CollectionService (upval), VideoAutoplayTagsModule (upval), p4 (copy), IsEnabled (copy), Config1 (ref), Config (ref), Flag (ref), ViewPortBounds (ref), DelayResult (ref), updateWinner (copy), GetRuntimeHostFunction (upval), p1 (copy), Signal (copy)
			if (not IsUserIntentWithSelectiveAutoplay or not CollectionService:HasTag(Object, VideoAutoplayTagsModule.userIntentCandidateTag)) and not (if p4.isFeedElection then IsEnabled or p4.isElectingOnNewCandidate else false) then return end
			local Config2 = Config1
			
			if Config2 and Config2.handedOffInstances[Object] then
				Config2.handedOffInstances[Object] = nil
				
				return
			end
			local Current = if Config then Config.current else nil
			
			if not Current or not Object:IsDescendantOf(Current) then return end
			if not Flag then
				local ViewPortBounds1 = ViewPortBounds
				
				if ViewPortBounds1 ~= nil and (ViewPortBounds1.min.X < ViewPortBounds1.max.X and ViewPortBounds1.max.Y > ViewPortBounds1.min.Y) then
					if IsUserIntentWithSelectiveAutoplay then
						if DelayResult == nil then
							local v3 = "Y"
							local v4 = nil
							local ShouldUseDwell = false
							DelayResult = GetRuntimeHostFunction().clock.delay(0, function()
								-- upvalues: DelayResult (upval), Flag (upval), updateWinner (upval), v3 (copy), v4 (copy), ShouldUseDwell (copy)
								DelayResult = nil
								
								if not Flag then
									updateWinner(v3, v4, ShouldUseDwell)
									
									return
								end
							end)
							
							return
						end
						return
					elseif p1.state(false).playingVideoKey ~= nil then return end
					if p4.isFeedElection then
						if Signal(false).instance == nil then
							if Signal(false).instance == nil and not Flag then
								local ViewPortBounds2 = ViewPortBounds
								
								if ViewPortBounds2 == nil or (ViewPortBounds2.min.X >= ViewPortBounds2.max.X or ViewPortBounds2.max.Y <= ViewPortBounds2.min.Y) then return end
								if DelayResult ~= nil then return end
								local v5 = "Y"
								local v6 = nil
								local ShouldUseDwell1 = true
								DelayResult = GetRuntimeHostFunction().clock.delay(0, function()
									-- upvalues: DelayResult (upval), Flag (upval), updateWinner (upval), v5 (copy), v6 (copy), ShouldUseDwell1 (copy)
									DelayResult = nil
									
									if not Flag then
										updateWinner(v5, v6, ShouldUseDwell1)
										
										return
									end
								end)
							end
							return
						elseif DelayResult == nil then
							DelayResult = GetRuntimeHostFunction().clock.delay(0, function()
								-- upvalues: DelayResult (upval), Flag (upval), p1 (upval), updateWinner (upval)
								DelayResult = nil
								
								if not Flag and p1.state(false).playingVideoKey == nil then
									updateWinner("Y", nil, true)
									
									return
								end
							end)
							
							return
						else
							return
						end
					elseif DelayResult == nil then
						local v7 = "Y"
						local v8 = nil
						local ShouldUseDwell2 = true
						DelayResult = GetRuntimeHostFunction().clock.delay(0, function()
							-- upvalues: DelayResult (upval), Flag (upval), updateWinner (upval), v7 (copy), v8 (copy), ShouldUseDwell2 (copy)
							DelayResult = nil
							
							if not Flag then
								updateWinner(v7, v8, ShouldUseDwell2)
								
								return
							end
						end)
						
						return
					else
						return
					end
				end
			end
		end,
		setPaused = function(_, Value, Enabled)
			-- upvalues: Paused (ref), resetOrganicPlayback (copy), DelayResult1 (ref), Config1 (ref), DelayResult (ref), Flag (ref), updateWinner (copy), GetRuntimeHostFunction (upval)
			if Value == Paused then return end
			Paused = Value
			
			if Value then
				resetOrganicPlayback("exitViewport")
				
				if DelayResult1 then
					DelayResult1()
					DelayResult1 = nil
				end
				local Config = Config1
				
				if Config then
					Config.coordinator:reset("exitViewport")
					Config.setWinnerState({
						instance = nil,
						shouldUseDwell = false,
						isUserIntentWinner = false
					})
					
					return
				end
				return
			else
				if Enabled ~= false then
					if DelayResult then
						DelayResult()
						DelayResult = nil
					end
					if DelayResult ~= nil then return end
					local v3 = "Y"
					local v4 = nil
					local ShouldUseDwell = true
					DelayResult = GetRuntimeHostFunction().clock.delay(0, function()
						-- upvalues: DelayResult (upval), Flag (upval), updateWinner (upval), v3 (copy), v4 (copy), ShouldUseDwell (copy)
						DelayResult = nil
						
						if not Flag then
							updateWinner(v3, v4, ShouldUseDwell)
							
							return
						end
					end)
				end
			end
		end,
		setSuppressDetectorsDuringScroll = function(_, Value)
			-- upvalues: SuppressDetectorsDuringScroll (ref)
			SuppressDetectorsDuringScroll = Value
		end,
		dispose = function(_)
			-- upvalues: DelayResult (ref), DelayResult1 (ref), DelayResult2 (ref), Callback (ref)
			if DelayResult then
				DelayResult()
				DelayResult = nil
			end
			if DelayResult1 then
				DelayResult1()
				DelayResult1 = nil
			end
			if DelayResult2 then
				DelayResult2()
				DelayResult2 = nil
			end
			if Callback then
				Callback()
				Callback = nil
			end
		end
	}
end