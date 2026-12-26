-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.8ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent.Parent
local GetTextSizeOffsetModule = require(Parent1.Utility.getTextSizeOffset)
local Parent2 = Parent1.Parent
local ReactModule = require(Parent2.React)
local RoactModule = require(Parent2.Roact)
local CryoModule = require(Parent2.Cryo)
local FoundationModule = require(Parent2.Foundation)
local FoundationProvider = FoundationModule.FoundationProvider
local UseTokensFunction = FoundationModule.Hooks.useTokens
local Object = require(Parent2.LuauPolyfill).Object
local GetThemeFromNameModule = require(Parent.Themes.getThemeFromName)
local GetFontFromNameModule = require(Parent.Fonts.getFontFromName)
local ConstantsModule = require(Parent.Constants)
local _ = require(script.Parent.StyleTypes)
local TokensModule = require(script.Parent.Tokens)
local StyleContextModule = require(Parent1.Core.Style.StyleContext)
local LoggerModule = require(Parent1.Logger)
local UIBloxConfigModule = require(Parent1.UIBloxConfig)
local GetTokensFunction = TokensModule.getTokens
local GetFoundationTokensFunction = TokensModule.getFoundationTokens
local Mappers = TokensModule.Mappers
local FoundationSurfaceTokensDifferModule = require(script.Parent.foundationSurfaceTokensDiffer)
local Data = {
	dark = FoundationModule.Enums.Theme.Dark,
	light = FoundationModule.Enums.Theme.Light
}
local Data1 = {
	themeName = ConstantsModule.DefaultThemeName,
	fontName = ConstantsModule.DefaultFontName,
	deviceType = ConstantsModule.DefaultDeviceType,
	settings = ConstantsModule.DefaultSettings
}

local function deriveStyle(DeviceType, p1, Scale, p2)
	-- upvalues: GetTokensFunction (copy), GetFoundationTokensFunction (copy), CryoModule (copy), Mappers (copy), GetThemeFromNameModule (copy)
	local HasConfig = p2.Config ~= nil
	local Tokens = GetTokensFunction(DeviceType, p1, Scale)
	local FoundationTokens = GetFoundationTokensFunction(DeviceType, p1)
	local JoinResult = if HasConfig then CryoModule.Dictionary.join(FoundationTokens, p2) else FoundationTokens
	local MapColorTokensToFoundationResult = Mappers.mapColorTokensToFoundation(Tokens, JoinResult)
	
	return {
		tokens = Mappers.addFoundationFlatKeys(MapColorTokensToFoundationResult, if HasConfig then p2 else FoundationTokens),
		theme = Mappers.mapThemeToFoundation(GetThemeFromNameModule(p1), if HasConfig then p2 else FoundationTokens),
		foundationTokens = FoundationTokens
	}
end

local Meta = setmetatable({}, { __mode = "k" })
local T = {}

local function getSharedDerivedStyle(DeviceType, p1, Scale, p2)
	-- upvalues: T (copy), Meta (copy), deriveStyle (copy)
	local T1 = if p2.Config == nil then T else p2
	local Entry = Meta[T1]
	
	if Entry == nil then
		Entry = {}
		Meta[T1] = Entry
	end
	local Text: string = `{p1}|{DeviceType}|{Scale}`
	local Entry1 = Entry[Text]
	
	if Entry1 == nil then
		Entry1 = deriveStyle(DeviceType, p1, Scale, p2)
		Entry[Text] = Entry1
	end
	return Entry1
end

return function(p1)
	-- upvalues: Object (copy), Data1 (copy), ReactModule (copy), UseTokensFunction (copy), UIBloxConfigModule (copy), getSharedDerivedStyle (copy), deriveStyle (copy), GetFontFromNameModule (copy), ConstantsModule (copy), GetTextSizeOffsetModule (copy), StyleContextModule (copy), FoundationSurfaceTokensDifferModule (copy), RoactModule (copy), LoggerModule (copy), FoundationProvider (copy), Data (copy)
	local AssignResult = Object.assign({}, Data1, p1.style)
	local UseStateResult, UseStateResult2 = ReactModule.useState(AssignResult.themeName)
	local Scale = AssignResult.settings and AssignResult.settings.scale
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(0)
	local UseTokensResult = UseTokensFunction()
	local HasConfig = UseTokensResult.Config ~= nil
	local SharedDerivedStyle = if UIBloxConfigModule.shareDerivedStyleTokens then getSharedDerivedStyle(AssignResult.deviceType, UseStateResult, Scale, UseTokensResult) else deriveStyle(AssignResult.deviceType, UseStateResult, Scale, UseTokensResult)
	local FoundationTokens = SharedDerivedStyle.foundationTokens
	local Tokens = SharedDerivedStyle.tokens
	local Style = {
		Font = GetFontFromNameModule(AssignResult.fontName, Tokens),
		Theme = SharedDerivedStyle.theme,
		Tokens = Tokens,
		Settings = if AssignResult.settings then {
			PreferredTransparency = AssignResult.settings.preferredTransparency,
			ReducedMotion = AssignResult.settings.reducedMotion,
			PreferredTextSize = AssignResult.settings.preferredTextSize,
			Scale = AssignResult.settings.scale
		} else ConstantsModule.DefaultSettings
	}
	local UseRefResult = ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), UseStateResult2 (copy), AssignResult (copy)
		UseRefResult.current = true
		UseStateResult2(AssignResult.themeName)
		
		return function()
			-- upvalues: UseRefResult (upval)
			UseRefResult.current = false
		end
	end, { UseRefResult, AssignResult.themeName, UseStateResult2 })
	ReactModule.useEffect(function()
		-- upvalues: GetTextSizeOffsetModule (upval), Tokens (copy), UseStateResult2_1 (copy)
		local TextSizeOffsetModule, TextSizeOffsetModule2 = GetTextSizeOffsetModule(Tokens.Typography.BodyLarge.Font)
		
		if TextSizeOffsetModule then
			UseStateResult2_1(TextSizeOffsetModule2)
		end
	end, { AssignResult.settings.preferredTextSize })
	local Element = ReactModule.createElement(StyleContextModule.Provider, {
		value = {
			style = Style,
			updateTheme = ReactModule.useCallback(function(_, p2)
				-- upvalues: UseRefResult (copy), UseStateResult2 (copy)
				if UseRefResult.current then
					UseStateResult2(p2)
				end
			end, { UseRefResult, UseStateResult2 }),
			derivedValues = { textSizeOffset = UseStateResult1 },
			styleMetadata = {
				ThemeName = ReactModule.useMemo(function()
					-- upvalues: UseStateResult (copy), ConstantsModule (upval)
					return if UseStateResult:lower() == ConstantsModule.ThemeName.Dark:lower() then ConstantsModule.ThemeName.Dark elseif UseStateResult:lower() == ConstantsModule.ThemeName.Light:lower() then ConstantsModule.ThemeName.Light else ConstantsModule.DefaultThemeName
				end, { UseStateResult }),
				HasSurfaceOverrides = if HasConfig then FoundationSurfaceTokensDifferModule(FoundationTokens, UseTokensResult) else false
			}
		}
	}, RoactModule.oneChild(p1.children))
	
	if HasConfig then
		return Element
	end
	if _G.ENVIRONMENT ~= "PRODUCTION" and (_G.ENVIRONMENT == "DEVELOPMENT" or _G.__DEV__) then
		local Parent = script.Parent.Parent.Parent
		local Packages = Parent:FindFirstAncestor("Packages") or Parent:FindFirstAncestor("CorePackages")
		
		if not (if Packages and Packages:FindFirstChild("Dev") and Packages.Dev:FindFirstChild("JestGlobals") then pcall(require, Packages.Dev.JestGlobals) else false) then
			LoggerModule:warning(debug.traceback("FoundationProvider not found. Please ensure that the FoundationProvider is present in the component tree."))
		end
	end
	return ReactModule.createElement(FoundationProvider, {
		theme = Data[UseStateResult:lower()],
		device = AssignResult.deviceType,
		preferences = AssignResult.settings
	}, Element)
end