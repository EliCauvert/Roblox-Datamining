-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local CryoModule = require(Parent1.Cryo)
local RoduxModule = require(Parent1.Rodux)
local CapturesRetrievedModule = require(Parent.Actions.CapturesRetrieved)
local CaptureTypeModule = require(Parent.Enums.CaptureType)
local CarouselClosedModule = require(Parent.Actions.CarouselClosed)
local CarouselIndexSelectedModule = require(Parent.Actions.CarouselIndexSelected)
local CarouselOpenedModule = require(Parent.Actions.CarouselOpened)
local DeleteWarningModalClosedModule = require(Parent.Actions.DeleteWarningModalClosed)
local DeleteWarningModalOpenedModule = require(Parent.Actions.DeleteWarningModalOpened)
local _ = require(Parent.Types)
local FFlagUseRbxstorageInGalleryModule = require(Parent.Flags.FFlagUseRbxstorageInGallery)
local FFlagEnableCapturesGalleryRetrievalCoreScriptModule = require(Parent.Flags.FFlagEnableCapturesGalleryRetrievalCoreScript)

local function findNewSelectedCaptureIndex(Captures, SelectedCaptureIndex, SelectedCapture)
	-- upvalues: FFlagUseRbxstorageInGalleryModule (copy), FFlagEnableCapturesGalleryRetrievalCoreScriptModule (copy), CryoModule (copy), CaptureTypeModule (copy)
	if FFlagUseRbxstorageInGalleryModule or Captures[SelectedCaptureIndex] == nil or Captures[SelectedCaptureIndex].filePath ~= SelectedCapture.filePath or FFlagEnableCapturesGalleryRetrievalCoreScriptModule then
		return CryoModule.List.findWhere(Captures, function(p1): boolean
			-- upvalues: FFlagEnableCapturesGalleryRetrievalCoreScriptModule (upval), SelectedCapture (copy), FFlagUseRbxstorageInGalleryModule (upval), CaptureTypeModule (upval)
			return if FFlagEnableCapturesGalleryRetrievalCoreScriptModule then tostring(p1.CaptureTime.UnixTimestampMillis) == tostring(SelectedCapture.CaptureTime.UnixTimestampMillis) elseif FFlagUseRbxstorageInGalleryModule and p1.type == CaptureTypeModule.Video and SelectedCapture.type == CaptureTypeModule.Video then p1.thumbnailKey == SelectedCapture.thumbnailKey elseif FFlagUseRbxstorageInGalleryModule and p1.type == CaptureTypeModule.Screenshot and SelectedCapture.type == CaptureTypeModule.Screenshot then p1.filePath == SelectedCapture.filePath else not FFlagUseRbxstorageInGalleryModule and p1.filePath == SelectedCapture.filePath
		end)
	else
		return SelectedCaptureIndex
	end
end

return RoduxModule.createReducer({
	IsOpen = false,
	IsDeleteWarningModalOpen = false,
	SelectedCaptureIndex = 0
}, {
	[CapturesRetrievedModule.name] = function(p1, p2)
		-- upvalues: CryoModule (copy), findNewSelectedCaptureIndex (copy)
		if p1.IsOpen == false then
			return p1
		elseif #p2.captures == 0 then
			return CryoModule.Dictionary.join(p1, { IsOpen = false, SelectedCaptureIndex = 0 })
		elseif p2.selectedCapture == nil then
			return CryoModule.Dictionary.join(p1, {
				SelectedCaptureIndex = math.min(p1.SelectedCaptureIndex, #p2.captures)
			})
		else
			assert(p2.selectedCapture ~= nil, "CapturesRetrieved selectedCapture should not be nil")
			local NewSelectedCaptureIndex = findNewSelectedCaptureIndex(p2.captures, p1.SelectedCaptureIndex, p2.selectedCapture)
			
			if NewSelectedCaptureIndex == p1.SelectedCaptureIndex then
				return p1
			elseif NewSelectedCaptureIndex == nil then
				return CryoModule.Dictionary.join(p1, {
					SelectedCaptureIndex = math.clamp(p1.SelectedCaptureIndex - 1, 1, #p2.captures)
				})
			else
				return CryoModule.Dictionary.join(p1, { SelectedCaptureIndex = NewSelectedCaptureIndex })
			end
		end
	end,
	[CarouselClosedModule.name] = function(p1, _)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, { IsOpen = false, SelectedCaptureIndex = 0 })
	end,
	[CarouselIndexSelectedModule.name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, { SelectedCaptureIndex = p2.index })
	end,
	[CarouselOpenedModule.name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, { IsOpen = true, SelectedCaptureIndex = p2.index })
	end,
	[DeleteWarningModalClosedModule.name] = function(p1, _)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, { IsDeleteWarningModalOpen = false })
	end,
	[DeleteWarningModalOpenedModule.name] = function(p1, _)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, { IsDeleteWarningModalOpen = true })
	end
})