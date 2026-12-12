-- Verified Ngu Doc (Doc Kinh & Bo Thien Quyet) v80 rotations for xMacro.
local DEFAULT_NGUDOC_DOCKINH_MACRO = [[
#name NguDoc_DocKinh_80
#tip Macro Ngu Doc Doc Kinh PVE v80: Uu tien Linh Xa (Ao Kich) > Ngoc Thiem > Thanh Hat + 3 DoT + Hat Tam

-- Đổi vũ khí kể cả khi đang vận công.
/equipwpforce [nowp:Đông Vô Khiên Dương,xmbufftime:Thủy-Thống Thiết<=3.1] Đông Vô Khiên Dương
/equipwpforce [nowp:Đông Vô Khiên Dương,xmnobuff:Thủy-Thống Thiết] Đông Vô Khiên Dương
/equipwpforce [xmbuffstack:Thủy-Thống Thiết=10,xmbufftime:Thủy-Thống Thiết>3.1,nowp:Hoa Luyến Lưu Niên] Hoa Luyến Lưu Niên

-- 0. Bao ve ky nang dan dao & chi ngat Hat Tam khi di chuyen
/config channel-on

-- 1. Tu cuu & Sinh ton khi nguy cap
/skill [life<0.3,pet] Cổ Trùng Cuồng Bạo

-- 2. Dieu khien Pet Linh Xa tan cong & Ao Kich (off-GCD)
/skill [pet:Linh Xà] Ảo Kích
/skill [pet] Tấn công

-- 3. Quan ly Pet & Co Trung Hien Te: Uu tien Linh Xa > Ngoc Thiem > Thanh Hat, co pet nao hien te pet do
/skill [nopet,nocd:Linh Xà Dẫn] Linh Xà Dẫn
/skill [nopet,nocd:Ngọc Thiềm Dẫn] Ngọc Thiềm Dẫn
/skill [nopet,nocd:Thánh Hạt Dẫn] Thánh Hạt Dẫn
/skill [pet,nopet:Linh Xà] Cổ Trùng Hiến Tế
/usependant [buff:Linh Xà Hiến Tế]

-- 4. Co Trung & Ngat chieu Boss (off-GCD)
/skill [tprepare,mbuff:Khô Tàn Cổ] Khô Tàn Cổ
/skill [mbufftime:Khô Tàn Cổ<10] Khô Tàn Cổ
/skill [tprepare,mbuff:Đoạt Mệnh Cổ] Đoạt Mệnh Cổ
/skill [mbufftime:Đoạt Mệnh Cổ<10] Đoạt Mệnh Cổ
/skill [tprepare,mbuff:Khô Tàn Cổ] Hạt Tâm
/skill [nombuff:Đoạt Mệnh Cổ,nombuff:Khô Tàn Cổ] Đoạt Mệnh Cổ

-- 5. Thu tu: Co > Thiem Khieu > Xa Anh > Hien Te (neu pet Ran) > Bach Tuc > Hat Tam
/skill [nombuff:Thiềm Khiếu] Thiềm Khiếu
/skill [mbufftime:Thiềm Khiếu<2] Thiềm Khiếu
/skill [nombuff:Xà Ảnh,nolastcast:Xà Ảnh] Xà Ảnh
/skill [mbufftime:Xà Ảnh<2,nolastcast:Xà Ảnh] Xà Ảnh
/skill [pet:Linh Xà,nocd:Cổ Trùng Hiến Tế,cdtime:Bách Túc>=2] Cổ Trùng Hiến Tế
/skill [pet:Linh Xà,nocd:Cổ Trùng Hiến Tế,nocd:Bách Túc] Cổ Trùng Hiến Tế
/skill [nocd:Bách Túc] Bách Túc

-- 6. Di chuyen
/skill [moving] Thiên Ti
/skill [moving,nombuff:Xà Ảnh] Xà Ảnh

-- 7. Filler DPS chinh khi dung yen
/skill [cd:Bách Túc] Hạt Tâm
]]

local DEFAULT_NGUDOC_BOTHIEN_MACRO = [[
#name NguDoc_BoThien_80
#tip Macro Ngu Doc Bo Thien Quyet v80: Bich Diep + Co Hoac Chung Sinh + Nu Oa + Tuy Vu / Bang Tam

-- 0. Bao ve ky nang dan dao (Thien Diep Tho Thuy 8s)
/config channel-on
/return [ota:Thiên Điệp Thổ Thụy]
/skill [ota:Băng Tàm Khiên Ti,moving] stopota

-- 1. Goi Bich Diep & Sinh ton ban than
/skill [nopet] Bích Điệp Dẫn
/skill [life<0.35] Nữ Oa Vá Trời
/skill [life<0.3,pet] Cổ Trùng Hiến Tế
/skill [mana<0.65,nocombat] Đỉnh Cổ Tiên Vương

-- 2. Cap cuu muc tieu nguy kich (Mau < 35%)
/skill [tlife<0.35] Thánh Thủ Chức Thiên
/skill [tlife<0.45] Thiên Điệp Thổ Thụy

-- 3. Buff Co Hoac Chung Sinh & Burst Nu Oa
/skill [tlife<0.85,nombuff:Cổ Hoặc Chúng Sinh] Cổ Hoặc Chúng Sinh
/skill [tlife<0.6] Nữ Oa Vá Trời
/usependant [buff:Nữ Oa Vá Trời]

-- 4. Tri lieu khi di chuyen
/skill [moving,tlife<0.9] Thánh Thủ Chức Thiên
/skill [moving,tlife<0.95] Túy Vũ Cửu Thiên

-- 5. Tri lieu don muc tieu & nhom khi dung yen
/skill [tlife<0.75] Băng Tàm Khiên Ti
/skill [tlife<0.95] Túy Vũ Cửu Thiên
/skill Băng Tàm Khiên Ti
]]

local function CreateDocKinh(deps)
    local H = xMacro.Schools.BuildCombatHelpers(deps)
    -- Run only the equipment lines from the template. The full text runner
    -- skips preparing casts, while forced swaps must work during those casts.
    local weaponRules = {}
    for args in DEFAULT_NGUDOC_DOCKINH_MACRO:gmatch("/equipwpforce ([^\r\n]+)") do
        weaponRules[#weaponRules + 1] = args
    end

    -- An exchange addresses a bag slot. Repeating it before the equipment
    -- update arrives can put the previous weapon straight back on.
    local pendingSwap, burstEquipped, holdReturn
    local function UpdateWeapon(me, now)
        local fps = tonumber(GLOBAL and GLOBAL.GAME_FPS) or 16
        if fps <= 0 then fps = 16 end
        local function recent(swap, seconds)
            return swap and swap.owner == me.dwID and now >= swap.frame
                and now - swap.frame < seconds * fps
        end

        if recent(holdReturn, 3.1) then return end
        holdReturn = nil
        if pendingSwap then
            local swap = pendingSwap
            if recent(swap, swap.timeout) then
                local item = me.GetItem(INVENTORY_INDEX.EQUIP, swap.slot)
                if not item or not deps.XMCore_SameName(item.szName, swap.name) then return end
                -- If equipping Hoa Luyen immediately lost the buff, do not
                -- re-enter on the stale ten stacks visible after swapping back.
                if swap.name == "Hoa Luyến Lưu Niên" then
                    burstEquipped = {owner = me.dwID, frame = now}
                elseif swap.quickReturn then
                    holdReturn = {owner = me.dwID, frame = now}
                end
            end
            pendingSwap = nil
            if holdReturn then return end
        end

        -- Re-evaluate the buff and locate the item again, even on timeout.
        for _, args in ipairs(weaponRules) do
            local name, slot, accepted = deps.XMCore_EquipWeaponForce(args)
            if slot then
                -- Only an explicit rejection is safe to retry early. A nil
                -- client result can still have an exchange in flight.
                pendingSwap = {
                    owner = me.dwID, frame = now, name = name, slot = slot,
                    timeout = accepted and 2 or 0.5,
                    quickReturn = name == "Đông Vô Khiên Dương" and recent(burstEquipped, 0.5),
                }
                burstEquipped = nil
                return
            end
        end
    end

    local tDocKinhState = {
        lastXaAnhFrame = -999,
        lastPetAttackFrame = -999,
        lastAoKichFrame = -999,
        nPetSummonFrame = -999,
        nLastAoKichSuccessFrame = -999,
        lastPetKind = nil,
    }

    local ID_HAT_TAM = {[2209] = true}
    local ID_XA_ANH = {[2210] = true, [2486] = true}
    local ID_THIEM_KHIEU = {[2211] = true, [2490] = true}
    local ID_BACH_TUC = {[2212] = true, [2492] = true, [2496] = true, [5764] = true}
    local ID_DOAT_MENH = {[2214] = true, [2488] = true}
    local ID_ME_TAM = {[2215] = true, [6247] = true}
    local ID_KHO_TAN = {[2216] = true}
    local ID_LINH_XA_HIEN_TE = {[2543] = true}
    local ID_THANH_HAT_HIEN_TE = {[2541] = true}
    local ID_NGOC_THIEM_HIEN_TE = {[2542] = true}

    local NAME_XA_ANH = {"Xà Ảnh", "Xa Anh", "蛇影"}
    local NAME_THIEM_KHIEU = {"Thiềm Khiếu", "Thiem Khieu", "蟾啸"}
    local NAME_BACH_TUC = {"Bách Túc", "Bach Tuc", "百足"}
    local NAME_DOAT_MENH = {"Đoạt Mệnh Cổ", "Doat Menh Co", "夺命蛊"}
    local NAME_ME_TAM = {"Mê Tâm Cổ", "Me Tam Co", "迷心蛊"}
    local NAME_KHO_TAN = {"Khô Tàn Cổ", "Kho Tan Co", "枯残蛊"}
    local NAME_LINH_XA_HIEN_TE = {"Linh Xà Hiến Tế", "Linh Xa Hien Te", "灵蛇献祭"}
    local NAME_THANH_HAT_HIEN_TE = {"Thánh Hạt Hiến Tế", "Thanh Hat Hien Te", "圣蝎献祭"}
    local NAME_NGOC_THIEM_HIEN_TE = {"Ngọc Thiềm Hiến Tế", "Ngoc Thiem Hien Te", "玉蟾献祭"}

    local function Run()
        local me = GetClientPlayer()
        if not me then return false end

        local nCurFrame = (GetLogicFrameCount and GetLogicFrameCount()) or 0
        if deps.XMCore_EquipWeaponForce and me.GetItem and me.GetBoxSize and me.GetEquipPos
            and INVENTORY_INDEX and EQUIPMENT_INVENTORY and OnExchangeItem then
            pcall(UpdateWeapon, me, nCurFrame)
        end

        local nStand = (MOVE_STATE and MOVE_STATE.ON_STAND) or 0
        local bMoving = (me.nMoveState or 0) ~= nStand

        local skHatTam = H.ResolveSkill(2209, "Hạt Tâm", "Hat Tam")
        local skXaAnh = H.ResolveSkill(2210, "Xà Ảnh", "Xa Anh")
        local skThiemKhieu = H.ResolveSkill(2211, "Thiềm Khiếu", "Thiem Khieu")
        local skBachTuc = H.ResolveSkill(2212, "Bách Túc", "Bach Tuc")
        local skThienTi = H.ResolveSkill(2213, "Thiên Ti", "Thien Ti")
        local skDoatMenh = H.ResolveSkill(2214, "Đoạt Mệnh Cổ", "Doat Menh Co")
        local skMeTam = H.ResolveSkill(2215, "Mê Tâm Cổ", "Me Tam Co")
        local skKhoTan = H.ResolveSkill(2216, "Khô Tàn Cổ", "Kho Tan Co")
        local skHuyenCo = H.ResolveSkill(2217, "Huyễn Cổ", "Huyen Co")
        local skHuyenThuy = H.ResolveSkill(2220, "Huyền Thủy Cổ", "Huyen Thuy Co")
        local skThanhHat = H.ResolveSkill(2221, "Thánh Hạt Dẫn", "Thanh Hat Dan")
        local skNgocThiem = H.ResolveSkill(2222, "Ngọc Thiềm Dẫn", "Ngoc Thiem Dan")
        local skLinhXa = H.ResolveSkill(2223, "Linh Xà Dẫn", "Linh Xa Dan")
        local skHienTe = H.ResolveSkill(2226, "Cổ Trùng Hiến Tế", "Co Trung Hien Te")
        local skCuongBao = H.ResolveSkill(2227, "Cổ Trùng Cuồng Bạo", "Co Trung Cuong Bao")

        -- 1. Bao ve van cong Hat Tam: chi ngat khi di chuyen
        local bIsPreparing, dwPrepID = false, 0
        if me.GetSkillPrepareState then
            local okP, prep, pid = pcall(function() return me.GetSkillPrepareState() end)
            if okP and prep then bIsPreparing, dwPrepID = true, tonumber(pid) or 0 end
        end
        local okOT, nOT = pcall(function() return me.GetOTActionState() end)
        local bIsOT = okOT and tonumber(nOT or 0) ~= 0
        if bMoving then
            H.ClearChannelLock()
        end
        if bIsPreparing or bIsOT or (not bMoving and H.IsChannelLocked(nCurFrame)) then
            -- Di chuyen tu dong ngat dan dao/niem, khong can goi ham ngat.
            return false
        end

        -- 2. Sinh ton ban than
        local nLife = (me.nMaxLife and me.nMaxLife > 0) and (me.nCurrentLife / me.nMaxLife) or 1
        local nMana = (me.nMaxMana and me.nMaxMana > 0) and (me.nCurrentMana / me.nMaxMana) or 1
        local bHasPet = H.CheckPet and H.CheckPet() or false
        local bHasLinhXa = H.CheckPet and H.CheckPet("Linh Xà|Linh Xa|灵蛇") or false
        local bHasThanhHat = H.CheckPet and H.CheckPet("Thánh Hạt|Thanh Hat|圣蝎") or false
        local bHasNgocThiem = H.CheckPet and H.CheckPet("Ngọc Thiềm|Ngoc Thiem|玉蟾") or false
        local bHasOtherPet = H.CheckPet and H.CheckPet("Phong Ngô|Phong Ngo|风蜈|Bích Điệp|Bich Diep|碧蝶") or false
        local bIsNonSnakePet = bHasPet and (bHasThanhHat or bHasNgocThiem or bHasOtherPet or (not bHasLinhXa and tDocKinhState.lastPetKind == "other"))
        local bIsSnakePet = bHasPet and not bIsNonSnakePet

        if not bHasPet then
            tDocKinhState.lastAoKichFrame = -999
            tDocKinhState.nPetSummonFrame = -999
            tDocKinhState.nLastAoKichSuccessFrame = -999
        elseif tDocKinhState.nPetSummonFrame == -999 then
            tDocKinhState.nPetSummonFrame = nCurFrame
        end

        if nLife < 0.30 and bHasPet and H.IsSkillReady(me, skCuongBao, 24) then
            return H.SendSkill(me, skCuongBao, "Cổ Trùng Cuồng Bạo", false)
        end

        local bHasHienTeBuff = H.FindBuff(me, me, ID_LINH_XA_HIEN_TE, NAME_LINH_XA_HIEN_TE, false) ~= nil
        local bLinhXaReady = H.IsSkillReady(me, skLinhXa, 8)
        local bNgocThiemReady = H.IsSkillReady(me, skNgocThiem, 8)
        local bThanhHatReady = H.IsSkillReady(me, skThanhHat, 8)
        local bHienTeReady = H.IsSkillReady(me, skHienTe, 16)

        -- 3. Quan ly Pet: Uu tien Linh Xa > Ngoc Thiem > Thanh Hat
        if not bHasPet and not H.IsGCD(me) then
            -- a) Uu tien 1: Linh Xa khong CD -> Luon goi Linh Xa
            if bLinhXaReady then
                if H.SendSkill(me, skLinhXa, "Linh Xà Dẫn", bHasHienTeBuff) then
                    tDocKinhState.lastPetKind = "linhxa"
                    return true
                end
            -- b) Uu tien 2: Linh Xa dang CD -> Goi Ngoc Thiem (ID 2222)
            elseif bNgocThiemReady then
                if H.SendSkill(me, skNgocThiem, "Ngọc Thiềm Dẫn", false) then
                    tDocKinhState.lastPetKind = "other"
                    return true
                end
            -- c) Uu tien 3: Ca Linh Xa & Ngoc Thiem deu CD -> Goi Thanh Hat (ID 2221)
            elseif bThanhHatReady then
                if H.SendSkill(me, skThanhHat, "Thánh Hạt Dẫn", false) then
                    tDocKinhState.lastPetKind = "other"
                    return true
                end
            end
        end

        local tar = H.GetCurrentTargetObject and H.GetCurrentTargetObject() or nil
        if tar and tar.nCurrentLife and tar.nCurrentLife <= 0 then tar = nil end

        -- 4. Dieu khien Pet Linh Xa: LUON O CHE DO SPAM (off-GCD, khong chen GCD nhan vat)
        if bHasLinhXa then
            local atkSkillID = (H.GetPetSkill and H.GetPetSkill("Tấn công")) or 2472
            pcall(OnAddOnUseSkill, atkSkillID, 1)

            local aoKichID = (H.GetPetSkill and (H.GetPetSkill("Ảo Kích") or H.GetPetSkill("Ao Kich") or H.GetPetSkill("Huyễn Kích"))) or 2477
            pcall(OnAddOnUseSkill, aoKichID, 1)
        elseif bHasPet then
            local atkSkillID = (H.GetPetSkill and H.GetPetSkill("Tấn công")) or 2472
            pcall(OnAddOnUseSkill, atkSkillID, 1)
        end

        -- 5. Co Trung Hien Te: Co bat ky pet nao thi hien te ngay khi Hien Te san sang (khong uu tien hay tri hoan rieng cho Linh Xa)
        -- Pet khac Ran (Ngoc Thiem / Thanh Hat): hien te o DAU combo.
        -- Pet Ran: hien te sau Thiem Khieu + Xa Anh va truoc Bach Tuc (xem muc 5b) de buff 50% sat thuong cho Bach Tuc & Hat Tam.
        if bIsNonSnakePet and bHienTeReady then
            if H.SendSkill(me, skHienTe, "Cổ Trùng Hiến Tế", false) then
                return true
            end
        end

        if not tar then return false end

        -- 4. Co Trung & Ngat chieu Boss (off-GCD)
        local bDoatMenh = H.FindBuff(tar, me, ID_DOAT_MENH, NAME_DOAT_MENH, true)
        local bKhoTan = H.FindBuff(tar, me, ID_KHO_TAN, NAME_KHO_TAN, true)
        local bHasDoatMenh = bDoatMenh ~= nil
        local bHasKhoTan = bKhoTan ~= nil
        local nDoatMenhLeft = bDoatMenh and H.BuffRemainingSec(bDoatMenh) or 0
        local nKhoTanLeft = bKhoTan and H.BuffRemainingSec(bKhoTan) or 0
        local bHasMeTam = H.FindBuff(tar, me, ID_ME_TAM, NAME_ME_TAM, true) ~= nil
        local bTargetPreparing = H.CheckPrepare and H.CheckPrepare(tar) or false

        -- Muc tieu dang chuan bi chieu hoac co con duoi 10s: danh lai dung loai co muc tieu dang co (Kho Tan / Doat Menh);
        -- chua co co nao thi mac dinh Doat Menh Co.
        if bHasKhoTan then
            if (bTargetPreparing or nKhoTanLeft < 10.0) and H.IsSkillReady(me, skKhoTan, 24) then
                H.SendSkill(me, skKhoTan, "Khô Tàn Cổ", false)
            end
        elseif bHasDoatMenh then
            if (bTargetPreparing or nDoatMenhLeft < 10.0) and H.IsSkillReady(me, skDoatMenh, 24) then
                H.SendSkill(me, skDoatMenh, "Đoạt Mệnh Cổ", false)
            end
        elseif H.IsSkillReady(me, skDoatMenh, 24) then
            H.SendSkill(me, skDoatMenh, "Đoạt Mệnh Cổ", false)
        end

        -- 5. Thu tu combo: Co (Doat Menh/Kho Tan) > Thiem Khieu > Xa Anh > [Hien Te Ran] > Bach Tuc > Hat Tam
        local bXaAnh = H.FindBuff(tar, me, ID_XA_ANH, NAME_XA_ANH, true)
        local nXaAnhLeft = bXaAnh and H.BuffRemainingSec(bXaAnh) or 0
        local bRecentXaAnh = (lastcast and lastcast(skXaAnh)) or ((nCurFrame - tDocKinhState.lastXaAnhFrame) < 24)
        local bThiemKhieu = H.FindBuff(tar, me, ID_THIEM_KHIEU, NAME_THIEM_KHIEU, true)
        local nThiemKhieuLeft = bThiemKhieu and H.BuffRemainingSec(bThiemKhieu) or 0
        local bNeedThiem = (not bThiemKhieu or nThiemKhieuLeft < 2.0) and H.IsSkillReady(me, skThiemKhieu, 8)
        local bNeedXaAnh = (not bXaAnh or nXaAnhLeft < 2.0) and not bRecentXaAnh and H.IsSkillReady(me, skXaAnh, 8)

        -- 5b. Pet Ran: Hien Te (off-GCD) sau khi Thiem Khieu & Xa Anh da len.
        -- Chi cho khi Bach Tuc dang hoi chieu rieng con duoi 2s (0 < CD < 2s); cac truong hop khac hien te binh thuong.
        local bWaitBachTucForSac = false
        if me.GetSkillCDProgress then
            local nBTLvl = (me.GetSkillLevel and me.GetSkillLevel(skBachTuc)) or 1
            if nBTLvl <= 0 then nBTLvl = 1 end
            local okCD, bCool, nLeft, nTotal = pcall(function() return me.GetSkillCDProgress(skBachTuc, nBTLvl) end)
            if okCD and bCool then
                local fps = (GLOBAL and GLOBAL.GAME_FPS) or 16
                local nLeftSec = (tonumber(nLeft) or 0) / fps
                local nTotalSec = (tonumber(nTotal) or 0) / fps
                if nTotalSec > 2.0 and nLeftSec > 0 and nLeftSec < 2.0 then
                    bWaitBachTucForSac = true
                end
            end
        end
        local nGCDLeftSec = 0
        if me.GetSkillCDProgress then
            local okGCD, bCoolGCD, nLeftGCD = pcall(function() return me.GetSkillCDProgress(53, 1) end)
            if okGCD and bCoolGCD and tonumber(nLeftGCD or 0) > 0 then
                local fps = (GLOBAL and GLOBAL.GAME_FPS) or 16
                nGCDLeftSec = tonumber(nLeftGCD) / fps
            end
        end
        if nGCDLeftSec == 0 and (nCurFrame - tDocKinhState.lastXaAnhFrame) >= 0 and (nCurFrame - tDocKinhState.lastXaAnhFrame) < 16 then
            local fps = (GLOBAL and GLOBAL.GAME_FPS) or 16
            nGCDLeftSec = 1.5 - ((nCurFrame - tDocKinhState.lastXaAnhFrame) / fps)
        end
        local bThiemOnRealCD = false
        if me.GetSkillCDProgress then
            local nTKLvl = (me.GetSkillLevel and me.GetSkillLevel(skThiemKhieu)) or 1
            if nTKLvl <= 0 then nTKLvl = 1 end
            local okTK, bCoolTK, nLeftTK, nTotalTK = pcall(function() return me.GetSkillCDProgress(skThiemKhieu, nTKLvl) end)
            if okTK and bCoolTK and tonumber(nLeftTK or 0) > 0 and (tonumber(nTotalTK or 0) / ((GLOBAL and GLOBAL.GAME_FPS) or 16)) > 2.0 then
                bThiemOnRealCD = true
            end
        end
        local bHasThiemForSac = (bThiemKhieu ~= nil and nThiemKhieuLeft >= 2.0) or bThiemOnRealCD
        local bHasXaAnhForSac = (bXaAnh ~= nil and nXaAnhLeft >= 2.0) or bRecentXaAnh
        if bIsSnakePet and bHienTeReady and not bHasHienTeBuff and bHasThiemForSac and bHasXaAnhForSac and not bWaitBachTucForSac and nGCDLeftSec < 0.5 then
            if H.SendSkill(me, skHienTe, "Cổ Trùng Hiến Tế", true) then
                return true
            end
        end

        if H.IsGCD(me) then return false end

        -- a) Thiem Khieu (DoT 12s)
        if bNeedThiem then
            return H.SendSkill(me, skThiemKhieu, "Thiềm Khiếu", bHasHienTeBuff)
        end

        -- b) Xa Anh (DoT 12s, chong danh lap khi vua niem)
        if bNeedXaAnh then
            if H.SendSkill(me, skXaAnh, "Xà Ảnh", bHasHienTeBuff) then
                tDocKinhState.lastXaAnhFrame = nCurFrame
                return true
            end
        end

        -- c) Bach Tuc (sau Hien Te Ran de an buff 50%)
        if H.IsSkillReady(me, skBachTuc, 8) then
            return H.SendSkill(me, skBachTuc, "Bách Túc", bHasHienTeBuff)
        end

        -- d) Di chuyen hoac can hut mana voi Kho Tan Co -> Thien Ti / Xa Anh
        if bMoving and H.IsSkillReady(me, skThienTi, 8) then
            return H.SendSkill(me, skThienTi, "Thiên Ti", false)
        end
        if bMoving and not bXaAnh and H.IsSkillReady(me, skXaAnh, 8) then
            return H.SendSkill(me, skXaAnh, "Xà Ảnh", false)
        end

        -- e) Hat Tam: filler dung yen (khong dung neu Bach Tuc dang san sang / vua cast)
        local bBachTucReady = false
        if me.GetSkillCDProgress then
            local okCD, bCool, nLeft = pcall(function() return me.GetSkillCDProgress(skBachTuc, 1) end)
            if okCD and (not bCool or tonumber(nLeft or 0) <= 0) then
                bBachTucReady = true
            end
        end
        local nLastBT = tSkillCastFrame and tSkillCastFrame[skBachTuc] or -999
        local bBTPending = (nCurFrame - nLastBT) >= 0 and (nCurFrame - nLastBT) < 10

        if not bMoving and not bBachTucReady and not bBTPending and H.IsSkillReady(me, skHatTam, 4) then
            return H.SendSkill(me, skHatTam, "Hạt Tâm", bHasHienTeBuff)
        end

        return false
    end

    return {run = Run, defaultScript = DEFAULT_NGUDOC_DOCKINH_MACRO}
end

local function CreateBoThien(deps)
    local H = xMacro.Schools.BuildCombatHelpers(deps)

    local ID_CO_HOAC = {[2236] = true}
    local ID_NU_OA = {[2230] = true}
    local NAME_CO_HOAC = {"Cổ Hoặc Chúng Sinh", "Co Hoac Chung Sinh", "蛊惑众生"}
    local NAME_NU_OA = {"Nữ Oa Vá Trời", "Nu Oa Va Troi", "女娲补天"}

    local function Run()
        local me = GetClientPlayer()
        if not me then return false end

        local nStand = (MOVE_STATE and MOVE_STATE.ON_STAND) or 0
        local bMoving = (me.nMoveState or 0) ~= nStand

        local skBichDiep = H.ResolveSkill(2965, "Bích Điệp Dẫn", "Bich Diep Dan")
        local skNuOa = H.ResolveSkill(2230, "Nữ Oa Vá Trời", "Nu Oa Va Troi")
        local skBangTam = H.ResolveSkill(2231, "Băng Tàm Khiên Ti", "Bang Tam Khien Ti")
        local skTuyVu = H.ResolveSkill(2232, "Túy Vũ Cửu Thiên", "Tuy Vu Cuu Thien")
        local skThanhThu = H.ResolveSkill(2233, "Thánh Thủ Chức Thiên", "Thanh Thu Chuc Thien")
        local skDinhCo = H.ResolveSkill(2234, "Đỉnh Cổ Tiên Vương", "Dinh Co Tien Vuong")
        local skThienDiep = H.ResolveSkill(2235, "Thiên Điệp Thổ Thụy", "Thien Diep Tho Thuy")
        local skCoHoac = H.ResolveSkill(2236, "Cổ Hoặc Chúng Sinh", "Co Hoac Chung Sinh")
        local skHienTe = H.ResolveSkill(2226, "Cổ Trùng Hiến Tế", "Co Trung Hien Te")

        -- 1. Bao ve Thien Diep Tho Thuy & Bang Tam Khien Ti
        local bIsPreparing, dwPrepID = false, 0
        if me.GetSkillPrepareState then
            local okP, prep, pid = pcall(function() return me.GetSkillPrepareState() end)
            if okP and prep then bIsPreparing, dwPrepID = true, tonumber(pid) or 0 end
        end
        local okOT, nOT = pcall(function() return me.GetOTActionState() end)
        local bIsOT = okOT and tonumber(nOT or 0) ~= 0
        if bIsPreparing or bIsOT then
            if bMoving and dwPrepID == skBangTam and me.StopCurrentAction then
                pcall(function() return me.StopCurrentAction() end)
            end
            return false
        end

        local nLife = (me.nMaxLife and me.nMaxLife > 0) and (me.nCurrentLife / me.nMaxLife) or 1
        local nMana = (me.nMaxMana and me.nMaxMana > 0) and (me.nCurrentMana / me.nMaxMana) or 1
        local bHasPet = H.CheckPet and H.CheckPet() or false

        -- 2. Goi Bich Diep & Sinh ton
        if not bHasPet and not bMoving and not H.IsGCD(me) and H.IsSkillReady(me, skBichDiep, 16) then
            return H.SendSkill(me, skBichDiep, "Bích Điệp Dẫn", false)
        end
        if nLife < 0.30 and bHasPet and H.IsSkillReady(me, skHienTe, 24) then
            return H.SendSkill(me, skHienTe, "Cổ Trùng Hiến Tế", true)
        end
        if nLife < 0.40 and H.IsSkillReady(me, skNuOa, 24) then
            return H.SendSkill(me, skNuOa, "Nữ Oa Vá Trời", true)
        end

        local tar = (H.GetCurrentTargetObject and H.GetCurrentTargetObject()) or me
        local nTarLife = (tar and tar.nMaxLife and tar.nMaxLife > 0) and (tar.nCurrentLife / tar.nMaxLife) or nLife

        if H.IsGCD(me) then return false end

        -- 3. Cap cuu nguy kich
        if nTarLife < 0.40 and H.IsSkillReady(me, skThanhThu, 16) then
            return H.SendSkill(me, skThanhThu, "Thánh Thủ Chức Thiên", true)
        end
        if nTarLife < 0.45 and not bMoving and H.IsSkillReady(me, skThienDiep, 24) then
            return H.SendSkill(me, skThienDiep, "Thiên Điệp Thổ Thụy", true)
        end

        -- 4. Duy tri Co Hoac Chung Sinh & Nu Oa Va Troi
        local bHasCoHoac = H.FindBuff(tar, me, ID_CO_HOAC, NAME_CO_HOAC, true) ~= nil
        if nTarLife < 0.85 and not bHasCoHoac and H.IsSkillReady(me, skCoHoac, 24) then
            return H.SendSkill(me, skCoHoac, "Cổ Hoặc Chúng Sinh", false)
        end
        if nTarLife < 0.65 and H.IsSkillReady(me, skNuOa, 24) then
            return H.SendSkill(me, skNuOa, "Nữ Oa Vá Trời", true)
        end

        local bHasNuOa = H.FindBuff(me, me, ID_NU_OA, NAME_NU_OA, false) ~= nil

        -- 5. Tri lieu khi di chuyen
        if bMoving then
            if nTarLife < 0.85 and H.IsSkillReady(me, skThanhThu, 16) then
                return H.SendSkill(me, skThanhThu, "Thánh Thủ Chức Thiên", bHasNuOa)
            end
            if H.IsSkillReady(me, skTuyVu, 8) then
                return H.SendSkill(me, skTuyVu, "Túy Vũ Cửu Thiên", bHasNuOa)
            end
            return false
        end

        -- 6. Tri lieu khi dung yen
        if nMana < 0.65 and not me.bFightState and H.IsSkillReady(me, skDinhCo, 32) then
            return H.SendSkill(me, skDinhCo, "Đỉnh Cổ Tiên Vương", false)
        end
        if nTarLife < 0.75 and H.IsSkillReady(me, skBangTam, 4) then
            return H.SendSkill(me, skBangTam, "Băng Tàm Khiên Ti", bHasNuOa)
        end
        if nTarLife < 0.95 and H.IsSkillReady(me, skTuyVu, 8) then
            return H.SendSkill(me, skTuyVu, "Túy Vũ Cửu Thiên", bHasNuOa)
        end
        if H.IsSkillReady(me, skBangTam, 4) then
            return H.SendSkill(me, skBangTam, "Băng Tàm Khiên Ti", bHasNuOa)
        end

        return false
    end

    return {run = Run, defaultScript = DEFAULT_NGUDOC_BOTHIEN_MACRO}
end

-- Publish deferred factories; module loading does not require Core or Registry yet.
xMacro = xMacro or {}
xMacro.SchoolFactories = xMacro.SchoolFactories or {}
xMacro.SchoolFactories.NguDoc = xMacro.SchoolFactories.NguDoc or {}
if xMacro.SchoolProfiles and xMacro.SchoolProfiles.NguDoc then
    xMacro.SchoolProfiles.NguDoc.DocKinh = nil
    xMacro.SchoolProfiles.NguDoc.BoThien = nil
end
xMacro.SchoolFactories.NguDoc.DocKinh = CreateDocKinh
xMacro.SchoolFactories.NguDoc.BoThien = CreateBoThien
