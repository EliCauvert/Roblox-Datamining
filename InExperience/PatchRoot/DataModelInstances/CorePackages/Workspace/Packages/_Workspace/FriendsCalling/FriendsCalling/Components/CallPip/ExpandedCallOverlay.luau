local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local Parent = FriendsCalling.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local CallParticipantCardModule = require(FriendsCalling.Components.CallParticipant.CallParticipantCard)
local CallReportMenuModule = require(script.Parent.CallReportMenu)
local _ = require(FriendsCalling.Stores.GetFriendsCallingStore)
local PassInputThroughModule = require(FriendsCalling.Utils.passInputThrough)
local FFlagFriendsCallingCallReportModule = require(FriendsCalling.Flags.FFlagFriendsCallingCallReport)
local FFlagFriendsCallingIncludeNameRingingStateModule = require(FriendsCalling.Flags.FFlagFriendsCallingIncludeNameRingingState)
local FriendsCallingParticipantStatus = Enum.FriendsCallingParticipantStatus
local HeaderBar = FoundationModule.HeaderBar
local Icon = FoundationModule.Icon
local IconButton = FoundationModule.IconButton
local IconName = FoundationModule.Enums.IconName
local IconSize = FoundationModule.Enums.IconSize
local InputSize = FoundationModule.Enums.InputSize
local SpatialLayer = FoundationModule.Enums.SpatialLayer
local Text = FoundationModule.Text
local View = FoundationModule.View
local UseTokensFunction = FoundationModule.Hooks.useTokens

local function useElapsedText(ConnectedAt)
	-- upvalues: ReactModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	ReactModule.useEffect(function()
		-- upvalues: ConnectedAt (copy), UseStateResult2 (copy)
		if ConnectedAt == nil then
			UseStateResult2(nil)
			
			return
		end
		local Flag = true
		
		local function tick()
			-- upvalues: Flag (ref), ConnectedAt (upval), UseStateResult2 (upval), tick (copy)
			if Flag then
				local Largest = math.max(0, (math.floor(os.clock() - ConnectedAt)))
				UseStateResult2(string.format("%02d:%02d", math.floor(Largest / 60), Largest % 60))
				task.delay(1, tick)
				
				return
			end
		end
		
		tick()
		
		return function()
			-- upvalues: Flag (ref)
			Flag = false
		end
	end, { ConnectedAt })
	
	return UseStateResult
end

local function useCenterBinding(Frame: Frame, Frame1: Frame)
	-- upvalues: ReactModule (copy)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(UDim2.fromScale(0, 0))
	ReactModule.useLayoutEffect(function()
		-- upvalues: Frame (copy), Frame1 (copy), UseBindingResult2 (copy)
		if Frame == nil or Frame1 == nil then return end
		local function sync()
			-- upvalues: Frame1 (copy), Frame (copy), UseBindingResult2 (upval)
			local NewAbsolutePosition = Frame1.AbsolutePosition - Frame.AbsolutePosition + Frame1.AbsoluteSize / 2
			UseBindingResult2(UDim2.fromOffset(NewAbsolutePosition.X, NewAbsolutePosition.Y))
		end
		
		local NewAbsolutePosition = Frame1.AbsolutePosition - Frame.AbsolutePosition + Frame1.AbsoluteSize / 2
		UseBindingResult2(UDim2.fromOffset(NewAbsolutePosition.X, NewAbsolutePosition.Y))
		local Connection = Frame1:GetPropertyChangedSignal("AbsolutePosition"):Connect(sync)
		local Connection1 = Frame1:GetPropertyChangedSignal("AbsoluteSize"):Connect(sync)
		
		return function()
			-- upvalues: Connection (copy), Connection1 (copy)
			Connection:Disconnect()
			Connection1:Disconnect()
		end
	end, { Frame, Frame1 })
	
	return UseBindingResult
end

return function(p1)
	-- upvalues: FFlagFriendsCallingIncludeNameRingingStateModule (copy), UseTokensFunction (copy), FriendsCallingParticipantStatus (copy), useElapsedText (copy), ReactModule (copy), useCenterBinding (copy), FFlagFriendsCallingCallReportModule (copy), View (copy), PassInputThroughModule (copy), HeaderBar (copy), SpatialLayer (copy), Text (copy), CallParticipantCardModule (copy), IconButton (copy), IconName (copy), InputSize (copy), Icon (copy), IconSize (copy), CallReportMenuModule (copy)
	local Participant = p1.participants[1]
	local NoFFlagFriendsCallingIncludeNameRingingStateModule: boolean = p1.isRinging and not FFlagFriendsCallingIncludeNameRingingStateModule
	local UseTokensResult = UseTokensFunction()
	local SelfParticipant = p1.selfParticipant
	local IsStatusMatch: boolean = SelfParticipant ~= nil and SelfParticipant.status == FriendsCallingParticipantStatus.Muted
	local IsCallVolumeMatch = p1.callVolume == 0
	local UseElapsedTextResult = useElapsedText(p1.connectedAt)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(nil)
	local UseCenterBindingResult = useCenterBinding(UseStateResult, UseStateResult1)
	local Ref = nil
	local Position = nil
	
	if FFlagFriendsCallingCallReportModule then
		local UseStateResult3
		UseStateResult3, Ref = ReactModule.useState(nil)
		Position = useCenterBinding(UseStateResult, UseStateResult3)
	end
	return ReactModule.createElement(View, {
		ref = UseStateResult2,
		tag = {
			["size-full bg-surface-100"] = true,
			["stroke-standard stroke-default radius-large clip"] = p1.hasRoundedCorners
		}
	}, {
		Stack = ReactModule.createElement(View, {
			tag = "col align-x-center size-full",
			testId = "friends-calling-pip-drag-target",
			padding = { top = UDim.new(0, p1.topPadding) },
			ref = p1.onDragInputTarget
		}, {
			Header = ReactModule.createElement(View, {
				LayoutOrder = 1,
				tag = "size-full-0 auto-y",
				ref = PassInputThroughModule
			}, {
				Bar = ReactModule.createElement(HeaderBar.Root, {
					hasBackground = false,
					testId = "friends-calling-pip-header",
					spatialLayer = SpatialLayer.Base
				}, {
					Leading = ReactModule.createElement(HeaderBar.Leading, nil, {
						Spacer = ReactModule.createElement(View, { tag = "size-1000-1000", ref = UseStateResult2_1 })
					}),
					Content = ReactModule.createElement(HeaderBar.Content, nil, {
						Titles = ReactModule.createElement(View, { tag = "col align-x-center auto-xy" }, {
							Title = ReactModule.createElement(Text, {
								LayoutOrder = 1,
								tag = "auto-xy text-title-large content-emphasis",
								testId = "friends-calling-pip-title",
								Text = if Participant == nil then if NoFFlagFriendsCallingIncludeNameRingingStateModule then "Ringing" else "" else Participant.name
							}),
							Timer = if UseElapsedTextResult == nil then nil else ReactModule.createElement(Text, {
								LayoutOrder = 2,
								tag = "auto-xy text-body-medium content-default",
								testId = "friends-calling-pip-timer",
								Text = UseElapsedTextResult
							})
						})
					}),
					Trailing = ReactModule.createElement(HeaderBar.Trailing, nil, {
						Spacer = ReactModule.createElement(View, { tag = "size-1000-1000" })
					})
				})
			}),
			Body = ReactModule.createElement(View, {
				LayoutOrder = 2,
				tag = "fill size-full-0 padding-x-xlarge padding-bottom-xxlarge",
				ref = PassInputThroughModule
			}, {
				PlayerCard = if Participant == nil then nil else ReactModule.createElement(CallParticipantCardModule, {
					testId = "friends-calling-pip-player-card",
					userId = Participant.userId,
					name = Participant.name,
					statusText = Participant.statusText,
					isMuted = Participant.isMuted,
					isSpeaking = Participant.isSpeaking,
					isDimmed = Participant.isDimmed,
					showStatusAnimation = Participant.showStatusAnimation
				}),
				MoreSlot = if FFlagFriendsCallingCallReportModule and p1.onReport ~= nil and Participant ~= nil and Participant.canReport then ReactModule.createElement(View, {
					tag = "anchor-top-right size-1000-1000",
					Position = UDim2.new(1, -UseTokensResult.Padding.Medium, 0, UseTokensResult.Padding.Medium),
					ref = Ref
				}) else nil
			}),
			Actions = ReactModule.createElement(View, {
				LayoutOrder = 3,
				tag = "auto-xy padding-x-xlarge padding-bottom-xlarge"
			}, {
				Pill = ReactModule.createElement(View, {
					tag = "row align-y-center gap-medium auto-xy padding-medium radius-circle bg-over-media-0"
				}, {
					Message = if p1.onOpenChat then ReactModule.createElement(IconButton, {
						LayoutOrder = 1,
						isCircular = true,
						testId = "friends-calling-pip-message",
						icon = IconName.SpeechBubbleAlignCenter,
						onActivated = p1.onOpenChat,
						size = InputSize.Large
					}) else nil,
					Speaker = ReactModule.createElement(IconButton, {
						LayoutOrder = 2,
						isCircular = true,
						testId = "friends-calling-pip-speaker",
						icon = if IsCallVolumeMatch then IconName.HeadphonesSlash else IconName.Headphones,
						onActivated = function()
							-- upvalues: p1 (copy), IsCallVolumeMatch (copy)
							p1.onToggleConversationAudio(not IsCallVolumeMatch)
						end,
						size = InputSize.Large
					}),
					Microphone = ReactModule.createElement(IconButton, {
						LayoutOrder = 3,
						isCircular = true,
						testId = "friends-calling-pip-microphone",
						icon = if IsStatusMatch then IconName.MicrophoneSlash else IconName.Microphone,
						onActivated = function()
							-- upvalues: p1 (copy), IsStatusMatch (copy)
							p1.onToggleMicrophone(not IsStatusMatch)
						end,
						size = InputSize.Large
					}),
					EndCall = ReactModule.createElement(View, {
						LayoutOrder = 4,
						tag = "align-x-center align-y-center size-1200-1200 radius-circle bg-system-alert",
						testId = "friends-calling-pip-end-call",
						onActivated = p1.onEndCall
					}, {
						Icon = ReactModule.createElement(Icon, {
							name = IconName.X,
							ref = PassInputThroughModule,
							size = IconSize.Medium,
							style = UseTokensResult.Color.Extended.White.White_100
						})
					})
				})
			})
		}),
		Collapse = ReactModule.createElement(IconButton, {
			ZIndex = 2,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UseCenterBindingResult,
			icon = IconName.TwoArrowsToCenter,
			onActivated = p1.onCollapse
		}),
		More = if FFlagFriendsCallingCallReportModule and p1.onReport ~= nil and Participant ~= nil and (Participant.canReport and Position ~= nil) then ReactModule.createElement(ReactModule.Fragment, nil, {
			[`More_{Participant.userId}`] = ReactModule.createElement(CallReportMenuModule, {
				onReport = p1.onReport,
				position = Position,
				userId = Participant.userId
			})
		}) else nil
	})
end