-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.4ms ]]

local VRService = game:GetService("VRService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local ExpChatSharedModule = require(ExpChat.Parent.ExpChatShared)
local ConfigModule = require(ExpChat.Config)
local ChatLayoutOffsetsChangedModule = require(ExpChat.Actions.ChatLayoutOffsetsChanged)
local FIntExpChatRightShiftUnibarOffsetModule = require(ExpChat.Flags.FIntExpChatRightShiftUnibarOffset)
local FIntExpChatRightShiftRobloxIconOffsetModule = require(ExpChat.Flags.FIntExpChatRightShiftRobloxIconOffset)
local Flags = ExpChat.Flags
local FFlagExpChatWindowLayoutRulesModule = require(Flags.FFlagExpChatWindowLayoutRules)
local FFlagExpChatPortraitWidth60IxpEnabledModule = require(Flags.FFlagExpChatPortraitWidth60IxpEnabled)
local FFlagExpChatPortraitWidth92IxpEnabledModule = require(Flags.FFlagExpChatPortraitWidth92IxpEnabled)
local FFlagExpChatPortraitWidthLogExposureModule = require(Flags.FFlagExpChatPortraitWidthLogExposure)
local FFlagExpChatRightShiftRobloxIconIxpEnabledModule = require(Flags.FFlagExpChatRightShiftRobloxIconIxpEnabled)
local FFlagExpChatRightShiftUnibarIxpEnabledModule = require(Flags.FFlagExpChatRightShiftUnibarIxpEnabled)
local FFlagExpChatRightShiftLogExposureModule = require(Flags.FFlagExpChatRightShiftLogExposure)
local LogChatWindowLayoutExposureModule = require(script.Parent.logChatWindowLayoutExposure)

local function isMobilePlatform(Platform): boolean
	-- upvalues: VRService (copy)
	return (Platform == Enum.Platform.IOS or Platform == Enum.Platform.Android) and not VRService.VREnabled
end

local Developer = {
	WidthScale = 1,
	HeightScale = 1,
	HorizontalAlignment = Enum.HorizontalAlignment.Left,
	VerticalAlignment = Enum.VerticalAlignment.Top
}
local Match = {
	orientation = "Portrait",
	displaySize = Enum.DisplaySize.Small,
	platform = isMobilePlatform,
	developer = Developer
}
local Match1 = {
	orientation = "Landscape",
	displaySize = Enum.DisplaySize.Small,
	platform = isMobilePlatform,
	developer = Developer
}
local ExpChatPortraitWidthIxpLayer = game:DefineFastString("ExpChatPortraitWidthIxpLayer", "User.Communication.ChatOpenedInPortrait.HasChatAccess.UserId")
local ExpChatRightShiftIxpLayer = game:DefineFastString("ExpChatRightShiftIxpLayer", "User.Communication.ChatOpenedInLandscape.HasChatAccess.UserId")

local function logPortraitWidthExposure()
	-- upvalues: FFlagExpChatWindowLayoutRulesModule (copy), FFlagExpChatPortraitWidthLogExposureModule (copy), LogChatWindowLayoutExposureModule (copy), ExpChatPortraitWidthIxpLayer (copy)
	if FFlagExpChatWindowLayoutRulesModule and FFlagExpChatPortraitWidthLogExposureModule then
		LogChatWindowLayoutExposureModule(ExpChatPortraitWidthIxpLayer)
	end
end

local function logRightShiftExposure()
	-- upvalues: FFlagExpChatWindowLayoutRulesModule (copy), FFlagExpChatRightShiftLogExposureModule (copy), LogChatWindowLayoutExposureModule (copy), ExpChatRightShiftIxpLayer (copy)
	if FFlagExpChatWindowLayoutRulesModule and FFlagExpChatRightShiftLogExposureModule then
		LogChatWindowLayoutExposureModule(ExpChatRightShiftIxpLayer)
	end
end

return {
	{
		name = "PortraitWidth92",
		match = Match,
		logExposure = logPortraitWidthExposure,
		isActive = function()
			-- upvalues: FFlagExpChatWindowLayoutRulesModule (copy), FFlagExpChatPortraitWidth92IxpEnabledModule (copy)
			return FFlagExpChatWindowLayoutRulesModule and FFlagExpChatPortraitWidth92IxpEnabledModule
		end,
		applyLayout = function(p1)
			-- upvalues: ConfigModule (copy), ExpChatSharedModule (copy), ChatLayoutOffsetsChangedModule (copy)
			ConfigModule.ChatWindowSize = UDim2.fromScale(0.92, ConfigModule.ChatWindowSize.Y.Scale)
			local FlooredX = math.floor(p1.viewportSizeInPoints.X * 0.07999999999999996 / 2)
			local Store = ExpChatSharedModule.context.store
			
			if Store then
				Store:dispatch(ChatLayoutOffsetsChangedModule({ HorizontalOffset = FlooredX }))
			end
		end
	},
	{
		name = "PortraitWidth60",
		match = Match,
		logExposure = logPortraitWidthExposure,
		isActive = function()
			-- upvalues: FFlagExpChatWindowLayoutRulesModule (copy), FFlagExpChatPortraitWidth60IxpEnabledModule (copy)
			return FFlagExpChatWindowLayoutRulesModule and FFlagExpChatPortraitWidth60IxpEnabledModule
		end,
		applyLayout = function()
			-- upvalues: ConfigModule (copy)
			ConfigModule.ChatWindowSize = UDim2.fromScale(0.6, ConfigModule.ChatWindowSize.Y.Scale)
		end
	},
	{
		name = "PortraitWidthControl",
		match = Match,
		logExposure = logPortraitWidthExposure,
		isActive = function()
			-- upvalues: FFlagExpChatWindowLayoutRulesModule (copy), FFlagExpChatPortraitWidthLogExposureModule (copy)
			return FFlagExpChatWindowLayoutRulesModule and FFlagExpChatPortraitWidthLogExposureModule
		end,
		applyLayout = function() end
	},
	{
		name = "RightShiftUnibar",
		match = Match1,
		logExposure = logRightShiftExposure,
		isActive = function()
			-- upvalues: FFlagExpChatWindowLayoutRulesModule (copy), FFlagExpChatRightShiftUnibarIxpEnabledModule (copy)
			return FFlagExpChatWindowLayoutRulesModule and FFlagExpChatRightShiftUnibarIxpEnabledModule
		end,
		applyLayout = function()
			-- upvalues: ExpChatSharedModule (copy), ChatLayoutOffsetsChangedModule (copy), FIntExpChatRightShiftUnibarOffsetModule (copy)
			local Store = ExpChatSharedModule.context.store
			
			if Store then
				Store:dispatch(ChatLayoutOffsetsChangedModule({
					HorizontalOffset = FIntExpChatRightShiftUnibarOffsetModule
				}))
			end
		end
	},
	{
		name = "RightShiftRobloxIcon",
		match = Match1,
		logExposure = logRightShiftExposure,
		isActive = function()
			-- upvalues: FFlagExpChatWindowLayoutRulesModule (copy), FFlagExpChatRightShiftRobloxIconIxpEnabledModule (copy)
			return FFlagExpChatWindowLayoutRulesModule and FFlagExpChatRightShiftRobloxIconIxpEnabledModule
		end,
		applyLayout = function()
			-- upvalues: ExpChatSharedModule (copy), ChatLayoutOffsetsChangedModule (copy), FIntExpChatRightShiftRobloxIconOffsetModule (copy)
			local Store = ExpChatSharedModule.context.store
			
			if Store then
				Store:dispatch(ChatLayoutOffsetsChangedModule({
					HorizontalOffset = FIntExpChatRightShiftRobloxIconOffsetModule
				}))
			end
		end
	},
	{
		name = "RightShiftControl",
		match = Match1,
		logExposure = logRightShiftExposure,
		isActive = function()
			-- upvalues: FFlagExpChatWindowLayoutRulesModule (copy), FFlagExpChatRightShiftLogExposureModule (copy)
			return FFlagExpChatWindowLayoutRulesModule and FFlagExpChatRightShiftLogExposureModule
		end,
		applyLayout = function() end
	}
}