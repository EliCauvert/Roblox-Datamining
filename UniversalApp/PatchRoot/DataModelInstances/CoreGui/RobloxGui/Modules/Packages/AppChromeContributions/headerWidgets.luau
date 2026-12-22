local Parent = script:FindFirstAncestor("AppChromeContributions").Parent
local WholePixelsModule = require(Parent.LayoutCore.wholePixels)
local BrandLogoModule = require(Parent.AppTheme.brandLogo)
local AppChromeContributionsErrorsModule = require(script.Parent.Generated.AppChromeContributionsErrors)
local GetStoreModule = require(Parent.DesignTokens.getStore)
local HeaderFormsModule = require(script.Parent.Generated.HeaderForms)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local AppChromeContributions = require(Parent.Host.createLogger)("AppChromeContributions")

local function _(p1)
	-- upvalues: AppChromeContributions (copy), AppChromeContributionsErrorsModule (copy)
	AppChromeContributions.warning(p1)
	AppChromeContributionsErrorsModule.report("unknownWidget", p1, nil)
end

return {
	create = function(p1)
		-- upvalues: GetStoreModule (copy), WholePixelsModule (copy), HeaderFormsModule (copy), Parent (copy), GetRuntimeHostFunction (copy), AppChromeContributions (copy), AppChromeContributionsErrorsModule (copy), BrandLogoModule (copy)
		local StoreModule = GetStoreModule()
		local Display = p1.display
		
		local function tokensOf(p2)
			-- upvalues: StoreModule (copy)
			return StoreModule.getTokens(p2)
		end
		
		local function _(Rank, p2)
			-- upvalues: WholePixelsModule (upval), StoreModule (copy)
			return {
				name = "icon",
				slot = "trailing",
				min = WholePixelsModule(StoreModule.getTokens(p2).Size.Size_1000),
				rank = Rank
			}
		end
		
		return {
			formsOf = function(p2, Tokens)
				-- upvalues: HeaderFormsModule (upval), StoreModule (copy), WholePixelsModule (upval), Display (copy), Parent (upval), GetRuntimeHostFunction (upval), tokensOf (copy), AppChromeContributions (upval), AppChromeContributionsErrorsModule (upval)
				if p2 == "search" then
					return HeaderFormsModule.formsOf(p2, StoreModule.getTokens(Tokens), function()
						-- upvalues: Tokens (copy), WholePixelsModule (upval), StoreModule (upval)
						return ({
							name = "icon",
							slot = "trailing",
							rank = nil,
							min = WholePixelsModule(StoreModule.getTokens(Tokens).Size.Size_1000)
						}).min
					end)
				elseif p2 == "userInfo" then
					Display.getTextSizeOffset(Tokens)
					
					return require(Parent.UserInfoHeaderWidget.badgeForms)(GetRuntimeHostFunction().identity.localUser(Tokens), tokensOf(Tokens))
				elseif p2 == "splitPane" then
					local Tokens1 = StoreModule.getTokens(Tokens)
					
					return {
						{
							name = "button",
							slot = "trailing",
							min = WholePixelsModule(Tokens1.Padding.XSmall) + WholePixelsModule(Tokens1.Stroke.Standard) + WholePixelsModule(Tokens1.Size.Size_1000)
						}
					}
				elseif p2 == "notifications" or p2 == "buyRobux" then
					return {
						{
							name = "icon",
							slot = "trailing",
							rank = nil,
							min = WholePixelsModule(StoreModule.getTokens(Tokens).Size.Size_1000)
						}
					}
				else
					local Message: string = `unknown header action {p2}`
					AppChromeContributions.warning(Message)
					AppChromeContributionsErrorsModule.report("unknownWidget", Message, nil)
					
					return { { name = "icon", slot = "trailing", min = 0 } }
				end
			end,
			titleWidgetWidth = function(p2, p3)
				-- upvalues: AppChromeContributions (upval), AppChromeContributionsErrorsModule (upval), BrandLogoModule (upval), tokensOf (copy)
				if p2 == "robloxLogo" then
					return BrandLogoModule(tokensOf(p3)).size.X
				else
					local Message: string = `unknown header title widget {p2}`
					AppChromeContributions.warning(Message)
					AppChromeContributionsErrorsModule.report("unknownWidget", Message, nil)
					
					return 0
				end
			end
		}
	end
}