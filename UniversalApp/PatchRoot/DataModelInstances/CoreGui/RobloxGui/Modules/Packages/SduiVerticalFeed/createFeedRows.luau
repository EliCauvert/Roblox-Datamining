local Parent = script:FindFirstAncestor("SduiVerticalFeed").Parent
local ChildNodesFunction = require(Parent.SduiRenderer.createSduiNode).childNodes
local SignalsModule = require(Parent.Signals)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)
local CreateFeedRowRefsModule = require(script.Parent.createFeedRowRefs)
local Frozen = table.freeze({})

return function(p1, Callback1, Callback2, Callback, Mounts, Callback3)
	-- upvalues: CreateFeedRowRefsModule (copy), Frozen (copy), ChildNodesFunction (copy), SignalsModule (copy), TypedTutilsModule (copy)
	local HasMounts = Mounts ~= nil
	local FeedRowRefsModule = CreateFeedRowRefsModule(p1)
	local ChildNodesResult, ChildNodesResult2 = ChildNodesFunction(p1, function(p2)
		-- upvalues: Callback1 (copy), Frozen (upval)
		return Callback1(p2) or Frozen
	end, {
		identity = function(p2, _)
			return p2.key
		end,
		inputs = function(p2, _)
			-- upvalues: Callback2 (copy), Callback (copy)
			return {
				config = p2.config,
				sduiContext = Callback2(false),
				debugName = p2.debugName,
				extraLocalProps = p2.extraLocalProps,
				extraLocalPropSignals = p2.extraLocalPropSignals,
				localAnalyticsData = p2.localAnalyticsData,
				inherited = Callback(false)
			}
		end,
		mounts = Mounts
	})
	local t = {}
	
	return SignalsModule.createComputed(function(p2)
		-- upvalues: Callback1 (copy), Frozen (upval), FeedRowRefsModule (copy), Callback3 (copy), ChildNodesResult (copy), ChildNodesResult2 (copy), HasMounts (copy), t (ref), TypedTutilsModule (upval)
		local t1 = {}
		local CallbackResult = Callback1(p2) or Frozen
		for _, value in CallbackResult do
			t1[value.key] = value
		end
		FeedRowRefsModule.keepOnly(function(p3): boolean
			-- upvalues: t1 (copy)
			return t1[p3] ~= nil
		end)
		local CallbackResult1 = if Callback3 == nil then nil else Callback3(p2)
		local List = {}
		local t2 = {}
		
		for _, value1 in ChildNodesResult(p2) do
			local Entry = t1[value1.identity]
			
			if Entry ~= nil then
				local config = {
					kind = "feedRow",
					key = Entry.key,
					node = ChildNodesResult2(Entry.key),
					ref = FeedRowRefsModule.refOf(Entry, HasMounts),
					impressionStamp = CallbackResult1,
					impressionIndex = Entry.impressionIndex,
					isImpressionEnabled = not Entry.isPlaceholder,
					layoutOrder = Entry.layoutOrder,
					zIndex = Entry.zIndex,
					frameLayoutOrder = if HasMounts then nil else Entry.layoutOrder,
					frameZIndex = if HasMounts then nil else Entry.zIndex,
					spacingAfter = Entry.spacingAfter,
					selectionBehaviorLeft = Entry.selectionBehaviorLeft,
					selectionBehaviorRight = Entry.selectionBehaviorRight
				}
				local Entry1 = t[config.key]
				
				if Entry1 ~= nil and TypedTutilsModule.shallowEqual(Entry1, config) then
					config = Entry1
				end
				t2[config.key] = config
				table.insert(List, config)
			end
		end
		t = t2
		
		return List
	end), function(p3)
		-- upvalues: ChildNodesResult (copy)
		local List = {}
		
		for _, value in ChildNodesResult(p3) do
			table.insert(List, { viewModel = value.viewModel })
		end
		return List
	end
end