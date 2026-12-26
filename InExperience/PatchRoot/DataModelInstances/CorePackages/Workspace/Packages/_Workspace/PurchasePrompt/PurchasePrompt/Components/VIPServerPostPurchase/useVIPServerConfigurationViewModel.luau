-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 9.0ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local ContextActionService = game:GetService("ContextActionService")
local ReactModule = require(Parent.React)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local UseFocusRootFunction = FocusNavigationUtilsModule.useFocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum
local Default = require(Parent.ExternalContentSharingProtocol).ExternalContentSharingProtocol.default
local _ = require(script.Parent.VIPServerConfigurationView)
local _ = require(PurchasePrompt.types)

local function trim(SearchText) --[[ Line: 44 | Recovered 2 calls inlined by the compiler ]]
	return (SearchText:match("^%s*(.-)%s*$"))
end

local function getOtherPlayers(Players)
	local LocalPlayers = {}
	
	for _, Player in Players:GetPlayers() do
		if Player ~= Players.LocalPlayer then
			table.insert(LocalPlayers, Player)
		end
	end
	return LocalPlayers
end

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), ReactModule (copy), getOtherPlayers (copy), Default (copy), UseFocusRootFunction (copy), FocusNavigableSurfaceIdentifierEnum (copy), ContextActionService (copy), trim (copy)
	local UseLocalizationResult = UseLocalizationFunction({
		title = "Feature.PrivateServers.Heading.ConfigurePrivateServer",
		serverName = "Feature.PrivateServers.Label.ServerName",
		whoCanJoin = "Feature.PrivateServers.Label.WhoCanJoin",
		searchPeople = "Feature.PrivateServers.Label.SearchPeople",
		inThisServer = "Feature.PrivateServers.Label.InThisServer",
		noOne = "Feature.AccountSettings.Label.DropDown.NoOne",
		add = "CommonUI.Features.Label.Add",
		friendsAllowed = "Feature.PrivateServers.Label.FriendsAllowed",
		friendsAllowedDescription = "Feature.PrivateServers.Description.FriendsAllowed",
		privateServerLink = "Feature.PrivateServers.Label.PrivateServerLink",
		anyoneWithThisLinkCanJoin = "Feature.PrivateServers.Label.AnyoneWithThisLinkCanJoin",
		generate = "Feature.PrivateServers.Action.Generate",
		generateLinkPlaceholder = "Feature.PrivateServers.Label.PrivateServerGenerateLinkPlaceholder",
		somethingWentWrong = "CommonUI.Messages.Response.SomethingWentWrong",
		["continue"] = "CommonUI.Controls.Action.Continue",
		purchased = {
			"IAPExperience.PurchasePrompt.Body.PurchaseCompleted",
			ITEM_NAME = p1.gameName
		}
	})
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(p1.defaultServerName)
	local UseStateResult, UseStateResult2 = ReactModule.useState("")
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState(false)
	local UseStateResult4, UseStateResult2_3 = ReactModule.useState({})
	local UseStateResult5, UseStateResult2_4 = ReactModule.useState({})
	local UseStateResult6, UseStateResult2_5 = ReactModule.useState(nil)
	local UseBindingResult1, UseBindingResult2_1 = ReactModule.useBinding("")
	local UseStateResult7, UseStateResult2_6 = ReactModule.useState(false)
	local UseStateResult8, UseStateResult2_7 = ReactModule.useState(false)
	local UseRefResult = ReactModule.useRef(nil)
	local UseStateResult9, UseStateResult2_8 = ReactModule.useState(false)
	local UseStateResult10, UseStateResult2_9 = ReactModule.useState(false)
	local UseStateResult11, UseStateResult2_10 = ReactModule.useState(function()
		-- upvalues: getOtherPlayers (upval), p1 (copy)
		return (getOtherPlayers(p1.players))
	end)
	local UseRefResult1 = ReactModule.useRef(false)
	local UseRefResult2 = ReactModule.useRef(false)
	local UseRefResult3 = ReactModule.useRef(true)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy)
		p1.logEvent({
			event_type = "show",
			component = "private_server_config",
			subscription_status = "active",
			server_active = true,
			friends_allowed = false,
			num_server_members = 0,
			price = p1.price,
			offer_type = p1.offerType
		})
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult3 (copy), UseRefResult (copy)
		UseRefResult3.current = true
		
		return function()
			-- upvalues: UseRefResult3 (upval), UseRefResult (upval)
			UseRefResult3.current = false
			
			if UseRefResult.current then
				task.cancel(UseRefResult.current)
			end
		end
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseStateResult2_10 (copy)
		local PlayerAddedConnection = p1.players.PlayerAdded:Connect(function(Value)
			-- upvalues: UseStateResult2_10 (upval)
			UseStateResult2_10(function(List)
				-- upvalues: Value (copy)
				if table.find(List, Value) then
					return List
				else
					local Copy = table.clone(List)
					table.insert(Copy, Value)
					
					return Copy
				end
			end)
		end)
		local PlayerRemovingConnection = p1.players.PlayerRemoving:Connect(function(Player)
			-- upvalues: UseStateResult2_10 (upval)
			UseStateResult2_10(function(List)
				-- upvalues: Player (copy)
				local List1 = {}
				
				for _, Value in List do
					if Value ~= Player then
						table.insert(List1, Value)
					end
				end
				return List1
			end)
		end)
		
		return function()
			-- upvalues: PlayerAddedConnection (copy), PlayerRemovingConnection (copy)
			PlayerAddedConnection:Disconnect()
			PlayerRemovingConnection:Disconnect()
		end
	end, { p1.players })
	local TrimResult = trim(UseStateResult)
	local Enabled = (utf8.len(TrimResult) or 0) >= 3
	ReactModule.useEffect(function()
		-- upvalues: Enabled (copy), UseStateResult2_4 (copy), p1 (copy), TrimResult (copy)
		if Enabled then
			local Flag = true
			local DelayedThread = task.delay(0.3, function()
				-- upvalues: p1 (upval), TrimResult (upval), Flag (ref), UseStateResult2_4 (upval)
				p1.searchUsers(TrimResult):andThen(function(Result)
					-- upvalues: Flag (upval), UseStateResult2_4 (upval)
					if Flag then
						UseStateResult2_4(Result)
					end
				end):catch(function()
					-- upvalues: Flag (upval), UseStateResult2_4 (upval)
					if Flag then
						UseStateResult2_4({})
					end
				end)
			end)
			
			return function()
				-- upvalues: Flag (ref), DelayedThread (copy)
				Flag = false
				task.cancel(DelayedThread)
			end
		else
			UseStateResult2_4({})
			
			return nil
		end
	end, { TrimResult, Enabled, p1.searchUsers })
	local UseResult = ReactModule.useCallback(function(p2, p3)
		-- upvalues: UseStateResult2_3 (copy)
		UseStateResult2_3(function(Tbl)
			-- upvalues: p3 (copy), p2 (copy)
			local Copy = table.clone(Tbl)
			
			if p3 then
				Copy[p2] = p3
				
				return Copy
			else
				Copy[p2] = nil
				
				return Copy
			end
		end)
	end, {})
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseStateResult11 (copy), UseStateResult4 (copy), UseResult (copy)
		local List = {}
		
		for _, Player in UseStateResult11 do
			local UserId = Player.UserId
			local DisplayName = Player.DisplayName
			local HasUseStateResultEntry = UseStateResult4[UserId] ~= nil
			table.insert(List, {
				userId = UserId,
				displayName = DisplayName,
				isAdded = HasUseStateResultEntry,
				onToggleAdded = function()
					-- upvalues: UseResult (upval), UserId (copy), HasUseStateResultEntry (copy), DisplayName (copy)
					UseResult(UserId, if HasUseStateResultEntry then nil else DisplayName)
				end
			})
		end
		return List
	end, { UseStateResult11, UseStateResult4, UseResult })
	local UserId = p1.players.LocalPlayer.UserId
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: Enabled (copy), UseStateResult5 (copy), UserId (copy), UseStateResult4 (copy), UseResult (copy), UseStateResult2 (copy)
		local List = {}
		
		if not Enabled then
			return List
		end
		for _, Value in UseStateResult5 do
			if Value.userId ~= UserId and UseStateResult4[Value.userId] == nil then
				table.insert(List, {
					userId = Value.userId,
					displayName = Value.displayName,
					onSelected = function()
						-- upvalues: UseResult (upval), Value (copy), UseStateResult2 (upval)
						UseResult(Value.userId, Value.displayName)
						UseStateResult2("")
					end
				})
			end
		end
		return List
	end, {
		Enabled,
		UseStateResult5,
		UseStateResult4,
		UserId,
		UseResult
	})
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: UseStateResult4 (copy), UseResult (copy)
		local List = {}
		
		for UserId, DisplayName in UseStateResult4 do
			table.insert(List, {
				userId = UserId,
				displayName = DisplayName,
				onRemove = function()
					-- upvalues: UseResult (upval), UserId (copy)
					UseResult(UserId, nil)
				end
			})
		end
		table.sort(List, function(A, B): boolean
			return A.displayName < B.displayName
		end)
		
		return List
	end, { UseStateResult4, UseResult })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult1 (copy), UseStateResult2_6 (copy), UseStateResult2_9 (copy), p1 (copy), UseRefResult3 (copy), UseStateResult2_5 (copy), UseBindingResult2_1 (copy)
		if not UseRefResult1.current then
			UseRefResult1.current = true
			UseStateResult2_6(true)
			UseStateResult2_9(false)
			p1.logEvent({
				event_type = "click",
				component = "private_server_config",
				subcomponent = "generate_private_server_link_btn",
				action = "generate"
			})
			p1.generateLink():andThen(function(Result)
				-- upvalues: UseRefResult3 (upval), UseStateResult2_5 (upval), UseBindingResult2_1 (upval), UseStateResult2_6 (upval)
				if UseRefResult3.current then
					UseStateResult2_5(Result)
					UseBindingResult2_1(Result)
					UseStateResult2_6(false)
				end
			end):catch(function()
				-- upvalues: UseRefResult1 (upval), UseRefResult3 (upval), UseStateResult2_6 (upval), UseStateResult2_9 (upval)
				UseRefResult1.current = false
				
				if UseRefResult3.current then
					UseStateResult2_6(false)
					UseStateResult2_9(true)
				end
			end)
		end
	end, { p1.generateLink, p1.logEvent, UseBindingResult2_1 })
	local UseResult2 = ReactModule.useCallback(function(Link)
		-- upvalues: UseStateResult6 (copy), UseBindingResult2_1 (copy)
		if UseStateResult6 ~= nil and Link ~= UseStateResult6 then
			UseBindingResult2_1(UseStateResult6)
		end
	end, { UseStateResult6, UseBindingResult2_1 })
	local UseResult3 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult6 (copy), p1 (copy), Default (upval), UseStateResult2_7 (copy), UseRefResult (copy)
		if UseStateResult6 == nil then return end
		p1.logEvent({
			event_type = "click",
			component = "private_server_config",
			subcomponent = "copy_private_server_link_btn"
		})
		Default:setClipboardText({
			context = "PurchasePromptVIPServerLink",
			text = UseStateResult6
		})
		UseStateResult2_7(true)
		
		if UseRefResult.current then
			task.cancel(UseRefResult.current)
		end
		UseRefResult.current = task.delay(2, function()
			-- upvalues: UseRefResult (upval), UseStateResult2_7 (upval)
			UseRefResult.current = nil
			UseStateResult2_7(false)
		end)
	end, { UseStateResult6, p1.logEvent })
	local UseResult4 = ReactModule.useCallback(function(p2)
		-- upvalues: p1 (copy), UseStateResult2_2 (copy)
		p1.logEvent({
			event_type = "click",
			component = "private_server_config",
			subcomponent = "friends_allowed_toggle",
			target_state = if p2 then "enabled" else "disabled"
		})
		UseStateResult2_2(p2)
	end, { p1.logEvent })
	local UseResult5 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult2 (copy), UseStateResult2_8 (copy), UseStateResult2_9 (copy), UseBindingResult (copy), UseStateResult4 (copy), p1 (copy), UseStateResult3 (copy), UseRefResult3 (copy), trim (upval)
		if UseRefResult2.current then return end
		UseRefResult2.current = true
		UseStateResult2_8(true)
		UseStateResult2_9(false)
		local TrimResult = trim(UseBindingResult:getValue())
		local UsersToAdd = {}
		
		for i in UseStateResult4 do
			table.insert(UsersToAdd, i)
		end
		p1.logEvent({
			event_type = "click",
			component = "private_server_config",
			subcomponent = "cta_btn",
			added_count = #UsersToAdd,
			friends_allowed = UseStateResult3
		})
		p1.save({
			name = if TrimResult == "" or TrimResult == p1.defaultServerName then nil else TrimResult,
			friendsAllowed = UseStateResult3,
			usersToAdd = UsersToAdd
		}):andThen(function()
			-- upvalues: UseRefResult3 (upval), p1 (upval)
			if UseRefResult3.current then
				p1.onSaved()
			end
		end):catch(function()
			-- upvalues: UseRefResult2 (upval), UseRefResult3 (upval), UseStateResult2_8 (upval), UseStateResult2_9 (upval)
			UseRefResult2.current = false
			
			if UseRefResult3.current then
				UseStateResult2_8(false)
				UseStateResult2_9(true)
			end
		end)
	end, {
		UseBindingResult, UseStateResult4, UseStateResult3, p1.save, p1.onSaved,
		p1.defaultServerName, p1.logEvent
	})
	local NoUseStateResult1: boolean = #UseMemoResult1 > 0 and not UseStateResult1
	local UseResult6 = ReactModule.useCallback(function(p2)
		-- upvalues: UseStateResult2_1 (copy), UseStateResult2 (copy)
		UseStateResult2_1(false)
		UseStateResult2(p2)
	end, {})
	local UseResult7 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2_1 (copy)
		UseStateResult2_1(true)
	end, {})
	local UseResult8 = ReactModule.useCallback(function()
		-- upvalues: p1 (copy)
		p1.logEvent({
			event_type = "click",
			component = "private_server_config",
			subcomponent = "cancel_btn"
		})
		p1.onClose()
	end, { p1.onClose, p1.logEvent })
	local UseResult9 = ReactModule.useCallback(function()
		-- upvalues: NoUseStateResult1 (copy), UseStateResult2_1 (copy), UseRefResult2 (copy), UseResult8 (copy)
		if NoUseStateResult1 then
			UseStateResult2_1(true)
			
			return
		end
		if not UseRefResult2.current then
			UseResult8()
		end
	end, { NoUseStateResult1, UseResult8 })
	local UseFocusRootResult = UseFocusRootFunction({
		isAutoFocusRoot = true,
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
		isFocusable = not NoUseStateResult1
	})
	local UseRefResult4 = ReactModule.useRef(UseResult9)
	UseRefResult4.current = UseResult9
	ReactModule.useEffect(function()
		-- upvalues: ContextActionService (upval), UseRefResult4 (copy)
		ContextActionService:BindCoreAction("VIPServerConfigurationCancelButtonBind", function(_, UserInputState)
			-- upvalues: UseRefResult4 (upval)
			if UserInputState == Enum.UserInputState.Begin then
				UseRefResult4.current()
			end
		end, false, Enum.KeyCode.ButtonB)
		
		return function()
			-- upvalues: ContextActionService (upval)
			ContextActionService:UnbindCoreAction("VIPServerConfigurationCancelButtonBind")
		end
	end, {})
	
	return {
		locales = UseLocalizationResult,
		serverName = UseBindingResult,
		onServerNameChanged = UseBindingResult2,
		searchText = UseStateResult,
		onSearchTextChanged = UseResult6,
		isSearchMenuOpen = NoUseStateResult1,
		onSearchMenuDismissed = UseResult7,
		searchResults = UseMemoResult1,
		players = UseMemoResult,
		addedPlayers = UseMemoResult2,
		friendsAllowed = UseStateResult3,
		onFriendsAllowedChanged = UseResult4,
		link = UseStateResult6,
		linkText = UseBindingResult1,
		onLinkTextChanged = UseResult2,
		isGeneratingLink = UseStateResult7,
		onGenerateLink = UseResult1,
		onCopyLink = UseResult3,
		isLinkCopied = UseStateResult8,
		hasError = UseStateResult10,
		isSaving = UseStateResult9,
		onSave = UseResult5,
		onCancel = UseResult9,
		onDismiss = UseResult8,
		focusRootRef = UseFocusRootResult
	}
end