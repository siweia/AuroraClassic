local _, ns = ...
local B, C, L, DB = unpack(ns)

tinsert(C.defaultThemes, function()
	B.StripTextures(TaxiFrame.NineSlice)

	B.SetBD(TaxiFrame, nil, 3, -23, -5, 3)
	B.ReskinClose(TaxiFrame.CloseButton, TaxiRouteMap)
end)