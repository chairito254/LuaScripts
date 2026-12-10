-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Const\\CdnCacheConst.lua

local CdnCacheConst = {}

CdnCacheConst.ROOT = {
	PERSISTENT = 1,
	TEMPORARY = 0
}
CdnCacheConst.GROUP = {
	UI = "cdn_ui"
}
CdnCacheConst.UI_ROOT = CdnCacheConst.ROOT.TEMPORARY
CdnCacheConst.GROUP_LIMIT = {
	[CdnCacheConst.GROUP.UI] = 536870912
}

return CdnCacheConst
