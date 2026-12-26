-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local AvatarViewport = script:FindFirstAncestor("AvatarViewport")
local ReactModule = require(AvatarViewport.Parent.React)
local _ = require(AvatarViewport.Types)

local function destroyLoadedModel(UseRefResult) --[[ Line: 25 | Recovered 2 calls inlined by the compiler ]]
	local Current = UseRefResult.current
	
	if Current then
		Current:Destroy()
		UseRefResult.current = nil
	end
end

return function(p1)
	-- upvalues: ReactModule (copy), destroyLoadedModel (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(true)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState(nil)
	local UseRefResult = ReactModule.useRef(0)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseRefResult2 = ReactModule.useRef(p1.onModelReady)
	local UseRefResult3 = ReactModule.useRef(p1.onLoadFailed)
	UseRefResult2.current = p1.onModelReady
	UseRefResult3.current = p1.onLoadFailed
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: p1 (copy), UseRefResult (copy), UseStateResult2 (copy), UseStateResult2_1 (copy), UseStateResult2_2 (copy), UseRefResult1 (copy), UseRefResult3 (copy), UseRefResult2 (copy), destroyLoadedModel (upval)
		local ModelSourceFunction = p1.modelSource
		UseRefResult.current += 1
		local Current = UseRefResult.current
		
		if p2 then
			UseStateResult2(true)
		end
		UseStateResult2_1(false)
		UseStateResult2_2(nil)
		destroyLoadedModel(UseRefResult1)
		task.spawn(function()
			-- upvalues: UseRefResult (upval), Current (copy), ModelSourceFunction (copy), p2 (copy), UseStateResult2 (upval), UseRefResult3 (upval), p1 (upval), UseRefResult1 (upval), UseStateResult2_2 (upval), UseStateResult2_1 (upval), UseRefResult2 (upval)
			local ModelSourceResult = ModelSourceFunction({
				isCancelled = function(): boolean
					-- upvalues: UseRefResult (upval), Current (upval)
					return UseRefResult.current ~= Current
				end
			})
			
			if UseRefResult.current == Current then
				if ModelSourceResult then
					local Current1 = p1.worldModelRef.current
					
					if Current1 then
						ModelSourceResult.model.Parent = Current1
						UseRefResult1.current = ModelSourceResult.model
						UseStateResult2_2(ModelSourceResult.model)
						UseStateResult2_1(true)
						
						if p2 then
							UseStateResult2(false)
						end
						if UseRefResult2.current then
							UseRefResult2.current(ModelSourceResult)
						end
					else
						ModelSourceResult.model:Destroy()
						
						if p2 then
							UseStateResult2(false)
						end
					end
				else
					if p2 then
						UseStateResult2(false)
					end
					if UseRefResult3.current then
						UseRefResult3.current()
					end
				end
			elseif ModelSourceResult and ModelSourceResult.model then
				ModelSourceResult.model:Destroy()
			end
		end)
	end, { p1.modelSource, p1.worldModelRef })
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseResult (copy), UseRefResult (copy), UseStateResult2_1 (copy), UseStateResult2_2 (copy), UseRefResult1 (copy), destroyLoadedModel (upval)
		UseResult(true)
		
		return function()
			-- upvalues: UseRefResult (upval), UseStateResult2_1 (upval), UseStateResult2_2 (upval), UseRefResult1 (upval), destroyLoadedModel (upval)
			UseRefResult.current += 1
			UseStateResult2_1(false)
			UseStateResult2_2(nil)
			destroyLoadedModel(UseRefResult1)
		end
	end, { UseResult })
	
	return {
		isLoading = UseStateResult,
		isReady = UseStateResult1,
		model = UseStateResult3
	}
end