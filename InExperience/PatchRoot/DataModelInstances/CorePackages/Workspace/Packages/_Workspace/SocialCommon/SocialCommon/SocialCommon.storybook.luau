-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local SocialCommon = script:FindFirstAncestor("SocialCommon")
local Parent = SocialCommon.Parent
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.Dev.ReactRoblox)
local RoactRoduxModule = require(Parent.RoactRodux)
local RoduxModule = require(Parent.Rodux)
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local UnitTestHelpersModule = require(Parent.Dev.UnitTestHelpers)
local SocialTestHelpersModule = require(Parent.Dev.SocialTestHelpers)
local FoundationProvider = FoundationModule.FoundationProvider
local LocalizationProvider = LocalizationModule.LocalizationProvider
local LocalizationRoactContext = LocalizationModule.LocalizationRoactContext
local CreateStyleProviderFunction = UnitTestHelpersModule.createStyleProvider
local MockLocaleFunction = SocialTestHelpersModule.StoryHelpers.mockLocale
local NewResult = RoduxModule.Store.new(function(p1)
	return p1
end, { ScreenSize = Vector2.new(390, 844) }, { RoduxModule.thunkMiddleware })

local function withTolerantLocalization(p1)
	-- upvalues: ReactModule (copy), LocalizationRoactContext (copy), LocalizationProvider (copy)
	return function(p2)
		-- upvalues: ReactModule (upval), LocalizationRoactContext (upval), LocalizationProvider (upval), p1 (copy)
		local UseContextResult = ReactModule.useContext(LocalizationRoactContext)
		
		return ReactModule.createElement(LocalizationProvider, {
			localization = ReactModule.useMemo(function()
				-- upvalues: UseContextResult (copy)
				return (setmetatable({
					Format = function(_, p3, p4)
						-- upvalues: UseContextResult (upval)
						local Success, Result = pcall(function()
							-- upvalues: UseContextResult (upval), p3 (copy), p4 (copy)
							return UseContextResult:Format(p3, p4)
						end)
						
						return if Success then Result else `«{p3}»`
					end
				}, { __index = UseContextResult }))
			end, { UseContextResult })
		}, { Story = ReactModule.createElement(p1, p2) })
	end
end

return {
	name = "SocialCommon",
	storyRoots = { SocialCommon },
	roact = ReactModule,
	reactRoblox = ReactRobloxModule,
	mapStory = function(p1)
		-- upvalues: ReactModule (copy), LocalizationRoactContext (copy), LocalizationProvider (copy), FoundationProvider (copy), RoactRoduxModule (copy), NewResult (copy), CreateStyleProviderFunction (copy), MockLocaleFunction (copy)
		local function v18(p2)
			-- upvalues: ReactModule (upval), LocalizationRoactContext (upval), LocalizationProvider (upval), p1 (copy)
			local UseContextResult = ReactModule.useContext(LocalizationRoactContext)
			
			return ReactModule.createElement(LocalizationProvider, {
				localization = ReactModule.useMemo(function()
					-- upvalues: UseContextResult (copy)
					return (setmetatable({
						Format = function(_, p3, p4)
							-- upvalues: UseContextResult (upval)
							local Success, Result = pcall(function()
								-- upvalues: UseContextResult (upval), p3 (copy), p4 (copy)
								return UseContextResult:Format(p3, p4)
							end)
							
							return if Success then Result else `«{p3}»`
						end
					}, { __index = UseContextResult }))
				end, { UseContextResult })
			}, { Story = ReactModule.createElement(p1, p2) })
		end
		
		return function(p2)
			-- upvalues: ReactModule (upval), FoundationProvider (upval), RoactRoduxModule (upval), NewResult (upval), CreateStyleProviderFunction (upval), MockLocaleFunction (upval), v18 (copy)
			return ReactModule.createElement(FoundationProvider, {
				device = "Phone",
				colorMode = if p2 and p2.theme == "Light" then "Light" else "Dark"
			}, {
				Store = ReactModule.createElement(RoactRoduxModule.StoreProvider, { store = NewResult }, {
					Style = CreateStyleProviderFunction({ Localization = MockLocaleFunction(v18, p2) })
				})
			})
		end
	end
}