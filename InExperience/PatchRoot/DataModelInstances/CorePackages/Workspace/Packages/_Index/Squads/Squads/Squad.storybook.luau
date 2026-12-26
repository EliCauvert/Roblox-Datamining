-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local ReactModule = require(Parent.React)
local UIBloxModule = require(Parent.UIBlox)
UIBloxModule.init(require(Parent.Dev.RobloxAppUIBloxConfig))
local MockLocaleFunction = require(Parent.Dev.SocialTestHelpers).StoryHelpers.mockLocale
local DependenciesModule = require(Squads.dependencies)
local Cryo = DependenciesModule.Cryo
local Foundation = DependenciesModule.Foundation
local Roact = DependenciesModule.Roact
local AppStyleProvider = UIBloxModule.App.Style.AppStyleProvider
Roact.setGlobalConfig({ propValidation = true, elementTracing = true })
local Config = {
	Default = { themeName = "Light", fontName = "Gotham" },
	Light = { themeName = "Light", fontName = "Gotham" },
	Dark = { themeName = "Dark", fontName = "Gotham" }
}
local Config1 = { language = "en-us" }

local function useCreateOverlay(p1)
	-- upvalues: ReactModule (copy)
	local UseRefResult = ReactModule.useRef(Instance.new("Frame"))
	
	if UseRefResult.current.Parent ~= p1.focus then
		UseRefResult.current.Parent = p1.focus
	end
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy)
		UseRefResult.current.Size = UDim2.fromScale(1, 1)
		UseRefResult.current.BackgroundTransparency = 1
		
		return function()
			-- upvalues: UseRefResult (upval)
			UseRefResult.current:Destroy()
		end
	end, {})
	
	return UseRefResult.current
end

return {
	name = "Squads",
	storyRoot = Squads,
	roact = Roact,
	mapDefinition = function(p1)
		-- upvalues: Cryo (copy), Config1 (copy)
		return Cryo.Dictionary.join(p1, {
			controls = Cryo.Dictionary.join(Config1, p1.controls or {})
		})
	end,
	mapStory = function(p1)
		-- upvalues: useCreateOverlay (copy), Config (copy), Roact (copy), Foundation (copy), AppStyleProvider (copy), MockLocaleFunction (copy)
		return function(p2)
			-- upvalues: useCreateOverlay (upval), Config (upval), Roact (upval), Foundation (upval), AppStyleProvider (upval), MockLocaleFunction (upval), p1 (copy)
			local UseCreateOverlayResult = useCreateOverlay(p2)
			local Setting = p2 and Config[p2.theme] or Config.Default
			
			return Roact.createElement("Frame", {
				BackgroundTransparency = 1,
				AutomaticSize = Enum.AutomaticSize.XY,
				Size = UDim2.new(1, 0, 1, 0)
			}, {
				Roact.createElement(Foundation.FoundationProvider, {
					device = "Desktop",
					colorMode = Setting.themeName,
					overlayGui = UseCreateOverlayResult
				}, {
					Roact.createElement(AppStyleProvider, { style = Setting }, { Child = MockLocaleFunction(p1, p2) })
				})
			})
		end
	end
}