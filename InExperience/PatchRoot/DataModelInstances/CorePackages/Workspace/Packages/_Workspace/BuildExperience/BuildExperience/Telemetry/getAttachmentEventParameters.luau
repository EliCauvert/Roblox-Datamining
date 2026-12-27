local BuildExperience = script:FindFirstAncestor("BuildExperience")
local _ = require(BuildExperience.Chat.chatTypes)
local PastedTextAttachmentModule = require(BuildExperience.Chat.pastedTextAttachment)
local PickedTextFileAttachmentModule = require(BuildExperience.Chat.pickedTextFileAttachment)
local GetImageAttachmentKindModule = require(BuildExperience.Chat.getImageAttachmentKind)
local GetResourceAttachmentKindModule = require(BuildExperience.Chat.getResourceAttachmentKind)
local IsUnknownMimeTypeModule = require(BuildExperience.FilePicker.isUnknownMimeType)
local GetUtf16LengthModule = require(BuildExperience.utils.getUtf16Length)
local Frozen = table.freeze({
	"txt", "text", "md", "markdown", "mdx", "rst", "adoc", "org", "tex", "log",
	"rtf", "pdf", "doc", "docx", "odt", "pages", "csv", "tsv", "xls", "xlsx",
	"ods", "numbers", "ppt", "pptx", "odp", "key", "json", "jsonc", "json5",
	"ndjson", "jsonl", "yaml", "yml", "toml", "ini", "cfg", "conf", "config",
	"env", "properties", "plist", "xml", "xsd", "xsl", "proto", "graphql", "gql",
	"sql", "lock", "html", "htm", "xhtml", "css", "scss", "sass", "less", "styl",
	"vue", "svelte", "astro", "lua", "luau", "ts", "tsx", "mts", "cts", "js",
	"jsx", "mjs", "cjs", "py", "pyi", "ipynb", "rb", "go", "rs", "java", "kt",
	"kts", "scala", "groovy", "gradle", "swift", "m", "mm", "c", "h", "cc", "cpp",
	"cxx", "hh", "hpp", "hxx", "inl", "cs", "fs", "vb", "php", "pl", "pm", "r",
	"jl", "dart", "ex", "exs", "erl", "hrl", "hs", "ml", "mli", "clj", "cljs",
	"edn", "lisp", "el", "scm", "rkt", "zig", "nim", "v", "sv", "vhd", "asm", "s",
	"wat", "glsl", "hlsl", "shader", "sh", "bash", "zsh", "fish", "ps1", "psm1",
	"bat", "cmd", "vim", "cmake", "mk", "make", "dockerfile", "tf", "hcl", "nix",
	"bzl", "patch", "diff", "rbxm", "rbxmx", "rbxl", "rbxlx", "png", "jpg", "jpeg",
	"jfif", "webp", "gif", "bmp", "tga", "tif", "tiff", "heic", "heif", "avif",
	"ico", "svg", "psd", "mp3", "wav", "ogg", "flac", "m4a", "aac", "mp4", "mov",
	"m4v", "webm", "avi", "mkv", "fbx", "obj", "gltf", "glb", "stl", "blend",
	"zip", "gz", "tgz", "tar", "rar", "7z"
})

local function _(Text: string)
	-- upvalues: Frozen (copy)
	local Match: string? = string.match(Text, "%.(%w+)$")
	
	if Match == nil then
		return nil
	else
		local Lowered = string.lower(Match)
		
		return if table.find(Frozen, Lowered) then Lowered else nil
	end
end

local function forPickedFile(p1)
	-- upvalues: IsUnknownMimeTypeModule (copy), Frozen (copy)
	local MimeType = p1:GetMimeType()
	local config = {
		mimeType = if IsUnknownMimeTypeModule(MimeType) then nil else MimeType
	}
	local Match: string? = string.match(p1:GetName(), "%.(%w+)$")
	local Extension = nil
	
	if Match == nil then
		Extension = nil
	else
		local Lowered = string.lower(Match)
		Extension = if table.find(Frozen, Lowered) then Lowered else nil
	end
	config.extension = Extension
	
	return config
end

return {
	forImage = function(p1)
		-- upvalues: GetImageAttachmentKindModule (copy)
		return {
			kind = GetImageAttachmentKindModule(p1),
			attachmentId = p1.id or p1.attachmentId
		}
	end,
	forResource = function(p1)
		-- upvalues: GetResourceAttachmentKindModule (copy), PastedTextAttachmentModule (copy), GetUtf16LengthModule (copy), PickedTextFileAttachmentModule (copy), Frozen (copy)
		local ResourceAttachmentKindModule = GetResourceAttachmentKindModule(p1)
		
		if p1.type == "resource_link" then
			return {
				kind = ResourceAttachmentKindModule,
				mimeType = p1.mimeType
			}
		end
		local PastedText = PastedTextAttachmentModule.getPastedText(p1)
		
		if PastedText ~= nil then
			return {
				kind = ResourceAttachmentKindModule,
				attachmentId = PastedTextAttachmentModule.getId(p1),
				mimeType = p1.resource.mimeType,
				sizeUtf16 = tostring(GetUtf16LengthModule(PastedText))
			}
		end
		local FileName: string = PickedTextFileAttachmentModule.getFileName(p1)
		
		if FileName == nil then
			return {
				kind = ResourceAttachmentKindModule,
				mimeType = p1.resource.mimeType
			}
		end
		local config = {
			kind = ResourceAttachmentKindModule,
			attachmentId = PickedTextFileAttachmentModule.getId(p1)
		}
		local Match: string? = string.match(FileName, "%.(%w+)$")
		local Extension = nil
		
		if Match == nil then
			Extension = nil
		else
			local Lowered = string.lower(Match)
			Extension = if table.find(Frozen, Lowered) then Lowered else nil
		end
		config.extension = Extension
		config.mimeType = p1.resource.mimeType
		
		return config
	end,
	forPickedFile = forPickedFile,
	withPickedFile = function(Tbl, p1)
		-- upvalues: forPickedFile (copy)
		local Copy = table.clone(Tbl)
		
		for i, value in forPickedFile(p1) do
			if Copy[i] == nil then
				Copy[i] = value
			end
		end
		return Copy
	end,
	forPrompt = function(p2)
		-- upvalues: GetImageAttachmentKindModule (copy), GetResourceAttachmentKindModule (copy)
		local t = {}
		local Images = p2.images or {}
		local ResourceAttachments = p2.resourceAttachments or {}
		for _, image in Images do
			local ImageAttachmentKindModule = GetImageAttachmentKindModule(image)
			t[ImageAttachmentKindModule] = (t[ImageAttachmentKindModule] or 0) + 1
		end
		for _, resourceAttachment in ResourceAttachments do
			local ResourceAttachmentKindModule = GetResourceAttachmentKindModule(resourceAttachment)
			t[ResourceAttachmentKindModule] = (t[ResourceAttachmentKindModule] or 0) + 1
		end
		return {
			captureCount = tostring(t.Capture or 0),
			photoCount = tostring(t.Photo or 0),
			fileCount = tostring(t.File or 0),
			pastedTextCount = tostring(t.PastedText or 0),
			attachmentCount = tostring(#Images + #ResourceAttachments)
		}
	end
}