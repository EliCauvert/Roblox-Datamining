-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.4ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local CreatorAgentChatModule = require(Parent.DataHydration.CreatorAgentChat)
local GamePassConfigModule = require(Parent.DataHydration.GamePassConfig)
local PromiseModule = require(Parent.Promise)
local FFlagBuildExperienceManageMonetizationTool = require(Parent.SharedFlags).FFlagBuildExperienceManageMonetizationTool
local FFlagBuildExperienceGamePassRemoveFromInventory = require(Parent.SharedFlags).FFlagBuildExperienceGamePassRemoveFromInventory
local _ = require(script.Parent.chatTypes)
local _ = require(script.Parent.localToolOverlay)
local CreateManageGamePassStoreModule = require(script.Parent.createManageGamePassStore)
local CreateMonetizationToolControllerModule = require(script.Parent.createMonetizationToolController)
local ToolControllerUtilsModule = require(script.Parent.toolControllerUtils)
local v1 = nil

local function getStore() --[[ Line: 27 | Recovered 6 calls inlined by the compiler ]]
	-- upvalues: v1 (ref), CreateManageGamePassStoreModule (copy)
	if v1 == nil then
		v1 = CreateManageGamePassStoreModule()
	end
	return v1
end

local Data = {
	itemKind = "gamePass",
	resultKey = "gamePass",
	tool = if FFlagBuildExperienceManageMonetizationTool then CreatorAgentChatModule.StudioManageMonetizationTool.forKind("gamePass") else CreatorAgentChatModule.StudioManageGamePassTool,
	list = function(p1)
		-- upvalues: v1 (ref), CreateManageGamePassStoreModule (copy), GamePassConfigModule (copy), PromiseModule (copy), getStore (copy)
		return getStore().list(p1):andThen(function(Result)
			return {
				count = #Result.gamePasses,
				gamePasses = Result.gamePasses,
				nextPageToken = Result.nextPageToken,
				truncated = Result.isIncomplete == true
			}
		end, function(p2)
			-- upvalues: GamePassConfigModule (upval), PromiseModule (upval)
			if typeof(p2) == "table" and p2.code == GamePassConfigModule.INCOMPLETE_LIST_CODE then
				return {
					truncated = true,
					count = #p2.gamePasses,
					gamePasses = p2.gamePasses,
					nextPageToken = p2.nextPageToken,
					truncatedReason = p2.message
				}
			else
				return PromiseModule.reject(p2)
			end
		end)
	end,
	mutate = function(p1, p2)
		-- upvalues: ToolControllerUtilsModule (copy), v1 (ref), CreateManageGamePassStoreModule (copy), FFlagBuildExperienceGamePassRemoveFromInventory (copy), PromiseModule (copy), getStore (copy)
		if p2.action == "create" then
			return ToolControllerUtilsModule.withGeneratedImage(p2.imageAssetId, "The pass image could not be loaded. No game pass was created.", function(ImageFile)
				-- upvalues: v1 (upval), CreateManageGamePassStoreModule (upval), p1 (copy), p2 (copy), getStore (upval)
				return getStore().create(p1, {
					isForSale = false,
					name = p2.name,
					description = p2.description,
					priceInRobux = p2.priceInRobux,
					imageFile = ImageFile
				})
			end)
		end
		if p2.action == "update" then
			return ToolControllerUtilsModule.withGeneratedImage(p2.imageAssetId, "The pass image could not be loaded. No changes were made.", function(ImageFile)
				-- upvalues: v1 (upval), CreateManageGamePassStoreModule (upval), p1 (copy), p2 (copy), getStore (upval)
				return getStore().update(p1, p2.gamePassId, {
					name = p2.name,
					description = p2.description,
					priceInRobux = p2.priceInRobux,
					imageFile = ImageFile
				})
			end)
		end
		if p2.action == "activate" then
			return getStore().activate(p1, p2.gamePassId)
		elseif p2.action == "deactivate" then
			return getStore().deactivate(p1, p2.gamePassId)
		else
			if not FFlagBuildExperienceGamePassRemoveFromInventory or p2.action ~= "removeFromInventory" then
				return PromiseModule.reject({
					errorMessage = ("Unsupported action '%s'."):format((tostring(p2.action)))
				})
			end
			return getStore().removeFromInventory(p1, p2.gamePassId)
		end
	end,
	itemIdOf = function(p1)
		return if p1.gamePassId == nil then nil else tostring(p1.gamePassId)
	end,
	cardFields = function(p1)
		return { imageAssetId = p1.imageAssetId }
	end
}

return function(p1, p2, p3, p4)
	-- upvalues: CreateMonetizationToolControllerModule (copy), Data (copy)
	return CreateMonetizationToolControllerModule(Data, p1, p2, p3, p4)
end