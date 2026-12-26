-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 11.4ms ]]

local HttpService = game:GetService("HttpService")
local TypesModule = require(script.Parent.types)
local SubagentTaskStatus = TypesModule.SubagentTaskStatus
local SubagentTaskCategory = TypesModule.SubagentTaskCategory
local Data = {
	pending = SubagentTaskStatus.Pending,
	in_progress = SubagentTaskStatus.InProgress,
	done = SubagentTaskStatus.Done,
	error = SubagentTaskStatus.Error,
	deleted = SubagentTaskStatus.Deleted
}
local Data1 = {
	gameplay = SubagentTaskCategory.Gameplay,
	art = SubagentTaskCategory.Art,
	audio = SubagentTaskCategory.Audio,
	marketing = SubagentTaskCategory.Marketing
}
local Map = {
	[SubagentTaskStatus.InProgress] = 1,
	[SubagentTaskStatus.Done] = 2,
	[SubagentTaskStatus.Pending] = 3,
	[SubagentTaskStatus.Error] = 4,
	[SubagentTaskStatus.Deleted] = 5
}

local function toTaskStatus(Text: string) --[[ Line: 46 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: SubagentTaskStatus (copy), Data (copy)
	return if typeof(Text) == "string" then Data[string.lower(Text)] or Text else SubagentTaskStatus.Pending
end

local function toTaskCategory(Text: string) --[[ Line: 53 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Data1 (copy)
	return if typeof(Text) == "string" then Data1[string.lower(Text)] or Text else nil
end

local function valueLooksLikeToolName(Text: string): boolean --[[ Line: 60 | Recovered 14 calls inlined by the compiler ]]
	return typeof(Text) == "string" and string.lower(Text) == "manage_tasks"
end

local function toolCallLooksLikeManageTasks(p1): boolean
	-- upvalues: valueLooksLikeToolName (copy)
	local Kind: string = p1.kind
	
	if typeof(Kind) ~= "string" or string.lower(Kind) ~= "manage_tasks" then
		local Title: string = p1.title
		
		if typeof(Title) ~= "string" or string.lower(Title) ~= "manage_tasks" then
			local RawInput = p1.rawInput
			
			if typeof(RawInput) ~= "table" then
				return false
			end
			local Name: string = RawInput.name
			local ValueLooksLikeToolNameResult: boolean = valueLooksLikeToolName(Name)
			
			if not ValueLooksLikeToolNameResult then
				local ToolName: string = RawInput.toolName
				ValueLooksLikeToolNameResult = valueLooksLikeToolName(ToolName)
			end
			return ValueLooksLikeToolNameResult
		end
	end
	return true
end

local function toTaskMetadata(Metadata)
	-- upvalues: HttpService (copy)
	if Metadata == nil then
		return nil
	end
	if typeof(Metadata) == "table" then
		return Metadata
	end
	if typeof(Metadata) == "string" then
		local Success, Result = pcall(function()
			-- upvalues: HttpService (upval), Metadata (copy)
			return HttpService:JSONDecode(Metadata)
		end)
		
		if Success and typeof(Result) == "table" then
			return Result
		end
	end
	return nil
end

local function toTaskItem(TaskItem)
	-- upvalues: Data1 (copy), SubagentTaskStatus (copy), Data (copy), toTaskMetadata (copy), toTaskCategory (copy), toTaskStatus (copy)
	if typeof(TaskItem) ~= "table" or typeof(TaskItem.text) ~= "string" or TaskItem.text == "" then
		return nil
	end
	local Category: string = TaskItem.category
	local TaskCategory = toTaskCategory(Category)
	
	if TaskCategory == nil then
		return nil
	else
		local Status: string = TaskItem.status
		
		return {
			text = TaskItem.text,
			description = TaskItem.description,
			status = toTaskStatus(Status),
			category = TaskCategory,
			metadata = toTaskMetadata(TaskItem.metadata),
			created_timestamp = if typeof(TaskItem.created_timestamp) == "string" then TaskItem.created_timestamp else nil
		}
	end
end

local function getTaskStatusPriority(p1) --[[ Line: 122 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: Map (copy)
	return if p1 == nil then 6 else Map[p1] or 6
end

local function sortTasksByStatus(Tbl)
	-- upvalues: Map (copy), getTaskStatusPriority (copy)
	local Copy = table.clone(Tbl)
	table.sort(Copy, function(A, B): boolean
		-- upvalues: Map (upval), getTaskStatusPriority (upval)
		local Status = A.status
		local Status1 = B.status
		
		return getTaskStatusPriority(Status) < getTaskStatusPriority(Status1)
	end)
	
	return Copy
end

local function appendTasksFromPayload(Input, List)
	-- upvalues: toTaskItem (copy)
	local Tasks = if typeof(Input) == "table" then Input.tasks else nil
	
	if typeof(Tasks) ~= "table" then return end
	for _, Task in Tasks do
		local TaskItem = toTaskItem(Task)
		
		if TaskItem ~= nil then
			table.insert(List, TaskItem)
		end
	end
end

local function appendTasksFromMaybeJson(RawInput, p1)
	-- upvalues: appendTasksFromPayload (copy), HttpService (copy)
	if typeof(RawInput) == "table" then
		appendTasksFromPayload(RawInput, p1)
		
		return
	end
	if typeof(RawInput) == "string" then
		local Success, Result = pcall(function()
			-- upvalues: HttpService (upval), RawInput (copy)
			return HttpService:JSONDecode(RawInput)
		end)
		
		if not Success then return end
		local Text = if typeof(Result) == "table" then Result.text else nil
		
		if typeof(Text) == "string" then
			local Success1, Result1 = pcall(function()
				-- upvalues: HttpService (upval), Text (copy)
				return HttpService:JSONDecode(Text)
			end)
			
			if Success1 then
				appendTasksFromPayload(Result1, p1)
			end
		end
		appendTasksFromPayload(Result, p1)
	end
end

local function orderedManageTasksToolCalls(p1)
	-- upvalues: valueLooksLikeToolName (copy)
	local ToolCalls = {}
	local T = {}
	
	for _, ActivityItem in p1.activityItems do
		if ActivityItem.kind == "tool_call" then
			local ToolCall = p1.toolCalls[ActivityItem.toolCallId]
			
			if ToolCall ~= nil then
				local Kind: string = ToolCall.kind
				local Flag = nil
				
				if typeof(Kind) ~= "string" or string.lower(Kind) ~= "manage_tasks" then
					local Title: string = ToolCall.title
					
					if typeof(Title) ~= "string" or string.lower(Title) ~= "manage_tasks" then
						local RawInput = ToolCall.rawInput
						
						if typeof(RawInput) == "table" then
							local Name: string = RawInput.name
							Flag = valueLooksLikeToolName(Name)
							
							if not Flag then
								local ToolName: string = RawInput.toolName
								Flag = valueLooksLikeToolName(ToolName)
							end
						else
							Flag = false
						end
						if Flag then
							table.insert(ToolCalls, ToolCall)
							T[ToolCall.toolCallId] = true
						end
						continue
					end
				end
				Flag = true
				if Flag then
					table.insert(ToolCalls, ToolCall)
					T[ToolCall.toolCallId] = true
				end
			end
		end
	end
	local List = {}
	
	for i, ToolCall in p1.toolCalls do
		if not T[i] then
			local Kind: string = ToolCall.kind
			local Flag = nil
			
			if typeof(Kind) ~= "string" or string.lower(Kind) ~= "manage_tasks" then
				local Title: string = ToolCall.title
				
				if typeof(Title) ~= "string" or string.lower(Title) ~= "manage_tasks" then
					local RawInput = ToolCall.rawInput
					
					if typeof(RawInput) == "table" then
						local Name: string = RawInput.name
						Flag = valueLooksLikeToolName(Name)
						
						if not Flag then
							local ToolName: string = RawInput.toolName
							Flag = valueLooksLikeToolName(ToolName)
						end
					else
						Flag = false
					end
					if Flag then
						table.insert(List, i)
					end
					continue
				end
			end
			Flag = true
			if Flag then
				table.insert(List, i)
			end
		end
	end
	table.sort(List)
	
	for _, Value in List do
		table.insert(ToolCalls, p1.toolCalls[Value])
	end
	return ToolCalls
end

local function taskKey(TaskItem): string --[[ Line: 213 | Recovered 2 calls inlined by the compiler ]]
	return `{TaskItem.category}:{TaskItem.text}`
end

local function applyTasks(List1, List, p2)
	-- upvalues: taskKey (copy)
	for _, Value in List1 do
		local TaskKeyResult: string = taskKey(Value)
		
		if p2[TaskKeyResult] == nil then
			table.insert(List, Value)
		end
		p2[TaskKeyResult] = Value
	end
end

local function groupTasks(List)
	-- upvalues: SubagentTaskStatus (copy), Map (copy)
	local List1 = {}
	local T = {}
	
	for _, TaskItem in List do
		local Entry = T[TaskItem.category]
		
		if Entry == nil then
			Entry = {
				isComplete = true,
				isLoading = false,
				name = TaskItem.category,
				tasks = {}
			}
			T[TaskItem.category] = Entry
			table.insert(List1, Entry)
		end
		table.insert(Entry.tasks, TaskItem)
		
		if TaskItem.status ~= SubagentTaskStatus.Done then
			Entry.isComplete = false
		end
	end
	for _, Value in List1 do
		local Copy = table.clone(Value.tasks)
		table.sort(Copy, function(A, B): boolean
			-- upvalues: Map (upval)
			local Status = A.status
			local Status1 = B.status
			
			return getTaskStatusPriority(Status) < getTaskStatusPriority(Status1)
		end)
		Value.tasks = Copy
		Value.isLoading = false
		
		for _, Task in Value.tasks do
			if Task.status == SubagentTaskStatus.InProgress then
				Value.isLoading = true
				break
			end
		end
	end
	return List1
end

local function toTaskState(List, p3)
	-- upvalues: groupTasks (copy), taskKey (copy)
	if #List == 0 then
		return nil
	end
	local List1 = {}
	
	for _, Value in List do
		table.insert(List1, p3[taskKey(Value)])
	end
	local GroupTasksResult = groupTasks(List1)
	local AllComplete = #GroupTasksResult > 0
	
	for _, Value1 in GroupTasksResult do
		if not Value1.isComplete then
			AllComplete = false
			break
		end
	end
	return { groups = GroupTasksResult, allComplete = AllComplete }
end

return {
	TOOL_NAME = "manage_tasks",
	extractTasksFromToolCall = function(p4)
		-- upvalues: appendTasksFromMaybeJson (copy), valueLooksLikeToolName (copy)
		local Kind: string = p4.kind
		local Flag = false
		local Flag1 = nil
		
		if valueLooksLikeToolName(Kind) then
			Flag = true
		else
			local Title: string = p4.title
			
			if valueLooksLikeToolName(Title) then
				Flag = true
			else
				local RawInput = p4.rawInput
				
				if typeof(RawInput) == "table" then
					local Name: string = RawInput.name
					Flag1 = valueLooksLikeToolName(Name)
					
					if not Flag1 then
						local ToolName: string = RawInput.toolName
						Flag1 = valueLooksLikeToolName(ToolName)
					end
				else
					Flag1 = false
				end
			end
		end
		if Flag then
			Flag1 = true
		end
		if Flag1 then
			local T = {}
			appendTasksFromMaybeJson(p4.rawInput, T)
			
			return if #T > 0 then T else nil
		else
			return nil
		end
	end,
	fromTasks = function(List)
		-- upvalues: toTaskItem (copy), applyTasks (copy), toTaskState (copy)
		if typeof(List) ~= "table" then
			return nil
		end
		local T = {}
		local T1 = {}
		local List1 = {}
		
		for _, Value in List do
			local TaskItem = toTaskItem(Value)
			
			if TaskItem ~= nil then
				table.insert(List1, TaskItem)
			end
		end
		applyTasks(List1, T, T1)
		
		return (toTaskState(T, T1))
	end,
	fromTurnState = function(p4)
		-- upvalues: orderedManageTasksToolCalls (copy), appendTasksFromMaybeJson (copy), applyTasks (copy), toTaskState (copy), valueLooksLikeToolName (copy)
		local T = {}
		local T1 = {}
		
		for _, Value in orderedManageTasksToolCalls(p4) do
			local Kind: string = Value.kind
			local Flag = false
			local Flag1 = nil
			
			if valueLooksLikeToolName(Kind) then
				Flag = true
			else
				local Title: string = Value.title
				
				if valueLooksLikeToolName(Title) then
					Flag = true
				else
					local RawInput = Value.rawInput
					
					if typeof(RawInput) == "table" then
						local Name: string = RawInput.name
						Flag1 = valueLooksLikeToolName(Name)
						
						if not Flag1 then
							local ToolName: string = RawInput.toolName
							Flag1 = valueLooksLikeToolName(ToolName)
						end
					else
						Flag1 = false
					end
				end
			end
			if Flag then
				Flag1 = true
			end
			local v1 = nil
			if Flag1 then
				local T2 = {}
				appendTasksFromMaybeJson(Value.rawInput, T2)
				v1 = if #T2 > 0 then T2 else nil
			else
				v1 = nil
			end
			if v1 ~= nil then
				applyTasks(v1, T, T1)
			end
		end
		return (toTaskState(T, T1))
	end,
	isTaskComplete = function(p5): boolean
		-- upvalues: SubagentTaskStatus (copy)
		return p5.status == SubagentTaskStatus.Done
	end,
	isTaskLoading = function(p5): boolean
		-- upvalues: SubagentTaskStatus (copy)
		return p5.status == SubagentTaskStatus.InProgress
	end
}