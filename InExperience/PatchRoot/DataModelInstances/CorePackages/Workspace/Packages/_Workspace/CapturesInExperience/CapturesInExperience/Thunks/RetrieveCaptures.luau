-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Parent = script.Parent.Parent
local CaptureService = game:GetService("CaptureService")
local CapturesRetrievedModule = require(Parent.Actions.CapturesRetrieved)
local ConstantsModule = require(Parent.Constants)
local _ = require(Parent.Types)
local FetchCapturesFromGalleryModule = require(Parent.Utils.fetchCapturesFromGallery)
local FFlagEnableCapturesGalleryRetrievalCoreScriptModule = require(Parent.Flags.FFlagEnableCapturesGalleryRetrievalCoreScript)
local FFlagCaptureServiceRetrieveCapturesSafeguardModule = require(Parent.Flags.FFlagCaptureServiceRetrieveCapturesSafeguard)
local FFlagCapturesFetchUseSharedUtilityModule = require(Parent.Flags.FFlagCapturesFetchUseSharedUtility)

local function getSelectedCapture(State) --[[ Line: 16 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ConstantsModule (copy)
	local SelectedCaptureIndex = State[ConstantsModule.RoduxKey].Carousel.SelectedCaptureIndex
	
	return if SelectedCaptureIndex == nil then nil else State[ConstantsModule.RoduxKey].Captures[SelectedCaptureIndex]
end

return function()
	-- upvalues: ConstantsModule (copy), FFlagCapturesFetchUseSharedUtilityModule (copy), FetchCapturesFromGalleryModule (copy), CapturesRetrievedModule (copy), FFlagEnableCapturesGalleryRetrievalCoreScriptModule (copy), CaptureService (copy), FFlagCaptureServiceRetrieveCapturesSafeguardModule (copy), getSelectedCapture (copy)
	return function(p1)
		-- upvalues: ConstantsModule (upval), FFlagCapturesFetchUseSharedUtilityModule (upval), FetchCapturesFromGalleryModule (upval), CapturesRetrievedModule (upval), FFlagEnableCapturesGalleryRetrievalCoreScriptModule (upval), CaptureService (upval), FFlagCaptureServiceRetrieveCapturesSafeguardModule (upval), getSelectedCapture (upval)
		local State = p1:getState()
		local SelectedCapture = getSelectedCapture(State)
		
		if FFlagCapturesFetchUseSharedUtilityModule then
			p1:dispatch(CapturesRetrievedModule(FetchCapturesFromGalleryModule(), SelectedCapture))
			
			return
		end
		if FFlagEnableCapturesGalleryRetrievalCoreScriptModule then
			local Success, Result = pcall(function()
				-- upvalues: CaptureService (upval)
				local CapturesFromGalleryAsync, CapturesFromGalleryAsync2 = CaptureService:ReadCapturesFromGalleryAsync()
				
				return if CapturesFromGalleryAsync == Enum.ReadCapturesFromGalleryResult.Success then CapturesFromGalleryAsync2 else nil
			end)
			local List = {}
			
			if not Success then
				warn("Failed to retrieve captures from gallery")
				
				return
			end
			for _, Value in ipairs((Result:GetCurrentPage())) do
				table.insert(List, Value)
			end
			p1:dispatch(CapturesRetrievedModule(List, SelectedCapture))
		elseif not FFlagCaptureServiceRetrieveCapturesSafeguardModule then
			p1:dispatch(CapturesRetrievedModule(CaptureService:RetrieveCaptures(), SelectedCapture))
		else
			local Success1, Result1 = pcall(function()
				-- upvalues: CaptureService (upval)
				return CaptureService:RetrieveCaptures()
			end)
			
			if Success1 then
				p1:dispatch(CapturesRetrievedModule(Result1, SelectedCapture))
			else
				warn("Failed to retrieve captures from gallery")
			end
		end
	end
end