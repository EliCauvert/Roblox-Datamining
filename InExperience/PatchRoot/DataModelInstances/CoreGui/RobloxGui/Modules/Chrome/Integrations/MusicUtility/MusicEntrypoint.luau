-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local ChromeModule = require(CorePackages.Workspace.Packages.Chrome)
local FFlagKeepSideSheetOpenBesideMenu = require(CorePackages.Workspace.Packages.SharedFlags).FFlagKeepSideSheetOpenBesideMenu
local SideSheetOpenBehavior = ChromeModule.Enums.SideSheetOpenBehavior
local SideSheetPlacement = ChromeModule.Enums.SideSheetPlacement
local FoundationModule = require(CorePackages.Packages.Foundation)
local ReactModule = require(CorePackages.Packages.React)
local SongbirdModule = require(CorePackages.Workspace.Packages.Songbird)
local ServiceModule = require(Chrome.Service)
local ConstantsModule = require(Chrome.Integrations.MusicUtility.Constants)
local CommonIconModule = require(Chrome.Integrations.CommonIcon)
local WindowSizeSignalModule = require(Chrome.ChromeShared.Service.WindowSizeSignal)
local ResponsiveModule = require(CorePackages.Workspace.Packages.Responsive)
local SignalsModule = require(CorePackages.Packages.Signals)
local SignalsReactModule = require(CorePackages.Packages.SignalsReact)
local MappedSignal = require(Chrome.ChromeShared.Service.ChromeUtils).MappedSignal
local MusicWindowMaxSize = ConstantsModule.MUSIC_WINDOW_MAX_SIZE
local UseSignalStateFunction = SignalsReactModule.useSignalState
local NewWindowSizeSignal = WindowSizeSignalModule.new(MusicWindowMaxSize.X, MusicWindowMaxSize.Y)
local NewMappedSignal = MappedSignal.new(ServiceModule:onIntegrationStatusChanged(), function()
	-- upvalues: ServiceModule (copy)
	return ServiceModule:isWindowOpen("music_entrypoint")
end)
local Signal, Signal2 = SignalsModule.createSignal(false)

local function focusMusicWindow()
	-- upvalues: GuiService (copy), Signal2 (copy)
	GuiService:SetMenuIsOpen(true, "music_entrypoint")
	Signal2(true)
end

local function unfocusMusicWindow() --[[ Line: 42 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Signal2 (copy), GuiService (copy)
	Signal2(false)
	GuiService:SetMenuIsOpen(false, "music_entrypoint")
end

return ServiceModule:register({
	id = "music_entrypoint",
	draggable = true,
	cachePosition = true,
	label = "CoreScripts.TopBar.Music",
	initialAvailability = ServiceModule.AvailabilitySignal.Available,
	sideSheetPlacement = SideSheetPlacement.BelowFold,
	sideSheetOpenBehavior = if FFlagKeepSideSheetOpenBesideMenu then SideSheetOpenBehavior.CloseSheet else nil,
	windowSize = NewWindowSizeSignal,
	activated = function()
		-- upvalues: ResponsiveModule (copy), ChromeModule (copy), focusMusicWindow (copy), NewMappedSignal (copy), ServiceModule (copy)
		if ResponsiveModule.GetInputModeStore(false).getLastInputType(false) == ResponsiveModule.Input.Directional then
			ChromeModule.FocusUtils.FocusOffChrome(focusMusicWindow)
			
			if not NewMappedSignal:get() then
				ServiceModule:toggleWindow("music_entrypoint")
			end
		else
			ServiceModule:toggleWindow("music_entrypoint")
		end
	end,
	isActivated = NewMappedSignal,
	components = {
		Icon = function(_)
			-- upvalues: CommonIconModule (copy), NewMappedSignal (copy)
			return CommonIconModule("icons/common/music", "icons/common/musicFilled_medium", NewMappedSignal)
		end,
		Window = function()
			-- upvalues: UseSignalStateFunction (copy), Signal (copy), ReactModule (copy), FoundationModule (copy), NewWindowSizeSignal (copy), SongbirdModule (copy), Signal2 (copy), GuiService (copy), ServiceModule (copy), unfocusMusicWindow (copy)
			return ReactModule.createElement(FoundationModule.View, {
				tag = "auto-xy",
				onAbsoluteSizeChanged = function(Frame: Frame)
					-- upvalues: NewWindowSizeSignal (upval)
					NewWindowSizeSignal:requestSize(Frame.AbsoluteSize.X, Frame.AbsoluteSize.Y)
				end
			}, {
				ChromeWindowWrapper = ReactModule.createElement(SongbirdModule.ChromeWindowWrapper, {
					isFocused = UseSignalStateFunction(Signal),
					onClose = function()
						-- upvalues: Signal2 (upval), GuiService (upval), ServiceModule (upval), unfocusMusicWindow (upval)
						unfocusMusicWindow()
						ServiceModule:toggleWindow("music_entrypoint")
					end,
					onUnfocus = unfocusMusicWindow
				})
			})
		end
	}
})