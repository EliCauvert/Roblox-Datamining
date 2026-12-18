local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local CoreGui = game:GetService("CoreGui")
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.ReactRoblox)
local FoundationModule = require(Parent.Foundation)
local SignalsReactModule = require(Parent.SignalsReact)
local SocialCommonModule = require(Parent.SocialCommon)
local GetChatWindowStoreModule = require(AppChat.Stores.GetChatWindowStore)
local PinnedChatTileModule = require(script.Parent.PinnedChatTile)
local PinnedChatsHubViewModule = require(script.Parent.PinnedChatsHubView)
local GetChatEntryConfigStoreFunction = SocialCommonModule.Stores.GetChatEntryConfigStore

local function PinnedChatsContent(p1)
	-- upvalues: SignalsReactModule (copy), GetChatWindowStoreModule (copy), GetChatEntryConfigStoreFunction (copy), ReactModule (copy), PinnedChatsHubViewModule (copy), PinnedChatTileModule (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState(GetChatWindowStoreModule().getWindows)
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(GetChatEntryConfigStoreFunction().getAllowPinChat)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local v1 = #UseSignalStateResult > 0
	ReactModule.useEffect(function()
		-- upvalues: v1 (copy), UseStateResult2 (copy)
		if not v1 then
			UseStateResult2(false)
		end
	end, { v1 })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(function(p2): boolean
			return not p2
		end)
	end, {})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(false)
	end, {})
	
	if not UseSignalStateResult1 or not v1 then
		return nil
	end
	local config = {
		PinnedChatsHub = ReactModule.createElement(PinnedChatsHubViewModule, {
			isExpanded = UseStateResult,
			onToggle = UseResult,
			displayOrder = p1.displayOrder
		})
	}
	
	if UseStateResult then
		for i, value in UseSignalStateResult do
			config[value.userId] = ReactModule.createElement(PinnedChatTileModule, {
				userId = value.userId,
				stackIndex = i - 1,
				displayOrder = p1.displayOrder,
				navigateToChat = p1.navigateToChat,
				onOpened = UseResult1
			})
		end
	end
	return ReactModule.createElement(ReactModule.Fragment, nil, config)
end

return function(p2)
	-- upvalues: ReactModule (copy), CoreGui (copy), ReactRobloxModule (copy), FoundationModule (copy), PinnedChatsContent (copy)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: CoreGui (upval)
		local PinnedChats = Instance.new("Folder")
		PinnedChats.Name = "PinnedChats"
		PinnedChats.Parent = CoreGui
		
		return PinnedChats
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: UseMemoResult (copy)
		return function()
			-- upvalues: UseMemoResult (upval)
			UseMemoResult:Destroy()
		end
	end, { UseMemoResult })
	
	return ReactRobloxModule.createPortal(ReactModule.createElement(FoundationModule.FoundationProvider, { colorMode = FoundationModule.Enums.ColorMode.Dark }, {
		PinnedChats = ReactModule.createElement(PinnedChatsContent, p2)
	}), UseMemoResult)
end