-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local ConstantsModule = require(Chrome.ChromeShared.Unibar.Constants)
local FlagsModule = require(Chrome.ChromeShared.Flags)
local FoundationModule = require(CorePackages.Packages.Foundation)
local ReactModule = require(CorePackages.Packages.React)
local ChromeUtilsModule = require(Chrome.ChromeShared.Service.ChromeUtils)
local UseMappedSignalFunction = require(CorePackages.Workspace.Packages.Chrome).Hooks.useMappedSignal
local UsePartyIconModule = require(Chrome.Integrations.Party.usePartyIcon)
local MappedSignal = ChromeUtilsModule.MappedSignal
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UnibarStyle = require(CorePackages.Workspace.Packages.Chrome).UnibarStyle
local SubMenuContextModule = require(Chrome.ChromeShared.Unibar.SubMenuContext)
local InExperienceAppChatModalModule = require(CorePackages.Workspace.Packages.AppChat.InExperienceAppChatModal)
local FFlagTokenizeUnibarConstantsWithStyleProvider = FlagsModule.FFlagTokenizeUnibarConstantsWithStyleProvider

return function()
	-- upvalues: UseTokensFunction (copy), FFlagTokenizeUnibarConstantsWithStyleProvider (copy), UnibarStyle (copy), ConstantsModule (copy), MappedSignal (copy), InExperienceAppChatModalModule (copy), UseMappedSignalFunction (copy), UsePartyIconModule (copy), ReactModule (copy), SubMenuContextModule (copy), FoundationModule (copy)
	local UseTokensResult = UseTokensFunction()
	local IconSize = if FFlagTokenizeUnibarConstantsWithStyleProvider then UnibarStyle.use().ICON_SIZE else ConstantsModule.ICON_SIZE
	local UsePartyIconModuleResult = UsePartyIconModule(IconSize, 24, if UseMappedSignalFunction((MappedSignal.new(InExperienceAppChatModalModule.default.visibilitySignal.Event, function(_)
		-- upvalues: InExperienceAppChatModalModule (upval)
		return InExperienceAppChatModalModule:getVisible()
	end))) then "icons/menu/2-person-with-bubble-on" else "icons/menu/2-person-with-bubble")
	local UseContextResult = ReactModule.useContext(SubMenuContextModule)
	
	local function getTransparency(p1)
		-- upvalues: UseContextResult (copy)
		return if UseContextResult then UseContextResult:map(function(A: number): number
			-- upvalues: p1 (copy)
			return p1 + (1 - p1) * (1 - A)
		end) else p1
	end
	
	local CreateElementFunction2 = ReactModule.createElement
	local View = FoundationModule.View
	local Properties = { Size = UDim2.new(0, IconSize, 0, IconSize) }
	local T = {}
	local CreateElementFunction = ReactModule.createElement
	local Image = FoundationModule.Image
	local Data = {
		tag = "anchor-center-center position-center-center radius-circle",
		Size = UsePartyIconModuleResult.size:map(function(XOffset): UDim2
			return UDim2.fromOffset(XOffset, XOffset)
		end)
	}
	local Properties1 = nil
	
	if UsePartyIconModuleResult.image.backgroundColor then
		Properties1 = { Color3 = UsePartyIconModuleResult.image.backgroundColor }
		local MapResult = nil
		
		if UseContextResult then
			local A = 0
			MapResult = UseContextResult:map(function(A1: number): number
				-- upvalues: A (copy)
				return A + (1 - A) * (1 - A1)
			end)
		else
			MapResult = 0
		end
		Properties1.Transparency = MapResult
	else
		Properties1 = UseTokensResult.Color.None
	end
	Data.backgroundStyle = Properties1
	Data.Image = UsePartyIconModuleResult.image.thumbnail
	local Transparency = UseTokensResult.Color.Content.Emphasis.Transparency
	Data.imageStyle = {
		Color3 = UseTokensResult.Color.Content.Emphasis.Color3,
		Transparency = if UseContextResult then UseContextResult:map(function(A1: number): number
			-- upvalues: Transparency (copy)
			return Transparency + (1 - Transparency) * (1 - A1)
		end) else Transparency
	}
	T.Icon = CreateElementFunction(Image, Data)
	local CreateElementFunction1 = ReactModule.createElement
	local View1 = FoundationModule.View
	local Transparency1 = UseTokensResult.Color.System.Success.Transparency
	local Properties2 = {
		Color3 = UseTokensResult.Color.System.Success.Color3,
		Transparency = if UseContextResult then UseContextResult:map(function(A1: number): number
			-- upvalues: Transparency1 (copy)
			return Transparency1 + (1 - Transparency1) * (1 - A1)
		end) else Transparency1
	}
	local Transparency2 = UseTokensResult.Color.Surface.Surface_0.Transparency
	T.Badge = CreateElementFunction1(View1, {
		tag = "anchor-top-right radius-circle size-200 stroke-thicker",
		ZIndex = 2,
		Position = UDim2.new(1, -UseTokensResult.Stroke.Thicker, 0, UseTokensResult.Stroke.Thicker),
		backgroundStyle = Properties2,
		stroke = {
			Color = UseTokensResult.Color.Surface.Surface_0.Color3,
			Transparency = if UseContextResult then UseContextResult:map(function(A1: number): number
				-- upvalues: Transparency2 (copy)
				return Transparency2 + (1 - Transparency2) * (1 - A1)
			end) else Transparency2,
			Thickness = UseTokensResult.Stroke.Thicker
		}
	})
	
	return CreateElementFunction2(View, Properties, T)
end