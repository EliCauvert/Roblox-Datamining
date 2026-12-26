-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local MomentsCreationFlowOpenedModule = require(Parent.Actions.MomentsCreationFlowOpened)
local _ = require(Parent.Types)
local FFlagCapturesInExpUseMomentsCreationModule = require(Parent.Flags.FFlagCapturesInExpUseMomentsCreation)
local FFlagCapturesCarouselMomentsButtonModule = require(Parent.Flags.FFlagCapturesCarouselMomentsButton)

if FFlagCapturesInExpUseMomentsCreationModule then
	return function(p1, p2, p3)
		-- upvalues: Parent (copy), Parent1 (copy), FFlagCapturesCarouselMomentsButtonModule (copy), MomentsCreationFlowOpenedModule (copy)
		return function(p4)
			-- upvalues: Parent (upval), Parent1 (upval), p1 (copy), FFlagCapturesCarouselMomentsButtonModule (upval), p3 (copy), MomentsCreationFlowOpenedModule (upval), p2 (copy)
			local ConstantsModule = require(Parent.Constants)
			
			if not p4:getState()[ConstantsModule.RoduxKey].MomentsCreationFlow.IsOpen then
				local MomentsCreationModule = require(Parent1.MomentsCreation)
				local CreationFlowState = MomentsCreationModule.Enums.CreationFlowState
				local CreationFlowStore = MomentsCreationModule.Stores.GetCreationFlowStore(false)
				MomentsCreationModule.resetCreationFlow(CreationFlowState.Preview)
				CreationFlowStore.onSelectedCaptureUpdated(p1)
				MomentsCreationModule.beginCreationFlow(if FFlagCapturesCarouselMomentsButtonModule and p3 then p3 else "Captures")
				p4:dispatch(MomentsCreationFlowOpenedModule(p1, p2))
			end
		end
	end
else
	local MomentsCreationFlowModule = require(Parent1.MomentsCreationFlow)
	local CreationFlowState = MomentsCreationFlowModule.Enums.CreationFlowState
	local SelectedCaptureUpdatedFunction = MomentsCreationFlowModule.Actions.SelectedCaptureUpdated
	local CreationFlowStateUpdatedFunction = MomentsCreationFlowModule.Actions.CreationFlowStateUpdated
	
	return function(p1, p2, _)
		-- upvalues: MomentsCreationFlowOpenedModule (copy), CreationFlowStateUpdatedFunction (copy), CreationFlowState (copy), SelectedCaptureUpdatedFunction (copy)
		return function(p3)
			-- upvalues: MomentsCreationFlowOpenedModule (upval), p1 (copy), p2 (copy), CreationFlowStateUpdatedFunction (upval), CreationFlowState (upval), SelectedCaptureUpdatedFunction (upval)
			p3:dispatch(MomentsCreationFlowOpenedModule(p1, p2))
			p3:dispatch(CreationFlowStateUpdatedFunction(CreationFlowState.Preview))
			p3:dispatch(SelectedCaptureUpdatedFunction(p1))
		end
	end
end