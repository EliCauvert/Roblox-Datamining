-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local CoreScriptsPlayerFeedback = script:FindFirstAncestor("CoreScriptsPlayerFeedback")
local ReactModule = require(CoreScriptsPlayerFeedback.Parent.React)
local _ = require(CoreScriptsPlayerFeedback.CaptureTypes)
local GetCaptureKeyModule = require(CoreScriptsPlayerFeedback.Utils.getCaptureKey)
local UploadCaptureAssetModule = require(CoreScriptsPlayerFeedback.Utils.uploadCaptureAsset)

return function()
	-- upvalues: ReactModule (copy), GetCaptureKeyModule (copy), UploadCaptureAssetModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState({})
	local UseRefResult = ReactModule.useRef({})
	local UseRefResult1 = ReactModule.useRef({})
	local UseRefResult2 = ReactModule.useRef(0)
	
	return {
		uploadStatuses = UseStateResult,
		anyUploading = ReactModule.useMemo(function(): boolean
			-- upvalues: UseStateResult (copy)
			for _, Value in UseStateResult do
				if Value.status == "uploading" then
					return true
				end
			end
			return false
		end, { UseStateResult }),
		hasNonModerationFailure = ReactModule.useMemo(function(): boolean
			-- upvalues: UseStateResult (copy)
			for _, Value in UseStateResult do
				if Value.status == "failed" and Value.failureReason ~= Enum.UploadCaptureResult.CaptureModerated then
					return true
				end
			end
			return false
		end, { UseStateResult }),
		onCapturesAdded = ReactModule.useCallback(function(List)
			-- upvalues: GetCaptureKeyModule (upval), UseStateResult (copy), UseStateResult2 (copy), UseRefResult (copy), UseRefResult1 (copy), UseRefResult2 (copy), UploadCaptureAssetModule (upval)
			local T = {}
			
			for _, Value in List do
				T[GetCaptureKeyModule(Value)] = Value
			end
			local Captures = {}
			
			for i, Value1 in T do
				if UseStateResult[i] == nil then
					table.insert(Captures, Value1)
				end
			end
			UseStateResult2(function(List)
				-- upvalues: T (copy), Captures (copy), GetCaptureKeyModule (upval), UseRefResult (upval)
				local T1 = {}
				
				for i, Value in List do
					if T[i] then
						T1[i] = Value
					end
				end
				local Order = 0
				
				for _, Value in List do
					if Value.order and Order < Value.order then
						Order = Value.order
					end
				end
				for _, Capture in Captures do
					Order += 1
					local CaptureKeyModule = GetCaptureKeyModule(Capture)
					local CurrentEntry = UseRefResult.current[CaptureKeyModule]
					
					if CurrentEntry then
						T1[CaptureKeyModule] = {
							capture = Capture,
							status = CurrentEntry.status,
							assetId = CurrentEntry.assetId,
							failureReason = CurrentEntry.failureReason,
							order = Order
						}
					else
						T1[CaptureKeyModule] = {
							status = "uploading",
							assetId = nil,
							capture = Capture,
							order = Order
						}
					end
				end
				return T1
			end)
			
			for _, Capture in Captures do
				local CaptureKeyModule = GetCaptureKeyModule(Capture)
				
				if not UseRefResult.current[CaptureKeyModule] and not UseRefResult1.current[CaptureKeyModule] then
					UseRefResult2.current += 1
					local Current = UseRefResult2.current
					UseRefResult1.current[CaptureKeyModule] = Current
					task.spawn(function()
						-- upvalues: UploadCaptureAssetModule (upval), Capture (copy), UseRefResult1 (upval), CaptureKeyModule (copy), Current (copy), UseRefResult (upval), UseStateResult2 (upval)
						local UploadCaptureAssetModuleResult, UploadCaptureAssetModuleResult2 = UploadCaptureAssetModule(Capture)
						
						if UseRefResult1.current[CaptureKeyModule] ~= Current then return end
						UseRefResult1.current[CaptureKeyModule] = nil
						local Data = {
							order = nil,
							capture = Capture,
							status = if UploadCaptureAssetModuleResult == nil then "failed" else "succeeded",
							failureReason = UploadCaptureAssetModuleResult2,
							assetId = UploadCaptureAssetModuleResult
						}
						
						if UploadCaptureAssetModuleResult ~= nil or UploadCaptureAssetModuleResult2 == Enum.UploadCaptureResult.CaptureModerated then
							UseRefResult.current[CaptureKeyModule] = Data
						end
						UseStateResult2(function(Tbl)
							-- upvalues: CaptureKeyModule (upval), Capture (upval), Data (copy)
							if Tbl[CaptureKeyModule] then
								local Copy = table.clone(Tbl)
								Copy[CaptureKeyModule] = {
									capture = Capture,
									status = Data.status,
									failureReason = Data.failureReason,
									assetId = Data.assetId,
									order = Tbl[CaptureKeyModule] and Tbl[CaptureKeyModule].order
								}
								
								return Copy
							else
								return Tbl
							end
						end)
					end)
				end
			end
		end, { UseStateResult }),
		onCaptureRemoved = ReactModule.useCallback(function(p1)
			-- upvalues: UseStateResult2 (copy)
			UseStateResult2(function(Tbl)
				-- upvalues: p1 (copy)
				local Copy = table.clone(Tbl)
				Copy[p1] = nil
				
				return Copy
			end)
		end, {})
	}
end