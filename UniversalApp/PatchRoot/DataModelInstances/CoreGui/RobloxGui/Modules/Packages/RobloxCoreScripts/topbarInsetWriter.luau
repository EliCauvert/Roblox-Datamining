local Parent = script:FindFirstAncestor("RobloxCoreScripts").Parent
local SignalsModule = require(Parent.Signals)
local HasInGameChromeSignalApiModule = require(script.Parent.hasInGameChromeSignalApi)
local TopbarInsetOfModule = require(Parent.RoseChrome.topbarInsetOf)
local RobloxCoreScriptsErrorsModule = require(script.Parent.Generated.RobloxCoreScriptsErrors)

return function(p1, p2)
	-- upvalues: HasInGameChromeSignalApiModule (copy), RobloxCoreScriptsErrorsModule (copy), SignalsModule (copy), TopbarInsetOfModule (copy)
	if HasInGameChromeSignalApiModule() then
		local GuiService = game:GetService("GuiService")
		
		local function set(TopbarInset)
			-- upvalues: GuiService (copy), RobloxCoreScriptsErrorsModule (upval)
			local Success, Result = pcall(function()
				-- upvalues: GuiService (upval), TopbarInset (copy)
				GuiService:SetTopbarInset(TopbarInset)
			end)
			
			if not Success then
				RobloxCoreScriptsErrorsModule.report("setTopbarInset", tostring(Result), { source = "topbarInsetWriter" })
			end
		end
		
		local GuiInset, GuiInset2 = GuiService:GetGuiInset()
		
		local function _(p3)
			-- upvalues: p2 (copy)
			return 58 * p2.getUIScale(p3)
		end
		
		local Effect = SignalsModule.createEffect(function(p3)
			-- upvalues: GuiService (copy), p2 (copy), RobloxCoreScriptsErrorsModule (upval)
			local GuiInset, GuiInset2 = GuiService:GetGuiInset()
			local ScaledUIScale = 58 * p2.getUIScale(p3)
			local Success, Result = pcall(function()
				-- upvalues: GuiService (upval), GuiInset (copy), ScaledUIScale (copy), GuiInset2 (copy)
				GuiService:SetGlobalGuiInset(GuiInset.X, ScaledUIScale, GuiInset2.X, GuiInset2.Y)
			end)
			
			if not Success then
				RobloxCoreScriptsErrorsModule.report("setGlobalGuiInset", tostring(Result), { source = "topbarInsetWriter" })
			end
		end)
		local Effect1 = SignalsModule.createEffect(function(p3)
			-- upvalues: p2 (copy), p1 (copy), TopbarInsetOfModule (upval), set (copy)
			set((TopbarInsetOfModule(p1.keepOutAreas(p3), p2.getViewportSize(p3).X, 58 * p2.getUIScale(p3))))
		end)
		
		return function()
			-- upvalues: Effect1 (copy), Effect (copy), GuiService (copy), GuiInset (copy), GuiInset2 (copy), set (copy)
			Effect1()
			Effect()
			pcall(function()
				-- upvalues: GuiService (upval), GuiInset (upval), GuiInset2 (upval)
				GuiService:SetGlobalGuiInset(GuiInset.X, GuiInset.Y, GuiInset2.X, GuiInset2.Y)
			end)
			set(Rect.new(0, 0, 0, 0))
		end
	else
		return function() end
	end
end