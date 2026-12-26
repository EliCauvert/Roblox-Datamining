-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.8ms ]]

local FriendsChat = script:FindFirstAncestor("FriendsChat")
local Parent = FriendsChat.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local GetTextBoundsAsyncFunction = FoundationModule.Utility.getTextBoundsAsync
local NormalizeFontFaceFunction = FoundationModule.Utility.normalizeFontFace
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local GetMessageTextSizeFunction = require(Parent.ChatUIPrimitives).Utils.getMessageTextSize
local UseFinishChatWindowMessageRenderIntervalsFunction = require(Parent.ChatUIPrimitives).Hooks.useFinishChatWindowMessageRenderIntervals
local _ = require(script.Parent.MessageDisplayStore.useMessageDisplayStore)
local FFlagFriendsChatMessageSendPerfTrackingModule = require(FriendsChat.Flags.FFlagFriendsChatMessageSendPerfTracking)
local FFlagFriendsChatLazyMountMessageSkeletonModule = require(FriendsChat.Flags.FFlagFriendsChatLazyMountMessageSkeleton)

local function fadeTransparency(TextStrokeTransparency: number, Alpha): number --[[ Line: 53 | Recovered 1 call inlined by the compiler ]]
	return TextStrokeTransparency + Alpha * (1 - TextStrokeTransparency)
end

local function isSystemDisplay(p1): boolean --[[ Line: 66 | Recovered 1 call inlined by the compiler ]]
	return p1 ~= nil and p1.displayStyle == "system"
end

local function displayWantsSkeleton(Display): boolean --[[ Line: 72 | Recovered 2 calls inlined by the compiler ]]
	return Display ~= nil and (Display.skeletonWidth == "prefix" or Display.skeletonWidth == "full")
end

return ReactModule.memo(function(p1)
	-- upvalues: FoundationModule (copy), NormalizeFontFaceFunction (copy), GetMessageTextSizeFunction (copy), ReactModule (copy), SignalsModule (copy), SignalsReactModule (copy), FFlagFriendsChatMessageSendPerfTrackingModule (copy), UseFinishChatWindowMessageRenderIntervalsFunction (copy), GetTextBoundsAsyncFunction (copy), FFlagFriendsChatLazyMountMessageSkeletonModule (copy), isSystemDisplay (copy), fadeTransparency (copy), displayWantsSkeleton (copy)
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local ChatWindowSettings = p1.chatWindowSettings
	local NormalizeFontFaceResult = NormalizeFontFaceFunction((if ChatWindowSettings then ChatWindowSettings.FontFace else nil) or UseTokensResult.Typography.BodySmall.Font)
	local _Font = Font.new(NormalizeFontFaceResult.Family, Enum.FontWeight.SemiBold, NormalizeFontFaceResult.Style)
	local MessageTextSize = GetMessageTextSizeFunction(ChatWindowSettings, p1.isSpatialUIEnabled) or UseTokensResult.Typography.BodySmall.FontSize
	local Largest = math.max(1, MessageTextSize - 2)
	local TextColor3 = if ChatWindowSettings and ChatWindowSettings.TextColor3 then ChatWindowSettings.TextColor3 else UseTokensResult.Color.Content.Default.Color3
	local MutedColor3 = UseTokensResult.Color.Content.Muted.Color3
	local TextStrokeColor3 = if ChatWindowSettings then ChatWindowSettings.TextStrokeColor3 else nil
	local TextStrokeTransparency = if ChatWindowSettings and ChatWindowSettings.TextStrokeTransparency then ChatWindowSettings.TextStrokeTransparency else 1
	local TextTransparency = p1.textTransparency or ReactModule.createBinding(0)
	local GetDisplayIdFunction = p1.getDisplayId
	local GetDisplayFromIdFunction = p1.getDisplayFromId
	local Localize = p1.localize
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Largest (copy), Localize (copy)
		return { systemTextSize = Largest, localize = Localize }
	end, { Largest, Localize })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), GetDisplayFromIdFunction (copy), GetDisplayIdFunction (copy), UseMemoResult (copy)
		return SignalsModule.createComputed(function(p2)
			-- upvalues: GetDisplayFromIdFunction (upval), GetDisplayIdFunction (upval), UseMemoResult (upval)
			return GetDisplayFromIdFunction(GetDisplayIdFunction(p2), p2, UseMemoResult)
		end)
	end, {
		GetDisplayIdFunction,
		GetDisplayFromIdFunction,
		UseMemoResult
	})
	local UseSignalBindingResult = SignalsReactModule.useSignalBinding(UseMemoResult1)
	local UseSignalBindingResult1 = SignalsReactModule.useSignalBinding(p1.getLayoutOrder)
	local GetMessageIdFromDisplayIdFunction = p1.getMessageIdFromDisplayId
	local UseFinishChatWindowMessageRenderIntervalsResult = UseFinishChatWindowMessageRenderIntervalsFunction((ReactModule.useCallback(function()
		-- upvalues: FFlagFriendsChatMessageSendPerfTrackingModule (upval), GetMessageIdFromDisplayIdFunction (copy), GetDisplayIdFunction (copy)
		if FFlagFriendsChatMessageSendPerfTrackingModule and GetMessageIdFromDisplayIdFunction then
			return GetMessageIdFromDisplayIdFunction(GetDisplayIdFunction(false))
		else
			return GetDisplayIdFunction(false)
		end
	end, { GetDisplayIdFunction, GetMessageIdFromDisplayIdFunction })))
	local UseRefResult = ReactModule.useRef(nil)
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: UseFinishChatWindowMessageRenderIntervalsResult (copy)
		if p2 and p2.Text and p2.Text ~= "" then
			UseFinishChatWindowMessageRenderIntervalsResult()
		end
	end, { UseFinishChatWindowMessageRenderIntervalsResult })
	ReactModule.useEffect(function()
		-- upvalues: FFlagFriendsChatMessageSendPerfTrackingModule (upval), UseRefResult (copy), UseFinishChatWindowMessageRenderIntervalsResult (copy)
		if not FFlagFriendsChatMessageSendPerfTrackingModule then return end
		local Current = UseRefResult.current
		
		if Current ~= nil and Current.Text ~= "" then
			UseFinishChatWindowMessageRenderIntervalsResult()
		end
	end, { UseFinishChatWindowMessageRenderIntervalsResult })
	local UseMemoResult2 = ReactModule.useMemo(function(): UDim2
		-- upvalues: MessageTextSize (copy)
		return UDim2.fromOffset(math.floor(MessageTextSize * 3 / 2), MessageTextSize)
	end, { MessageTextSize })
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(UseMemoResult2)
	ReactModule.useEffect(function()
		-- upvalues: UseBindingResult2 (copy), UseMemoResult2 (copy)
		UseBindingResult2(UseMemoResult2)
	end, { UseMemoResult2 })
	ReactModule.useEffect(function()
		-- upvalues: GetTextBoundsAsyncFunction (upval), NormalizeFontFaceResult (copy), MessageTextSize (copy), UseBindingResult2 (copy)
		local Flag = false
		task.spawn(function()
			-- upvalues: GetTextBoundsAsyncFunction (upval), NormalizeFontFaceResult (upval), MessageTextSize (upval), Flag (ref), UseBindingResult2 (upval)
			local Vector = GetTextBoundsAsyncFunction("          ", NormalizeFontFaceResult, MessageTextSize)
			
			if not Flag and Vector ~= nil then
				UseBindingResult2(UDim2.fromOffset(Vector.X, Vector.Y))
			end
		end)
		
		return function()
			-- upvalues: Flag (ref)
			Flag = true
		end
	end, { NormalizeFontFaceResult, MessageTextSize })
	local MapResult = UseSignalBindingResult:map(function(p2)
		return if p2 == nil then "" elseif p2.skeletonWidth == "prefix" then `          {p2.content}` else p2.content
	end)
	local Data = {
		font = NormalizeFontFaceResult,
		textSize = MessageTextSize,
		textColor = TextColor3
	}
	local Data1 = {
		font = _Font,
		textSize = Largest,
		textColor = MutedColor3
	}
	local MapResult1 = UseSignalBindingResult:map(function(p2)
		-- upvalues: Data1 (copy), Data (copy), isSystemDisplay (upval)
		local IsSystemDisplay: boolean = isSystemDisplay(p2)
		
		return if IsSystemDisplay then Data1 else Data
	end)
	local MapResult2 = MapResult1:map(function(p2)
		return p2.font
	end)
	local MapResult3 = MapResult1:map(function(p2)
		return p2.textSize
	end)
	local MapResult4 = MapResult1:map(function(p2)
		return p2.textColor
	end)
	local MapResult5 = TextTransparency:map(function(p2): number
		-- upvalues: TextStrokeTransparency (copy), fadeTransparency (upval)
		return fadeTransparency(TextStrokeTransparency, p2)
	end)
	local MapResult6 = ReactModule.joinBindings({
		display = UseSignalBindingResult,
		textTransparency = TextTransparency
	}):map(function(p2): boolean
		-- upvalues: displayWantsSkeleton (upval)
		if p2.textTransparency >= 0.9 then
			return false
		else
			local Display = p2.display
			
			return displayWantsSkeleton(Display)
		end
	end)
	local MapResult7 = ReactModule.joinBindings({
		display = UseSignalBindingResult,
		placeholder = UseBindingResult
	}):map(function(p2)
		local Display = p2.display
		
		if Display == nil or Display.skeletonWidth ~= "full" then
			return p2.placeholder
		else
			return UDim2.new(1, 0, 0, p2.placeholder.Y.Offset)
		end
	end)
	local MapResult8 = UseSignalBindingResult:map(function(p2): boolean
		return p2 ~= nil
	end)
	local NoFFlagFriendsChatLazyMountMessageSkeletonModule = not FFlagFriendsChatLazyMountMessageSkeletonModule or SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), UseMemoResult1 (copy), displayWantsSkeleton (upval)
		return SignalsModule.createComputed(function(p2): boolean
			-- upvalues: UseMemoResult1 (upval), displayWantsSkeleton (upval)
			local UseMemoResultResult = UseMemoResult1(p2)
			
			return displayWantsSkeleton(UseMemoResultResult)
		end)
	end, { UseMemoResult1 })))
	
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		AutomaticSize = Enum.AutomaticSize.Y,
		Size = UDim2.new(1, 0, 0, 0),
		LayoutOrder = UseSignalBindingResult1,
		Visible = MapResult8,
		ref = p1.guiObjectRef
	}, {
		body = ReactModule.createElement("TextLabel", {
			BackgroundTransparency = 1,
			AutomaticSize = Enum.AutomaticSize.Y,
			Size = UDim2.new(1, 0, 0, 0),
			FontFace = MapResult2,
			TextSize = MapResult3,
			TextColor3 = MapResult4,
			TextStrokeColor3 = TextStrokeColor3,
			TextStrokeTransparency = MapResult5,
			TextTransparency = TextTransparency,
			TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Top,
			RichText = true,
			Text = MapResult,
			ref = UseRefResult,
			[ReactModule.Change.Text] = UseResult
		}, {
			stroke = ReactModule.createElement("UIStroke", {
				Color = TextStrokeColor3 or Color3.fromRGB(0, 0, 0),
				Thickness = UseTokensResult.Stroke.Thin,
				Transparency = MapResult5
			})
		}),
		skeleton = if NoFFlagFriendsChatLazyMountMessageSkeletonModule then ReactModule.createElement(FoundationModule.Skeleton, {
			Size = MapResult7,
			Position = UDim2.fromOffset(0, 0),
			AnchorPoint = Vector2.new(0, 0),
			Visible = MapResult6
		}) else nil
	})
end)