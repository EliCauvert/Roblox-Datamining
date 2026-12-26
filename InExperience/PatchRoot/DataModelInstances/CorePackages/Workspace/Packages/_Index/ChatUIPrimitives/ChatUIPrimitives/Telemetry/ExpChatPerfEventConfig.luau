-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local TabId = nil
local T = {}
local T1 = {}
local EventTypes = { TTI = "TTI", Interval = "Interval" }
local ChatWindowConfig = {
	ChatWindowMountTTI = "ChatWindowMountTTI",
	ChatWindowTabSwitchTTI = "ChatWindowTabSwitchTTI",
	MessageSendToWindowRenderInterval = "MessageSendToWindowRenderInterval",
	MessageReceiveToWindowRenderInterval = "MessageReceiveToWindowRenderInterval",
	ChatWindowScrollInterval = "ChatWindowScrollInterval"
}

return {
	EventTypes = EventTypes,
	Events = ChatWindowConfig,
	EventConfig = {
		[ChatWindowConfig.ChatWindowMountTTI] = {
			baseName = "ExpChat_ChatWindowMountTTI",
			type = EventTypes.TTI,
			canFinish = function(_): boolean
				return true
			end,
			onStart = function(_) end
		},
		[ChatWindowConfig.ChatWindowTabSwitchTTI] = {
			baseName = "ExpChat_ChatWindowTabSwitchTTI",
			type = EventTypes.TTI,
			canFinish = function(p1): boolean
				-- upvalues: TabId (ref)
				return (p1 and p1.tabId) == TabId
			end,
			onStart = function(p1)
				-- upvalues: TabId (ref)
				TabId = if p1 then p1.tabId else nil
			end
		},
		[ChatWindowConfig.MessageSendToWindowRenderInterval] = {
			name = "ExpChat_MessageSendToWindowRenderInterval",
			type = EventTypes.Interval,
			intervalMetrics = { "duration", "averageFPS", "longestFrameTime" },
			canStart = function(_): boolean
				-- upvalues: T1 (ref)
				local Timestamp = T1.timestamp or 0
				
				return T1.id == nil or Timestamp + 5 < os.clock()
			end,
			canFinish = function(p1): boolean
				-- upvalues: T1 (ref)
				return p1 and p1.messageId == T1.id
			end,
			onStart = function(p1)
				-- upvalues: T1 (ref)
				if p1 then
					T1 = { id = p1.messageId, timestamp = os.clock() }
				end
			end,
			onFinish = function(_)
				-- upvalues: T1 (ref)
				T1 = {}
			end
		},
		[ChatWindowConfig.MessageReceiveToWindowRenderInterval] = {
			name = "ExpChat_MessageReceiveToWindowRenderInterval",
			type = EventTypes.Interval,
			intervalMetrics = { "duration", "averageFPS", "longestFrameTime" },
			canStart = function(_): boolean
				-- upvalues: T (ref)
				local Timestamp = T.timestamp or 0
				
				return T.id == nil or Timestamp + 5 < os.clock()
			end,
			canFinish = function(p1): boolean
				-- upvalues: T (ref)
				return p1 and p1.messageId == T.id
			end,
			onStart = function(p1)
				-- upvalues: T (ref)
				if p1 then
					T = { id = p1.messageId, timestamp = os.clock() }
				end
			end,
			onFinish = function(_)
				-- upvalues: T (ref)
				T = {}
			end
		},
		[ChatWindowConfig.ChatWindowScrollInterval] = {
			name = "ExpChat_ChatWindowScrollInterval",
			type = EventTypes.Interval,
			intervalMetrics = { "averageFPS", "longestFrameTime" },
			canStart = function(): boolean
				return true
			end,
			canFinish = function(): boolean
				return true
			end,
			onStart = function() end,
			onFinish = function() end
		}
	}
}