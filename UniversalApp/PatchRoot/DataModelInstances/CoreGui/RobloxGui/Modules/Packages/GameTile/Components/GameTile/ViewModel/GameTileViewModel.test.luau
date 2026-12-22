local Parent = script:FindFirstAncestor("Components").Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local v1 = require(Parent.Dev.GameTileDev.createTileTestHarness)(JestGlobalsModule)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local InstallHostFunction = v1.installHost
local TileInputsFunction = v1.tileInputs
local CreateFunction = v1.create
local LaunchesFunction = v1.launches
local EventsFunction = v1.events
local SelectedTileFunction = v1.selectedTile
local UNIVERSEID = v1.UNIVERSE_ID
local ROOTPLACEID = v1.ROOT_PLACE_ID

local function setFriendInGame()
	-- upvalues: Parent (copy), UNIVERSEID (copy)
	require(Parent.Friends.Generated.StateStores.FriendshipsStateStore).get().applyPresences({
		{
			userId = 2,
			userPresenceType = "InGame",
			universeId = UNIVERSEID
		}
	}, {})
end

DescribeFunction("GameTile ViewModel", function()
	-- upvalues: ItFunction (copy), InstallHostFunction (copy), CreateFunction (copy), TileInputsFunction (copy), UNIVERSEID (copy), ExpectFunction (copy), SelectedTileFunction (copy), LaunchesFunction (copy), ROOTPLACEID (copy), EventsFunction (copy), setFriendInGame (copy), DefaultHostFlagsModule (copy), SignalsModule (copy), Parent (copy)
	ItFunction("SHOULD give the PlayButton only while hovered", function()
		-- upvalues: InstallHostFunction (upval), CreateFunction (upval), TileInputsFunction (upval), UNIVERSEID (upval), ExpectFunction (upval)
		InstallHostFunction()
		local CreateResult = CreateFunction(TileInputsFunction({
			hoverPlayButtonInputs = function()
				-- upvalues: UNIVERSEID (upval)
				return { fetchDelaySec = 0, universeId = UNIVERSEID }
			end
		}))
		ExpectFunction(CreateResult.playButton(false)).toBeNil()
		CreateResult.onMouseEnter()
		ExpectFunction(CreateResult.playButton(false)).never.toBeNil()
		CreateResult.onMouseLeave()
		ExpectFunction(CreateResult.playButton(false)).toBeNil()
	end)
	ItFunction("SHOULD draw plain footer texts, an empty text counting as absent", function()
		-- upvalues: InstallHostFunction (upval), CreateFunction (upval), TileInputsFunction (upval), ExpectFunction (upval)
		InstallHostFunction()
		local FooterTextsResult = CreateFunction(TileInputsFunction({ ratingText = "", ageRatingText = "", playerCount = 1500 })).footerTexts(false)
		ExpectFunction(FooterTextsResult.ratingText).toBeNil()
		ExpectFunction(FooterTextsResult.ageRatingText).toBeNil()
		ExpectFunction(FooterTextsResult.playerCountText).never.toBeNil()
		local CreateResult = CreateFunction(TileInputsFunction({
			ratingText = "95%",
			ageRatingText = "9+",
			playerCount = -1
		}))
		ExpectFunction(CreateResult.footerTexts(false).ratingText).toBe("95%")
		ExpectFunction(CreateResult.footerTexts(false).ageRatingText).toBe("9+")
		ExpectFunction(CreateResult.footerTexts(false).playerCountText).toBe("--")
	end)
	ItFunction("SHOULD launch once when ButtonA is held 0.75 s on the selected tile, swallowing the release's press", function()
		-- upvalues: SelectedTileFunction (upval), ExpectFunction (upval), LaunchesFunction (upval), ROOTPLACEID (upval), EventsFunction (upval)
		local SelectedTileResult, SelectedTileResult2, SelectedTileResult3 = SelectedTileFunction()
		local HoldResult: () -> () = SelectedTileResult3.hold(Enum.KeyCode.ButtonA, nil, true)
		task.wait()
		SelectedTileResult.advance(0.75)
		ExpectFunction(#LaunchesFunction(SelectedTileResult)).toBe(1)
		ExpectFunction(LaunchesFunction(SelectedTileResult)[1][1]).toBe((tonumber(ROOTPLACEID)))
		local GamePlayIntent = EventsFunction(SelectedTileResult, "gamePlayIntent")
		ExpectFunction(#GamePlayIntent).toBe(1)
		ExpectFunction(GamePlayIntent[1].data.eventContext).toBe("HoldToPlayLauncher")
		SelectedTileResult2.onActivated()
		HoldResult()
		SelectedTileResult2.onActivated()
		ExpectFunction(#SelectedTileResult.recorded.navigations).toBe(0)
		SelectedTileResult.advance(0)
		ExpectFunction(#LaunchesFunction(SelectedTileResult)).toBe(1)
	end)
	ItFunction("SHOULD report a friend in the game from the Friends store", function()
		-- upvalues: InstallHostFunction (upval), CreateFunction (upval), TileInputsFunction (upval), ExpectFunction (upval), setFriendInGame (upval)
		InstallHostFunction()
		local CreateResult = CreateFunction(TileInputsFunction())
		ExpectFunction(CreateResult.hasFriendInGame(false)).toBe(false)
		setFriendInGame()
		ExpectFunction(CreateResult.hasFriendInGame(false)).toBe(true)
	end)
	ItFunction("SHOULD build the default friends footer only while a friend is in the game", function()
		-- upvalues: InstallHostFunction (upval), CreateFunction (upval), TileInputsFunction (upval), ExpectFunction (upval), setFriendInGame (upval)
		InstallHostFunction()
		local CreateResult = CreateFunction(TileInputsFunction())
		ExpectFunction(CreateResult.activeFriendsFooter(false)).toBeNil()
		setFriendInGame()
		ExpectFunction(CreateResult.activeFriendsFooter(false)).never.toBeNil()
	end)
	ItFunction("SHOULD use the server's friends footer, and build no default one, under FFlagSduiActiveFriendsFooterTreatment", function()
		-- upvalues: DefaultHostFlagsModule (upval), InstallHostFunction (upval), setFriendInGame (upval), CreateFunction (upval), TileInputsFunction (upval), ExpectFunction (upval)
		for _, FFlagSduiActiveFriendsFooterTreatment in { false, true } do
			local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
			DefaultHostFlagsModuleResult.FFlagSduiActiveFriendsFooterTreatment = FFlagSduiActiveFriendsFooterTreatment
			InstallHostFunction({ flags = DefaultHostFlagsModuleResult })
			setFriendInGame()
			local CreateResult = CreateFunction(TileInputsFunction({ hasActiveFriendsFooterComponent = true }))
			ExpectFunction(CreateResult.shouldUseServerActiveFriendsFooter(false)).toBe(FFlagSduiActiveFriendsFooterTreatment)
			ExpectFunction(CreateResult.activeFriendsFooter(false) == nil).toBe(FFlagSduiActiveFriendsFooterTreatment)
		end
	end)
	ItFunction("SHOULD follow the user's reduced motion setting, which the View turns into an instant hover zoom", function()
		-- upvalues: InstallHostFunction (upval), CreateFunction (upval), TileInputsFunction (upval), ExpectFunction (upval)
		local UserGameSettings = UserSettings():GetService("UserGameSettings")
		local ReducedMotion = UserGameSettings.ReducedMotion
		UserGameSettings.ReducedMotion = true
		task.wait()
		InstallHostFunction()
		local CreateResult = CreateFunction(TileInputsFunction())
		ExpectFunction(CreateResult.isReducedMotion(false)).toBe(true)
		UserGameSettings.ReducedMotion = false
		task.wait()
		ExpectFunction(CreateResult.isReducedMotion(false)).toBe(false)
		UserGameSettings.ReducedMotion = ReducedMotion
	end)
	ItFunction("SHOULD watch the hide of a reused tile node whose feedback config changes between games, from its next attach", function()
		-- upvalues: InstallHostFunction (upval), SignalsModule (upval), TileInputsFunction (upval), CreateFunction (upval), ExpectFunction (upval), Parent (upval), UNIVERSEID (upval)
		InstallHostFunction()
		local Signal, Signal2 = SignalsModule.createSignal(true)
		local Signal1, Signal2_1 = SignalsModule.createSignal(TileInputsFunction())
		local CreateResult = CreateFunction(function(p1)
			-- upvalues: Signal1 (copy)
			return Signal1(p1)
		end, { attached = Signal })
		Signal2(false)
		Signal2_1(TileInputsFunction({ isFeedbackEnabled = true, collectionId = "sort-1" }))
		Signal2(true)
		CreateResult.onSelectionGained()
		ExpectFunction(CreateResult.selection(false).isSelected(false)).toBe(true)
		require(Parent.Games.Generated.StateStores.GameTileHiddenStateStore).get("sort-1").setGameHidden(UNIVERSEID, true)
		task.wait()
		ExpectFunction(CreateResult.selection(false).isSelected(false)).toBe(false)
	end)
end)