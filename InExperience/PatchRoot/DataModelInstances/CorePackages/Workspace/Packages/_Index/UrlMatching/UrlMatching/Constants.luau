-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local RegexModule = require(script.Parent.Regex)
local OneOfResult = RegexModule.oneOf({
	RegexModule.set("\\w\\-\\.\\_\\~\\!\\$\\&\\'\\*\\+\\,\\;\\=\\(\\)\\:\\@"),
	"\\%[A-Fa-f0-9]{2}"
})
local OneOfResult1 = RegexModule.oneOf({
	RegexModule.set("\\w\\-\\.\\_\\~\\!\\$\\&\\'\\*\\+\\,\\;\\=\\(\\)\\:\\@\\/\\?"),
	"\\%[A-Fa-f0-9]{2}"
})
local OneOfResult2 = RegexModule.oneOf({
	RegexModule.set("\\w\\-\\.\\_\\~\\!\\$\\&\\'\\*\\+\\,\\;\\=\\(\\)\\:\\@\\/\\?\\#"),
	"\\%[A-Fa-f0-9]{2}"
})
local List = { "com", "net", "org", "[a-z]{2}" }
local Text = "\\w(?:[\\w\\-]{0,61}\\w)?" .. RegexModule.DOT .. RegexModule.zeroOrMore(RegexModule.oneOf(List) .. RegexModule.DOT) .. RegexModule.oneOf(List)

return {
	ANY_DOMAIN_NAME = "\\w(?:[\\w\\-]{0,61}\\w)?",
	PATH_CHAR = OneOfResult,
	QUERY_CHAR = OneOfResult1,
	FRAGMENT_CHAR = OneOfResult2,
	ANY_HOSTNAME_PATTERN = Text,
	HTTP_PROTOCOL_PATTERNS = { "https", "http" },
	COMMON_TLD_PATTERNS = List,
	ANY_DOMAIN_PATTERN = Text
}