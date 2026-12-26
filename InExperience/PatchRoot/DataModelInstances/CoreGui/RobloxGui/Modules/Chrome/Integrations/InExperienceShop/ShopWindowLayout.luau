-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local Chrome = script:FindFirstAncestor("Chrome")
local GuiService = game:GetService("GuiService")
local ServiceModule = require(Chrome.Service)
local ViewportUtilModule = require(Chrome.ChromeShared.Service.ViewportUtil)
local ConstantsModule = require(Chrome.ChromeShared.Unibar.Constants)
local FFlagCenterInExperienceShopWindowModule = require(game:GetService("CorePackages").Workspace.Packages.InExperienceShop.FFlagCenterInExperienceShopWindow)
local FFlagLogFreeTrialDotAndMenuItemClickModule = require(Chrome.Flags.FFlagLogFreeTrialDotAndMenuItemClick)
local Flag = false

local function getCenteredShopWindowPosition(): UDim2
	-- upvalues: ViewportUtilModule (copy), GuiService (copy)
	local GetResult = ViewportUtilModule.screenSize:get()
	local Y = GuiService.TopbarInset.Max.Y
	local YDelta = GetResult.Y - Y
	local IsXBelow: boolean = GetResult.X < 844 or YDelta < 754
	
	return UDim2.fromOffset((GetResult.X - (if IsXBelow then GetResult.X else math.min(844, GetResult.X))) / 2, Y + (YDelta - (if IsXBelow then YDelta else math.min(754, YDelta))) / 2)
end

local function applyInitialWindowPositionIfNeeded()
	-- upvalues: FFlagCenterInExperienceShopWindowModule (copy), Flag (ref), ServiceModule (copy), ConstantsModule (copy), getCenteredShopWindowPosition (copy)
	if FFlagCenterInExperienceShopWindowModule and not Flag then
		ServiceModule:updateWindowPosition(ConstantsModule.IN_EXPERIENCE_SHOP_ID, getCenteredShopWindowPosition())
		Flag = true
	end
end

return {
	MAX_WINDOW_WIDTH = 844,
	MAX_WINDOW_HEIGHT = 754,
	getCenteredShopWindowPosition = getCenteredShopWindowPosition,
	getStartingWindowPosition = function()
		-- upvalues: FFlagCenterInExperienceShopWindowModule (copy), getCenteredShopWindowPosition (copy)
		if FFlagCenterInExperienceShopWindowModule then
			return getCenteredShopWindowPosition()
		else
			return nil
		end
	end,
	toggleInExperienceShopWindow = function()
		-- upvalues: ServiceModule (copy), ConstantsModule (copy), FFlagCenterInExperienceShopWindowModule (copy), Flag (ref), getCenteredShopWindowPosition (copy)
		if not ServiceModule:isWindowOpen(ConstantsModule.IN_EXPERIENCE_SHOP_ID) and FFlagCenterInExperienceShopWindowModule and not Flag then
			ServiceModule:updateWindowPosition(ConstantsModule.IN_EXPERIENCE_SHOP_ID, getCenteredShopWindowPosition())
			Flag = true
		end
		ServiceModule:toggleWindow(ConstantsModule.IN_EXPERIENCE_SHOP_ID)
	end,
	openInExperienceShopWindow = function()
		-- upvalues: ConstantsModule (copy), ServiceModule (copy), FFlagLogFreeTrialDotAndMenuItemClickModule (copy), FFlagCenterInExperienceShopWindowModule (copy), Flag (ref), getCenteredShopWindowPosition (copy)
		local InExperienceShopId = ConstantsModule.IN_EXPERIENCE_SHOP_ID
		
		if ServiceModule:isWindowOpen(InExperienceShopId) then return end
		if ServiceModule:isIntegrationValid(InExperienceShopId) then
			if FFlagLogFreeTrialDotAndMenuItemClickModule then
				require(script.Parent.trialIndicatorShopOpen).beginOutsideTrialIndicator()
			end
			ServiceModule:activate(InExperienceShopId)
			
			if FFlagLogFreeTrialDotAndMenuItemClickModule then
				require(script.Parent.trialIndicatorShopOpen).finishOutsideTrialIndicator()
			end
		else
			if not ServiceModule:isWindowOpen(ConstantsModule.IN_EXPERIENCE_SHOP_ID) and FFlagCenterInExperienceShopWindowModule and not Flag then
				ServiceModule:updateWindowPosition(ConstantsModule.IN_EXPERIENCE_SHOP_ID, getCenteredShopWindowPosition())
				Flag = true
			end
			ServiceModule:toggleWindow(ConstantsModule.IN_EXPERIENCE_SHOP_ID)
		end
	end
}