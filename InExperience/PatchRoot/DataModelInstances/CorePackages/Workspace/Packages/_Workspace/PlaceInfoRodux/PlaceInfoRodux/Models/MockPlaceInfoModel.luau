-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local GenerateStringIdFunction = require(script:FindFirstAncestor("PlaceInfoRodux").Parent.AppCommonLib).GenerateStringId
local PlaceInfoModelModule = require(script.Parent.PlaceInfoModel)
local Module = {
	mock = function()
		-- upvalues: PlaceInfoModelModule (copy), GenerateStringIdFunction (copy)
		local NewPlaceInfoModel = PlaceInfoModelModule.new()
		NewPlaceInfoModel.builder = "builder"
		NewPlaceInfoModel.builderId = GenerateStringIdFunction()
		NewPlaceInfoModel.description = "description"
		NewPlaceInfoModel.imageToken = GenerateStringIdFunction()
		NewPlaceInfoModel.isPlayable = true
		NewPlaceInfoModel.name = "name"
		NewPlaceInfoModel.placeId = GenerateStringIdFunction()
		NewPlaceInfoModel.price = 0
		NewPlaceInfoModel.reasonProhibited = nil
		NewPlaceInfoModel.universeId = GenerateStringIdFunction()
		NewPlaceInfoModel.universeRootPlaceId = GenerateStringIdFunction()
		NewPlaceInfoModel.url = "url"
		
		return NewPlaceInfoModel
	end
}
setmetatable(Module, { __index = PlaceInfoModelModule })

return Module