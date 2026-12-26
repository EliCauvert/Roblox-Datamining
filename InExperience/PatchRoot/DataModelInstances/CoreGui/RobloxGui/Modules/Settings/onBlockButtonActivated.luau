-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local ContextActionService = game:GetService("ContextActionService")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local RoactModule = require(CorePackages.Packages.Roact)
local PromiseModule = require(CorePackages.Packages.Promise)
local CoreScriptsRootProvider = require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon).CoreScriptsRootProvider
local BlockingAnalyticsModule = require(script.Parent.Analytics.BlockingAnalytics)
local BlockingModalScreenModule = require(script.Parent.Components.Blocking.BlockingModalScreen)
local BlockingContainer = nil

local function v9() --[[ Line: 19 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: BlockingContainer (ref), RoactModule (copy), ContextActionService (copy)
	if BlockingContainer ~= nil then
		RoactModule.unmount(BlockingContainer)
		BlockingContainer = nil
		ContextActionService:UnbindCoreAction("BlockingModalScreen")
	end
end

return function(Player: Player, p1, Source, p2)
	-- upvalues: PromiseModule (copy), BlockingAnalyticsModule (copy), BlockingContainer (ref), RoactModule (copy), ContextActionService (copy), BlockingModalScreenModule (copy), CoreScriptsRootProvider (copy), RobloxGui (copy), v9 (copy)
	return PromiseModule.new(function(Callback)
		-- upvalues: p1 (copy), BlockingAnalyticsModule (upval), Player (copy), Source (copy), BlockingContainer (upval), RoactModule (upval), ContextActionService (upval), p2 (copy), BlockingModalScreenModule (upval), CoreScriptsRootProvider (upval), RobloxGui (upval), v9 (upval)
		local p3 = p1 or BlockingAnalyticsModule.new()
		p3:action("SettingsHub", "blockUserButtonClick", { blockeeUserId = Player.UserId, source = Source })
		v9()
		local function CloseModal()
			-- upvalues: BlockingContainer (upval), RoactModule (upval), ContextActionService (upval), Callback (copy), p2 (upval), v9 (upval)
			v9()
			Callback()
			
			if p2 and p2.onBlockingModalClose then
				p2.onBlockingModalClose()
			end
		end
		
		BlockingContainer = RoactModule.mount(RoactModule.createElement(CoreScriptsRootProvider, {}, {
			BlockingModalScreen = RoactModule.createElement(BlockingModalScreenModule, {
				player = Player,
				closeModal = CloseModal,
				analytics = p3,
				source = Source,
				onBlockingSuccess = p2 and p2.onBlockingSuccess or nil
			})
		}), RobloxGui, "BlockingContainer")
		ContextActionService:BindCoreAction("BlockingModalScreen", CloseModal, false, Enum.KeyCode.ButtonB, Enum.KeyCode.Escape)
	end)
end