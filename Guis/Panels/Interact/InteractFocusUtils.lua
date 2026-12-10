-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Interact\\InteractFocusUtils.lua

local InteractFocusUtils = {}

function InteractFocusUtils.isSameOption(a, b)
	if not a or not b then
		return false
	end

	if a.unitRoot or b.unitRoot then
		if not a.unitRoot or not b.unitRoot then
			return false
		end

		if a.unitRoot.globalId or b.unitRoot.globalId then
			return a.unitRoot.globalId == b.unitRoot.globalId
		end

		local unitA = a.unitRoot.interactUnits and a.unitRoot.interactUnits[1]
		local unitB = b.unitRoot.interactUnits and b.unitRoot.interactUnits[1]

		return unitA ~= nil and unitA == unitB
	end

	if a.isExit or b.isExit then
		return a.isExit == b.isExit
	end

	if not a.interactUnit or not b.interactUnit or a.interactIdx ~= b.interactIdx then
		return false
	end

	if a.interactUnit == b.interactUnit then
		return true
	end

	return a.interactUnit.globalId ~= nil and a.interactUnit.globalId == b.interactUnit.globalId and a.interactUnit.actionPrototypeId == b.interactUnit.actionPrototypeId
end

function InteractFocusUtils.findIndex(dataList, targetData)
	if not dataList or not targetData then
		return
	end

	for index, data in ipairs(dataList) do
		if InteractFocusUtils.isSameOption(data, targetData) then
			return index - 1
		end
	end
end

function InteractFocusUtils.getSelectIndex(dataList, previousDataList, selectedData)
	if #dataList == 0 then
		return
	end

	local selectedIndex = InteractFocusUtils.findIndex(dataList, selectedData)

	if selectedIndex ~= nil then
		return selectedIndex
	end

	local previousIndex = InteractFocusUtils.findIndex(previousDataList, selectedData)

	if previousIndex == nil then
		return 0
	end

	for index = previousIndex - 1, 0, -1 do
		local candidateIndex = InteractFocusUtils.findIndex(dataList, previousDataList[index + 1])

		if candidateIndex ~= nil then
			return candidateIndex
		end
	end

	for index = previousIndex + 1, #previousDataList - 1 do
		local candidateIndex = InteractFocusUtils.findIndex(dataList, previousDataList[index + 1])

		if candidateIndex ~= nil then
			return candidateIndex
		end
	end

	return math.min(math.max(previousIndex - 1, 0), #dataList - 1)
end

function InteractFocusUtils.protectFocusVisible(list)
	local selectIdx = list.selectedIndex

	if selectIdx < 0 or selectIdx >= list.itemCount then
		return
	end

	list:GoToIndexMinCost(selectIdx, false, true)
end

return InteractFocusUtils
