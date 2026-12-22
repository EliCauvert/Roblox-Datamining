local Parent = script:FindFirstAncestor("SduiVerticalFeed").Parent
local CreateFeedWorkModule = require(Parent.SduiVerticalFeed.createFeedWork)
local SignalsModule = require(Parent.Signals)
local BackToTopButtonModule = require(Parent.SduiVerticalFeed.Components.BackToTopButton)
local FeedImpressionsModule = require(Parent.SduiVerticalFeed.Components.FeedImpressions)
local SendFeedImpressionsModule = require(script.Parent.sendFeedImpressions)

local function _(p1, p2, p3)
	-- upvalues: SendFeedImpressionsModule (copy), FeedImpressionsModule (copy)
	local function sendImpressions(p4)
		-- upvalues: p2 (copy), SendFeedImpressionsModule (upval)
		local v1 = p2(false)
		
		if v1.sduiContext then
			SendFeedImpressionsModule(p4, v1.feedItems, v1.sduiContext)
		end
	end
	
	return p1.createOptionalChild(FeedImpressionsModule.definition, function(p4)
		-- upvalues: p2 (copy), p3 (copy), sendImpressions (copy)
		local v1 = p2(p4)
		local SduiContext = v1.sduiContext
		
		if SduiContext == nil then
			return nil
		else
			local VideoPlaybackContext = SduiContext.videoPlaybackContext
			local ViewportVideoAutoplayController = if VideoPlaybackContext then VideoPlaybackContext.viewportVideoAutoplayController else nil
			
			return if v1.impressionsTag == nil and ViewportVideoAutoplayController == nil then nil else {
				tag = v1.impressionsTag,
				sduiContext = SduiContext,
				scrollingFrameRef = p3.scrollingFrameRef,
				getTrackedScrollingFrame = p3.getTrackedScrollingFrame,
				scrollChanged = p3.scrollChanged,
				sendImpressions = sendImpressions,
				videoAutoplayController = ViewportVideoAutoplayController
			}
		end
	end)
end

local function createIsScrollable(p1, Callback, p2)
	-- upvalues: CreateFeedWorkModule (copy), SignalsModule (copy)
	local GetMountedFunction = p2.getMounted
	local FeedScrollableTracking = CreateFeedWorkModule(p1, "FeedScrollableTracking", function(p3): boolean
		-- upvalues: Callback (copy)
		return Callback(p3) == true
	end, function(p3)
		-- upvalues: SignalsModule (upval), GetMountedFunction (copy), p2 (copy)
		local Signal, Signal2 = SignalsModule.createSignal(false)
		p3.scope.effectOnChange(function(p4)
			-- upvalues: p3 (copy), GetMountedFunction (upval), p2 (upval)
			return p3.attached(p4), GetMountedFunction == nil or GetMountedFunction(p4), p2.getTrackedScrollingFrame(p4)
		end, function(p4, p5, ScrollFrame)
			-- upvalues: Signal2 (copy)
			if not p4 or not p5 or not ScrollFrame then
				return nil
			end
			local function updateIsScrollable()
				-- upvalues: ScrollFrame (copy), Signal2 (upval)
				local Y: number = ScrollFrame.AbsoluteWindowSize.Y
				local Y1: number = ScrollFrame.AbsoluteCanvasSize.Y
				
				if Y >= 0 and Y1 >= 0 then
					Signal2(Y < Y1)
					
					return
				end
			end
			
			local Connections = {
				ScrollFrame:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(updateIsScrollable),
				ScrollFrame:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(updateIsScrollable)
			}
			local Y: number = ScrollFrame.AbsoluteWindowSize.Y
			local Y1: number = ScrollFrame.AbsoluteCanvasSize.Y
			
			if Y >= 0 and Y1 >= 0 then
				Signal2(Y < Y1)
			end
			return function()
				-- upvalues: Connections (copy)
				for _, connection in Connections do
					connection:Disconnect()
				end
			end
		end)
		
		return { getIsScrollable = Signal }
	end)
	
	return function(p4)
		-- upvalues: FeedScrollableTracking (copy)
		local FeedScrollableTrackingResult = FeedScrollableTracking(p4)
		
		return FeedScrollableTrackingResult ~= nil and FeedScrollableTrackingResult.getIsScrollable(p4)
	end
end

local _ = function(p3, p4, p5, GetIsScrollable, p6)
	-- upvalues: BackToTopButtonModule (copy)
	return p3.createOptionalChild(BackToTopButtonModule.definition, function(p7)
		-- upvalues: p4 (copy), p5 (copy), GetIsScrollable (copy), p6 (copy)
		local SduiContext = p4(p7).sduiContext
		
		return if SduiContext == nil or p5(p7) ~= true or not GetIsScrollable(p7) then nil else {
			layoutOrder = 2,
			scrollingFrameRef = p6.scrollingFrameRef,
			pageContext = SduiContext.appPage
		}
	end)
end

return function(p3, Callback, p4)
	-- upvalues: SendFeedImpressionsModule (copy), FeedImpressionsModule (copy), createIsScrollable (copy), BackToTopButtonModule (copy)
	local function getEnableBackToTop(p5)
		-- upvalues: Callback (copy)
		return Callback(p5).enableBackToTop
	end
	
	local function sendImpressions(p5)
		-- upvalues: Callback (copy), SendFeedImpressionsModule (upval)
		local v1 = Callback(false)
		
		if v1.sduiContext then
			SendFeedImpressionsModule(p5, v1.feedItems, v1.sduiContext)
		end
	end
	
	local OptionalChild = p3.createOptionalChild(FeedImpressionsModule.definition, function(p5)
		-- upvalues: Callback (copy), p4 (copy), sendImpressions (copy)
		local v1 = Callback(p5)
		local SduiContext = v1.sduiContext
		
		if SduiContext == nil then
			return nil
		else
			local VideoPlaybackContext = SduiContext.videoPlaybackContext
			local ViewportVideoAutoplayController = if VideoPlaybackContext then VideoPlaybackContext.viewportVideoAutoplayController else nil
			
			return if v1.impressionsTag == nil and ViewportVideoAutoplayController == nil then nil else {
				tag = v1.impressionsTag,
				sduiContext = SduiContext,
				scrollingFrameRef = p4.scrollingFrameRef,
				getTrackedScrollingFrame = p4.getTrackedScrollingFrame,
				scrollChanged = p4.scrollChanged,
				sendImpressions = sendImpressions,
				videoAutoplayController = ViewportVideoAutoplayController
			}
		end
	end)
	local IsScrollable = createIsScrollable(p3, getEnableBackToTop, p4)
	
	return {
		impressions = OptionalChild,
		impressionStamp = function(p5)
			-- upvalues: OptionalChild (copy)
			local OptionalChildResult = OptionalChild(p5)
			
			return if OptionalChildResult == nil then nil else OptionalChildResult.impressionStamp(p5)
		end,
		backToTop = p3.createOptionalChild(BackToTopButtonModule.definition, function(p5)
			-- upvalues: Callback (copy), getEnableBackToTop (copy), IsScrollable (copy), p4 (copy)
			local SduiContext = Callback(p5).sduiContext
			
			return if SduiContext == nil or getEnableBackToTop(p5) ~= true or not IsScrollable(p5) then nil else {
				layoutOrder = 2,
				scrollingFrameRef = p4.scrollingFrameRef,
				pageContext = SduiContext.appPage
			}
		end),
		getIsScrollable = IsScrollable
	}
end