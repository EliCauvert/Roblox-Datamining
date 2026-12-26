-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 10.5ms ]]

local TelemetryService = game:GetService("TelemetryService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local PeopleService = script:FindFirstAncestor("PeopleService")
local GameInviteModule = require(PeopleService.Parent.GameInvite)
local FlagsModule = require(PeopleService.Flags)
local ConstantsModule = require(PeopleService.Constants)
local GetFIntInspectButtonThrottleHundredthsPercentFunction = FlagsModule.GetFIntInspectButtonThrottleHundredthsPercent
local GetFIntGameInviteEntryPointThrottleHundredthsPercentFunction = FlagsModule.GetFIntGameInviteEntryPointThrottleHundredthsPercent
local GetFIntMuteAllThrottleHundredthsPercentFunction = FlagsModule.GetFIntMuteAllThrottleHundredthsPercent
local GetFIntUnmuteAllThrottleHundredthsPercentFunction = FlagsModule.GetFIntUnmuteAllThrottleHundredthsPercent
local GetFIntMutePlayerThrottleHundredthsPercentFunction = FlagsModule.GetFIntMutePlayerThrottleHundredthsPercent
local GetFIntUnmutePlayerThrottleHundredthsPercentFunction = FlagsModule.GetFIntUnmutePlayerThrottleHundredthsPercent
local GetFIntRequestFriendshipThrottleHundredthsPercentFunction = FlagsModule.GetFIntRequestFriendshipThrottleHundredthsPercent
local GetFIntMuteSelfThrottleHundredthsPercentFunction = FlagsModule.GetFIntMuteSelfThrottleHundredthsPercent
local GetFIntUnmuteSelfThrottleHundredthsPercentFunction = FlagsModule.GetFIntUnmuteSelfThrottleHundredthsPercent
local GetFIntBlockUserButtonClickThrottleHundredthsPercentFunction = FlagsModule.GetFIntBlockUserButtonClickThrottleHundredthsPercent
local GetFIntBlockUserThrottleHundredthsPercentFunction = FlagsModule.GetFIntBlockUserThrottleHundredthsPercent
local GetFIntUnblockUserThrottleHundredthsPercentFunction = FlagsModule.GetFIntUnblockUserThrottleHundredthsPercent
local GetFIntPeoplePageLayoutChangedThrottleHundredthsPercentFunction = FlagsModule.GetFIntPeoplePageLayoutChangedThrottleHundredthsPercent
local GetFIntPersonCardMenuToggledThrottleHundredthsPercentFunction = FlagsModule.GetFIntPersonCardMenuToggledThrottleHundredthsPercent
local GetFFlagAddPeoplePageCardLayoutFunction = FlagsModule.GetFFlagAddPeoplePageCardLayout
local FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry = FlagsModule.FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry
local FFlagVoiceVolumeControlsPerUserPlayerListButton = FlagsModule.FFlagVoiceVolumeControlsPerUserPlayerListButton
local FFlagVoiceVolumeControlsPerUserPlayerGridMenu = FlagsModule.FFlagVoiceVolumeControlsPerUserPlayerGridMenu
local FIntPerUserVoiceVolumeChangedThrottleHundredthsPercent = FlagsModule.FIntPerUserVoiceVolumeChangedThrottleHundredthsPercent
local FIntPerUserVoiceVolumeSessionThrottleHundredthsPercent = FlagsModule.FIntPerUserVoiceVolumeSessionThrottleHundredthsPercent
local FIntPerUserVoiceVolumeSliderTouchThrottleHundredthsPercent = FlagsModule.FIntPerUserVoiceVolumeSliderTouchThrottleHundredthsPercent
local FIntPerUserVoiceVolumeMutedViaSliderThrottleHundredthsPercent = FlagsModule.FIntPerUserVoiceVolumeMutedViaSliderThrottleHundredthsPercent
local FIntPerUserVoiceVolumeUnmutedViaSliderThrottleHundredthsPercent = FlagsModule.FIntPerUserVoiceVolumeUnmutedViaSliderThrottleHundredthsPercent
local FFlagVoiceChatVolumePerUserMuteVolumeSync = FlagsModule.FFlagVoiceChatVolumePerUserMuteVolumeSync
local FFlagVoiceChatVolumePerUserDisableInteractionWhenMuted = FlagsModule.FFlagVoiceChatVolumePerUserDisableInteractionWhenMuted
local VoiceVolume = ConstantsModule.VOICE_CHAT.VOICE_VOLUME
local EntryPoint = ConstantsModule.ANALYTICS.ENTRY_POINT
local UxVariant = ConstantsModule.ANALYTICS.UX_VARIANT
local Module = {
	ButtonName = { SettingsHub = "settingsHub" },
	EventName = {
		GameInviteEntryPoint = "inputShareGameEntryPoint",
		InspectButton = "ingame_menu_action",
		MuteAll = "mute_all",
		UnmuteAll = "unmute_all",
		MutePlayer = "mute_player",
		UnmutePlayer = "unmute_player",
		MuteSelf = "mute_self",
		UnmuteSelf = "unmute_self",
		PlayersMenu = "PlayersMenu",
		RequestFriendship = "RequestFriendship",
		BlockUserButtonClick = "blockUserButtonClick",
		BlockUser = "blockUser",
		UnblockUser = "unblockUser",
		PeoplePageLayoutChanged = "people_page_layout_changed",
		PersonCardMenuToggled = "person_card_menu_toggled",
		PerUserVoiceVolumeChanged = "PerUserVoiceVolumeChanged",
		PerUserVoiceVolumeSession = "PerUserVoiceVolumeSession",
		PerUserVoiceVolumeSliderTouch = "PerUserVoiceVolumeSliderTouch",
		PerUserVoiceVolumeMutedViaSlider = "PerUserVoiceVolumeMutedViaSlider",
		PerUserVoiceVolumeUnmutedViaSlider = "PerUserVoiceVolumeUnmutedViaSlider",
		GameInviteEntryPointCounter = settings():GetFVariable("LuaShareGameSettingsHubEntryCounter")
	}
}
local TelemetryConfigs = {
	GameInviteEntryPoint = {
		eventConfig = {
			description = "Event to track game invite entry point from people tab.",
			eventName = Module.EventName.GameInviteEntryPoint,
			backends = { "EventIngest" },
			throttlingPercentage = GetFIntGameInviteEntryPointThrottleHundredthsPercentFunction(),
			lastUpdated = { 2025, 6, 25 }
		},
		counterConfig = {
			description = "Counter to track game invite entry point clicks from people tab.",
			eventName = Module.EventName.GameInviteEntryPointCounter,
			backends = { "RobloxTelemetryCounter" },
			throttlingPercentage = GetFIntGameInviteEntryPointThrottleHundredthsPercentFunction(),
			lastUpdated = { 2025, 6, 25 }
		}
	},
	InspectButton = {
		eventConfig = {
			description = "Event to track inspect button click from people tab.",
			eventName = Module.EventName.InspectButton,
			backends = { "EventIngest" },
			throttlingPercentage = GetFIntInspectButtonThrottleHundredthsPercentFunction(),
			lastUpdated = { 2025, 7, 14 }
		}
	},
	MuteAll = {
		eventConfig = {
			description = "Event to track mute all button click.",
			eventName = Module.EventName.MuteAll,
			backends = { "EventIngest" },
			throttlingPercentage = GetFIntMuteAllThrottleHundredthsPercentFunction(),
			lastUpdated = { 2025, 6, 26 }
		}
	},
	UnmuteAll = {
		eventConfig = {
			description = "Event to track unmute all button click.",
			eventName = Module.EventName.UnmuteAll,
			backends = { "EventIngest" },
			throttlingPercentage = GetFIntUnmuteAllThrottleHundredthsPercentFunction(),
			lastUpdated = { 2025, 6, 26 }
		}
	},
	MutePlayer = {
		eventConfig = {
			description = "Event to track individual player mute button click.",
			eventName = Module.EventName.MutePlayer,
			backends = { "EventIngest" },
			throttlingPercentage = GetFIntMutePlayerThrottleHundredthsPercentFunction(),
			lastUpdated = { 2025, 7, 9 }
		}
	},
	UnmutePlayer = {
		eventConfig = {
			description = "Event to track individual player unmute button click.",
			eventName = Module.EventName.UnmutePlayer,
			backends = { "EventIngest" },
			throttlingPercentage = GetFIntUnmutePlayerThrottleHundredthsPercentFunction(),
			lastUpdated = { 2025, 7, 9 }
		}
	},
	MuteSelf = {
		eventConfig = {
			description = "Event to track mute self button click.",
			eventName = Module.EventName.MuteSelf,
			backends = { "EventIngest" },
			throttlingPercentage = GetFIntMuteSelfThrottleHundredthsPercentFunction(),
			lastUpdated = { 2025, 7, 23 }
		}
	},
	UnmuteSelf = {
		eventConfig = {
			description = "Event to track unmute self button click.",
			eventName = Module.EventName.UnmuteSelf,
			backends = { "EventIngest" },
			throttlingPercentage = GetFIntUnmuteSelfThrottleHundredthsPercentFunction(),
			lastUpdated = { 2025, 7, 23 }
		}
	},
	RequestFriendship = {
		eventConfig = {
			description = "Event to track players menu actions.",
			eventName = if GetFFlagAddPeoplePageCardLayoutFunction() then Module.EventName.RequestFriendship else Module.EventName.PlayersMenu,
			backends = { "EventIngest" },
			throttlingPercentage = GetFIntRequestFriendshipThrottleHundredthsPercentFunction(),
			lastUpdated = { 2025, 7, 9 }
		},
		counterConfig = {
			description = "Counter to track players menu actions.",
			eventName = Module.EventName.PlayersMenu,
			backends = { "RobloxTelemetryCounter" },
			lastUpdated = { 2025, 7, 9 }
		}
	},
	BlockUserButtonClick = {
		eventConfig = {
			description = "Event to track block user button clicks from people tab.",
			eventName = Module.EventName.BlockUserButtonClick,
			backends = { "EventIngest" },
			throttlingPercentage = GetFIntBlockUserButtonClickThrottleHundredthsPercentFunction(),
			lastUpdated = { 2025, 7, 22 }
		}
	},
	BlockUser = {
		eventConfig = {
			description = "Event to track successful user blocking from people tab.",
			eventName = Module.EventName.BlockUser,
			backends = { "EventIngest" },
			throttlingPercentage = GetFIntBlockUserThrottleHundredthsPercentFunction(),
			lastUpdated = { 2025, 7, 22 }
		}
	},
	UnblockUser = {
		eventConfig = {
			description = "Event to track user unblocking from people tab.",
			eventName = Module.EventName.UnblockUser,
			backends = { "EventIngest" },
			throttlingPercentage = GetFIntUnblockUserThrottleHundredthsPercentFunction(),
			lastUpdated = { 2025, 7, 22 }
		}
	},
	PeoplePageLayoutChanged = {
		eventConfig = {
			description = "Event to track people page layout change.",
			eventName = Module.EventName.PeoplePageLayoutChanged,
			backends = { "EventIngest" },
			throttlingPercentage = GetFIntPeoplePageLayoutChangedThrottleHundredthsPercentFunction(),
			lastUpdated = { 2025, 9, 2 }
		}
	},
	PersonCardMenuToggled = {
		eventConfig = {
			description = "Event to track person card menu toggle.",
			eventName = Module.EventName.PersonCardMenuToggled,
			backends = { "EventIngest" },
			throttlingPercentage = GetFIntPersonCardMenuToggledThrottleHundredthsPercentFunction(),
			lastUpdated = { 2025, 9, 2 }
		}
	},
	PerUserVoiceVolumeChanged = {
		eventConfig = {
			description = "Per-user voice volume slider drag on People List / People Cards.",
			links = "https://github.rbx.com/Roblox/proto-schemas/blob/master/production/eventstream/voice/per_user_voice_volume_changed.proto",
			eventName = Module.EventName.PerUserVoiceVolumeChanged,
			backends = { "EventIngest" },
			throttlingPercentage = FIntPerUserVoiceVolumeChangedThrottleHundredthsPercent,
			lastUpdated = { 2026, 7, 27 }
		}
	},
	PerUserVoiceVolumeSession = {
		eventConfig = {
			description = "Session info for per-user voice volume UI open/change on People List / People Cards.",
			links = "https://github.rbx.com/Roblox/proto-schemas/blob/master/production/eventstream/voice/per_user_voice_volume_session.proto",
			eventName = Module.EventName.PerUserVoiceVolumeSession,
			backends = { "EventIngest" },
			throttlingPercentage = FIntPerUserVoiceVolumeSessionThrottleHundredthsPercent,
			lastUpdated = { 2026, 7, 27 }
		}
	},
	PerUserVoiceVolumeSliderTouch = {
		counterConfig = {
			description = "Counter for per-user voice volume slider drag starts.",
			eventName = Module.EventName.PerUserVoiceVolumeSliderTouch,
			backends = { "RobloxTelemetryCounter" },
			throttlingPercentage = FIntPerUserVoiceVolumeSliderTouchThrottleHundredthsPercent,
			lastUpdated = { 2026, 7, 27 }
		}
	},
	PerUserVoiceVolumeMutedViaSlider = {
		counterConfig = {
			description = "Counter for muting a player by dragging per-user volume to MIN.",
			eventName = Module.EventName.PerUserVoiceVolumeMutedViaSlider,
			backends = { "RobloxTelemetryCounter" },
			throttlingPercentage = FIntPerUserVoiceVolumeMutedViaSliderThrottleHundredthsPercent,
			lastUpdated = { 2026, 7, 27 }
		}
	},
	PerUserVoiceVolumeUnmutedViaSlider = {
		counterConfig = {
			description = "Counter for unmuting a player by raising per-user volume above MIN.",
			eventName = Module.EventName.PerUserVoiceVolumeUnmutedViaSlider,
			backends = { "RobloxTelemetryCounter" },
			throttlingPercentage = FIntPerUserVoiceVolumeUnmutedViaSliderThrottleHundredthsPercent,
			lastUpdated = { 2026, 7, 27 }
		}
	}
}
Module.TelemetryConfigs = TelemetryConfigs
local GameInviteAnalyticsManager = GameInviteModule.GameInviteAnalyticsManager

function Module:trackGameInviteEntryPoint()
	-- upvalues: Module (copy), TelemetryConfigs (copy), TelemetryService (copy), GameInviteAnalyticsManager (copy)
	local GameInviteEntryPoint = TelemetryConfigs.GameInviteEntryPoint
	TelemetryService:LogEvent(GameInviteEntryPoint.eventConfig, {
		customFields = {
			btn = Module.ButtonName.SettingsHub,
			placeId = tostring(game.PlaceId),
			gameId = tostring(game.GameId)
		}
	})
	TelemetryService:LogCounter(GameInviteEntryPoint.counterConfig, {}, 1)
	GameInviteAnalyticsManager:withButtonName(Module.ButtonName.SettingsHub)
end

function Module:trackToggleMuteSelf(p1)
	-- upvalues: TelemetryService (copy), TelemetryConfigs (copy)
	if p1 then
		TelemetryService:LogEvent(TelemetryConfigs.UnmuteSelf.eventConfig, {})
	else
		TelemetryService:LogEvent(TelemetryConfigs.MuteSelf.eventConfig, {})
	end
end

function Module:trackInspectButton(p1, Playsessionid, Entrypoint)
	-- upvalues: GetFFlagAddPeoplePageCardLayoutFunction (copy), TelemetryConfigs (copy), TelemetryService (copy)
	local CustomFields = { playsessionid = Playsessionid, universeid = tostring(p1) }
	
	if GetFFlagAddPeoplePageCardLayoutFunction() then
		CustomFields.entrypoint = Entrypoint
	end
	TelemetryService:LogEvent(TelemetryConfigs.InspectButton.eventConfig, {
		eventContext = if GetFFlagAddPeoplePageCardLayoutFunction() then "examine_avatar" else nil,
		customFields = CustomFields
	})
end

function Module:trackToggleMuteAll(p1)
	-- upvalues: TelemetryService (copy), TelemetryConfigs (copy)
	if p1 then
		TelemetryService:LogEvent(TelemetryConfigs.UnmuteAll.eventConfig, {})
	else
		TelemetryService:LogEvent(TelemetryConfigs.MuteAll.eventConfig, {})
	end
end

function Module:trackToggleMutePlayer(MutedUserId, p1, p2)
	-- upvalues: TelemetryService (copy), TelemetryConfigs (copy), GetFFlagAddPeoplePageCardLayoutFunction (copy)
	if p1 then
		TelemetryService:LogEvent(TelemetryConfigs.UnmutePlayer.eventConfig, {
			customFields = {
				mutedUserId = MutedUserId,
				entryPoint = if GetFFlagAddPeoplePageCardLayoutFunction() then p2 else nil
			}
		})
	else
		TelemetryService:LogEvent(TelemetryConfigs.MutePlayer.eventConfig, {
			customFields = {
				mutedUserId = MutedUserId,
				entryPoint = if GetFFlagAddPeoplePageCardLayoutFunction() then p2 else nil
			}
		})
	end
end

function Module:trackRequestFriendship(p1)
	-- upvalues: GetFFlagAddPeoplePageCardLayoutFunction (copy), TelemetryConfigs (copy), TelemetryService (copy)
	local RequestFriendship = TelemetryConfigs.RequestFriendship
	TelemetryService:LogEvent(RequestFriendship.eventConfig, {
		eventContext = if GetFFlagAddPeoplePageCardLayoutFunction() then "PlayersMenu" else nil,
		customFields = {
			selectedItem = "RequestFriendship",
			category = "Game",
			entryPoint = if GetFFlagAddPeoplePageCardLayoutFunction() then p1 else nil
		}
	})
	TelemetryService:LogCounter(RequestFriendship.counterConfig, { customFields = { selectedItem = "RequestFriendship" } }, 1)
end

function Module:trackBlockUserButtonClick(BlockeeUserId, BlockerUserId, Source)
	-- upvalues: TelemetryConfigs (copy), TelemetryService (copy)
	TelemetryService:LogEvent(TelemetryConfigs.BlockUserButtonClick.eventConfig, {
		customFields = {
			blockeeUserId = BlockeeUserId,
			blockerUserId = BlockerUserId,
			source = Source
		}
	})
end

function Module:trackBlockUser(BlockeeUserId, BlockerUserId, Source)
	-- upvalues: TelemetryConfigs (copy), TelemetryService (copy)
	TelemetryService:LogEvent(TelemetryConfigs.BlockUser.eventConfig, {
		customFields = {
			blockeeUserId = BlockeeUserId,
			blockerUserId = BlockerUserId,
			source = Source
		}
	})
end

function Module:trackUnblockUser(BlockeeUserId, BlockerUserId, p1)
	-- upvalues: GetFFlagAddPeoplePageCardLayoutFunction (copy), TelemetryConfigs (copy), TelemetryService (copy)
	TelemetryService:LogEvent(TelemetryConfigs.UnblockUser.eventConfig, {
		customFields = {
			blockeeUserId = BlockeeUserId,
			blockerUserId = BlockerUserId,
			entryPoint = if GetFFlagAddPeoplePageCardLayoutFunction() then p1 else nil
		}
	})
end

if GetFFlagAddPeoplePageCardLayoutFunction() then
	function Module:trackPeoplePageLayoutChanged(p1)
		-- upvalues: TelemetryConfigs (copy), TelemetryService (copy)
		TelemetryService:LogEvent(TelemetryConfigs.PeoplePageLayoutChanged.eventConfig, {
			customFields = { layout = p1.Name },
			standardizedFields = {
				Enum.TelemetryStandardizedField.AddPlaceId,
				Enum.TelemetryStandardizedField.AddUniverseId,
				Enum.TelemetryStandardizedField.AddPlaySessionId,
				Enum.TelemetryStandardizedField.AddSessionInfo
			}
		})
	end
	
	function Module:trackPersonCardMenuToggled(p1)
		-- upvalues: TelemetryConfigs (copy), TelemetryService (copy)
		TelemetryService:LogEvent(TelemetryConfigs.PersonCardMenuToggled.eventConfig, {
			customFields = { is_toggled_on = tostring(p1) },
			standardizedFields = {
				Enum.TelemetryStandardizedField.AddPlaceId,
				Enum.TelemetryStandardizedField.AddUniverseId,
				Enum.TelemetryStandardizedField.AddPlaySessionId,
				Enum.TelemetryStandardizedField.AddSessionInfo
			}
		})
	end
end
local Flags = {
	openedVolumeUiList = false,
	openedVolumeUiCard = false,
	changedPerUserVolume = false,
	reported = false
}

local function getPerUserVoiceVolumeUxVariant() --[[ Line: 452 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: FFlagVoiceChatVolumePerUserDisableInteractionWhenMuted (copy), UxVariant (copy), FFlagVoiceChatVolumePerUserMuteVolumeSync (copy)
	return if FFlagVoiceChatVolumePerUserDisableInteractionWhenMuted then UxVariant.DISABLE_WHEN_MUTED elseif FFlagVoiceChatVolumePerUserMuteVolumeSync then UxVariant.SYNC else UxVariant.INDEPENDENT
end

local function resetPerUserVoiceVolumeSessionState() --[[ Line: 462 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Flags (copy)
	Flags.openedVolumeUiList = false
	Flags.openedVolumeUiCard = false
	Flags.changedPerUserVolume = false
	Flags.reported = false
end

function Module.getPerUserVoiceVolumeUxVariant()
	-- upvalues: FFlagVoiceChatVolumePerUserDisableInteractionWhenMuted (copy), UxVariant (copy), FFlagVoiceChatVolumePerUserMuteVolumeSync (copy), getPerUserVoiceVolumeUxVariant (copy)
	return getPerUserVoiceVolumeUxVariant()
end

function Module:recordPerUserVoiceVolumeUiOpened(PeopleCard)
	-- upvalues: FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry (copy), EntryPoint (copy), Flags (copy)
	if not FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry then return end
	if PeopleCard == EntryPoint.PEOPLE_LIST then
		Flags.openedVolumeUiList = true
		
		return
	end
	if PeopleCard == EntryPoint.PEOPLE_CARD then
		Flags.openedVolumeUiCard = true
	end
end

function Module:trackPerUserVoiceVolumeSliderTouch(EntryPoint)
	-- upvalues: FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry (copy), FFlagVoiceChatVolumePerUserDisableInteractionWhenMuted (copy), UxVariant (copy), FFlagVoiceChatVolumePerUserMuteVolumeSync (copy), TelemetryService (copy), TelemetryConfigs (copy), getPerUserVoiceVolumeUxVariant (copy)
	if FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry then
		TelemetryService:LogCounter(TelemetryConfigs.PerUserVoiceVolumeSliderTouch.counterConfig, {
			customFields = {
				entryPoint = EntryPoint,
				uxVariant = getPerUserVoiceVolumeUxVariant()
			}
		}, 1)
	end
end

function Module:trackPerUserVoiceVolumeChanged(p1)
	-- upvalues: FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry (copy), FFlagVoiceChatVolumePerUserDisableInteractionWhenMuted (copy), UxVariant (copy), FFlagVoiceChatVolumePerUserMuteVolumeSync (copy), VoiceVolume (copy), UserGameSettings (copy), TelemetryService (copy), TelemetryConfigs (copy), Flags (copy), getPerUserVoiceVolumeUxVariant (copy)
	if not FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry then return end
	if p1.newVolume == p1.oldVolume then return end
	local PerUserVoiceVolumeUxVariant = getPerUserVoiceVolumeUxVariant()
	local WasMutedAtStart = p1.wasMutedAtStart
	local IsNewVolumeMatch = if PerUserVoiceVolumeUxVariant == UxVariant.SYNC then WasMutedAtStart == false and p1.newVolume == VoiceVolume.MIN else nil
	local IsMinBelow = if PerUserVoiceVolumeUxVariant == UxVariant.SYNC then WasMutedAtStart == true and VoiceVolume.MIN < p1.newVolume else nil
	TelemetryService:LogEvent(TelemetryConfigs.PerUserVoiceVolumeChanged.eventConfig, {
		customFields = {
			playSessionId = p1.playSessionId,
			voiceSessionId = p1.voiceSessionId,
			entryPoint = p1.entryPoint,
			targetUserId = p1.targetUserId,
			oldVolume = p1.oldVolume,
			newVolume = p1.newVolume,
			wasMutedAtStart = if PerUserVoiceVolumeUxVariant == UxVariant.DISABLE_WHEN_MUTED then nil else WasMutedAtStart,
			mutedViaSlider = IsNewVolumeMatch,
			unmutedViaSlider = IsMinBelow,
			uxVariant = PerUserVoiceVolumeUxVariant,
			masterVolume = UserGameSettings.MasterVolume,
			voiceChatVolume = UserGameSettings.VoiceChatVolume,
			dragDurationMs = p1.dragDurationMs
		},
		standardizedFields = {
			Enum.TelemetryStandardizedField.AddPlaceId,
			Enum.TelemetryStandardizedField.AddUniverseId
		}
	})
	Flags.changedPerUserVolume = true
	
	if IsNewVolumeMatch then
		TelemetryService:LogCounter(TelemetryConfigs.PerUserVoiceVolumeMutedViaSlider.counterConfig, {
			customFields = {
				entryPoint = p1.entryPoint,
				uxVariant = PerUserVoiceVolumeUxVariant
			}
		}, 1)
	end
	if IsMinBelow then
		TelemetryService:LogCounter(TelemetryConfigs.PerUserVoiceVolumeUnmutedViaSlider.counterConfig, {
			customFields = {
				entryPoint = p1.entryPoint,
				uxVariant = PerUserVoiceVolumeUxVariant
			}
		}, 1)
	end
end

function Module:flushPerUserVoiceVolumeSession(PlaySessionId, VoiceSessionId)
	-- upvalues: FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry (copy), Flags (copy), FFlagVoiceVolumeControlsPerUserPlayerListButton (copy), FFlagVoiceVolumeControlsPerUserPlayerGridMenu (copy), FFlagVoiceChatVolumePerUserDisableInteractionWhenMuted (copy), UxVariant (copy), FFlagVoiceChatVolumePerUserMuteVolumeSync (copy), TelemetryService (copy), TelemetryConfigs (copy), getPerUserVoiceVolumeUxVariant (copy)
	if not FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry then return end
	if not Flags.reported then
		Flags.reported = true
		local OpenedVolumeUiList = if FFlagVoiceVolumeControlsPerUserPlayerListButton then Flags.openedVolumeUiList else nil
		local OpenedVolumeUiCard = if FFlagVoiceVolumeControlsPerUserPlayerGridMenu then Flags.openedVolumeUiCard else nil
		TelemetryService:LogEvent(TelemetryConfigs.PerUserVoiceVolumeSession.eventConfig, {
			customFields = {
				playSessionId = PlaySessionId,
				voiceSessionId = VoiceSessionId,
				openedVolumeUi = OpenedVolumeUiList == true or OpenedVolumeUiCard == true,
				openedVolumeUiList = OpenedVolumeUiList,
				openedVolumeUiCard = OpenedVolumeUiCard,
				changedPerUserVolume = Flags.changedPerUserVolume,
				uxVariant = getPerUserVoiceVolumeUxVariant()
			},
			standardizedFields = {
				Enum.TelemetryStandardizedField.AddPlaceId,
				Enum.TelemetryStandardizedField.AddUniverseId
			}
		})
		Flags.openedVolumeUiList = false
		Flags.openedVolumeUiCard = false
		Flags.changedPerUserVolume = false
	end
end

function Module:resetPerUserVoiceVolumeSession()
	-- upvalues: FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry (copy), Flags (copy), resetPerUserVoiceVolumeSessionState (copy)
	if FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry then
		resetPerUserVoiceVolumeSessionState()
	end
end

return Module