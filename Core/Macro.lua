--	宏命令：
--	skill		[条件]技能			执行技能
--	cbuff		[条件]BUFF			取消自身buff
--	umwp		[条件]				卸载身上的武器
--	omwp		[条件]武器			挂载背包中的武器
--	use			[条件]物品			使用特效装备
--	item		[条件]物品			使用背包物品
--	talk		[条件]喊话			在近聊喊话
--	config							配置宏的运行

--	config	支持参数 (channel-on/channel-off)
--	保护引导或不保护引导；before:[条件]和before:null
--	/config 保护引导  说明：引导技能不会被打断，例如纯阳的[凝神聚气]，秀秀的[玳弦急曲]
--	/config before:null  说明：清空设置的预判断
--	/config before:[buff:调息]  说明：该宏下面的所有宏指令，都会附加判断这个设置的条件

--	参数判断
--	参数间的逻辑运算：“,”分隔表示且，“;”分隔表示或，支持“;”或分组判断
--	参数内的逻辑运算：|表示或 -表示且
--	参数内的关系运算：>,<,=,<=,>=
--	参数内凡是有关系对比的，就支持所有关系运算

--	===============参数列表======================
--	自身基础状态
--	mounted/horse		自身在马上
--	unmounted/nohorse	自身不在马上
--	combat/fight		战斗中
--	nocombat/nofight	不在战斗中
--	status				自身在状态						status:run|jump
--	nostatus			自身不在状态					nostatus:run
--	qidian				自身的职业点数					qidian>3
--	life				自身生命比						life>0.5
--	mana				自身内力比						mana<=0.3
--	cd					指定技能冷却中					cd:龙吟|灭 或 cd:龙吟-灭
--	nocd				指定技能不在冷却中				nocd:金刚诀|金刚怒目 或 nocd:金刚诀-金刚怒目
--	cdtime				指定技能冷却时间符合条件		cdtime:定军>5|龙吟>1 或 cdtime:定军>5-龙吟>1
--	mount				自身内功						mount:太虚剑意|傲血战意 或 mount:太虚剑意
--	nomount				自身内功不为指定内攻			nomount:太虚剑意|傲血战意
--	rage				自身剑气						rage>80
--	target				目标类型						target:npc 或 target:player 或 target:boss
--	pet					有宠物							pet 或 pet:玉蟾
--	nopet				无宠物							nopet 或 nopet:玉蟾
--	tm/energy			唐门神机值						tm>80
--	otaction/ota		自身读条						otaction 判断所有读条状态 或 ota:四象轮回>0.5|生太极 判断普通技能读条
--	nootaction			自身不读条
--	puppet				有千机变
--	nopuppet			无千机变
--	bomb				判断唐门暗藏杀机个数			bomb>1 或 bomb=3 或 bomb<1
--	moon				判断明教月能量					moon>50 或 moon>sun
--	sun					判断明教日能量					sun>50 或 sun>moon
--	fullmoon			满月
--	fullsun				满日
--	nofullmoon			没满月
--	nofullsun			没满日
--	moonhit				[幽月轮]下一次命中目标是第几段	moonhit=3
--	sunhit				[赤日轮]下一次命中目标是第几段	sunhit>=2
--	aura/qichang		判断对自己有效的气场			aura:生太极-吞日月  或  aura:破苍穹<3|生太极<3	支持“或”“ 且” 判断，数字为剩余气场时间判断
--	noaura/noqichang	判断无气场						noaura:生太极-吞日月 	支持“ 且” 判断
--	hatred				自身仇恨值						hatred>70

--	自身BUFF判断
--	buff				自身有BUFF						buff:破风 或 buff:破风>5 或 buff:破风>5|定军 或buff:破风-定军，BUFF支持ID判断，如tbuff:破风(123)>5|定军
--	nobuff				自身无BUFF						nobuff:破风-流血 或 nobuff:破风|流血，BUFF支持ID判断
--	bufftime			自身指定BUFF的时间符合条件		bufftime:破风>3|定军<5 或 bufftime:破风<3 或 bufftime:破风>3-定军<5，BUFF支持ID判断
--	btype				自身有指定类型的增益BUFF		btype:外攻 或 btype:外攻|阳性	支持类型：外攻,阳性,混元,阴性,毒性,蛊
--	detype				自身有指定类型的减益BUFF		detype:外攻 或 detype:外攻|阳性	支持类型：外攻,阳性,混元,阴性,点穴,毒性,蛊

--	目标基础状态
--	tstatus				目标在状态						tstatus:run|jump
--	tnostatus			目标不在状态					tnostatus:run
--	tlife				目标生命比						tlife>0.5
--	tname				目标名字						tname:破风|流血
--	tnoname				目标名字不为指定名字			tnoname:破风|流血
--	distance			目标和自己的距离				distance>3
--	prepare				目标读条						prepare 或 prepare:七星拱瑞 或 prepare:化三清>0.5|生太极
--	tmana				目标内力比						tmana>0.5 或 tmana<0.5 或 tmana=0.5
--	exists				目标存在
--	noexists			目标不存在
--	dead				目标死亡
--	nodead				目标未死亡

--	目标BUFF判断
--	tbuff				目标Buff						tbuff:破风>5|定军 或 tbuff:破风>5-定军，BUFF支持ID判断，如tbuff:破风(123)>5|定军
--	mbuff				目标身上所属自己的Buff			mbuff:破风>5|定军 或 mbuff:破风>5-定军，BUFF支持ID判断
--	tnobuff				目标无BUFF						tnobuff:破风-流血 或 tnobuff:破风|流血，BUFF支持ID判断
--	nombuff				目标身上无所属自己的Buff		nombuff:破风-流血 或 nombuff:破风|流血，BUFF支持ID判断
--	tbufftime			目标Buff时间					tbufftime:破风>3|定军<5 或 tbufftime:破风<3-定军<2，BUFF支持ID判断
--	mbufftime			目标身上所属自己的Buff时间		mbufftime:破风>3|定军<5 或 mbufftime:破风<3-定军<2，BUFF支持ID判断
--	tbtype				目标Buff类型					tbtype:外攻 或 tbtype:外攻|阳性	支持类型：外攻,阳性,混元,阴性,毒性,蛊
--	tdetype				目标Debuff类型					tdetype:外攻 或 tdetype:外攻|阳性	支持类型：外攻,阳性,混元,阴性,点穴,毒性,蛊

--	目标的目标判断
--	ttlife				目标的目标的生命				ttlife>0.3
--	ttforce				目标的目标的门派				ttforce:藏剑|纯阳|万花 或 ttforce:藏剑

--	扩展技能
--	中断读条/打断
--	后跳
-- 	stopota/dừng
-- 	Rút lui
-- 	Ngồi thiền/Điều tức
--	Nhảy lùi

--	唐门技能
--	攻击				千机变攻击
--	停止				千机变停止
--	连弩				千机变变形连弩
--	重弩				千机变变形重弩
--	毒刹				千机变变形毒刹

local pairs, ipairs, tonumber, tostring = pairs, ipairs, tonumber, tostring

if not SplitString then
	function SplitString(szText, szDelimiter)
		szText = tostring(szText or "")
		szDelimiter = szDelimiter or ","
		local t = {}
		if szDelimiter == "" then
			table.insert(t, szText)
			return t
		end
		local pattern = "[^%" .. szDelimiter .. "]+"
		for match in string.gmatch(szText, pattern) do
			table.insert(t, match)
		end
		return t
	end
end

if not StringFindW then
	function StringFindW(szText, szPattern)
		if not szText or not szPattern then return nil end
		return string.find(szText, szPattern, 1, true)
	end
end

function GetTargetHandle(a, b)
	if not a and not b then return nil end
	local id1 = (type(a) == "number" and a > 0) and a or nil
	local id2 = (type(b) == "number" and b > 0) and b or nil

	-- Uu tien entity ID (> 10) vi dwID cua quai/nguoi choi luon lon hon targetType (1, 2, 3)
	if id2 and id2 > 10 and GetNpc then
		local ok, npc = pcall(GetNpc, id2)
		if ok and npc and npc.dwID then return npc end
	end
	if id1 and id1 > 10 and GetNpc then
		local ok, npc = pcall(GetNpc, id1)
		if ok and npc and npc.dwID then return npc end
	end
	if id2 and id2 > 10 and GetPlayer then
		local ok, pl = pcall(GetPlayer, id2)
		if ok and pl and pl.dwID then return pl end
	end
	if id1 and id1 > 10 and GetPlayer then
		local ok, pl = pcall(GetPlayer, id1)
		if ok and pl and pl.dwID then return pl end
	end
	if id1 and GetNpc then
		local ok, npc = pcall(GetNpc, id1)
		if ok and npc and npc.dwID then return npc end
	end
	if id2 and GetNpc then
		local ok, npc = pcall(GetNpc, id2)
		if ok and npc and npc.dwID then return npc end
	end
	return nil
end

local tAllSkill = {}
local tNpcList = {}
local bProtectChannelSkill = true
local szBeforeCmd = ""
local bAttackState = false
local szLastOTA = nil
local tSkillBox = {}

local dwCurrentTargetID = 0
local dwTargetRank = 0
local dwMyHatred = 0

local dwLastSunTime = 0
local dwLastMoonTime = 0
local nNextMoonLevel = 1
local nNextSunLevel = 1
local tMoonSkill = {[4024] = 1,[4025] = 2,[4026] = 3}
local tSunSkill =  {[4028] = 1,[4029] = 2,[4030] = 3}

local tChannelSkill = {[545] = true, [3110] = true, [5268] = true, [2235] = true, [2209] = true, [2231] = true, [2232] = true, [300] = true, [368] = true, [567] = true}
local tOffGCDSkill = {[2214] = true, [2215] = true, [2216] = true, [2226] = true, [2227] = true, [2230] = true, [2236] = true, [2472] = true, [2477] = true, [300] = true, [307] = true, [313] = true}
local tGroundTargetSkill = {[2212] = 3}
local nGlobalCastLockUntil = 0
local dwCurrentChannelSkillID = 0

-- Watchdog: neu trang thai OT (cast/channel) ket > 3s thi coi nhu treo, cho macro chay tiep.
local nOTBusySince = 0
local function IsOTStuck(me)
	if not me or not GetTime then return false end
	local okOT, nOT = pcall(function() return me.GetOTActionState() end)
	if not okOT or tonumber(nOT or 0) == 0 then
		nOTBusySince = 0
		return false
	end
	local now = GetTime()
	if nOTBusySince == 0 then nOTBusySince = now end
	return now - nOTBusySince > 3000
end

local nNgungThanCooldownUntilFrame = 0

local function IsChannelingNgungThan(me)
	if not me then return false end
	local okOT, nOT = pcall(function() return me.GetOTActionState() end)
	if not okOT or tonumber(nOT or 0) ~= 2 then
		dwCurrentChannelSkillID = 0
		return false
	end
	if dwCurrentChannelSkillID == 300 then
		return true
	end
	if dwCurrentChannelSkillID == 368 then
		return false
	end
	if me.GetSkillPrepareState then
		local okP, bPrep, dwID = pcall(function() return me.GetSkillPrepareState() end)
		if okP and tonumber(dwID or 0) == 300 then
			dwCurrentChannelSkillID = 300
			return true
		end
		if okP and tonumber(dwID or 0) == 368 then
			dwCurrentChannelSkillID = 368
			return false
		end
	end
	if szLastOTA and (szLastOTA == "Ngưng Thần Tụ Khí" or szLastOTA == "Ngung Than Tu Khi" or szLastOTA == "凝神聚气" or string.find(szLastOTA, "Ngưng Thần") or string.find(szLastOTA, "Ngung Than") or string.find(szLastOTA, "凝神")) then
		dwCurrentChannelSkillID = 300
		return true
	end
	if szLastOTA and (szLastOTA == "Lục Hợp Độc Tôn" or szLastOTA == "Luc Hop Doc Ton" or szLastOTA == "六合独尊" or string.find(szLastOTA, "Lục Hợp") or string.find(szLastOTA, "Luc Hop") or string.find(szLastOTA, "六合")) then
		dwCurrentChannelSkillID = 368
		return false
	end
	-- Thuan Duong (dwForceID == 5): Chi co 2 chieu channel la Ngung Than (300) va Luc Hop (368).
	-- Neu khong phai Luc Hop (368) thi chac chan la Ngung Than Tu Khi (dung cho ca Kiem 10014 lan Khi 10015)!
	if me.dwForceID == 5 then
		if dwCurrentChannelSkillID ~= 368 then
			dwCurrentChannelSkillID = 300
			return true
		end
	end
	return false
end

local tPet = {
	[9956] = "Thánh Hạt",
	[9996] = "Phong Ngô",
	[9997] = "Thiên Thù",
	[9998] = "Linh Xà",
	[9999] = "Ngọc Thiềm",
	[14965] = "Bích Điệp",
}

local tPetAliases = {
	[9956] = {["Thánh Hạt"] = true, ["Thanh Hat"] = true, ["thanh hat"] = true, ["圣蝎"] = true},
	[9996] = {["Phong Ngô"] = true, ["Phong Ngo"] = true, ["phong ngo"] = true, ["风蜈"] = true},
	[9997] = {["Thiên Thù"] = true, ["Thien Thu"] = true, ["thien thu"] = true, ["天蛛"] = true},
	[9998] = {["Linh Xà"] = true, ["Linh Xa"] = true, ["linh xa"] = true, ["灵蛇"] = true},
	[9999] = {["Ngọc Thiềm"] = true, ["Ngoc Thiem"] = true, ["ngoc thiem"] = true, ["玉蟾"] = true},
	[14965] = {["Bích Điệp"] = true, ["Bich Diep"] = true, ["bich diep"] = true, ["碧蝶"] = true},
}

local tPuppet = {
	[16174] = "Thiên Cơ Nỏ",
	[16175] = "Liên Nỏ",
	[16176] = "Trọng Nỏ",
	[16177] = "Độc Sát",
}

local tPuppetSkill = {
	["Liên Nỏ"] = {3368, 1},
	["Trọng Nỏ"] = {3369, 1},
	["Độc Sát"] = {3370, 1},
	["Tấn công"] = {3360, 1},
	["Dừng"] = {3382, 1}
}

local tAuraList = {
	[4982] = 8, 	--镇山河
	[3080] = 24,	--化三清
	[4976] = 24, 	--生太极
	[4981] = 24, 	--吞日月
	[4977] = 24, 	--破苍穹
	[4978] = 8, 	--冲阴阳
	[4979] = 24, 	--凌太虚
	[4980] = 24, 	--碎星辰
}

local tDetachType = {
	["btype"] = {
		[1] = "Ngoại công",
		[3] = "Dương tính",
		[5] = "Hỗn nguyên",
		[7] = "Âm tính",
		[11] = "Độc tính",
		[13] = "Nội"
	},
	["detype"] = {
		[2] = "Ngoại công",
		[4] = "Dương tính",
		[6] = "Hỗn nguyên",
		[8] = "Âm tính",
		[10] = "Điểm huyệt",
		[12] = "Độc tính",
		[14] = "Nội"
	}
}

local tStatus = {
	["stand"]	= (MOVE_STATE and MOVE_STATE.ON_STAND) or 0,
	["walk"] 	= (MOVE_STATE and MOVE_STATE.ON_WALK) or 1,
	["run"]		= (MOVE_STATE and MOVE_STATE.ON_RUN) or 2,
	["jump"]	= (MOVE_STATE and MOVE_STATE.ON_JUMP) or 3,
	["swim"]	= (MOVE_STATE and MOVE_STATE.ON_SWIM) or 4,
	["swimjump"]= (MOVE_STATE and MOVE_STATE.ON_SWIM_JUMP) or 5,
	["float"]	= (MOVE_STATE and MOVE_STATE.ON_FLOAT) or 6,
	["sit"]		= (MOVE_STATE and MOVE_STATE.ON_SIT) or 7,
	["down"]	= (MOVE_STATE and MOVE_STATE.ON_KNOCKED_DOWN) or 8,
	["bacl"]	= (MOVE_STATE and MOVE_STATE.ON_KNOCKED_BACK) or 9,
	["off"]		= (MOVE_STATE and MOVE_STATE.ON_KNOCKED_OFF) or 10,
	["halt"]	= (MOVE_STATE and MOVE_STATE.ON_HALT) or 11,
	["freeze"]	= (MOVE_STATE and MOVE_STATE.ON_FREEZE) or 12,
	["entrap"]	= (MOVE_STATE and MOVE_STATE.ON_ENTRAP) or 13,
	["autofly"]	= (MOVE_STATE and MOVE_STATE.ON_AUTO_FLY) or 14,
	["death"]	= (MOVE_STATE and MOVE_STATE.ON_DEATH) or 15,
	["dash"]	= (MOVE_STATE and MOVE_STATE.ON_DASH) or 16,
	["pull"]	= (MOVE_STATE and MOVE_STATE.ON_PULL) or 17,
	["repulsed"]= (MOVE_STATE and MOVE_STATE.ON_REPULSED) or 18,
	["rise"]	= (MOVE_STATE and MOVE_STATE.ON_RISE) or 19,
	["skid"]	= (MOVE_STATE and MOVE_STATE.ON_SKID) or 20,
}

local tEquipmentPos = {}
local function GetEquipmentPosList()
	if #tEquipmentPos == 0 and EQUIPMENT_INVENTORY then
		tEquipmentPos = {
			EQUIPMENT_INVENTORY.MELEE_WEAPON,
			EQUIPMENT_INVENTORY.BIG_SWORD,
			EQUIPMENT_INVENTORY.RANGE_WEAPON,
			EQUIPMENT_INVENTORY.CHEST,
			EQUIPMENT_INVENTORY.HELM,
			EQUIPMENT_INVENTORY.AMULET,
			EQUIPMENT_INVENTORY.LEFT_RING,
			EQUIPMENT_INVENTORY.RIGHT_RING,
			EQUIPMENT_INVENTORY.WAIST,
			EQUIPMENT_INVENTORY.PENDANT,
			EQUIPMENT_INVENTORY.PANTS,
			EQUIPMENT_INVENTORY.BOOTS,
			EQUIPMENT_INVENTORY.BANGLE,
		}
	end
	return tEquipmentPos
end

--------------------------------------------------------

--------------------------------------------------------
local RoleCache = {}
function RoleCache:New()
	local o = {}
	setmetatable(o, self)
	self.__index = self
	return o
end

function RoleCache:Set(data)
	self.data = data
end

function RoleCache:Get()
	return self.data
end

local MeCache, TarCache = RoleCache:New(), RoleCache:New()
local tSkillCastFrame = {}
local tLastCast = {}

--------------------------------------------------------

--------------------------------------------------------
local function print(...)
	local a = {...}
	for i, v in ipairs(a) do
		a[i] = tostring(v)
	end
	OutputMessage("MSG_SYS", "[xMacro]" .. table.concat(a, "\t") .. "\n" )
end


local function Compare(szCmp, szRes, szTar)
	local nRes, nTar = tonumber(szRes), tonumber(szTar)
	if not nRes or not nTar then return false end
	if szCmp == "=" or szCmp == "==" then
		return nRes == nTar
	elseif szCmp == ">" then
		return nRes > nTar
	elseif szCmp == "<" then
		return nRes < nTar
	elseif szCmp == ">=" then
		return nRes >= nTar
	elseif szCmp == "<=" then
		return nRes <= nTar
	end
	return false
end


local tCanonicalSkillNames = {
	["Hat Tam"] = "Hạt Tâm", ["hat tam"] = "Hạt Tâm", ["蝎心"] = "Hạt Tâm",
	["Xa Anh"] = "Xà Ảnh", ["xa anh"] = "Xà Ảnh", ["蛇影"] = "Xà Ảnh",
	["Thiem Khieu"] = "Thiềm Khiếu", ["thiem khieu"] = "Thiềm Khiếu", ["蟾啸"] = "Thiềm Khiếu",
	["Bach Tuc"] = "Bách Túc", ["bach tuc"] = "Bách Túc", ["百足"] = "Bách Túc",
	["Thien Ti"] = "Thiên Ti", ["thien ti"] = "Thiên Ti", ["千丝"] = "Thiên Ti",
	["Doat Menh Co"] = "Đoạt Mệnh Cổ", ["doat menh co"] = "Đoạt Mệnh Cổ", ["夺命蛊"] = "Đoạt Mệnh Cổ",
	["Me Tam Co"] = "Mê Tâm Cổ", ["me tam co"] = "Mê Tâm Cổ", ["迷心蛊"] = "Mê Tâm Cổ",
	["Kho Tan Co"] = "Khô Tàn Cổ", ["kho tan co"] = "Khô Tàn Cổ", ["枯残蛊"] = "Khô Tàn Cổ",
	["Huyen Co"] = "Huyễn Cổ", ["huyen co"] = "Huyễn Cổ", ["幻蛊"] = "Huyễn Cổ",
	["Mien Co"] = "Miên Cổ", ["mien co"] = "Miên Cổ", ["眠蛊"] = "Miên Cổ",
	["Phuong Hoang Co"] = "Phượng Hoàng Cổ", ["phuong hoang co"] = "Phượng Hoàng Cổ", ["凤凰蛊"] = "Phượng Hoàng Cổ",
	["Huyen Thuy Co"] = "Huyền Thủy Cổ", ["huyen thuy co"] = "Huyền Thủy Cổ", ["玄水蛊"] = "Huyền Thủy Cổ",
	["Thanh Hat Dan"] = "Thánh Hạt Dẫn", ["thanh hat dan"] = "Thánh Hạt Dẫn", ["圣蝎引"] = "Thánh Hạt Dẫn",
	["Ngoc Thiem Dan"] = "Ngọc Thiềm Dẫn", ["ngoc thiem dan"] = "Ngọc Thiềm Dẫn", ["玉蟾引"] = "Ngọc Thiềm Dẫn",
	["Linh Xa Dan"] = "Linh Xà Dẫn", ["linh xa dan"] = "Linh Xà Dẫn", ["灵蛇引"] = "Linh Xà Dẫn",
	["Phong Ngo Dan"] = "Phong Ngô Dẫn", ["phong ngo dan"] = "Phong Ngô Dẫn", ["风蜈引"] = "Phong Ngô Dẫn",
	["Thien Thu Dan"] = "Thiên Thù Dẫn", ["thien thu dan"] = "Thiên Thù Dẫn", ["天蛛引"] = "Thiên Thù Dẫn",
	["Co Trung Hien Te"] = "Cổ Trùng Hiến Tế", ["co trung hien te"] = "Cổ Trùng Hiến Tế", ["蛊虫献祭"] = "Cổ Trùng Hiến Tế",
	["Co Trung Cuong Bao"] = "Cổ Trùng Cuồng Bạo", ["co trung cuong bao"] = "Cổ Trùng Cuồng Bạo", ["蛊虫狂暴"] = "Cổ Trùng Cuồng Bạo",
	["Hoa Diep"] = "Hóa Điệp", ["hoa diep"] = "Hóa Điệp", ["化蝶"] = "Hóa Điệp",
	["Bich Diep Dan"] = "Bích Điệp Dẫn", ["bich diep dan"] = "Bích Điệp Dẫn", ["碧蝶引"] = "Bích Điệp Dẫn",
	["Nu Oa Va Troi"] = "Nữ Oa Vá Trời", ["nu oa va troi"] = "Nữ Oa Vá Trời", ["女娲补天"] = "Nữ Oa Vá Trời",
	["Bang Tam Khien Ti"] = "Băng Tàm Khiên Ti", ["bang tam khien ti"] = "Băng Tàm Khiên Ti", ["冰蚕牵丝"] = "Băng Tàm Khiên Ti",
	["Tuy Vu Cuu Thien"] = "Túy Vũ Cửu Thiên", ["tuy vu cuu thien"] = "Túy Vũ Cửu Thiên", ["醉舞九天"] = "Túy Vũ Cửu Thiên",
	["Thanh Thu Chuc Thien"] = "Thánh Thủ Chức Thiên", ["thanh thu chuc thien"] = "Thánh Thủ Chức Thiên", ["圣手织天"] = "Thánh Thủ Chức Thiên",
	["Dinh Co Tien Vuong"] = "Đỉnh Cổ Tiên Vương", ["dinh co tien vuong"] = "Đỉnh Cổ Tiên Vương", ["仙王蛊鼎"] = "Đỉnh Cổ Tiên Vương",
	["Thien Diep Tho Thuy"] = "Thiên Điệp Thổ Thụy", ["thien diep tho thuy"] = "Thiên Điệp Thổ Thụy", ["千蝶吐瑞"] = "Thiên Điệp Thổ Thụy",
	["Co Hoac Chung Sinh"] = "Cổ Hoặc Chúng Sinh", ["co hoac chung sinh"] = "Cổ Hoặc Chúng Sinh", ["蛊惑众生"] = "Cổ Hoặc Chúng Sinh",

	-- Thuần Dương
	["Tu Tuong Luan Hoi"] = "Tứ Tượng Luân Hồi", ["tu tuong luan hoi"] = "Tứ Tượng Luân Hồi", ["四象轮回"] = "Tứ Tượng Luân Hồi",
	["Luong Nghi Hoa Hinh"] = "Lưỡng Nghi Hóa Hình", ["luong nghi hoa hinh"] = "Lưỡng Nghi Hóa Hình", ["两仪化形"] = "Lưỡng Nghi Hóa Hình",
	["Luong Nghi"] = "Lưỡng Nghi Hóa Hình", ["luong nghi"] = "Lưỡng Nghi Hóa Hình",
	["Thai Cuc Vo Cuc"] = "Thái Cực Vô Cực", ["thai cuc vo cuc"] = "Thái Cực Vô Cực", ["太极无极"] = "Thái Cực Vô Cực",
	["Pha Thuong Khung"] = "Phá Thương Khung", ["pha thuong khung"] = "Phá Thương Khung", ["破苍穹"] = "Phá Thương Khung",
	["Bat Quai Dong Huyen"] = "Bát Quái Động Huyền", ["bat quai dong huyen"] = "Bát Quái Động Huyền", ["八卦洞玄"] = "Bát Quái Động Huyền",
	["Bat Quai"] = "Bát Quái Động Huyền", ["bat quai"] = "Bát Quái Động Huyền",
	["Luc Hop Doc Ton"] = "Lục Hợp Độc Tôn", ["luc hop doc ton"] = "Lục Hợp Độc Tôn", ["六合独尊"] = "Lục Hợp Độc Tôn",
	["Luc Hop"] = "Lục Hợp Độc Tôn", ["luc hop"] = "Lục Hợp Độc Tôn",
	["Chuyen Can Khon"] = "Chuyển Càn Khôn", ["chuyen can khon"] = "Chuyển Càn Khôn", ["转乾坤"] = "Chuyển Càn Khôn",
	["Tu Khi Dong Lai"] = "Tử Khí Đông Lai", ["tu khi dong lai"] = "Tử Khí Đông Lai", ["紫气东来"] = "Tử Khí Đông Lai",
	["Tu Khi"] = "Tử Khí Đông Lai", ["tu khi"] = "Tử Khí Đông Lai",
	["Ngung Than Tu Khi"] = "Ngưng Thần Tụ Khí", ["ngung than tu khi"] = "Ngưng Thần Tụ Khí", ["凝神聚气"] = "Ngưng Thần Tụ Khí",
	["Ngung Than"] = "Ngưng Thần Tụ Khí", ["ngung than"] = "Ngưng Thần Tụ Khí",
	["Toa Vong Vo Nga"] = "Tọa Vọng Vô Ngã", ["toa vong vo nga"] = "Tọa Vọng Vô Ngã", ["坐忘无我"] = "Tọa Vọng Vô Ngã",
	["Toa Vong"] = "Tọa Vọng Vô Ngã", ["toa vong"] = "Tọa Vọng Vô Ngã",
	["Bao Nguyen Thu Khuyet"] = "Bão Nguyên Thủ Khuyết", ["bao nguyen thu khuyet"] = "Bão Nguyên Thủ Khuyết", ["抱元守缺"] = "Bão Nguyên Thủ Khuyết",
	["Bao Nguyen Quy Nhat"] = "Bão Nguyên Quy Nhất", ["bao nguyen quy nhat"] = "Bão Nguyên Quy Nhất",
	["Bao Nguyen"] = "Bão Nguyên Thủ Khuyết", ["bao nguyen"] = "Bão Nguyên Thủ Khuyết",
	["Sinh Thai Cuc"] = "Sinh Thái Cực", ["sinh thai cuc"] = "Sinh Thái Cực", ["生太极"] = "Sinh Thái Cực",
	["Toai Tinh Than"] = "Toái Tinh Thần", ["toai tinh than"] = "Toái Tinh Thần", ["碎星辰"] = "Toái Tinh Thần",
	["Hoa Tam Thanh"] = "Hóa Tam Thanh", ["hoa tam thanh"] = "Hóa Tam Thanh", ["化三清"] = "Hóa Tam Thanh",
	["Lang Thai Hu"] = "Lăng Thái Hư", ["lang thai hu"] = "Lăng Thái Hư", ["凌太虚"] = "Lăng Thái Hư",
	["Thon Nhat Nguyet"] = "Thôn Nhật Nguyệt", ["thon nhat nguyet"] = "Thôn Nhật Nguyệt", ["吞日月"] = "Thôn Nhật Nguyệt",
	["Tran Son Ha"] = "Trấn Sơn Hà", ["tran son ha"] = "Trấn Sơn Hà", ["镇山河"] = "Trấn Sơn Hà",
	["Xung Am Duong"] = "Xung Âm Dương", ["xung am duong"] = "Xung Âm Dương", ["冲阴阳"] = "Xung Âm Dương",
	["Vo Nga Vo Kiem"] = "Vô Ngã Vô Kiếm", ["vo nga vo kiem"] = "Vô Ngã Vô Kiếm", ["无我无剑"] = "Vô Ngã Vô Kiếm",
	["Tam Hoan Sao Nguyet"] = "Tam Hoàn Sáo Nguyệt", ["tam hoan sao nguyet"] = "Tam Hoàn Sáo Nguyệt", ["三环套月"] = "Tam Hoàn Sáo Nguyệt",
	["Bat Hoang Quy Nguyen"] = "Bát Hoang Quy Nguyên", ["bat hoang quy nguyen"] = "Bát Hoang Quy Nguyên", ["八荒归元"] = "Bát Hoang Quy Nguyên",
	["Thien Dia Vo Cuc"] = "Thiên Địa Vô Cực", ["thien dia vo cuc"] = "Thiên Địa Vô Cực", ["天地无极"] = "Thiên Địa Vô Cực",
	["Kiem Phi Kinh Thien"] = "Kiếm Phi Kinh Thiên", ["kiem phi kinh thien"] = "Kiếm Phi Kinh Thiên", ["剑飞惊天"] = "Kiếm Phi Kinh Thiên",
	["Kiem Phi"] = "Kiếm Phi Kinh Thiên", ["kiem phi"] = "Kiếm Phi Kinh Thiên",
	["Nhan Kiem Hop Nhat"] = "Nhân Kiếm Hợp Nhất", ["nhan kiem hop nhat"] = "Nhân Kiếm Hợp Nhất", ["人剑合一"] = "Nhân Kiếm Hợp Nhất",
	["Nhan Kiem"] = "Nhân Kiếm Hợp Nhất", ["nhan kiem"] = "Nhân Kiếm Hợp Nhất",
	["Kiem Xung Am Duong"] = "Kiếm Xung Âm Dương", ["kiem xung am duong"] = "Kiếm Xung Âm Dương", ["剑冲阴阳"] = "Kiếm Xung Âm Dương",
	["Kiem Xung"] = "Kiếm Xung Âm Dương", ["kiem xung"] = "Kiếm Xung Âm Dương",
	["Bang Hu Ngu Phong"] = "Bằng Hư Ngự Phong", ["bang hu ngu phong"] = "Bằng Hư Ngự Phong", ["凭虚御风"] = "Bằng Hư Ngự Phong",
	["Bang Hu"] = "Bằng Hư Ngự Phong", ["bang hu"] = "Bằng Hư Ngự Phong",
	["The Van Tung"] = "Thê Vân Tung", ["the van tung"] = "Thê Vân Tung", ["梯云纵"] = "Thê Vân Tung",
	["Thao Quang Dưỡng Hối"] = "Thao Quang Dưỡng Hối",
	["Van Kiem Quy Tong"] = "Vạn Kiếm Quy Tông", ["van kiem quy tong"] = "Vạn Kiếm Quy Tông", ["万剑归宗"] = "Vạn Kiếm Quy Tông",
	["Thao Quang Duong Hoi"] = "Thao Quang Dưỡng Hối", ["thao quang duong hoi"] = "Thao Quang Dưỡng Hối", ["韬光养晦"] = "Thao Quang Dưỡng Hối",
	["Thao Quang"] = "Thao Quang Dưỡng Hối", ["thao quang"] = "Thao Quang Dưỡng Hối",
	["Dai Dao Vo Thuat"] = "Đại Đạo Vô Thuật", ["dai dao vo thuat"] = "Đại Đạo Vô Thuật", ["大道无术"] = "Đại Đạo Vô Thuật",
	["Dai Dao"] = "Đại Đạo Vô Thuật", ["dai dao"] = "Đại Đạo Vô Thuật",
	["Tam Tai Hoa Sinh"] = "Tam Tài Hóa Sinh", ["tam tai hoa sinh"] = "Tam Tài Hóa Sinh", ["三才化生"] = "Tam Tài Hóa Sinh",
	["That Tinh Cung Thuy"] = "Thất Tinh Củng Thụy", ["that tinh cung thuy"] = "Thất Tinh Củng Thụy", ["七星拱瑞"] = "Thất Tinh Củng Thụy",
	["Cuu Chuyen Quy Nhat"] = "Cửu Chuyển Quy Nhất", ["cuu chuyen quy nhat"] = "Cửu Chuyển Quy Nhất", ["九转归一"] = "Cửu Chuyển Quy Nhất",

	-- Minh Giáo
	["Ngan Nguyet Tram"] = "Ngân Nguyệt Trảm", ["ngan nguyet tram"] = "Ngân Nguyệt Trảm", ["银月斩"] = "Ngân Nguyệt Trảm",
	["Ngan Nguyet"] = "Ngân Nguyệt Trảm", ["ngan nguyet"] = "Ngân Nguyệt Trảm", ["银月"] = "Ngân Nguyệt Trảm",
	["Liet Nhat Tram"] = "Liệt Nhật Trảm", ["liet nhat tram"] = "Liệt Nhật Trảm", ["烈日斩"] = "Liệt Nhật Trảm",
	["Liet Nhat"] = "Liệt Nhật", ["liet nhat"] = "Liệt Nhật", ["烈日"] = "Liệt Nhật",
	["Am Tran Di Son"] = "Ám Trần Di Sơn", ["am tran di son"] = "Ám Trần Di Sơn", ["暗尘弥散"] = "Ám Trần Di Sơn",
	["Niet Ban Trung Sinh"] = "Niết Bàn Trùng Sinh", ["niet ban trung sinh"] = "Niết Bàn Trùng Sinh", ["涅槃重生"] = "Niết Bàn Trùng Sinh",
}

local function GetPlayerSkillInfo(szName)
	if not szName or szName == "" then return nil end
	local nID = tonumber(szName)
	if nID and nID > 0 then
		local me = GetClientPlayer()
		local dwLvl = (me and me.GetSkillLevel and me.GetSkillLevel(nID)) or 1
		if dwLvl <= 0 then dwLvl = 1 end
		return nID, dwLvl
	end
	if not tAllSkill or next(tAllSkill) == nil then
		local me = GetClientPlayer()
		if me and me.GetAllSkillList then
			tAllSkill = me.GetAllSkillList() or {}
		end
	end
	local szCanonical = tCanonicalSkillNames[szName] or tCanonicalSkillNames[string.lower(szName)]
	for k, v in pairs(tAllSkill) do
		local szSkillName = Table_GetSkillName(k, v)
		if szSkillName == szName or (szCanonical and szSkillName == szCanonical) then
			if k == 364 and (tonumber(v) or 0) < 12 then v = 12 end
			return k, v
		end
	end
	-- Static fallback cho Mon phai Van Hoa, That Tu & Ngu Doc (chuan 100% C++ Engine JX3)
	local tStatic = {
		-- Thuần Dương
		["Tọa Vọng Vô Ngã"]=305, ["Toa Vong Vo Nga"]=305, ["Tọa Vong Vô Ngã"]=305, ["Toa Vong"]=305, ["坐忘无我"]=305,
		["Sinh Thái Cực"]=358, ["Sinh Thai Cuc"]=358, ["sinh thai cuc"]=358, ["生太极"]=358,
		["Toái Tinh Thần"]=362, ["Toai Tinh Than"]=362, ["toai tinh than"]=362, ["碎星辰"]=362,
		["Thôn Nhật Nguyệt"]=363, ["Thon Nhat Nguyet"]=363, ["thon nhat nguyet"]=363, ["吞日月"]=363,
		["Trấn Sơn Hà"]=371, ["Tran Son Ha"]=371, ["tran son ha"]=371, ["镇山河"]=371,
		["Lăng Thái Hư"]=361, ["Lang Thai Hu"]=361, ["lang thai hu"]=361, ["凌太虚"]=361,
		["Phá Thương Khung"]=359, ["Pha Thuong Khung"]=359, ["pha thuong khung"]=359, ["破苍穹"]=359,
		["Hóa Tam Thanh"]=357, ["Hoa Tam Thanh"]=357, ["hoa tam thanh"]=357, ["化三清"]=357,
		["Xung Âm Dương"]=360, ["Xung Am Duong"]=360, ["xung am duong"]=360, ["冲阴阳"]=360,
		["Bão Nguyên Thủ Khuyết"]=302, ["Bao Nguyen Thu Khuyet"]=302, ["Bão Nguyên Quy Nhất"]=302, ["Bao Nguyen Quy Nhat"]=302, ["Bão Nguyên"]=302, ["Bao Nguyen"]=302, ["抱元守缺"]=302,
		["Lưỡng Nghi Hóa Hình"]=301, ["Luong Nghi Hoa Hinh"]=301, ["luong nghi hoa hinh"]=301, ["两仪化形"]=301,
		["Tứ Tượng Luân Hồi"]=367, ["Tu Tuong Luan Hoi"]=367, ["tu tuong luan hoi"]=367, ["四象轮回"]=367,
		["Thái Cực Vô Cực"]=306, ["Thai Cuc Vo Cuc"]=306, ["thai cuc vo cuc"]=306, ["太极无极"]=306,
		["Ngưng Thần Tụ Khí"]=300, ["Ngung Than Tu Khi"]=300, ["ngung than tu khi"]=300, ["凝神聚气"]=300,
		["Bát Quái Động Huyền"]=370, ["Bat Quai Dong Huyen"]=370, ["bat quai dong huyen"]=370, ["Bát Quái"]=370, ["Bat Quai"]=370, ["八卦洞玄"]=370,
		["Lục Hợp Độc Tôn"]=368, ["Luc Hop Doc Ton"]=368, ["luc hop doc ton"]=368, ["Lục Hợp"]=368, ["Luc Hop"]=368, ["六合独尊"]=368,
		["Chuyển Càn Khôn"]=372, ["Chuyen Can Khon"]=372, ["chuyen can khon"]=372, ["转乾坤"]=372,
		["Tử Khí Đông Lai"]=307, ["Tu Khi Dong Lai"]=307, ["tu khi dong lai"]=307, ["Tử Khí"]=307, ["Tu Khi"]=307, ["紫气东来"]=307,
		["Thao Quang Dưỡng Hối"]=313, ["Thao Quang Duong Hoi"]=313, ["thao quang duong hoi"]=313, ["韬光养晦"]=313,
		["Bằng Hư Ngự Phong"]=311, ["Bang Hu Ngu Phong"]=311, ["bang hu ngu phong"]=311, ["凭虚御风"]=311,
		["Thê Vân Tung"]=346, ["The Van Tung"]=346, ["the van tung"]=346, ["梯云纵"]=346,
		["Cửu Chuyển Quy Nhất"]=303, ["Cuu Chuyen Quy Nhat"]=303, ["cuu chuyen quy nhat"]=303, ["九转归一"]=303,
		["Đại Đạo Vô Thuật"]=366, ["Dai Dao Vo Thuat"]=366, ["dai dao vo thuat"]=366, ["大道无术"]=366,
		["Tam Tài Hóa Sinh"]=304, ["Tam Tai Hoa Sinh"]=304, ["tam tai hoa sinh"]=304, ["三才化生"]=304,
		["Thất Tinh Củng Thụy"]=312, ["That Tinh Cung Thuy"]=312, ["that tinh cung thuy"]=312, ["七星拱瑞"]=312,
		["Bát Hoang Quy Nguyên"]=2699, ["Bat Hoang Quy Nguyen"]=2699, ["bat hoang quy nguyen"]=2699, ["八荒归元"]=2699,
		["Vô Ngã Vô Kiếm"]=365, ["Vo Nga Vo Kiem"]=365, ["vo nga vo kiem"]=365, ["无我无剑"]=365,
		["Thiên Địa Vô Cực"]=308, ["Thien Dia Vo Cuc"]=308, ["thien dia vo cuc"]=308, ["天地无极"]=308,
		["Tam Hoàn Sáo Nguyệt"]=364, ["Tam Hoan Sao Nguyet"]=364, ["tam hoan sao nguyet"]=364, ["三环套月"]=364,
		["Tam Hoàn Quy Nguyệt"]=309, ["Tam Hoan Quy Nguyet"]=309,
		["Kiếm Phi Kinh Thiên"]=310, ["Kiem Phi Kinh Thien"]=310, ["kiem phi kinh thien"]=310, ["剑飞惊天"]=310,
		["Nhân Kiếm Hợp Nhất"]=588, ["Nhan Kiem Hop Nhat"]=588, ["nhan kiem hop nhat"]=588, ["人剑合一"]=588,
		["Kiếm Xung Âm Dương"]=369, ["Kiem Xung Am Duong"]=369, ["kiem xung am duong"]=369, ["剑冲阴阳"]=369,

		-- Thiếu Lâm
		["Vô Tướng Quyết"]=245, ["Vo Tuong Quyet"]=245, ["vo tuong quyet"]=245, ["无相诀"]=245,
		["Đoán Cốt Quyết"]=247, ["Doan Cot Quyet"]=247, ["doan cot quyet"]=247, ["锻骨诀"]=247,
		["Cầm Long Quyết"]=246, ["Cam Long Quyet"]=246, ["cam long quyet"]=246, ["擒龙诀"]=246,
		["Diệc Khô Diệc Vinh"]=242, ["Diec Kho Diec Vinh"]=242, ["diec kho diec vinh"]=242, ["亦枯亦荣"]=242,
		["Nã Vân Thức"]=243, ["Na Van Thuc"]=243, ["na van thuc"]=243, ["拿云式"]=243,
		["Kim Cương Nộ Mục"]=239, ["Kim Cuong No Muc"]=239, ["kim cuong no muc"]=239, ["金刚怒目"]=239,
		["Vi Đà Hiến Chử"]=233, ["Vi Da Hien Chu"]=233, ["vi da hien chu"]=233, ["韦陀献杵"]=233,
		["Thủ Khuyết Thức"]=235, ["Thu Khuyet Thuc"]=235, ["thu khuyet thuc"]=235, ["守缺式"]=235,
		["Đảo Hư Thức"]=2572, ["Dao Hu Thuc"]=2572, ["dao hu thuc"]=2572, ["捣虚式"]=2572,
		["Hoành Tảo Lục Hợp"]=234, ["Hoanh Tao Luc Hop"]=234, ["hoanh tao luc hop"]=234, ["横扫六合"]=234,
		["Phổ Độ Tứ Phương"]=232, ["Pho Do Tu Phuong"]=232, ["pho do tu phuong"]=232, ["普渡四方"]=232,
		["Vạn Phật Triều Tông"]=236, ["Van Phat Trieu Tong"]=236, ["van phat trieu tong"]=236, ["万佛朝宗"]=236,
		["Lập Địa Thành Phật"]=241, ["Lap Dia Thanh Phat"]=241, ["lap dia thanh phat"]=241, ["立地成佛"]=241,
		["Ma Ha Vô Lượng"]=237, ["Ma Ha Vo Luong"]=237, ["ma ha vo luong"]=237, ["摩诃无量"]=237,

		-- Thiên Sách
		["Từ Như Lâm"]=405, ["Tu Nhu Lam"]=405, ["tu nhu lam"]=405, ["徐如林"]=405,
		["Thủ Như Sơn"]=407, ["Thu Nhu Son"]=407, ["thu nhu son"]=407, ["守如山"]=407,
		["Ngự"]=424, ["Ngu"]=424, ["ngu"]=424, ["御"]=424,
		["Định Quân"]=402, ["Dinh Quan"]=402, ["dinh quan"]=402, ["定军"]=402,
		["Phá Phong"]=401, ["Pha Phong"]=401, ["pha phong"]=401, ["破风"]=401,
		["Long Nha"]=415, ["long nha"]=415, ["龙牙"]=415,
		["Long Ngâm"]=403, ["Long Ngam"]=403, ["long ngam"]=403, ["龙吟"]=403,
		["Diệt"]=423, ["Diet"]=423, ["diet"]=423, ["灭"]=423,
		["Xuyên Vân"]=400, ["Xuyen Van"]=400, ["xuyen van"]=400, ["穿云"]=400,

		-- Tàng Kiếm
		["Mai Ẩn Hương"]=1649, ["Mai An Huong"]=1649, ["mai an huong"]=1649, ["梅隐香"]=1649,
		["Khiếu Nhật"]=1656, ["Khieu Nhat"]=1656, ["khieu nhat"]=1656, ["啸日"]=1656,
		["Tuyết Đoạn Kiều"]=1609, ["Tuyet Doan Kieu"]=1609, ["tuyet doan kieu"]=1609, ["雪断桥"]=1609,
		["Đoạn Triều"]=1600, ["Doan Trieu"]=1600, ["doan trieu"]=1600, ["断潮"]=1600,
		["Thính Lôi"]=1646, ["Thinh Loi"]=1646, ["thinh loi"]=1646, ["听雷"]=1646,
		["Cửu Khê Di Yên"]=1579, ["Cuu Khe Di Yen"]=1579, ["cuu khe di yen"]=1579, ["九溪弥烟"]=1579,
		["Vân Phi Ngọc Hoàng"]=1593, ["Van Phi Ngoc Hoang"]=1593, ["van phi ngoc hoang"]=1593, ["云飞玉皇"]=1593,
		["Tịch Chiếu Lôi Phong"]=1592, ["Tich Chieu Loi Phong"]=1592, ["tich chieu loi phong"]=1592, ["夕照雷峰"]=1592,

		-- Đường Môn
		["Tập Trung"]=3100, ["Tap Trung"]=3100, ["tap trung"]=3100, ["集中"]=3100,
		["Truy Mệnh Tiễn"]=3098, ["Truy Menh Tien"]=3098, ["truy menh tien"]=3098, ["追命箭"]=3098,
		["Hóa Huyết Tiêu"]=3087, ["Hoa Huyet Tieu"]=3087, ["hoa huyet tieu"]=3087, ["化血镖"]=3087,
		["Bạo Vũ Lê Hoa Châm"]=3093, ["Bao Vu Le Hoa Cham"]=3093, ["bao vu le hoa cham"]=3093, ["暴雨梨花针"]=3093,
		["Trục Tinh Tiễn"]=3095, ["Truc Tinh Tien"]=3095, ["truc tinh tien"]=3095, ["逐星箭"]=3095,
		["Đoạt Phách Tiễn"]=3088, ["Doat Phach Tien"]=3088, ["doat phach tien"]=3088, ["夺魄箭"]=3088,
		["Thực Cơ Đạn"]=3105, ["Thuc Co Dan"]=3105, ["thuc co dan"]=3105, ["蚀肌弹"]=3105,

		-- Minh Giáo
		["Tham Ma Thể"]=3965, ["Tham Ma The"]=3965, ["tham ma the"]=3965, ["贪魔体"]=3965,
		["Tính Mệnh Hải"]=3965, ["Tinh Menh Hai"]=3965, ["tinh menh hai"]=3965,
		["Thánh Minh Hựu"]=3966, ["Thanh Minh Huu"]=3966, ["thanh minh huu"]=3966, ["圣明佑"]=3966,
		["Quang Minh Tướng"]=3968, ["Quang Minh Tuong"]=3968, ["quang minh tuong"]=3968, ["光明相"]=3968,
		["Quy Tịch Đạo"]=3970, ["Quy Tich Dao"]=3970, ["quy tich dao"]=3970, ["归寂道"]=3970,
		["Cực Lạc Dẫn"]=3975, ["Cuc Lac Dan"]=3975, ["cuc lac dan"]=3975,
		["Hàn Nguyệt Diệu"]=3980, ["Han Nguyet Dieu"]=3980, ["han nguyet dieu"]=3980, ["寒月耀"]=3980,
		["Sinh Tử Kiếp"]=3969, ["Sinh Tu Kiep"]=3969, ["sinh tu kiep"]=3969, ["生死劫"]=3969,
		["Triêu Thánh Ngôn"]=3971, ["Trieu Thanh Ngon"]=3971, ["trieu thanh ngon"]=3971, ["朝圣言"]=3971,
		["Từ Bi Nguyện"]=3972, ["Tu Bi Nguyen"]=3972, ["tu bi nguyen"]=3972, ["慈悲愿"]=3972,
		["Giới Hỏa Trảm"]=3973, ["Gioi Hoa Tram"]=3973, ["gioi hoa tram"]=3973, ["戒火斩"]=3973,
		["Hoàng Nhật Chiếu"]=3975, ["Hoang Nhat Chieu"]=3975, ["hoang nhat chieu"]=3975, ["极乐引"]=3975,
		["Tịnh Thế Phá Ma Kích"]=3967, ["Tinh The Pha Ma Kich"]=3967, ["tinh the pha ma kich"]=3967, ["净世破魔击"]=3967,
		["Khu Dạ Đoạn Sầu"]=3979, ["Khu Da Doan Sau"]=3979, ["khu da doan sau"]=3979, ["驱夜断愁"]=3979,
		["Liệt Nhật Trảm"]=3960, ["Liet Nhat Tram"]=3960, ["liet nhat tram"]=3960, ["烈日斩"]=3960,
		["Ngân Nguyệt Trảm"]=3963, ["Ngan Nguyet Tram"]=3963, ["ngan nguyet tram"]=3963, ["银月斩"]=3963,
		["Xích Nhật Luân"]=3959, ["Xich Nhat Luan"]=3959, ["xich nhat luan"]=3959, ["赤日轮"]=3959,
		["U Nguyệt Luân"]=3962, ["U Nguyet Luan"]=3962, ["u nguyet luan"]=3962, ["幽月轮"]=3962,
		["Dương Minh Chỉ"]=179, ["Duong Minh Chi"]=179, ["duong minh"]=179, ["阳明指"]=179,
		["Thương Dương Chỉ"]=180, ["Thuong Duong Chi"]=180, ["thuong duong"]=180, ["商阳指"]=180,
		["Thiếu Dương Chỉ"]=181, ["Thieu Duong Chi"]=181, ["少阳指"]=181,
		["Ngọc Thạch Câu Phần"]=182, ["Ngoc Thach Cau Phan"]=182, ["ngoc thach"]=182, ["玉石俱焚"]=182,
		["Quyết Âm Chỉ"]=183, ["Quyet Am Chi"]=183, ["quyet am"]=183, ["厥阴指"]=183,
		["Thiếu Minh Chỉ"]=184, ["Thieu Minh Chi"]=184, ["少明指"]=184,
		["Phù Dung Tịnh Đế"]=186, ["Phu Dung Tinh De"]=186, ["芙蓉并蒂"]=186,
		["Chung Linh Dục Tú"]=189, ["Chung Linh Duc Tu"]=189, ["chung linh"]=189, ["钟林毓秀"]=189,
		["Lan Thôi Ngọc Chiết"]=190, ["Lan Thoi Ngoc Chiet"]=190, ["lan thoi"]=190, ["Lan Tồi Thính Phong"]=190, ["兰摧玉折"]=190,
		["Bích Thủy Thao Thiên"]=131, ["Bich Thuy Thao Thien"]=131, ["bich thuy"]=131, ["碧水滔天"]=131,
		["Xuân Nê Hộ Hoa"]=132, ["Xuan Ne Ho Hoa"]=132, ["xuan ne"]=132, ["春泥护花"]=132,
		["Thủy Nguyệt Vô Gian"]=136, ["Thuy Nguyet Vo Gian"]=136, ["水月无间"]=136,
		["Kiếm Thần Vô Ngã"]=559, ["Kiem Than Vo Nga"]=559,
		["Kiếm Phá Hư Không"]=548, ["Kiem Pha Hu Khong"]=548,
		["Kiếm Khí Trường Giang"]=550, ["Kiem Khi Truong Giang"]=550,
		["Giang Hải Ngưng Quang"]=544, ["Giang Hai Ngung Quang"]=544,
		["Đại Huyền Cấp Khúc"]=545, ["Dai Huyen Cap Khuc"]=545,
		["Phồn Âm Cấp Tiết"]=551, ["Phon Am Cap Tiet"]=551,
		["Long Trì Nhạc"]=552, ["Long Tri Nhac"]=552,
		["Mãn Đường Thế"]=553, ["Man Duong The"]=553,
		["Loạn Tửu Thanh Hà"]=2645, ["Loan Tuu Thanh Ha"]=2645, ["loan tuu"]=2645, ["乱洒青荷"]=2645,
		["Hạt Tâm"]=2209, ["Hat Tam"]=2209, ["hat tam"]=2209, ["蝎心"]=2209,
		["Xà Ảnh"]=2210, ["Xa Anh"]=2210, ["xa anh"]=2210, ["蛇影"]=2210,
		["Thiềm Khiếu"]=2211, ["Thiem Khieu"]=2211, ["thiem khieu"]=2211, ["蟾啸"]=2211,
		["Bách Túc"]=2212, ["Bach Tuc"]=2212, ["bach tuc"]=2212, ["百足"]=2212,
		["Thiên Ti"]=2213, ["Thien Ti"]=2213, ["thien ti"]=2213, ["千丝"]=2213,
		["Đoạt Mệnh Cổ"]=2214, ["Doat Menh Co"]=2214, ["doat menh co"]=2214, ["夺命蛊"]=2214,
		["Mê Tâm Cổ"]=2215, ["Me Tam Co"]=2215, ["me tam co"]=2215, ["迷心蛊"]=2215,
		["Khô Tàn Cổ"]=2216, ["Kho Tan Co"]=2216, ["kho tan co"]=2216, ["枯残蛊"]=2216,
		["Huyễn Cổ"]=2217, ["Huyen Co"]=2217, ["huyen co"]=2217, ["幻蛊"]=2217,
		["Miên Cổ"]=2218, ["Mien Co"]=2218, ["mien co"]=2218, ["眠蛊"]=2218,
		["Phượng Hoàng Cổ"]=2219, ["Phuong Hoang Co"]=2219, ["phuong hoang co"]=2219, ["凤凰蛊"]=2219,
		["Huyền Thủy Cổ"]=2220, ["Huyen Thuy Co"]=2220, ["huyen thuy co"]=2220, ["玄水蛊"]=2220,
		["Thánh Hạt Dẫn"]=2221, ["Thanh Hat Dan"]=2221, ["thanh hat dan"]=2221, ["圣蝎引"]=2221,
		["Ngọc Thiềm Dẫn"]=2222, ["Ngoc Thiem Dan"]=2222, ["ngoc thiem dan"]=2222, ["玉蟾引"]=2222,
		["Linh Xà Dẫn"]=2223, ["Linh Xa Dan"]=2223, ["linh xa dan"]=2223, ["灵蛇引"]=2223,
		["Phong Ngô Dẫn"]=2224, ["Phong Ngo Dan"]=2224, ["phong ngo dan"]=2224, ["风蜈引"]=2224,
		["Thiên Thù Dẫn"]=2225, ["Thien Thu Dan"]=2225, ["thien thu dan"]=2225, ["天蛛引"]=2225,
		["Cổ Trùng Hiến Tế"]=2226, ["Co Trung Hien Te"]=2226, ["co trung hien te"]=2226, ["蛊虫献祭"]=2226,
		["Cổ Trùng Cuồng Bạo"]=2227, ["Co Trung Cuong Bao"]=2227, ["co trung cuong bao"]=2227, ["蛊虫狂暴"]=2227,
		["Hóa Điệp"]=2228, ["Hoa Diep"]=2228, ["hoa diep"]=2228, ["化蝶"]=2228,
		["Bích Điệp Dẫn"]=2965, ["Bich Diep Dan"]=2965, ["bich diep dan"]=2965, ["碧蝶引"]=2965,
		["Nữ Oa Vá Trời"]=2230, ["Nu Oa Va Troi"]=2230, ["nu oa va troi"]=2230, ["女娲补天"]=2230,
		["Băng Tàm Khiên Ti"]=2231, ["Bang Tam Khien Ti"]=2231, ["bang tam khien ti"]=2231, ["冰蚕牵丝"]=2231,
		["Túy Vũ Cửu Thiên"]=2232, ["Tuy Vu Cuu Thien"]=2232, ["tuy vu cuu thien"]=2232, ["醉舞九天"]=2232,
		["Thánh Thủ Chức Thiên"]=2233, ["Thanh Thu Chuc Thien"]=2233, ["thanh thu chuc thien"]=2233, ["圣手织天"]=2233,
		["Đỉnh Cổ Tiên Vương"]=2234, ["Dinh Co Tien Vuong"]=2234, ["dinh co tien vuong"]=2234, ["仙王蛊鼎"]=2234,
		["Thiên Điệp Thổ Thụy"]=2235, ["Thien Diep Tho Thuy"]=2235, ["thien diep tho thuy"]=2235, ["千蝶吐瑞"]=2235,
		["Cổ Hoặc Chúng Sinh"]=2236, ["Co Hoac Chung Sinh"]=2236, ["co hoac chung sinh"]=2236, ["蛊惑众生"]=2236,
		["Niết Bàn Trùng Sinh"]=2237, ["Niet Ban Trung Sinh"]=2237, ["niet ban trung sinh"]=2237, ["涅槃重生"]=2237,
	}
	local id = tStatic[szName] or tStatic[string.lower(szName)]
	if id then
		local me = GetClientPlayer()
		local dwLvl = (me and me.GetSkillLevel and me.GetSkillLevel(id)) or 1
		if dwLvl <= 0 then dwLvl = 1 end
		-- Tam Hoan Sao Nguyet (364) luon cast o cap 12
		if id == 364 and dwLvl < 12 then dwLvl = 12 end
		return id, dwLvl
	end
	return nil
end


-- Only DO_SKILL_CAST updates this state; a submitted request is not a cast.
function lastcast(skill)
    local me = GetClientPlayer()
    if not me or tLastCast.player ~= me.dwID then return false end
    local id = tonumber(skill) or GetPlayerSkillInfo(skill)
    return id ~= nil and id == tLastCast.skill
end

local function GetSkillCD(szText)
	local me = (MeCache and MeCache.Get and MeCache:Get()) or GetClientPlayer()
	local dwSkillID, dwLevel = GetPlayerSkillInfo(szText)
	if dwSkillID then
		if tSkillCastFrame and tSkillCastFrame[dwSkillID] then
			local nCur = (GetLogicFrameCount and GetLogicFrameCount()) or 0
			local nDebounce = ((dwSkillID == 189 or dwSkillID == 190) and 36) or 4
			local diff = nCur - tSkillCastFrame[dwSkillID]
			if diff >= 0 and diff < nDebounce then
				return (nDebounce - diff) / (GLOBAL and GLOBAL.GAME_FPS or 16)
			end
		end
		if me and me.GetSkillCDProgress then
			local ok, bCool, nLeft, nTotal = pcall(function() return me.GetSkillCDProgress(dwSkillID, dwLevel or 1) end)
			if ok and bCool then
				return (tonumber(nLeft) or 0) / (GLOBAL and GLOBAL.GAME_FPS or 16)
			end
		end
		return 0
	end
	local dwPetSkillID = GetPetSkill and GetPetSkill(szText)
	if dwPetSkillID then
		local nCur = (GetLogicFrameCount and GetLogicFrameCount()) or 0
		local last = tSkillCastFrame and tSkillCastFrame[dwPetSkillID]
		if last and nCur >= last then
			local elapsed = nCur - last
			local nTotalFrames = (dwPetSkillID == 2477) and 320 or 16
			if elapsed < nTotalFrames then
				return (nTotalFrames - elapsed) / GLOBAL.GAME_FPS
			end
		end
	end
	return 0
end


local function GetItemPos(szText)
	local me = GetClientPlayer()
	for dwBox = 1, 6 do
		local dwSize = me.GetBoxSize(dwBox)
		if dwSize > 0 then
			for dwX = 0, dwSize - 1 do
				local item = me.GetItem(dwBox, dwX)
				if item and item.szName == szText then
					return dwBox, dwX
				end
			end
		end
	end
	return nil
end


local function GetBagFreeBoxList()
	local me = GetClientPlayer()
	local tBoxTable = {}
	for nIndex = 6, 1, -1 do
		local dwBox = INVENTORY_INDEX.PACKAGE + nIndex - 1
		local dwSize = me.GetBoxSize(dwBox)
		if dwSize > 0 then
			for dwX = dwSize, 1, -1 do
				local item = me.GetItem(dwBox, dwX - 1)
				if not item then
					local i, j = dwBox, dwX - 1
					table.insert(tBoxTable, {i, j})
				end
			end
		end
	end
	return tBoxTable
end

local tCanonicalBuffNames = {
	["Xa Anh"] = "Xà Ảnh", ["xa anh"] = "Xà Ảnh", ["蛇影"] = "Xà Ảnh",
	["Thiem Khieu"] = "Thiềm Khiếu", ["thiem khieu"] = "Thiềm Khiếu", ["蟾啸"] = "Thiềm Khiếu",
	["Bach Tuc"] = "Bách Túc", ["bach tuc"] = "Bách Túc", ["百足"] = "Bách Túc",
	["Thien Ti"] = "Thiên Ti", ["thien ti"] = "Thiên Ti", ["千丝"] = "Thiên Ti",
	["Doat Menh Co"] = "Đoạt Mệnh Cổ", ["doat menh co"] = "Đoạt Mệnh Cổ", ["夺命蛊"] = "Đoạt Mệnh Cổ",
	["Me Tam Co"] = "Mê Tâm Cổ", ["me tam co"] = "Mê Tâm Cổ", ["迷心蛊"] = "Mê Tâm Cổ",
	["Kho Tan Co"] = "Khô Tàn Cổ", ["kho tan co"] = "Khô Tàn Cổ", ["枯残蛊"] = "Khô Tàn Cổ",
	["Huyen Co"] = "Huyễn Cổ", ["huyen co"] = "Huyễn Cổ", ["幻蛊"] = "Huyễn Cổ",
	["Phuong Hoang Co"] = "Phượng Hoàng Cổ", ["phuong hoang co"] = "Phượng Hoàng Cổ", ["凤凰蛊"] = "Phượng Hoàng Cổ",
	["Huyen Thuy Co"] = "Huyền Thủy Cổ", ["huyen thuy co"] = "Huyền Thủy Cổ", ["玄水蛊"] = "Huyền Thủy Cổ",
	["Thanh Hat Hien Te"] = "Thánh Hạt Hiến Tế", ["thanh hat hien te"] = "Thánh Hạt Hiến Tế", ["圣蝎献祭"] = "Thánh Hạt Hiến Tế",
	["Ngoc Thiem Hien Te"] = "Ngọc Thiềm Hiến Tế", ["ngoc thiem hien te"] = "Ngọc Thiềm Hiến Tế", ["玉蟾献祭"] = "Ngọc Thiềm Hiến Tế",
	["Linh Xa Hien Te"] = "Linh Xà Hiến Tế", ["linh xa hien te"] = "Linh Xà Hiến Tế", ["灵蛇献祭"] = "Linh Xà Hiến Tế",
	["Phong Ngo Hien Te"] = "Phong Ngô Hiến Tế", ["phong ngo hien te"] = "Phong Ngô Hiến Tế", ["风蜈献祭"] = "Phong Ngô Hiến Tế",
	["Thien Thu Hien Te"] = "Thiên Thù Hiến Tế", ["thien thu hien te"] = "Thiên Thù Hiến Tế", ["天蛛献祭"] = "Thiên Thù Hiến Tế",
	["Bich Diep Hien Te"] = "Bích Điệp Hiến Tế", ["bich diep hien te"] = "Bích Điệp Hiến Tế", ["碧蝶献祭"] = "Bích Điệp Hiến Tế",
	["Co Trung Cuong Bao"] = "Cổ Trùng Cuồng Bạo", ["co trung cuong bao"] = "Cổ Trùng Cuồng Bạo", ["蛊虫狂暴"] = "Cổ Trùng Cuồng Bạo",
	["Nu Oa Va Troi"] = "Nữ Oa Vá Trời", ["nu oa va troi"] = "Nữ Oa Vá Trời", ["女娲补天"] = "Nữ Oa Vá Trời",
	["Thanh Thu Chuc Thien"] = "Thánh Thủ Chức Thiên", ["thanh thu chuc thien"] = "Thánh Thủ Chức Thiên", ["圣手织天"] = "Thánh Thủ Chức Thiên",
	["Co Hoac Chung Sinh"] = "Cổ Hoặc Chúng Sinh", ["co hoac chung sinh"] = "Cổ Hoặc Chúng Sinh", ["蛊惑众生"] = "Cổ Hoặc Chúng Sinh",
	["Kiem Than Vo Nga"] = "Kiếm Thần Vô Ngã", ["kiem than vo nga"] = "Kiếm Thần Vô Ngã", ["剑神无我"] = "Kiếm Thần Vô Ngã",
}

local tStaticBuffNames = {
	-- Thuần Dương
	["Tọa Vong Vô Ngã"] = 305, ["Toa Vong Vo Nga"] = 305, ["Tọa Vọng Vô Ngã"] = 305, ["Toa Vong"] = 305, ["坐忘无我"] = 305,
	["Toái Tinh Thần"] = 378, ["Toai Tinh Than"] = 378, ["toai tinh than"] = 378, ["碎星辰"] = 378,
	["Phá Thương Khung"] = 375, ["Pha Thuong Khung"] = 375, ["pha thuong khung"] = 375, ["破苍穹"] = 375,
	["Hóa Tam Thanh"] = 373, ["Hoa Tam Thanh"] = 373, ["hoa tam thanh"] = 373, ["化三清"] = 373,
	["Sinh Thái Cực"] = 374, ["Sinh Thai Cuc"] = 374, ["sinh thai cuc"] = 374, ["生太极"] = 374,
	["Xung Âm Dương"] = 376, ["Xung Am Duong"] = 376, ["xung am duong"] = 376, ["冲阴阳"] = 376,
	["Lăng Thái Hư"] = 561, ["Lang Thai Hu"] = 561, ["lang thai hu"] = 561, ["凌太虚"] = 561,
	["Thôn Nhật Nguyệt"] = 6292, ["Thon Nhat Nguyet"] = 6292, ["thon nhat nguyet"] = 6292, ["吞日月"] = 6292,
	["Trấn Sơn Hà"] = 377, ["Tran Son Ha"] = 377, ["tran son ha"] = 377, ["镇山河"] = 377,
	["Tử Khí Đông Lai"] = 2757, ["Tu Khi Dong Lai"] = 2757, ["tu khi dong lai"] = 2757, ["Tử Khí"] = 2757, ["Tu Khi"] = 2757, ["紫气东来"] = 2757,
	["Thao Quang Dưỡng Hối"] = 613, ["Thao Quang Duong Hoi"] = 613, ["thao quang duong hoi"] = 613, ["Thao Quang"] = 613, ["韬光养晦"] = 613,
	["Chuyển Càn Khôn"] = 2781, ["Chuyen Can Khon"] = 2781, ["chuyen can khon"] = 2781, ["转乾坤"] = 2781,
	["Bát Quái Động Huyền"] = 2182, ["Bat Quai Dong Huyen"] = 2182, ["bat quai dong huyen"] = 2182, ["八卦洞玄"] = 2182,
	["Đại Đạo Vô Thuật"] = 554, ["Dai Dao Vo Thuat"] = 554, ["dai dao vo thuat"] = 554, ["大道无术"] = 554,
	["Thất Tinh Củng Thụy"] = 556, ["That Tinh Cung Thuy"] = 556, ["that tinh cung thuy"] = 556, ["七星拱瑞"] = 556,
	["Tam Tài Hóa Sinh"] = 1937, ["Tam Tai Hoa Sinh"] = 1937, ["tam tai hoa sinh"] = 1937, ["三才化生"] = 1937,
	["Kiếm Xung Âm Dương"] = 2780, ["Kiem Xung Am Duong"] = 2780, ["kiem xung am duong"] = 2780, ["剑冲阴阳"] = 2780,

	-- Thiên Sách
	["Lưu Huyết"] = 3442, ["Luu Huyet"] = 3442, ["luu huyet"] = 3442, ["流血"] = 3442,
	["Trí Tàn"] = 540, ["Tri Tan"] = 540, ["tri tan"] = 540, ["致残"] = 540,

	-- Tàng Kiếm
	["Mai Ẩn Hương"] = 1649, ["Mai An Huong"] = 1649, ["mai an huong"] = 1649, ["梅隐香"] = 1649,

	-- Đường Môn
	["Truy Mệnh Vô Thanh"] = 3317, ["Truy Menh Vo Thanh"] = 3317, ["truy menh vo thanh"] = 3317, ["追命无声"] = 3317,
	["Hóa Huyết Tiêu"] = 2237, ["Hoa Huyet Tieu"] = 2237, ["hoa huyet tieu"] = 2237, ["化血镖"] = 2237,

	-- Minh Giáo
	["Ám Trần Di Sơn"] = 4052, ["Am Tran Di Son"] = 4052, ["am tran di son"] = 4052, ["暗尘弥散"] = 4052,

	["Thương Dương Chỉ"] = 666, ["Thuong Duong Chi"] = 666, ["thuong duong chi"] = 666, ["Thương Dương"] = 666, ["Thuong Duong"] = 666, ["thuong duong"] = 666, ["商阳指"] = 666,
	["Chung Linh Dục Tú"] = 714, ["Chung Linh Duc Tu"] = 714, ["chung linh duc tu"] = 714, ["Chung Linh"] = 714, ["Chung linh"] = 714, ["chung linh"] = 714, ["钟林毓秀"] = 714,
	["Lan Thôi Ngọc Chiết"] = 711, ["Lan Thoi Ngoc Chiet"] = 711, ["lan thoi ngoc chiet"] = 711, ["Lan Thôi"] = 711, ["Lan Thoi"] = 711, ["lan thoi"] = 711, ["兰摧玉折"] = 711, ["兰摧"] = 711,
	["Lan Tồi Thính Phong"] = 715, ["Lan Toi Thinh Phong"] = 715,
	["Xuân Nê Hộ Hoa"] = 122, ["Xuan Ne Ho Hoa"] = 122, ["xuan ne ho hoa"] = 122, ["Xuân Nê"] = 122, ["Xuan Ne"] = 122, ["xuan ne"] = 122, ["春泥护花"] = 122,
	["Bích Thủy Thao Thiên"] = 113, ["Bich Thuy Thao Thien"] = 113, ["bich thuy thao thien"] = 113, ["Bích Thủy"] = 113, ["Bich Thuy"] = 113, ["bich thuy"] = 113, ["碧水滔天"] = 113,
	["Thủy Nguyệt Vô Gian"] = 412, ["Thuy Nguyet Vo Gian"] = 412, ["thuy nguyet vo gian"] = 412, ["Thủy Nguyệt"] = 412, ["Thuy Nguyet"] = 412, ["thuy nguyet"] = 412, ["水月无间"] = 412,
	["Cấp Khúc"] = 2920, ["Cap Khuc"] = 2920,
	["Thủy-Thống Thiết"] = 4761, ["Thủy Thống Thiết"] = 4761, ["Thủy Thông Thiết"] = 4761, ["Thuy Thong Thiet"] = 4761,
	["Phệ Cốt"] = 886, ["Phe Cot"] = 886, ["phe cot"] = 886, ["phệ cốt"] = 886, ["噬骨"] = 886,
	["Tĩnh Minh"] = 4882, ["Tinh Minh"] = 4882, ["tinh minh"] = 4882,
	["Tứ Du"] = 4883, ["Tu Du"] = 4883,
	["Bích Lạc"] = 2495, ["Bich Lac"] = 2495, ["bich lac"] = 2495,
	["Loạn Tửu Thanh Hà"] = 2719, ["Loan Tuu Thanh Ha"] = 2719, ["loan tuu thanh ha"] = 2719, ["loan tuu"] = 2719, ["Loạn Tửu"] = 2719, ["Loan Tuu"] = 2719, ["Thanh Hà"] = 2719, ["Thanh Ha"] = 2719, ["thanh ha"] = 2719, ["Loạn Sái"] = 2726, ["Loan Sai"] = 2726, ["loan sai"] = 2726, ["乱洒青荷"] = 2719,
	["Quỷ Liễu Diệu Mặc"] = 4761, ["Quy Lieu Dieu Mac"] = 4761,
	["焚玉"] = 646,
	["Xà Ảnh"] = 2210, ["Xa Anh"] = 2210, ["xa anh"] = 2210, ["蛇影"] = 2210,
	["Thiềm Khiếu"] = 2211, ["Thiem Khieu"] = 2211, ["thiem khieu"] = 2211, ["蟾啸"] = 2211,
	["Bách Túc"] = 2212, ["Bach Tuc"] = 2212, ["bach tuc"] = 2212, ["百足"] = 2212,
	["Thiên Ti"] = 2297, ["Thien Ti"] = 2297, ["thien ti"] = 2297, ["千丝"] = 2297,
	["Đoạt Mệnh Cổ"] = 2214, ["Doat Menh Co"] = 2214, ["doat menh co"] = 2214, ["夺命蛊"] = 2214,
	["Mê Tâm Cổ"] = 2215, ["Me Tam Co"] = 2215, ["me tam co"] = 2215, ["迷心蛊"] = 2215,
	["Khô Tàn Cổ"] = 2216, ["Kho Tan Co"] = 2216, ["kho tan co"] = 2216, ["枯残蛊"] = 2216,
	["Huyễn Cổ"] = 2555, ["Huyen Co"] = 2555, ["huyen co"] = 2555, ["幻蛊"] = 2555,
	["Phượng Hoàng Cổ"] = 2219, ["Phuong Hoang Co"] = 2219, ["phuong hoang co"] = 2219, ["凤凰蛊"] = 2219,
	["Huyền Thủy Cổ"] = 6240, ["Huyen Thuy Co"] = 6240, ["huyen thuy co"] = 6240, ["玄水蛊"] = 6240,
	["Thánh Hạt Hiến Tế"] = 2541, ["Thanh Hat Hien Te"] = 2541, ["thanh hat hien te"] = 2541, ["圣蝎献祭"] = 2541,
	["Ngọc Thiềm Hiến Tế"] = 2542, ["Ngoc Thiem Hien Te"] = 2542, ["ngoc thiem hien te"] = 2542, ["玉蟾献祭"] = 2542,
	["Linh Xà Hiến Tế"] = 2543, ["Linh Xa Hien Te"] = 2543, ["linh xa hien te"] = 2543, ["灵蛇献祭"] = 2543,
	["Phong Ngô Hiến Tế"] = 2544, ["Phong Ngo Hien Te"] = 2544, ["phong ngo hien te"] = 2544, ["风蜈献祭"] = 2544,
	["Thiên Thù Hiến Tế"] = 2547, ["Thien Thu Hien Te"] = 2547, ["thien thu hien te"] = 2547, ["天蛛献祭"] = 2547,
	["Bích Điệp Hiến Tế"] = 3822, ["Bich Diep Hien Te"] = 3822, ["bich diep hien te"] = 3822, ["碧蝶献祭"] = 3822,
	["Cổ Trùng Cuồng Bạo"] = 2840, ["Co Trung Cuong Bao"] = 2840, ["co trung cuong bao"] = 2840, ["蛊虫狂暴"] = 2840,
	["Nữ Oa Vá Trời"] = 2230, ["Nu Oa Va Troi"] = 2230, ["nu oa va troi"] = 2230, ["女娲补天"] = 2230,
	["Thánh Thủ Chức Thiên"] = 2233, ["Thanh Thu Chuc Thien"] = 2233, ["thanh thu chuc thien"] = 2233, ["圣手织天"] = 2233,
	["Cổ Hoặc Chúng Sinh"] = 2236, ["Co Hoac Chung Sinh"] = 2236, ["co hoac chung sinh"] = 2236, ["蛊惑众生"] = 2236,
}

local function IsBuffExist(tCache, szText, bSrc)
	-- Hỗ trợ cả ID thuần (1234), tên(ID), và mapping tên sang ID tĩnh
	local szID = type(szText) == "string" and szText:match("%((%d+)%)") or nil
	local nID = tonumber(szID or szText)
	local szCanonical = type(szText) == "string" and (tCanonicalBuffNames[szText] or tCanonicalBuffNames[string.lower(szText)]) or nil
	if not nID and type(szText) == "string" then
		if tStaticBuffNames[szText] then
			nID = tStaticBuffNames[szText]
		elseif tStaticBuffNames[string.lower(szText)] then
			nID = tStaticBuffNames[string.lower(szText)]
		end
	end
	local me = (MeCache and MeCache.Get and MeCache:Get()) or (GetClientPlayer and GetClientPlayer())
	local myID = (me and me.dwID) or (UI_GetClientPlayerID and UI_GetClientPlayerID()) or nil
	for k, v in pairs(tCache) do
		local szBuffName = Table_GetBuffName and Table_GetBuffName(v.dwID, v.nLevel)
		-- Chi tinh buff cua ban than khi bSrc=true (mbuff/nombuff/mbufftime)
		local src = tonumber(v.dwSkillSrcID or v.dwSrcID or v.dwSourceID or v.dwCasterID or v.dwSkillSrcId or 0) or 0
		local bOwn = (not bSrc)
			or (myID ~= nil and src > 0 and src == tonumber(myID))
		if bOwn then
			-- Ho tro ca 2 ma Buff cua Lan Thoi Ngoc Chiet (711 va 715)
			if (nID == 711 or nID == 715) and (v.dwID == 711 or v.dwID == 715) then
				return v
			-- Ho tro ca 2 ma Buff cua Loan Tuu Thanh Ha (2719 cong noi va 2726 tuc thoi)
			elseif (nID == 2719 or nID == 2726) and (v.dwID == 2719 or v.dwID == 2726) then
				return v
			-- Ho tro ca 2 ma Buff cua Thuy Nguyet Vo Gian (412 va 645)
			elseif (nID == 412 or nID == 645) and (v.dwID == 412 or v.dwID == 645) then
				return v
			-- Ho tro ca 2 ma Buff cua Bich Thuy Thao Thien (113 va 637)
			elseif (nID == 113 or nID == 637) and (v.dwID == 113 or v.dwID == 637) then
				return v
			-- Ho tro ca 2 ma Buff cua Xuan Ne Ho Hoa (122 va 631)
			elseif (nID == 122 or nID == 631) and (v.dwID == 122 or v.dwID == 631) then
				return v
			-- Ho tro ma Buff cua Bach Tuc (2212, 2492, 2496, 5764)
			elseif nID == 2212 and (v.dwID == 2212 or v.dwID == 2492 or v.dwID == 2496 or v.dwID == 5764) then
				return v
			-- Ho tro ma Buff cua Thiem Khieu (2211, 2490)
			elseif nID == 2211 and (v.dwID == 2211 or v.dwID == 2490) then
				return v
			-- Ho tro ma Buff cua Me Tam Co (2215, 6247)
			elseif nID == 2215 and (v.dwID == 2215 or v.dwID == 6247) then
				return v
			-- Ho tro ca 2 ten/ma Buff cua Ngan Nguyet Tram (DOT)
			elseif (szText == "Ngân Nguyệt Trảm" or szText == "Ngân Nguyệt" or szText == "银月斩" or szText == "银月" or (szCanonical and szCanonical == "Ngân Nguyệt Trảm"))
				and szBuffName and (szBuffName == "Ngân Nguyệt Trảm" or szBuffName == "Ngân Nguyệt" or szBuffName == "银月斩" or szBuffName == "银月") then
				return v
			elseif nID and v.dwID == nID then
				return v
			elseif type(szText) == "string" and szBuffName and (szBuffName == szText or (szCanonical and szBuffName == szCanonical)) then
				return v
			end
		end
	end
	return nil
end


local tAuraNameMap = {
	["Toái Tinh Thần"] = 4980, ["Toai Tinh Than"] = 4980, ["toai tinh than"] = 4980, ["碎星辰"] = 4980,
	["Sinh Thái Cực"] = 4976, ["Sinh Thai Cuc"] = 4976, ["sinh thai cuc"] = 4976, ["生太极"] = 4976,
	["Phá Thương Khung"] = 4977, ["Pha Thuong Khung"] = 4977, ["pha thuong khung"] = 4977, ["破苍穹"] = 4977,
	["Thôn Nhật Nguyệt"] = 4981, ["Thon Nhat Nguyet"] = 4981, ["thon nhat nguyet"] = 4981, ["吞日月"] = 4981,
	["Hóa Tam Thanh"] = 3080, ["hóa Tam Thanh"] = 3080, ["Hoa Tam Thanh"] = 3080, ["hoa tam thanh"] = 3080, ["化三清"] = 3080,
	["Lăng Thái Hư"] = 4979, ["Lang Thai Hu"] = 4979, ["lang thai hu"] = 4979, ["凌太虚"] = 4979,
	["Xung Âm Dương"] = 4978, ["Xung Am Duong"] = 4978, ["xung am duong"] = 4978, ["冲阴阳"] = 4978,
	["Trấn Sơn Hà"] = 4982, ["Tran Son Ha"] = 4982, ["tran son ha"] = 4982, ["镇山河"] = 4982,
}

local tAltAuraTemplateMap = {
	[14976] = 4976, [14977] = 4977, [14978] = 4978, [14979] = 4979,
	[14980] = 4980, [14981] = 4981, [14982] = 4982, [24976] = 4976,
	[24980] = 4980, [24982] = 4982,
}

local function NormalizeAuraTemplate(dwTemplateID)
	if not dwTemplateID then return nil end
	if tAuraList[dwTemplateID] then return dwTemplateID end
	return tAltAuraTemplateMap[dwTemplateID]
end

local function IsOwnAuraNpcMatch(npc, vEntry, targetTpl, szText, me, meID)
	if not npc then return nil end
	local tpl = NormalizeAuraTemplate(npc.dwTemplateID)
	local bMatch = false
	if targetTpl and tpl == targetTpl then
		bMatch = true
	elseif npc.szName and npc.szName ~= "" and StringFindW(npc.szName, szText) then
		bMatch = true
	end
	if not bMatch then return nil end

	local emp = (npc.dwEmployer and npc.dwEmployer ~= 0 and npc.dwEmployer) or (vEntry and vEntry[2]) or 0
	if emp ~= 0 and meID ~= 0 and emp ~= meID then
		return nil
	end
	if me and me.nX and npc.nX then
		local nDist = math.floor(((me.nX - npc.nX) ^ 2 + (me.nY - npc.nY) ^ 2 + ((me.nZ or 0)/8 - (npc.nZ or 0)/8) ^ 2) ^ 0.5) / 64
		if nDist > 10 then
			return nil
		end
	end
	if vEntry then
		if tpl then vEntry[1] = tpl end
		return vEntry
	end
	return {tpl or npc.dwTemplateID, meID, (GetTime and GetTime()) or 0}
end

local function IsAuraExist(szText)
	if not szText or szText == "" then return nil end
	local me = (MeCache and MeCache.Get and MeCache:Get()) or (GetClientPlayer and GetClientPlayer())
	local meID = (me and me.dwID) or (UI_GetClientPlayerID and UI_GetClientPlayerID()) or 0
	local targetTpl = tonumber(szText) or tAuraNameMap[szText] or tAuraNameMap[string.lower(szText)]

	for k, v in pairs(tNpcList) do
		local npc = GetNpc(k)
		if npc then
			local hit = IsOwnAuraNpcMatch(npc, v, targetTpl, szText, me, meID)
			if hit then return hit end
		else
			tNpcList[k] = nil
		end
	end

	if AIO and type(AIO.GetAllNpcID) == "function" then
		local ok, list = pcall(AIO.GetAllNpcID)
		if ok and type(list) == "table" then
			for _, dwID in ipairs(list) do
				local npc = GetNpc(dwID)
				if npc then
					tNpcList[dwID] = tNpcList[dwID] or {npc.dwTemplateID, npc.dwEmployer, (GetTime and GetTime()) or 0}
					local hit = IsOwnAuraNpcMatch(npc, tNpcList[dwID], targetTpl, szText, me, meID)
					if hit then return hit end
				end
			end
		end
	elseif GetAllNpc then
		local ok, list = pcall(GetAllNpc)
		if ok and type(list) == "table" then
			for _, npc in ipairs(list) do
				if npc and npc.dwID then
					tNpcList[npc.dwID] = tNpcList[npc.dwID] or {npc.dwTemplateID, npc.dwEmployer, (GetTime and GetTime()) or 0}
					local hit = IsOwnAuraNpcMatch(npc, tNpcList[npc.dwID], targetTpl, szText, me, meID)
					if hit then return hit end
				end
			end
		end
	end
	return nil
end


local function GetDistanceByTarget(res, tar)
	if not res or not tar then
		return false
	end
	local nDist = math.floor(((res.nX - tar.nX) ^ 2 + (res.nY - tar.nY) ^ 2 + (res.nZ/8 - tar.nZ/8) ^ 2) ^ 0.5) / 64
	return tonumber(string.format("%.1f", nDist))
end


local function MyGetBuffList(tar)
	tar = tar or GetClientPlayer()
	local aBuff = {}
	if not tar then return aBuff end

	-- Client 80 cũ có thể trả danh sách buff trực tiếp. Ưu tiên API này nếu có.
	if tar.GetBuffList then
		local ok, list = pcall(function() return tar.GetBuffList() end)
		if ok and list then
			for _, v in pairs(list) do
				if v and v.dwID then
					v.nLevel = v.nLevel or v.dwLevel or 1
					v.nStackNum = v.nStackNum or v.dwStackNum or 1
					v.nEndFrame = v.nEndFrame or v.dwEndFrame or 0
					table.insert(aBuff, v)
				end
			end
			-- Nếu API cũ tồn tại nhưng trả cấu trúc khác, đừng kết luận danh sách rỗng; thử API fallback bên dưới.
			if #aBuff > 0 then
				return aBuff
			end
		end
	end

	-- Fallback cho API GetBuffCount/GetBuff. Dùng pcall để lỗi API không làm chết toàn bộ macro.
	if tar.GetBuffCount and tar.GetBuff then
		local okCount, nCount = pcall(function() return tar.GetBuffCount() end)
		if okCount and nCount then
			for i = 0, nCount - 1 do
				local okBuff, dwID, nLevel, bCanCancel, nEndFrame, nIndex, nStackNum, dwSkillSrcID, bValid = pcall(function()
					return tar.GetBuff(i)
				end)
				if okBuff and dwID then
					table.insert(aBuff, {
						dwID = dwID, nLevel = nLevel or 1, bCanCancel = bCanCancel, nEndFrame = nEndFrame or 0,
						nIndex = nIndex, nStackNum = nStackNum or 1, dwSkillSrcID = dwSkillSrcID, bValid = bValid,
					})
				end
			end
		end
	end

	return aBuff
end

local function GetAngle(me, tar)
	if not tar then return nil end
	local nX, nY = tar.nX - me.nX, tar.nY - me.nY
	local nFace, nDeg = me.nFaceDirection / 256 * 360, 0
	if nY == 0 then
		if nX < 0 then
			nDeg = 180
		end
	elseif nX == 0 then
		if nY > 0 then
			nDeg = 90
		else
			nDeg = 270
		end
	else
		nDeg = math.deg(math.atan(nY / nX))
		if nX < 0 then
			nDeg = 180 + nDeg
		elseif nY < 0 then
			nDeg = 360 + nDeg
		end
	end
	local nAngle = nFace - nDeg
	if nAngle < -180 then
		nAngle = nAngle + 360
	elseif nAngle > 180 then
		nAngle = nAngle - 360
	end
	return math.abs(nAngle)
end

--------------------------------------------------------
-- 条件判断
--------------------------------------------------------
-- 判断目标类型
local function CheckTarget(tar, szText)
	if not tar then return false end
	local tTypes, bRet = SplitString(szText, "|"), false
	for _, szType in ipairs(tTypes) do
		if szType == "player" and IsPlayer(tar.dwID) then
			bRet = true
		elseif szType == "npc" and not IsPlayer(tar.dwID) then
			bRet = true
		elseif szType == "boss" and (GetNpcIntensity(tar) == 4) then
			bRet = true
		elseif szType == "Cọc gỗ" and StringFindW(tar.szName, szType) then
			bRet = true
		end
	end
	return bRet
end

local function CheckForce(tar, szText)
	if not tar then return false end
	local tForce = SplitString(szText, "|")
	for _, szForce in ipairs(tForce) do
		if GetForceTitle(tar.dwForceID) == szForce then
			return true
		end
	end
	return false
end

local function CheckStatus(tar, szText)
	if not tar then return false end
	local tState = SplitString(szText, "|")
	for _, szState in ipairs(tState) do
		if tar.nMoveState == tStatus[szState] then
			return true
		end
	end
	return false
end

local function CheckName(tar, szText)
	if not tar then return false end
	local tName = SplitString(szText, "|")
	for _, szName in ipairs(tName) do
		if tar.szName == szName then
			return true
		end
	end
	return false
end

local function CheckMount(tar, szText)
	if not tar then return false end
	local tMount = SplitString(szText, "|")
	for _, szMount in ipairs(tMount) do
		local szSkill = tar.GetKungfuMount().szSkillName
		if szSkill == szMount or szMount == "Trị liệu" and (szSkill == "Vân Thường Tâm Kinh" or szSkill == "Bổ Thiên Quyết" or szSkill == "Ly Kinh Dịch Đạo") then
			return true
		end
	end
	return false
end

local function CheckPet(szText)
	local dwTemplateID, szPetName
	local me = GetClientPlayer and GetClientPlayer()
	if me and me.GetPet then
		local ok, pet = pcall(function() return me.GetPet() end)
		if ok then
			if not pet or (pet.nCurrentLife and pet.nCurrentLife <= 0) then
				return false
			end
			dwTemplateID = pet.dwTemplateID
			szPetName = pet.szName
		end
	end
	if not dwTemplateID then
		local frame = Station and Station.Lookup and Station.Lookup("Normal/PetActionBar")
		if frame and frame.IsVisible and frame:IsVisible() then
			dwTemplateID = frame.dwNpcTemplateID
		end
	end
	if not dwTemplateID and not szPetName then
		return false
	end
	if szText and szText ~= "" then
		local tName = SplitString(szText, "|")
		for _, szName in ipairs(tName) do
			if dwTemplateID and (szName == tPet[dwTemplateID] or (tPetAliases[dwTemplateID] and (tPetAliases[dwTemplateID][szName] or tPetAliases[dwTemplateID][string.lower(szName)]))) then
				return true
			end
			if szPetName and (szPetName == szName or string.find(szPetName, szName, 1, true)) then
				return true
			end
		end
		return false
	end
	return true
end

local function CheckPuppet(szText)
	local frame = Station.Lookup("Normal/PuppetActionBar")
	if frame and frame:IsVisible() then
		if szText then
			local tName = SplitString(szText, "|")
			for _, v in ipairs(tName) do
				local szName, szCmp, szVal = v:match("(.-)([<>=]+)(.+)")
				if szName and szCmp and szVal then
					if frame.dwNpcTemplateID == 16174 then
						return true
					else
						if szName == tPuppet[frame.dwNpcTemplateID] then
							for kk, vv in pairs(tNpcList) do
								if vv[1] == frame.dwNpcTemplateID and vv[2] == UI_GetClientPlayerID() then
									local nTime = math.floor(tPuppetList[frame.dwNpcTemplateID] - (GetTime() - vv[3]) / 1000)
									Output(nTime)
									return Compare(szCmp, nTime, szVal)
								end
							end
						end
					end
				else
					if v == tPuppet[frame.dwNpcTemplateID] then
						return true
					end
				end
			end
			return false
		end
		return true
	end
	return false
end


local function CheckSkillCD(szText, bCool)
	local szOper, bAnd = "|", false
	if StringFindW(szText, "-") then
		szOper, bAnd = "-", true
	end
	local tText = SplitString(szText, szOper)
	for _, szSkillName in ipairs(tText) do
		local nLeft = GetSkillCD(szSkillName)
		if bCool then
			if nLeft > 0 and szOper == "|" then
				return true
			elseif nLeft <= 0 and szOper == "-" then
				return false
			end
		else
			if nLeft <= 0 and szOper == "|" then
				return true
			elseif nLeft > 0 and szOper == "-" then
				return false
			end
		end
	end
	return bAnd
end


local function CheckCDTime(szText)
	local szOper, bAnd = "|", false
	if StringFindW(szText, "-") then
		szOper, bAnd = "-", true
	end
	local tText = SplitString(szText, szOper)
	for _, v in ipairs(tText) do
		local szName, szCmp, szVal = v:match("(.-)([<>=]+)(.+)")
		if szName and szCmp and szVal then
			local nLeft = GetSkillCD(szName)
			if Compare(szCmp, nLeft, szVal) and szOper == "|" then
				return true
			elseif not Compare(szCmp, nLeft, szVal) and szOper == "-" then
				return false
			end
		end
	end
	return bAnd
end


local function CheckBuff(tar, szText, bTime, bSrc)
	if not tar then return false end
	local szOper, bAnd = "|", false
	if StringFindW(szText, "-") then
		szOper, bAnd = "-", true
	end
	local tText = SplitString(szText, szOper)
	local tCache = MyGetBuffList(tar) or {}
	for _, szCmd in ipairs(tText) do
		local szName, szCmp, szVal = szCmd:match("(.-)([<>=]+)(.+)")
		if szName and szCmp and szVal then
			local tBuff = IsBuffExist(tCache, szName, bSrc)
			if tBuff then
				if bTime then
					local nTime = (tBuff.nEndFrame - GetLogicFrameCount()) / GLOBAL.GAME_FPS
					if Compare(szCmp, nTime, szVal) and szOper == "|" then
						return true
					elseif not Compare(szCmp, nTime, szVal) and szOper == "-" then
						return false
					end
				else
					local nStack = tBuff.nStackNum
					if Compare(szCmp, nStack, szVal) and szOper == "|" then
						return true
					elseif not Compare(szCmp, nStack, szVal) and szOper == "-" then
						return false
					end
				end
			end
		else
			local tBuff = IsBuffExist(tCache, szCmd, bSrc)
			if tBuff and szOper == "|" then
				return true
			elseif not tBuff and szOper == "-" then
				return false
			end
		end
	end
	return bAnd
end


local function CheckNoBuff(tar, szText, bSrc)
	if not tar then
		-- Neu chua chon target hoac target handle chua khoi tao: Coi nhu CHUA CO BUFF de cho phep mo dau combo!
		return true
	end
	local szOper, bAnd = "-", true
	if StringFindW(szText, "|") then
		szOper, bAnd = "|", false
	end
	local tText = SplitString(szText, szOper)
	local tCache = MyGetBuffList(tar) or {}
	for _, szCmd in ipairs(tText) do
		local tBuff = IsBuffExist(tCache, szCmd, bSrc)
		if tBuff and szOper == "-" then
			return false
		elseif not tBuff and szOper == "|" then
			return true
		end
	end
	return bAnd
end


local function CheckAura(szText)
	local szOper, bAnd = "|", false
	if StringFindW(szText, "-") then
		szOper, bAnd = "-", true
	end
	local tText = SplitString(szText, szOper)
	for _, szCmd in ipairs(tText) do
		local szName, szCmp, szVal = szCmd:match("(.-)([<>=]+)(.+)")
		if szName and szCmp and szVal then
			local tNpc = IsAuraExist(szName)
			if tNpc then
				local nTime = math.floor(tAuraList[tNpc[1]] - (GetTime() - tNpc[3]) / 1000)
				if Compare(szCmp, nTime, szVal) and szOper == "|" then
					return true
				elseif not Compare(szCmp, nTime, szVal) and szOper == "-" then
					return false
				end
			end
		else
			local tNpc = IsAuraExist(szCmd)
			if tNpc and szOper == "|" then
				return true
			elseif not tNpc and szOper == "-" then
				return false
			end
		end
	end
	return bAnd
end


local function CheckNoAura(szText)
	local szOper, bAnd = "-", true
	if StringFindW(szText, "|") then
		szOper, bAnd = "|", false
	end
	local tText = SplitString(szText, szOper)
	for _, szCmd in ipairs(tText) do
		local tNpc = IsAuraExist(szCmd)
		if tNpc and szOper == "-" then
			return false
		elseif not tNpc and szOper == "|" then
			return true
		end
	end
	return bAnd
end


local function CheckDetach(tar, szType, szText)
	if not tar then return false end
	local tCache = MyGetBuffList(tar) or {}
	szText = StringReplaceW(szText, "-", "|")
	local tText = SplitString(szText, "|")
	for _, szBuff in ipairs(tText) do
		for _, v in pairs(tCache) do
			local szBuffName = Table_GetBuffName(v.dwID, v.nLevel)
			if Table_BuffIsVisible(v.dwID, v.nLevel) then
				local nType = GetBuffInfo(v.dwID, v.nLevel, {}).nDetachType
				if nType ~= 0 then
					local szDetype = tDetachType[szType][nType]
					if szDetype and v == szDetype then
						return true
					end
				end
			end
		end
	end
	return false
end


local function CheckPrepare(tar, szText)
	if not tar or not tar.GetSkillPrepareState then return false end
	local ok, bPre, dwID, dwLevel, fP = pcall(function() return tar.GetSkillPrepareState() end)
	if not ok or not (bPre == true or (type(bPre) == "number" and bPre ~= 0)) then return false end
	local szSkillName
	if szText and Table_GetSkillName then
		local named, name = pcall(Table_GetSkillName, dwID, dwLevel)
		if named then szSkillName = name end
	end
	if bPre then
		if szText then
			local tSkill = SplitString(szText, "|")
			for _, szSkill in ipairs(tSkill) do
				local szName, szCmp, szVal = szSkill:match("(.-)([<>=]+)(.+)")
				if szName and szCmp and szVal then
					if szSkillName == szName then
						if Compare(szCmp, fP, szVal) then
							return true
						end
					end
				else
					if szSkillName == szSkill or tostring(dwID) == szSkill
						or (szSkill == "Duong Minh Chi" and dwID == 179) or (szSkill == "Dương Minh Chỉ" and dwID == 179)
						or ((szSkill == "Hạt Tâm" or szSkill == "Hat Tam") and dwID == 2209)
						or ((szSkill == "Băng Tàm Khiên Ti" or szSkill == "Bang Tam Khien Ti") and dwID == 2231)
						or ((szSkill == "Túy Vũ Cửu Thiên" or szSkill == "Tuy Vu Cuu Thien") and dwID == 2232)
						or ((szSkill == "Thiên Điệp Thổ Thụy" or szSkill == "Thien Diep Tho Thuy") and dwID == 2235)
						or ((szSkill == "Đại Huyền Cấp Khúc" or szSkill == "Dai Huyen Cap Khuc" or szSkill == "玳弦急曲") and dwID == 545) then
						return true
					end
				end
			end
			return false
		end
		return true
	end
	return false
end
--------------------------------------------------------

--------------------------------------------------------
local tOptions = {

	["distance"] = function(szCmp, szVal, me, tar)
		if not tar then
			return false
		end
		local nDist = GetDistanceByTarget(me, tar)
		return Compare(szCmp, nDist, szVal)
	end,

	["mounted"] = function(szCmp, szVal, me, tar)
		return me.bOnHorse
	end,

	["horse"] = function(szCmp, szVal, me, tar)
		return me.bOnHorse
	end,

	["unmounted"] = function(szCmp, szVal, me, tar)
		return not me.bOnHorse
	end,

	["nomounted"] = function(szCmp, szVal, me, tar)
		return not me.bOnHorse
	end,

	["nohorse"] = function(szCmp, szVal, me, tar)
		return not me.bOnHorse
	end,

	["combat"] = function(szCmp, szVal, me, tar)
		return me.bFightState
	end,

	["fight"] = function(szCmp, szVal, me, tar)
		return me.bFightState
	end,

	["nocombat"] = function(szCmp, szVal, me, tar)
		return not me.bFightState
	end,

	["nofight"] = function(szCmp, szVal, me, tar)
		return not me.bFightState
	end,

	["otaction"] = function(szCmp, szVal, me, tar)
		if szVal == "0" or szVal == "1" or szVal == "2" then
			return me.GetOTActionState() == tonumber(szVal)
		end
		return CheckPrepare(me, szVal)
	end,

	["ota"] = function(szCmp, szVal, me, tar)
		if szVal == "0" or szVal == "1" or szVal == "2" then
			return me.GetOTActionState() == tonumber(szVal)
		end
		return CheckPrepare(me, szVal)
	end,

	["nootaction"] = function(szCmp, szVal, me, tar)
		return not CheckPrepare(me, szVal)
	end,

	["noota"] = function(szCmp, szVal, me, tar)
		return not CheckPrepare(me, szVal)
	end,

	["exists"] = function(szCmp, szVal, me, tar)
		if tar then
			return true
		end
		return false
	end,

	["noexists"] = function(szCmp, szVal, me, tar)
		if not tar then
			return true
		end
		return false
	end,

	["dead"] = function(szCmp, szVal, me, tar)
		if tar and tar.nMoveState == MOVE_STATE.ON_DEATH then
			return true
		end
		return false
	end,

	["nodead"] = function(szCmp, szVal, me, tar)
		if tar and tar.nMoveState ~= MOVE_STATE.ON_DEATH then
			return true
		end
		return false
	end,

	["rage"] = function(szCmp, szVal, me, tar)
		local nRage = me.nCurrentRage
		return Compare(szCmp, nRage, szVal)
	end,

	["qidian"] = function(szCmp, szVal, me, tar)
		if not me then return false end
		local nAte = me.nAccumulateValue or 0
		if me.dwForceID == 1 then
			if nAte > 3 then
				nAte = 3
			end
		elseif me.dwForceID == 5 then
			local vNum = tonumber(szVal)
			if vNum and vNum <= 5 and vNum > 0 then
				local nBeads = math.floor(nAte / 2)
				-- Ho tro ca thang do 5 o khi (beads: 1..5) lan thang do 10 diem (points: 1..10)
				return Compare(szCmp, nBeads, szVal)
			end
		end
		return Compare(szCmp, nAte, szVal)
	end,

	["sun"] = function(szCmp, szVal, me, tar)
		if szVal == "moon" then
			return Compare(szCmp, me.nCurrentSunEnergy or 0, me.nCurrentMoonEnergy or 0)
		end
		local maxSun = me.nMaxSunEnergy or 100
		local nPer = ((me.nCurrentSunEnergy or 0) / (maxSun > 0 and maxSun or 100)) * 100
		return Compare(szCmp, nPer, szVal)
	end,

	["moon"] = function(szCmp, szVal, me, tar)
		if szVal == "sun" then
			return Compare(szCmp, me.nCurrentMoonEnergy or 0, me.nCurrentSunEnergy or 0)
		end
		local maxMoon = me.nMaxMoonEnergy or 100
		local nPer = ((me.nCurrentMoonEnergy or 0) / (maxMoon > 0 and maxMoon or 100)) * 100
		return Compare(szCmp, nPer, szVal)
	end,

	["fullsun"] = function(szCmp, szVal, me, tar)
		return me.nSunPowerValue == 1
	end,

	["fullmoon"] = function(szCmp, szVal, me, tar)
		return me.nMoonPowerValue == 1
	end,

	["nofullsun"] = function(szCmp, szVal, me, tar)
		return me.nSunPowerValue ~= 1
	end,

	["nofullmoon"] = function(szCmp, szVal, me, tar)
		return me.nMoonPowerValue ~= 1
	end,

	["sun_power"] = function(szCmp, szVal, me, tar)
		return me.nSunPowerValue == 1
	end,

	["moon_power"] = function(szCmp, szVal, me, tar)
		return me.nMoonPowerValue == 1
	end,

	["nosun_power"] = function(szCmp, szVal, me, tar)
		return me.nSunPowerValue ~= 1
	end,

	["nomoon_power"] = function(szCmp, szVal, me, tar)
		return me.nMoonPowerValue ~= 1
	end,

	["nearby_enemy"] = function(szCmp, szVal, me, tar)
		local nNum = 0
		local nRange = 6
		local a, b, c = string.match(szVal or "", "(%d+)([<>=]+)(%d+)")
		if a and b and c then
			nRange = tonumber(a)
			szCmp = b
			szVal = c
		end
		for k, v in pairs(tNpcList) do
			local npc = GetNpc(k)
			if npc and IsEnemy(me.dwID, k) and GetDistanceByTarget(me, npc) <= nRange then
				nNum = nNum + 1
			end
		end
		return Compare(szCmp, nNum, szVal)
	end,

	["sunhit"] = function(szCmp, szVal, me, tar)
		return Compare(szCmp, nNextSunLevel, szVal)
	end,

	["moonhit"] = function(szCmp, szVal, me, tar)
		return Compare(szCmp, nNextMoonLevel, szVal)
	end,

	["life"] = function(szCmp, szVal, me, tar)
		local nPer = me.nCurrentLife / me.nMaxLife
		return Compare(szCmp, nPer, szVal)
	end,

	["mana"] = function(szCmp, szVal, me, tar)
		local nPer = me.nCurrentMana / me.nMaxMana
		return Compare(szCmp, nPer, szVal)
	end,

	["tlife"] = function(szCmp, szVal, me, tar)
		if not tar then
			return false
		end
		if tonumber(szVal) > 1 then
			return Compare(szCmp, tar.nCurrentLife, szVal)
		end
		local nPer = tar.nCurrentLife / tar.nMaxLife
		return Compare(szCmp, nPer, szVal)
	end,

	["tmaxlife"] = function(szCmp, szVal, me, tar)
		if not tar then
			return false
		end
		return Compare(szCmp, tar.nMaxLife, szVal)
	end,

	["ttlife"] = function(szCmp, szVal, me, tar)
		local ttar = GetTargetHandle(tar.GetTarget())
		if not ttar then
			return false
		end
		local nPer = ttar.nCurrentLife / ttar.nMaxLife
		return Compare(szCmp, nPer, szVal)
	end,

	["tmana"] = function(szCmp, szVal, me, tar)
		if not tar then
			return false
		end
		local nPer = tar.nCurrentMana / tar.nMaxMana
		return Compare(szCmp, nPer, szVal)
	end,

	["energy"] = function(szCmp, szVal, me, tar)
		local nEgy = me.nCurrentEnergy
		return Compare(szCmp, nEgy, szVal)
	end,

	["tm"] = function(szCmp, szVal, me, tar)
		local nEgy = me.nCurrentEnergy
		return Compare(szCmp, nEgy, szVal)
	end,

	["bomb"] = function(szCmp, szVal, me, tar)
		local nBmb = 0
		for z, x in pairs(tNpcList) do
			local npc = GetNpc(z)
			if npc and npc.dwTemplateID == 16000 and npc.dwEmployer == me.dwID then
				nBmb = nBmb + 1
			end
		end
		return Compare(szCmp, nBmb, szVal)
	end,

	["psd"] = function(szCmp, szVal, me, tar)
		local frame = Station.Lookup("Normal/PuppetActionBar")
		if frame and frame:IsVisible() then
			for k, v in pairs(tNpcList) do
				if v[1] == frame.dwNpcTemplateID and v[2] == me.dwID then
					local npc = GetNpc(k)
					if npc then
						local nDist = GetDistanceByTarget(me, npc)
						return Compare(szCmp, nDist, szVal)
					end
					return false
				end
			end
		end
		return false
	end,

	["ptd"] = function(szCmp, szVal, me, tar)
		local frame = Station.Lookup("Normal/PuppetActionBar")
		if frame and frame:IsVisible() then
			for k, v in pairs(tNpcList) do
				if v[1] == frame.dwNpcTemplateID and v[2] == me.dwID then
					local npc = GetNpc(k)
					if npc then
						local nDist = GetDistanceByTarget(tar, npc)
						return Compare(szCmp, nDist, szVal)
					end
					return false
				end
			end
		end
		return false
	end,

	["puppet"] = function(szCmp, szVal, me, tar)
		return CheckPuppet(szVal)
	end,

	["nopuppet"] = function(szCmp, szVal, me, tar)
		return not CheckPuppet(szVal)
	end,

	["prepare"] = function(szCmp, szVal, me, tar)
		return CheckPrepare(tar, szVal)
	end,

	["tprepare"] = function(szCmp, szVal, me, tar)
		return CheckPrepare(tar, szVal)
	end,

	["notprepare"] = function(szCmp, szVal, me, tar)
		return not CheckPrepare(tar, szVal)
	end,

	["target"] = function(szCmp, szVal, me, tar)
		return CheckTarget(tar, szVal)
	end,

	["mount"] = function(szCmp, szVal, me, tar)
		return CheckMount(me, szVal)
	end,

	["nomount"] = function(szCmp, szVal, me, tar)
		return not CheckMount(me, szVal)
	end,

	["tname"] = function(szCmp, szVal, me, tar)
		return CheckName(tar, szVal)
	end,

	["tnoname"] = function(szCmp, szVal, me, tar)
		return not CheckName(tar, szVal)
	end,

	["tforce"] = function(szCmp, szVal, me, tar)
		return CheckForce(tar, szVal)
	end,

	["ttforce"] = function(szCmp, szVal, me, tar)
		local ttar = GetTargetHandle(tar.GetTarget())
		return CheckForce(ttar, szVal)
	end,

	["status"] = function(szCmp, szVal, me, tar)
		return CheckStatus(me, szVal)
	end,

	["nostatus"] = function(szCmp, szVal, me, tar)
		return not CheckStatus(me, szVal)
	end,

	["tstatus"] = function(szCmp, szVal, me, tar)
		return CheckStatus(tar, szVal)
	end,

	["tnostatus"] = function(szCmp, szVal, me, tar)
		return not CheckStatus(tar, szVal)
	end,

	["state"] = function(szCmp, szVal, me, tar)
		return CheckStatus(me, szVal)
	end,

	["nostate"] = function(szCmp, szVal, me, tar)
		return not CheckStatus(me, szVal)
	end,

	["tstate"] = function(szCmp, szVal, me, tar)
		return CheckStatus(tar, szVal)
	end,

	["tnostate"] = function(szCmp, szVal, me, tar)
		return not CheckStatus(tar, szVal)
	end,

	["moving"] = function(szCmp, szVal, me, tar)
		if not me then return false end
		local nStand = (MOVE_STATE and MOVE_STATE.ON_STAND) or 0
		return (me.nMoveState or 0) ~= nStand
	end,

	["nomoving"] = function(szCmp, szVal, me, tar)
		if not me then return true end
		local nStand = (MOVE_STATE and MOVE_STATE.ON_STAND) or 0
		return (me.nMoveState or 0) == nStand
	end,

	["cd"] = function(szCmp, szVal, me, tar)
		return CheckSkillCD(szVal, true)
	end,

	["nocd"] = function(szCmp, szVal, me, tar)
		return CheckSkillCD(szVal, false)
	end,

	["cdtime"] = function(szCmp, szVal, me, tar)
		return CheckCDTime(szVal)
	end,

	["pet"] = function(szCmp, szVal, me, tar)
		return CheckPet(szVal)
	end,

	["nopet"] = function(szCmp, szVal, me, tar)
		return not CheckPet(szVal)
	end,

	["buff"] = function(szCmp, szVal, me, tar)
		return CheckBuff(me, szVal, false, false)
	end,

	["tbuff"] = function(szCmp, szVal, me, tar)
		return CheckBuff(tar, szVal, false, false)
	end,

	["mbuff"] = function(szCmp, szVal, me, tar)
		return CheckBuff(tar, szVal, false, true)
	end,

	["bufftime"] = function(szCmp, szVal, me, tar)
		return CheckBuff(me, szVal, true, false)
	end,

	["bt"] = function(szCmp, szVal, me, tar)
		return CheckBuff(me, szVal, true, false)
	end,

	["tbufftime"] = function(szCmp, szVal, me, tar)
		return CheckBuff(tar, szVal, true, false)
	end,

	["tbt"] = function(szCmp, szVal, me, tar)
		return CheckBuff(tar, szVal, true, false)
	end,

	["mbufftime"] = function(szCmp, szVal, me, tar)
		return CheckBuff(tar, szVal, true, true)
	end,

	["mbt"] = function(szCmp, szVal, me, tar)
		return CheckBuff(tar, szVal, true, true)
	end,

	["nobuff"] = function(szCmp, szVal, me, tar)
		return CheckNoBuff(me, szVal, false)
	end,

	["tnobuff"] = function(szCmp, szVal, me, tar)
		return CheckNoBuff(tar, szVal, false)
	end,

	["nombuff"] = function(szCmp, szVal, me, tar)
		return CheckNoBuff(tar, szVal, true)
	end,

	["mnobuff"] = function(szCmp, szVal, me, tar)
		return CheckNoBuff(tar, szVal, true)
	end,

	["btype"] = function(szCmp, szVal, me, tar)
		return CheckDetach(me, "btype", szVal)
	end,

	["detype"] = function(szCmp, szVal, me, tar)
		return CheckDetach(me, "detype", szVal)
	end,

	["tbtype"] = function(szCmp, szVal, me, tar)
		return CheckDetach(tar, "btype", szVal)
	end,

	["tdetype"] = function(szCmp, szVal, me, tar)
		return CheckDetach(tar, "btype", szVal)
	end,

	["threat"] = function(szCmp, szVal, me, tar)
		if tar then
			ApplyCharacterThreatRankList(tar.dwID)
			if dwCurrentTargetID ~= tar.dwID then
				dwCurrentTargetID = tar.dwID
			end
			return Compare(szCmp, dwMyHatred, szVal)
		end
		return false
	end,

	["aura"] = function(szCmp, szVal, me, tar)
		return CheckAura(szVal)
	end,

	["qichang"] = function(szCmp, szVal, me, tar)
		return CheckAura(szVal)
	end,

	["noaura"] = function(szCmp, szVal, me, tar)
		return CheckNoAura(szVal)
	end,

	["noqichang"] = function(szCmp, szVal, me, tar)
		return CheckNoAura(szVal)
	end,

	["angle"] = function(szCmp, szVal, me, tar)
		if not tar then
			return false
		end
		local nAngle = GetAngle(me, tar)
		if nAngle then
			return Compare(szCmp, nAngle, szVal)
		end
		return false
	end,
	--机关或宠物攻击状态
	["pstate"] = function(szCmp, szVal, me, tar)
		if szVal == "attack" then
			return bAttackState
		elseif szVal == "stop" then
			return not bAttackState
		end
		return false
	end,

	["gcd"] = function(szCmp, szVal, me, tar)
		local bCool, nLeft, nTotal = me.GetSkillCDProgress(53, 1)
		local nTime = nLeft / GLOBAL.GAME_FPS
		return Compare(szCmp, nTime, szVal)
	end,

	["npcs"] = function(szCmp, szVal, me, tar)
		local nNum = 0
		local a, b, c = szVal:match("(%d+)([<>=]+)(%d+)")
		for k, v in pairs(tNpcList) do
			local npc = GetNpc(k)
			if npc and IsEnemy(me.dwID, k) and GetDistanceByTarget(me, npc) <= tonumber(a) then
				nNum = nNum + 1
			end
		end
		return Compare(b, nNum, c)
	end,

	["tnpcs"] = function(szCmp, szVal, me, tar)
		local nNum = 0
		local a, b, c = szVal:match("(%d+)([<>=]+)(%d+)")
		for k, v in pairs(tNpcList) do
			local npc = GetNpc(k)
			if npc and IsEnemy(tar.dwID, k) and GetDistanceByTarget(tar, npc) <= tonumber(a) then
				nNum = nNum + 1
			end
		end
		return Compare(b, nNum, c)
	end,

	["lastota"] = function(szCmp, szVal, me, tar)
		return szLastOTA == szVal
	end,

	["lastcast"] = function(szCmp, szVal, me, tar)
		return lastcast(szVal)
	end,

	["nolastcast"] = function(szCmp, szVal, me, tar)
		return not lastcast(szVal)
	end,

	["nolastota"] = function(szCmp, szVal, me, tar)
		return szLastOTA ~= szVal
	end,
}
local tReportedInvalidOptions = {}
setmetatable(tOptions, {__index = function(t, k)
	local function callback(...)
		if k == "true" then
			return true
		elseif k == "false" then
			return false
		else
			if string.sub(k, 1, 1) == "!" then
				if string.sub(k, 2, 2) == "t" then
					k = "tno" .. string.sub(k, 3, -1)
				else
					k = "no" .. string.sub(k, 2, -1)
				end
				return t[k](...)
			else
				if not tReportedInvalidOptions[k] then
					tReportedInvalidOptions[k] = true
					print("Tham số [" .. k .. "] sai!")
				end
				return false
			end
		end
	end
	return callback
end})


local function UITestCast(dwSkillID, dwLevel, index)
	local me = (MeCache and MeCache.Get and MeCache:Get()) or GetClientPlayer()
	if not me then return false end

	-- 0. Pet skills (index == 2): luon o che do SPAM vi khong ton GCD cua nhan vat
	if index == 2 then
		return true
	end

	local nCurFrame = (GetLogicFrameCount and GetLogicFrameCount()) or 0
	local okOT, nOT = pcall(function() return me.GetOTActionState() end)
	local nOTState = okOT and tonumber(nOT or 0) or 0
	local nStand = (MOVE_STATE and MOVE_STATE.ON_STAND) or 0
	local bStanding = (me.nMoveState or nStand) == nStand

	-- Ngung Than Tu Khi (300): khong tin GCD nen co the cast ngay trong GCD khi qidian < 8 va dang dung yen
	if dwSkillID == 300 then
		if nOTState ~= 0 then
			return false
		end
		if me.GetSkillPrepareState then
			local okP, bPrep = pcall(function() return me.GetSkillPrepareState() end)
			if okP and bPrep then
				return false
			end
		end
		if not bStanding then
			return false
		end
		if nNgungThanCooldownUntilFrame > 0 and nCurFrame < nNgungThanCooldownUntilFrame then
			return false
		end
		if tSkillCastFrame and tSkillCastFrame[300] then
			local diff = nCurFrame - tSkillCastFrame[300]
			if diff >= 0 and diff < 2 then
				return false
			end
		end
		return true
	end

	-- Kiem tra buff Vu Tap (cho phep danh Tu Tuong Luan Hoi 367 tuc thoi khi di chuyen)
	local bVuTap = false
	if not bStanding and (dwSkillID == 367 or dwSkillID == 306) then
		local aBuff = MyGetBuffList and MyGetBuffList(me)
		if aBuff and (IsBuffExist(aBuff, "Vũ Tập") or IsBuffExist(aBuff, "Vu Tap") or IsBuffExist(aBuff, "雨集")) then
			bVuTap = true
		end
	end

	-- Cac chieu van cong / dan dao cua Thuan Duong yeu cau dung yen (khi di chuyen se roi xuong Thai Cuc Vo Cuc 306)
	if not bStanding then
		if dwSkillID == 367 and not bVuTap then
			return false
		elseif dwSkillID == 359 or dwSkillID == 357 or dwSkillID == 358 or dwSkillID == 362 or dwSkillID == 368 then
			return false
		end
	end

	-- Thai Cuc Vo Cuc (306): CHI danh khi TAT CA cac skill khac khong the danh (tuc la dang di chuyen, qidian < 8, khong co Vu Tap)
	if dwSkillID == 306 then
		if bStanding then
			return false
		end
		if (me.nAccumulateValue or 0) >= 8 then
			return false
		end
		if bVuTap then
			return false
		end
		if nNgungThanCooldownUntilFrame > 0 and nCurFrame < nNgungThanCooldownUntilFrame then
			return false
		end
	end

	-- 1. Kiem tra trang thai thi trien:
	if not IsOTStuck(me) then
		if nOTState == 1 then
			return false
		elseif nOTState == 2 then
			-- Dang dan dao (channel):
			-- Neu dang dan dao Ngung Than Tu Khi (300) hoac khong bat bao ve channel:
			-- Cho phep kiem tra CD/GCD thuc te cua skill (nhu Luong Nghi Hoa Hinh 301, Tu Tuong Luan Hoi 367) o buoc 3 & 4
			local bIsNgungThan = IsChannelingNgungThan(me) or (dwCurrentChannelSkillID == 300) or (me.dwForceID == 5 and dwCurrentChannelSkillID ~= 368)
			if not bIsNgungThan and bProtectChannelSkill then
				return false
			end
		else
			if me.GetSkillPrepareState then
				local okP, bPrep, dwPrepID = pcall(function() return me.GetSkillPrepareState() end)
				if okP and bPrep and tonumber(dwPrepID or 0) ~= 300 then
					return false
				end
			end
		end
	end
	if not tOffGCDSkill[dwSkillID] and GetTime and nGlobalCastLockUntil > 0 and GetTime() < nGlobalCastLockUntil then
		return false
	end

	-- 1b. Bao ve tuyet doi: Khong cho phep Hat Tam (2209) de nhip Bach Tuc (2212)
	if dwSkillID == 2209 then
		local now = (GetTime and GetTime()) or 0
		if nGlobalCastLockUntil > 0 and now < nGlobalCastLockUntil then
			return false
		end
		if me.GetSkillCDProgress then
			local okCD, bCool, nLeft = pcall(function() return me.GetSkillCDProgress(2212, 1) end)
			if okCD and (not bCool or tonumber(nLeft or 0) <= 0) then
				return false
			end
		end
	end

	-- 2. Anti-double-cast debounce: chong spam frame lien tiep khi goi tin server chua kip tra ve
	if tSkillCastFrame and tSkillCastFrame[dwSkillID] then
		local nCur = (GetLogicFrameCount and GetLogicFrameCount()) or 0
		local nDebounce = ((dwSkillID == 189 or dwSkillID == 190) and 36) or (dwSkillID == 2212 and 8) or 4
		local diff = nCur - tSkillCastFrame[dwSkillID]
		if diff >= 0 and diff < nDebounce then
			return false
		end
	end

	-- 2b. Kiem tra trang thai Active ("sang") cho cac chieu dac thu khong co Cooldown (CD = 0)
	-- hoac chi co the thi trien khi dat dieu kien dac biet (tranh stall toan bo macro khi chua sang):
	-- A. Minh Giao: Tinh The Pha Ma Kich (3967) va Sinh Tu Kiep (3969)
	-- Chi sang va su dung duoc khi Man Nhat (nSunPowerValue == 1) hoac Man Nguyet (nMoonPowerValue == 1).
	if dwSkillID == 3967 or dwSkillID == 3969 then
		local bSun = (me.nSunPowerValue == 1 or me.nSunPowerValue == true)
			or (me.nCurrentSunEnergy and me.nCurrentSunEnergy >= 100)
		local bMoon = (me.nMoonPowerValue == 1 or me.nMoonPowerValue == true)
			or (me.nCurrentMoonEnergy and me.nCurrentMoonEnergy >= 100)
		if not bSun and not bMoon then
			return false
		end
	end

	-- B. Minh Giao: Khu Da Doan Sau (3979)
	-- Chi sang va su dung duoc khi dang o trang thai An Than (Stealth) hoac co buff Am Tran Di Son (4052).
	if dwSkillID == 3979 then
		local bActive = false
		if me.bStealth or me.bInStealth then
			bActive = true
		end
		if not bActive then
			local aBuff = MyGetBuffList and MyGetBuffList(me)
			if aBuff then
				if IsBuffExist(aBuff, 4052) or IsBuffExist(aBuff, "Ám Trần Di Sơn") or IsBuffExist(aBuff, "暗尘弥散") then
					bActive = true
				end
			end
		end
		if not bActive then
			return false
		end
	end

	-- Fallback: Engine CanUseSkill (neu client co ho tro ham nay)
	if me.CanUseSkill then
		local okU, bCan = pcall(function() return me.CanUseSkill(dwSkillID, dwLevel or 1) end)
		if okU and bCan == false then
			-- Neu dang van khi Ngung Than Tu Khi (300), client C++ co the tra ve false vi dang OTState channeling.
			-- Cho phep vuot qua kiem tra nay de OnCastPlayerSkill ngat Ngung Than thi trien skill moi (nhu Luong Nghi Hoa Hinh).
			local bIsChanNT = (nOTState == 2 and IsChannelingNgungThan(me) and dwSkillID ~= 300)
			if not bIsChanNT then
				return false
			end
		end
	end

	-- 3. Kiem tra Cooldown qua Engine Player truc tiep (chinh xac 100%, khong phu thuoc UI)
	if me.GetSkillCDProgress then
		local bCool, nLeft = me.GetSkillCDProgress(dwSkillID, dwLevel or 1)
		if bCool and tonumber(nLeft or 0) > 0 then
			return false
		end
	end
	-- 4. Kiem tra qua UI Box neu co (chi kiem tra IsObjectCoolDown, khong dung IsObjectEnable de tranh bi chan goc mat/cu ly tren dummy box)
	local box = tSkillBox[index]
	if box and box.SetObject then
		box:SetObject(UI_OBJECT_SKILL, dwSkillID, dwLevel or 1)
		if UpdataSkillCDProgress then
			UpdataSkillCDProgress(me, box)
		end
		if box.IsObjectCoolDown and box:IsObjectCoolDown() then
			return false
		end
	end
	return true
end


local tStaticPetSkill = {
	["Ảo Kích"] = {2477, 1}, ["Ao Kich"] = {2477, 1}, ["ao kich"] = {2477, 1}, ["ẢO KÍCH"] = {2477, 1}, ["Ảo kích"] = {2477, 1}, ["ảo kích"] = {2477, 1},
	["Huyễn Kích"] = {2477, 1}, ["Huyen Kich"] = {2477, 1}, ["huyen kich"] = {2477, 1}, ["HUYỄN KÍCH"] = {2477, 1}, ["幻击"] = {2477, 1},
	["Tấn công"] = {2472, 1}, ["Tan cong"] = {2472, 1}, ["tan cong"] = {2472, 1}, ["TẤN CÔNG"] = {2472, 1}, ["Tấn Công"] = {2472, 1}, ["tấn công"] = {2472, 1}, ["攻击"] = {2472, 1},
	[2477] = {2477, 1}, ["2477"] = {2477, 1},
	[2472] = {2472, 1}, ["2472"] = {2472, 1},
}

local function GetPetSkill(szSkill)
	local frame = Station and Station.Lookup and Station.Lookup("Normal/PetActionBar")
	local dwTemplateID = frame and frame.dwNpcTemplateID
	if not dwTemplateID then
		local me = GetClientPlayer and GetClientPlayer()
		if me and me.GetPet then
			local ok, pet = pcall(function() return me.GetPet() end)
			if ok and pet then dwTemplateID = pet.dwTemplateID end
		end
	end
	if dwTemplateID and Table_GetPetSkill then
		local ok, tSkill = pcall(Table_GetPetSkill, dwTemplateID)
		if ok and type(tSkill) == "table" then
			for v, k in pairs(tSkill) do
				if type(k) == "table" and k[1] then
					local szSkillName = Table_GetSkillName and Table_GetSkillName(k[1], k[2] or 1)
					if szSkill == szSkillName then
						return k[1], k[2] or 1
					end
				end
			end
		end
	end
	local fallback = szSkill and (tStaticPetSkill[szSkill] or tStaticPetSkill[string.lower(szSkill)])
	if fallback then
		return fallback[1], fallback[2]
	end
	return nil
end


local function GetCurrentTargetObject()
	local tar = nil
	if HM and HM.GetTarget then
		local ok, hTar = pcall(HM.GetTarget)
		if ok and hTar and hTar.dwID and hTar.dwID > 0 then
			return hTar
		end
	end
	local me = GetClientPlayer()
	if not me then return nil end
	if GetTargetHandle and me.GetTarget then
		local ok, hTar = pcall(function() return GetTargetHandle(me.GetTarget()) end)
		if ok and hTar and hTar.dwID and hTar.dwID > 0 then
			return hTar
		end
	end
	if me.GetTarget then
		local ok, t1, t2 = pcall(me.GetTarget)
		if ok and t1 then
			local tarID = (type(t2) == "number" and t2 > 0) and t2 or ((type(t1) == "number" and t1 > 0) and t1 or nil)
			if tarID and tarID > 0 then
				if GetNpc then
					local okNpc, npc = pcall(GetNpc, tarID)
					if okNpc and npc and npc.dwID and npc.dwID > 0 then
						return npc
					end
				end
				if GetPlayer then
					local okPl, pl = pcall(GetPlayer, tarID)
					if okPl and pl and pl.dwID and pl.dwID > 0 then
						return pl
					end
				end
			end
		end
	end
	return nil
end
_G.GetCurrentTargetObject = GetCurrentTargetObject

local function ProcessCondition(szText)
	if not szText then return end
	szText = string.gsub(szText, "%&", ",")
	local function fnBracket(szText)
		while string.find(szText, "%b()") do
			szText = string.sub(szText:match("%b()"), 2, -2)
		end
		return szText
	end
	local function ProcessOperation(szText)
		local function fnOpt(szText)
			local me = GetClientPlayer() or MeCache:Get()
			local tar = GetCurrentTargetObject()
			MeCache:Set(me)
			TarCache:Set(tar)
			local tText = SplitString(szText, ",")
			for _, v in ipairs(tText) do
				local nStart, nEnd, szCmp = string.find(v, "([:<>=]+)")
				local szOpt, szVal
				if nStart then
					szOpt, szVal = string.sub(v, 1, nStart - 1), string.sub(v, nEnd + 1, -1)
				else
					szOpt, szVal = v, nil
				end
				local fn = tOptions[szOpt]
				if type(fn) ~= "function" then
					print("[xMacro] Unknown condition: " .. tostring(szOpt))
					return false
				end
				local ok, ret = pcall(fn, szCmp, szVal, me, tar)
				if not ok then
					print("[xMacro] Condition ERROR " .. tostring(szOpt) .. ": " .. tostring(ret))
					return false
				end
				if not ret then return false end
			end
			return true
		end
		if StringFindW(szText, ";") then
			local tText = SplitString(szText, ";")
			for _, v in ipairs(tText) do
				if fnOpt(v) then
					return true
				end
			end
		else
			if fnOpt(szText) then
				return true
			end
		end
		return false
	end
	local szRet, bRet = nil, nil
	while string.find(szText, "%b()") do
		szRet = fnBracket(szText)
		bRet = ProcessOperation(szRet)
		szText = string.gsub(szText, "%(" .. szRet .. "%)", tostring(bRet), 1)
	end
	return ProcessOperation(szText)
end

_G.ProcessCondition = ProcessCondition
_G.GetPlayerSkillInfo = GetPlayerSkillInfo
_G.GetSkillCD = GetSkillCD
_G.CheckSkillCD = CheckSkillCD
_G.GetBeforeCmd = function() return szBeforeCmd end


local _lastGroundSkillID = nil
local _lastGroundSkillTime = 0
local _tXMacroOrig = {}
local _tXMacroWrapped = {}

-- Khi truong Thuan Duong tha vao muc tieu (Target): Sinh Thai Cuc & Toai Tinh Than
-- Rieng Thai Hu Kiem Y (10014): Hoa Tam Thanh (357) cung tha vao muc tieu de kich no 3 khi truong.
local tTargetQiFields = {
	[358] = true,  -- Sinh Thai Cuc (生太极)
	[362] = true,  -- Toai Tinh Than (碎星辰)
	[374] = true,  -- Sinh Thai Cuc buff ID
	[378] = true,  -- Toai Tinh Than buff ID
	[4976] = true, -- Sinh Thai Cuc aura template ID
	[4980] = true, -- Toai Tinh Than aura template ID
}

local tHoaTamThanhQiField = {
	[357] = true,  -- Hoa Tam Thanh skill
	[373] = true,  -- Hoa Tam Thanh buff
	[3080] = true, -- Hoa Tam Thanh aura template
}

local function GetQiFieldKungfuID(me)
	me = me or (GetClientPlayer and GetClientPlayer())
	local mount = me and me.GetKungfuMount and me.GetKungfuMount()
	if type(mount) == "table" or type(mount) == "userdata" then
		local skillID = tonumber(mount.dwSkillID)
		if skillID == 10014 or skillID == 10015 then return skillID end
		return tonumber(mount.dwMountKungfuID) or skillID
	end
	return tonumber(mount)
end

local function IsTargetQiField(qid, kungfuID)
	if kungfuID == 10015 then return false end
	return tTargetQiFields[qid] or (kungfuID == 10014 and tHoaTamThanhQiField[qid])
end

local tThuanDuongQiFields = {
	[357] = true,  -- Hoa Tam Thanh (Skill 357)
	[358] = true,  -- Sinh Thai Cuc (Skill 358 - tha Target)
	[359] = true,  -- Pha Thuong Khung (Skill 359)
	[360] = true,  -- Xung Am Duong (Skill 360)
	[361] = true,  -- Lang Thai Hu (Skill 361)
	[362] = true,  -- Toai Tinh Than (Skill 362 - tha Target)
	[363] = true,  -- Thon Nhat Nguyet (Skill 363)
	[371] = true,  -- Tran Son Ha (Skill 371)
	[373] = true,  -- Hoa Tam Thanh buff
	[374] = true,  -- Sinh Thai Cuc buff
	[375] = true,  -- Pha Thuong Khung buff
	[376] = true,  -- Xung Am Duong buff
	[377] = true,  -- Tran Son Ha buff
	[378] = true,  -- Toai Tinh Than buff
	[561] = true,  -- Lang Thai Hu buff
	[3080] = true, -- Hoa Tam Thanh aura template
	[4976] = true, -- Sinh Thai Cuc aura template
	[4977] = true, -- Pha Thuong Khung aura template
	[4978] = true, -- Xung Am Duong aura template
	[4979] = true, -- Lang Thai Hu aura template
	[4980] = true, -- Toai Tinh Than aura template
	[4981] = true, -- Thon Nhat Nguyet aura template
	[4982] = true, -- Tran Son Ha aura template
}

local nGroundSkillAtFeet
local function GetGroundPlacementMode(skillID)
	local id = tonumber(skillID)
	if id and (id == nGroundSkillAtFeet or (tThuanDuongQiFields[id] and GetQiFieldKungfuID() == 10015)) then
		return "self"
	end
	return (xMacro and xMacro.GroundTargetMode) or "target"
end

local tCombatGroundSkills = {
	[2212] = true, [2492] = true, [2496] = true, [5764] = true, -- Bach Tuc (Doc Kinh)
	[2232] = true, [2233] = true, [2235] = true,                 -- Diep Triet, Dinh Co, Tuy Vu (Ngu Doc)
	[357] = true, [358] = true, [359] = true, [360] = true, [361] = true, [362] = true, [363] = true, [371] = true, -- Thuan Duong Khi Truong
	[368] = true,                                                 -- Luc Hop Doc Ton (AoE attack dat vung - danh Target)
	[3111] = true, [3114] = true, [3117] = true,                 -- Duong Mon Trap
}

local function GetSmartTargetXYZ(skillID)
	local me = (MeCache and MeCache.Get and MeCache:Get()) or (GetClientPlayer and GetClientPlayer())
	if not me then return nil, nil, nil end

	local nSkillID = tonumber(skillID) or _lastGroundSkillID
	if nSkillID and nSkillID == nGroundSkillAtFeet then
		return me.nX, me.nY, me.nZ
	end

	-- Neu la Khi Truong Thuan Duong:
	-- Tử Hà Công đặt mọi khí trường dưới chân. Các tâm pháp khác theo quy tắc từng kỹ năng.
	if nSkillID and tThuanDuongQiFields and tThuanDuongQiFields[nSkillID] then
		if not IsTargetQiField(nSkillID, GetQiFieldKungfuID(me)) then
			-- Cac khi truong con lai (Pha Thuong Khung, Lang Thai Hu, Thon Nhat Nguyet, Tran Son Ha...):
			-- Tu dong tha duoi chan nhan vat (Self)!
			if GetQiFieldKungfuID(me) == 10015 or (me.nX and me.nY and me.nZ) then
				return me.nX, me.nY, me.nZ
			end
		end
	end

	-- Sinh Thai Cuc (358), Toai Tinh Than (362) hoac ky nang dat vung cua phai khac:
	-- Uu tien tha vao muc tieu (Target)
	local tar = (GetCurrentTargetObject and GetCurrentTargetObject()) or (TarCache and TarCache.Get and TarCache:Get())
	if not tar and me.GetTarget then
		local ok, dwType, dwID = pcall(function() return me.GetTarget() end)
		if ok and dwID and dwID > 0 then
			tar = (GetTargetHandle and GetTargetHandle(dwType, dwID)) or (GetNpc and GetNpc(dwID)) or (GetPlayer and GetPlayer(dwID))
		end
	end
	if tar and tar.nCurrentLife and tar.nCurrentLife <= 0 then
		tar = nil
	end
	if tar and tar.nX and tar.nY and tar.nZ then
		return tar.nX, tar.nY, tar.nZ
	end
	if me.nX and me.nY and me.nZ then
		return me.nX, me.nY, me.nZ
	end
	return nil, nil, nil
end
_G.GetSmartTargetXYZ = GetSmartTargetXYZ

local function GetMouseTargetXYZ()
	local me = (MeCache and MeCache.Get and MeCache:Get()) or (GetClientPlayer and GetClientPlayer())
	local cx, cy = nil, nil
	if Cursor and Cursor.GetPos then
		local ok, x, y = pcall(Cursor.GetPos)
		if ok and x and y then cx, cy = x, y end
	end
	if not cx or not cy then
		if GetCursorPos then
			local ok, x, y = pcall(GetCursorPos)
			if ok and x and y then cx, cy = x, y end
		end
	end
	if cx and cy then
		if AIO and type(AIO.GetScreenPoint) == "function" then
			local ok, wx, wy, wz = pcall(AIO.GetScreenPoint, cx, cy)
			if ok and wx and wy and wz then
				return wx, wy, wz
			end
		end
		if Scene and type(Scene.ScreenToWorld) == "function" then
			local ok, wx, wy, wz = pcall(Scene.ScreenToWorld, cx, cy)
			if ok and wx and wy and wz then
				return wx, wy, wz
			end
		end
	end
	local tx, ty, tz = GetSmartTargetXYZ()
	if tx and ty and tz then
		return tx, ty, tz
	end
	if me and me.nX and me.nY and me.nZ then
		return me.nX, me.nY, me.nZ
	end
	return nil, nil, nil
end
_G.GetMouseTargetXYZ = GetMouseTargetXYZ

local function SyncAIOTLHelperBachTuc()
	local mode = (xMacro and xMacro.GroundTargetMode) or "target"
	local kungfuID = GetQiFieldKungfuID()
	if AIO_TLHelper then
		local tlMode = 3
		if mode == "mouse" then
			tlMode = 2
		elseif mode == "manual" then
			tlMode = 0
		end
		if type(AIO_TLHelper.tTrapList) == "table" then
			AIO_TLHelper.tTrapList[2212] = tlMode
			AIO_TLHelper.tTrapList[2492] = tlMode
			AIO_TLHelper.tTrapList[2496] = tlMode
			AIO_TLHelper.tTrapList[5764] = tlMode
			for qid, _ in pairs(tThuanDuongQiFields or {}) do
				if kungfuID == 10015 then
					AIO_TLHelper.tTrapList[qid] = 1
				elseif IsTargetQiField(qid, kungfuID) then
					AIO_TLHelper.tTrapList[qid] = (mode == "mouse") and 2 or (mode == "manual" and 0 or 3)
				else
					AIO_TLHelper.tTrapList[qid] = (mode == "manual") and 0 or 1
				end
			end
		end
		if type(AIO_TLHelper.tTrapMode) == "table" then
			AIO_TLHelper.tTrapMode[2212] = tlMode
			AIO_TLHelper.tTrapMode[2492] = tlMode
			AIO_TLHelper.tTrapMode[2496] = tlMode
			AIO_TLHelper.tTrapMode[5764] = tlMode
		end
		if tlMode > 0 then
			AIO_TLHelper.bAutoTrap = true
		end
	end
	if HM_Force and type(HM_Force.tSelfQC) == "table" then
		for qid, _ in pairs(tThuanDuongQiFields or {}) do
			if IsTargetQiField(qid, kungfuID) then
				HM_Force.tSelfQC[qid] = false -- Sinh Thai Cuc, Toai Tinh Than (va Hoa Tam Thanh khi Thai Hu) tha vao Target
			else
				HM_Force.tSelfQC[qid] = true  -- Cac khi truong con lai (Pha Thuong Khung, Lang Thai Hu...) tha duoi chan
			end
		end
	end
end
_G.SyncAIOTLHelperBachTuc = SyncAIOTLHelperBachTuc

local function PrepareGroundSkillOnTarget(dwSkillID)
	local nID = tonumber(dwSkillID)
	if not nID or (not tCombatGroundSkills[nID] and not tGroundTargetSkill[nID] and nID ~= 2212) then
		return
	end
	local mode = GetGroundPlacementMode(nID)
	SyncAIOTLHelperBachTuc()
	if mode == "manual" then
		_lastGroundSkillID = nil
		_lastGroundSkillTime = 0
		return
	end
	local now = (GetTime and GetTime()) or 0
	_lastGroundSkillID = nID
	_lastGroundSkillTime = now
	if AIO_TLHelper and type(AIO_TLHelper.ForcePlace) == "function" then
		local tlMode = (mode == "mouse") and 2 or 3
		if mode == "self" or (tThuanDuongQiFields[nID] and not IsTargetQiField(nID, GetQiFieldKungfuID())) then
			tlMode = 1 -- Mode 1 trong AIO_TLHelper la duoi chan (Self)
		end
		pcall(AIO_TLHelper.ForcePlace, nID, tlMode)
	end
end
_G.PrepareGroundSkillOnTarget = PrepareGroundSkillOnTarget

local function DoSmartSelectPoint(dwSkillID)
	local mode = GetGroundPlacementMode(dwSkillID)
	if mode == "manual" then return false end
	local x, y, z
	if mode == "mouse" then
		x, y, z = GetMouseTargetXYZ(dwSkillID)
	else
		x, y, z = GetSmartTargetXYZ(dwSkillID)
	end
	if x and y and z and UserSelect and UserSelect.DoSelectPoint then
		pcall(UserSelect.DoSelectPoint, x, y, z)
		return true
	end
	return false
end
_G.DoSmartSelectPoint = DoSmartSelectPoint

local function GetCurrentGroundSkillID(...)
	for i = 1, select("#", ...) do
		local v = select(i, ...)
		if type(v) == "number" and (tCombatGroundSkills[v] or tGroundTargetSkill[v] or v == 2212) then
			return v
		elseif type(v) == "table" or type(v) == "userdata" then
			if v.GetObjectData then
				local ok, id = pcall(v.GetObjectData, v)
				if ok and type(id) == "number" and (tCombatGroundSkills[id] or tGroundTargetSkill[id] or id == 2212) then
					return id
				end
			end
			for _, k in ipairs({"dwSkillID", "dwID", "nSkillID", "dwSkill", "nID"}) do
				local id = tonumber(v[k])
				if id and (tCombatGroundSkills[id] or tGroundTargetSkill[id] or id == 2212) then
					return id
				end
			end
		end
	end
	if this and (type(this) == "table" or type(this) == "userdata") then
		if this.GetObjectData then
			local ok, id = pcall(this.GetObjectData, this)
			if ok and type(id) == "number" and (tCombatGroundSkills[id] or tGroundTargetSkill[id] or id == 2212) then
				return id
			end
		end
		for _, k in ipairs({"dwSkillID", "dwID", "nSkillID", "dwSkill", "nID"}) do
			local id = tonumber(this[k])
			if id and (tCombatGroundSkills[id] or tGroundTargetSkill[id] or id == 2212) then
				return id
			end
		end
	end
	local now = (GetTime and GetTime()) or 0
	if _lastGroundSkillID and (now >= _lastGroundSkillTime) and (now - _lastGroundSkillTime <= 2000) then
		return _lastGroundSkillID
	end
	return nil
end

function xMacro.IsTuHaQiFieldSelection(...)
    return GetGroundPlacementMode(GetCurrentGroundSkillID(...)) == "self"
end

local function MakeSelectPointInterceptor(origFn)
	return function(fnCallback, ...)
		local skillID = GetCurrentGroundSkillID(...)
		local mode = GetGroundPlacementMode(skillID)
		-- TUYET DOI KHONG can thiep vao vat pham lam nhiem vu hoac thao tac chon vung ngoai ky nang!
		if not skillID or mode == "manual" then
			_lastGroundSkillID = nil
			_lastGroundSkillTime = 0
			if origFn then
				return origFn(fnCallback, ...)
			end
			return
		end

		-- Day la ky nang chien dau dat vung (Bach Tuc 2212, Khi Truong, v.v.)
		local x, y, z
		if mode == "mouse" then
			x, y, z = GetMouseTargetXYZ(skillID)
		else
			x, y, z = GetSmartTargetXYZ(skillID)
		end

		_lastGroundSkillID = nil
		_lastGroundSkillTime = 0

		if x and y and z then
			-- 1. Uu tien goi callback truc tiep neu engine truyen vao
			if type(fnCallback) == "function" then
				local ok = pcall(fnCallback, x, y, z)
				if ok then
					_lastGroundSkillID = nil
					_lastGroundSkillTime = 0
					return
				end
			end
			-- 2. Snap ngay lap tuc bang DoSelectPoint truc tiep
			-- TUYET DOI KHONG goi origFn(fnCallback, ...) o day vi cac addon khac (nhu HM_Force)
			-- co hook UserSelect.SelectPoint se lap tuc chen DoSelectPoint(tar.nX, tar.nY, tar.nZ) vao Target!
			if UserSelect and UserSelect.DoSelectPoint then
				pcall(UserSelect.DoSelectPoint, x, y, z)
			end
			_lastGroundSkillID = nil
			_lastGroundSkillTime = 0
			return
		end

		_lastGroundSkillID = nil
		_lastGroundSkillTime = 0

		if origFn then
			return origFn(fnCallback, ...)
		end
	end
end

local function MakeDoSelectPointInterceptor(origFn)
	return function(x, y, z, ...)
		local skillID = GetCurrentGroundSkillID()
		local mode = GetGroundPlacementMode(skillID)
		if mode == "self" or (mode ~= "manual" and skillID and tThuanDuongQiFields[skillID]
			and not IsTargetQiField(skillID, GetQiFieldKungfuID())) then
			local me = (MeCache and MeCache.Get and MeCache:Get()) or (GetClientPlayer and GetClientPlayer())
			if me and me.nX and me.nY and me.nZ then
				x, y, z = me.nX, me.nY, me.nZ
			end
		end
		if origFn then
			return origFn(x, y, z, ...)
		end
	end
end

local function MakeSkillUseInterceptor(origFn)
	return function(dwSkillID, dwLevel, ...)
		local nID = tonumber(dwSkillID)
		if nID and (nID == 2212 or tCombatGroundSkills[nID] or tGroundTargetSkill[nID]) then
			PrepareGroundSkillOnTarget(nID)
		end
		if origFn then
			return origFn(dwSkillID, dwLevel, ...)
		end
	end
end

local function HookUserSelectPoint(skipSync)
	if not skipSync then SyncAIOTLHelperBachTuc() end
	local tSlots = {
		{ tbl = UserSelect, name = "SelectPoint", key = "UserSelect.SelectPoint", maker = MakeSelectPointInterceptor },
		{ tbl = UserSelect, name = "SelectArea", key = "UserSelect.SelectArea", maker = MakeSelectPointInterceptor },
		{ tbl = UserSelect, name = "DoSelectPoint", key = "UserSelect.DoSelectPoint", maker = MakeDoSelectPointInterceptor },
		{ tbl = _G, name = "SelectPoint", key = "_G.SelectPoint", maker = MakeSelectPointInterceptor },
		{ tbl = _G, name = "UserSelectPoint", key = "_G.UserSelectPoint", maker = MakeSelectPointInterceptor },
		{ tbl = _G, name = "DoSelectPoint", key = "_G.DoSelectPoint", maker = MakeDoSelectPointInterceptor },
		{ tbl = _G, name = "OnUseSkill", key = "_G.OnUseSkill", maker = MakeSkillUseInterceptor },
		{ tbl = _G, name = "OnCastPlayerSkill", key = "_G.OnCastPlayerSkill", maker = MakeSkillUseInterceptor },
		{ tbl = _G, name = "OnAddOnUseSkill", key = "_G.OnAddOnUseSkill", maker = MakeSkillUseInterceptor },
	}
	for _, s in ipairs(tSlots) do
		local tbl = s.tbl
		if type(tbl) == "table" and type(tbl[s.name]) == "function" then
			local curFn = tbl[s.name]
			if not _tXMacroWrapped[s.key] or curFn == _tXMacroOrig[s.key] then
				_tXMacroOrig[s.key] = curFn
				local wrapped = s.maker(curFn)
				_tXMacroWrapped[s.key] = wrapped
				pcall(function() tbl[s.name] = wrapped end)
			end
		end
	end
end
HookUserSelectPoint(true)

local function CastGroundSkillAtFeet(me, skillID, level)
	local place = AIO_Macro and AIO_Macro.CastGroundSkill
	if place and AIOSpamCastTuHaField then
		local handled, accepted = AIOSpamCastTuHaField(skillID, level, place)
		if handled then return accepted end
	end

	if not (me.GetTarget and OnAddOnUseSkill) then return false end
	local targetType, targetID = me.GetTarget()
	local noTarget = (TARGET and TARGET.NO_TARGET) or 0
	local hadTarget = targetType and targetType ~= noTarget and targetID and targetID > 0
	if hadTarget then
		if not SetTarget or not pcall(SetTarget, noTarget, 0) then return false end
		local currentType, currentID = me.GetTarget()
		if currentType and currentType ~= noTarget and currentID ~= 0 then return false end
	end

	PrepareGroundSkillOnTarget(skillID)
	local ok, result = pcall(OnAddOnUseSkill, skillID, level)
	if ok and result ~= false and _lastGroundSkillID == skillID then
		DoSmartSelectPoint(skillID)
	end
	_lastGroundSkillID, _lastGroundSkillTime = nil, 0
	if hadTarget then
		local currentType, currentID = me.GetTarget()
		if not currentType or currentType == noTarget or currentID == 0 then
			pcall(SetTarget, targetType, targetID)
		end
	end
	return ok and result ~= false
end

local function OnCastPlayerSkill(me, dwSkillID, dwLevel, atFeet)
	local nCur = (GetLogicFrameCount and GetLogicFrameCount()) or 0
	local okOT, nOT = pcall(function() return me.GetOTActionState() end)
	local bIsChanneling = okOT and tonumber(nOT or 0) == 2
	local bWasChanneling = false

	-- Dan dao: neu dang kep Ngung Than Tu Khi (300) hoac khong bat bao ve thi ngat dan dao de danh skill moi
	local bIsNgungThan = IsChannelingNgungThan(me) or (dwCurrentChannelSkillID == 300) or (me.dwForceID == 5 and dwCurrentChannelSkillID ~= 368)
	if bIsChanneling and dwSkillID ~= 300 then
		if bIsNgungThan or not bProtectChannelSkill then
			if me.StopCurrentAction then
				pcall(function() me.StopCurrentAction() end)
			end
			dwCurrentChannelSkillID = 0
			szLastOTA = nil
			nNgungThanCooldownUntilFrame = nCur + 6
			bWasChanneling = true
			bIsChanneling = false
		else
			-- Dang dan dao chieu tan cong / ho tro (nhu Luc Hop Doc Ton 368, Tuy Vu 2235...) va co bao ve dan dao
			return false
		end
	end

	if not (bIsChanneling and bProtectChannelSkill and dwSkillID == 300) then
		if tSkillCastFrame and (not bWasChanneling or dwSkillID == 300) then
			tSkillCastFrame[dwSkillID] = nCur
		end
		if dwSkillID ~= 300 and nCur + 6 > nNgungThanCooldownUntilFrame then
			nNgungThanCooldownUntilFrame = nCur + 6
		end
		local bGround = tGroundTargetSkill[dwSkillID] or tCombatGroundSkills[dwSkillID]
		local selfPlacement = bGround and (atFeet or GetGroundPlacementMode(dwSkillID) == "self")
		if selfPlacement then
			local previous = nGroundSkillAtFeet
			nGroundSkillAtFeet = dwSkillID
			local ok, accepted = pcall(CastGroundSkillAtFeet, me, dwSkillID, dwLevel)
			nGroundSkillAtFeet = previous
			if not ok or not accepted then return false end
		else
			PrepareGroundSkillOnTarget(dwSkillID)
			OnAddOnUseSkill(dwSkillID, dwLevel)
		end
		if dwSkillID == 300 then
			dwCurrentChannelSkillID = 300
		end
		if not selfPlacement and bGround then
			DoSmartSelectPoint(dwSkillID)
		end
		local now = (GetTime and GetTime()) or 0
		local skill = (GetSkill and GetSkill(dwSkillID, dwLevel)) or nil
		local bIsChan = (skill and skill.bIsChannelSkill) or tChannelSkill[dwSkillID]
		if now > 0 and not tOffGCDSkill[dwSkillID] and not bIsChanneling and not bWasChanneling then
			local nLock = bGround and 650 or (bIsChan and 500 or 260)
			if now + nLock > nGlobalCastLockUntil then
				nGlobalCastLockUntil = now + nLock
			end
		end
		if bIsChan and bProtectChannelSkill and dwSkillID ~= 300 then
			return false
		end
		return true
	end
	return true
end


RegisterEvent("UPDATE_SELECT_TARGET", function()
	local me = GetClientPlayer() or MeCache:Get()
	local tar = nil
	if me then
		tar = GetTargetHandle(me.GetTarget())
	end
	MeCache:Set(me)
	TarCache:Set(tar)
end)

RegisterEvent("CUSTOM_DATA_LOADED", function()
	if arg0 == "Role" then
		local frame = Wnd.OpenWindow("Interface\\xMacro\\xMacro.ini", "xMacro")
		local hBox = frame:Lookup("",""):Lookup("Handle_Box")
		tSkillBox[1] = hBox:Lookup("Box")
		tSkillBox[2] = hBox:Lookup("Box_P")
	end
end)


RegisterEvent("DO_SKILL_CAST", function()
	local me = GetClientPlayer()
	local id = tonumber(arg1)
	local caster = tonumber(arg0)
	if id and id > 0 then
		if (me and caster == tonumber(me.dwID)) or id == 2477 or id == 2472 then
			if id ~= 300 and dwCurrentChannelSkillID == 300 then dwCurrentChannelSkillID = 0 end
			if id ~= 300 then
				nNgungThanCooldownUntilFrame = 0
			end
			tLastCast.skill = id
			tLastCast.player = caster
			tLastCast.frame = GetLogicFrameCount()
			if tSkillCastFrame and id ~= 367 then
				tSkillCastFrame[id] = GetLogicFrameCount()
			end
		end
	end
	if me and tonumber(arg0) == tonumber(me.dwID) then
		if me.dwForceID == 10 then
			if GetLogicFrameCount() - dwLastMoonTime >= 32 then
				nNextMoonLevel, dwLastMoonTime = 1, 0
			end
			if GetLogicFrameCount() - dwLastSunTime >= 32 then
				nNextSunLevel, dwLastSunTime = 1, 0
			end
			if tMoonSkill[arg1] then
				nNextMoonLevel, dwLastMoonTime = tMoonSkill[arg1] + 1, GetLogicFrameCount()
				if nNextMoonLevel > 3 then
					nNextMoonLevel, dwLastMoonTime = 1, 0
				end
			elseif tSunSkill[arg1] then
				nNextSunLevel, dwLastSunTime = tSunSkill[arg1] + 1, GetLogicFrameCount()
				if nNextSunLevel > 3 then
					nNextSunLevel, dwLastSunTime = 1, 0
				end
			end
		elseif me.dwForceID == 7 then
			if arg1 == 3360 then
				bAttackState = true
			elseif arg1 == 3382 or arg1 == 3368 or arg1 == 3369 then
				bAttackState = false
			end
		elseif me.dwForceID == 6 then
			if arg1 == 2223 or arg1 == 2226 then
				if tSkillCastFrame then tSkillCastFrame[2477] = 0 end
			end
		end
	end
end)


do
	for k, v in ipairs({"DO_SKILL_PREPARE_PROGRESS", "DO_SKILL_CHANNEL_PROGRESS"}) do
		RegisterEvent(v, function()
			local me = (GetClientPlayer and GetClientPlayer()) or (MeCache and MeCache.Get and MeCache:Get())
			if not arg0 or (me and tonumber(arg0) == tonumber(me.dwID)) or (UI_GetClientPlayerID and tonumber(arg0) == tonumber(UI_GetClientPlayerID())) then
				if v == "DO_SKILL_CHANNEL_PROGRESS" then
					local nChanID = tonumber(arg1 or 0)
					if nChanID == 300 or nChanID == 368 or (tChannelSkill and tChannelSkill[nChanID]) then
						dwCurrentChannelSkillID = nChanID
					end
				end
				nOTBusySince = (GetTime and GetTime()) or 0
				szLastOTA = Table_GetSkillName(arg1, arg2)
			end
		end)
	end
end


RegisterEvent("OT_ACTION_PROGRESS_BREAK", function()
	local me = (GetClientPlayer and GetClientPlayer()) or (MeCache and MeCache.Get and MeCache:Get())
	if not arg0 or (me and tonumber(arg0) == tonumber(me.dwID)) or (UI_GetClientPlayerID and tonumber(arg0) == tonumber(UI_GetClientPlayerID())) then
		local nCur = (GetLogicFrameCount and GetLogicFrameCount()) or 0
		if nNgungThanCooldownUntilFrame <= 0 or nCur >= nNgungThanCooldownUntilFrame then
			nGlobalCastLockUntil = 0
		end
		nOTBusySince = 0
		dwCurrentChannelSkillID = 0
		if szLastOTA then
			szLastOTA = nil
		end
	end
end)


RegisterEvent("CHARACTER_THREAT_RANKLIST", function()
	if arg0 == dwCurrentTargetID then
		if arg2 and arg1[arg2] then
			dwTargetRank = arg1[arg2]
			if dwTargetRank == 0 then
				dwTargetRank = 65535
			end
			local nHatred = arg1[UI_GetClientPlayerID()] or 0
			dwMyHatred = (nHatred / dwTargetRank) * 100
		else
			dwTargetRank = 65535
		end
	end
end)


RegisterEvent("NPC_ENTER_SCENE", function()
	local npc = GetNpc(arg0)
	if npc then
		if not tNpcList[arg0] then
			tNpcList[arg0] = {}
		end
		tNpcList[arg0] = {npc.dwTemplateID, npc.dwEmployer, GetTime()}
	end
end)


RegisterEvent("NPC_LEAVE_SCENE", function()
	local t = tNpcList[arg0]
	if t then
		if (t[1] == 16175 or t[1] == 16176 or t[1] == 16177) and t[2] == UI_GetClientPlayerID() then
			bAttackState = false
		end
		tNpcList[arg0] = nil
	end
end)


RegisterEvent("SKILL_UPDATE", function()
	local me = GetClientPlayer()
	MeCache:Set(me)
	tAllSkill = me.GetAllSkillList()
end)


RegisterEvent("SYNC_ROLE_DATA_END", function()
	local me = GetClientPlayer()
	if arg0 == me.dwID then
		MeCache:Set(me)
		tAllSkill = me.GetAllSkillList()
	end
end)

local szFeetPlacement = "@[Ff][Ee][Ee][Tt]"
local szFeetPrefix = "^%s*%[%s*" .. szFeetPlacement .. "%s*%]%s*"
local szFeetCondition = "([,;&])%s*" .. szFeetPlacement .. "%s*([,;&])"
local szFeetSuffix = "%s+" .. szFeetPlacement .. "%s*$"

local function TakeFeetPlacement(condition)
	if not condition or not condition:find("@", 1, true) then return condition, false end
	-- Treat a standalone placement option as part of the cast, not a condition.
	local padded = "," .. condition .. ","
	local function JoinConditions(before, after)
		return after == ";" and after or before
	end
	local removed
	local atFeet = false
	repeat
		padded, removed = padded:gsub(szFeetCondition, JoinConditions)
		atFeet = atFeet or removed > 0
	until removed == 0
	if not atFeet then return condition, false end
	local remaining = padded:sub(2, -2):gsub("%s*([,;&])%s*", "%1"):match("^%s*(.-)%s*$")
	return remaining ~= "" and remaining or nil, true
end

local function ExecuteSkillCommand(szText)
	szText = szText or ""
	local prefixCount = 0
	local hasPlacement = szText:find("@", 1, true) ~= nil
	if hasPlacement then
		szText, prefixCount = szText:gsub(szFeetPrefix, "", 1)
	end
	local szCondition, szContent = szText:match("^[ \t]*[%[](.+)[%]][ \t]*(.-)[ \t]*$")
	local conditionAtFeet
	szCondition, conditionAtFeet = TakeFeetPlacement(szCondition)
	szText = szContent or szText
	szText = string.gsub(szText, "^[ \t]*(.-)[ \t]*$", "%1")
	local tSkills = SplitString(szText, ",")
	if (szBeforeCmd == "" or ProcessCondition(szBeforeCmd)) and (not szCondition or ProcessCondition(szCondition)) then
		local me = GetClientPlayer() or MeCache:Get()
		if not me then return end
		MeCache:Set(me)
		TarCache:Set(GetCurrentTargetObject())
		for _, v in ipairs(tSkills) do
			local suffixCount = 0
			if hasPlacement then
				v, suffixCount = v:gsub(szFeetSuffix, "")
			end
			local atFeet = prefixCount > 0 or conditionAtFeet or suffixCount > 0
			if v == "Nhảy lùi" then
				local bCool, nLeft, nTotal = me.GetSkillCDProgress(9007, 1)
				if not bCool or nLeft == 0 and nTotal == 0 then
					OnAddOnUseSkill(9007, 1)
				end
			elseif v == "Rút lui" then
				if UITestCast(9004, 1, 1) then
					return OnCastPlayerSkill(me, 9004, 1)
				end
			elseif v == "Ngồi thiền" or v == "Điều tức" then
				if me.nMoveState == ((MOVE_STATE and MOVE_STATE.ON_STAND) or 0) then
					OnAddOnUseSkill(17, 1)
				end
			elseif v == "stopota" or v == "dừng" then
				if me.GetOTActionState and me.GetOTActionState() ~= 0 then
					me.StopCurrentAction()
				end
			else
				local dwSkillID, dwLevel = GetPlayerSkillInfo(v)
				if dwSkillID then
					if UITestCast(dwSkillID, dwLevel, 1) then
						return OnCastPlayerSkill(me, dwSkillID, dwLevel, atFeet)
					elseif dwSkillID == 300 and me.GetOTActionState and me.GetOTActionState() == 2 and IsChannelingNgungThan(me) then
						return true
					end
				else
					local dwForceID = me.dwForceID
					if dwForceID == 7 and tPuppetSkill and tPuppetSkill[v] then
						dwSkillID, dwLevel = unpack(tPuppetSkill[v])
						if dwSkillID and UITestCast(dwSkillID, dwLevel, 2) and (not me.GetOTActionState or me.GetOTActionState() ~= 2) then
							OnAddOnUseSkill(dwSkillID, dwLevel)
						end
					elseif (dwForceID == 6 or not dwForceID) and GetPetSkill then
						dwSkillID, dwLevel = GetPetSkill(v)
						if dwSkillID and UITestCast(dwSkillID, dwLevel, 2) then
							local nCur = (GetLogicFrameCount and GetLogicFrameCount()) or 0
							if tSkillCastFrame then tSkillCastFrame[dwSkillID] = nCur end
							OnAddOnUseSkill(dwSkillID, dwLevel)
						end
					end
				end
			end
		end
	end
end

local _tCommands = {}
local _OrigAppendCommand = AppendCommand
AppendCommand = function(szCmd, fn)
	if szCmd and fn then
		_tCommands[string.lower(szCmd)] = fn
	end
	if _OrigAppendCommand then
		return _OrigAppendCommand(szCmd, fn)
	end
end

AppendCommand("skill", ExecuteSkillCommand)

-- The client exposes a single public handler per command. Keep xMacro's
-- script handlers local and let public casts use AIO when it is loaded.
xMacro.NativeCastRoutes = {}
local function RegisterNativeCastCommand(command, nativeHandler)
	_tCommands[command] = nativeHandler
	local aioCommands = AIOMacroRuntime and AIOMacroRuntime.CastCommands
	if not _OrigAppendCommand or (aioCommands and aioCommands[command]) then return end

	_OrigAppendCommand(command, function(text)
		local commands = AIOMacroRuntime and AIOMacroRuntime.CastCommands
		local handler = commands and commands[command] or nativeHandler
		return handler(text)
	end)
	xMacro.NativeCastRoutes[command] = true
end
RegisterNativeCastCommand("cast", ExecuteSkillCommand)
RegisterNativeCastCommand("fcast", ExecuteSkillCommand)

AppendCommand("config", function(szText)
	szText = szText or ""
	szText = string.gsub(szText, "^[ \t]*(.-)[ \t]*$", "%1")
	if szText == "channel-on" then
		bProtectChannelSkill = true
	elseif szText == "channel-off" then
		bProtectChannelSkill = false
	end
	local nPos = string.find(szText, ":")
	if nPos then
		local szBefore = string.sub(szText, 1, nPos - 1)
		szBefore = string.gsub(szBefore, "^[ \t]*(.-)[ \t]*$", "%1")
		local szCmd = string.sub(szText, nPos + 1, -1)
		szCmd = string.gsub(szCmd, "^[ \t]*(.-)[ \t]*$", "%1")
		if szBefore == "before" then
			if szCmd == "null" or szCmd == "none" or szCmd == "" then
				szBeforeCmd = ""
			elseif string.sub(szCmd, 1, 1) == "[" and string.sub(szCmd, -1) == "]" then
				szBeforeCmd = string.sub(szCmd, 2, -2)
			else
				szBeforeCmd = szCmd
			end
		end
	end
end)

AppendCommand("if", function(szText)

	if szText == "" then
		return
	end
	szBeforeCmd = szText:sub(2, -2)
end)

AppendCommand("elseif", function(szText)

	if szText == "" then
		return
	end
	szBeforeCmd = szText:sub(2, -2)
end)

AppendCommand("else", function()
	szBeforeCmd = ""
end)

AppendCommand("end", function(szText)

	local szCondition = szText:match("%s*[%[](.+)[%]]%s*(.+)")
	if not szCondition then
		szBeforeCmd = ""
	else
		if (szBeforeCmd == "" or ProcessCondition(szBeforeCmd)) and ProcessCondition(szCondition) then
			return false
		end
	end
end)

AppendCommand("return", function(szText)

	if szBeforeCmd == "" or ProcessCondition(szBeforeCmd) then
		local szCondition = szText:match("%s*[%[](.+)[%]]%s*(.+)")
		if szCondition and ProcessCondition(szCondition) then
			return false
		end
	end
end)

AppendCommand("umwp", function(szText)

	local szCondition = szText:match("%s*[%[](.+)[%]]%s*(.+)")
	if ProcessCondition(szCondition) then
		local me = MeCache:Get()
		local tEquip = {EQUIPMENT_INVENTORY.MELEE_WEAPON, EQUIPMENT_INVENTORY.BIG_SWORD}
		local tFreeBoxList = GetBagFreeBoxList()
		for k, v in ipairs(tEquip) do
			local item = me.GetItem(INVENTORY_INDEX.EQUIP, v)
			if item then
				local dwBox, dwX = tFreeBoxList[k][1], tFreeBoxList[k][2]
				OnExchangeItem(INVENTORY_INDEX.EQUIP, v, dwBox, dwX)
				OutputWarningMessage("MSG_WARNING_GREEN", "[" .. item.szName .. "] đã tháo gỡ!", 1)
			end
		end
	end
end)

AppendCommand("omwp", function(szText)

	local szCondition, szContent = szText:match("[[](.+)[]]%s*(.+)")
	if not szContent then print("") return end
	if ProcessCondition(szCondition) then
		local me = MeCache:Get()
		local dwBox, dwX = GetItemPos(szContent)
		local item = GetPlayerItem(me, dwBox, dwX)
		if item then
			local eRetCode, nEquipPos = me.GetEquipPos(dwBox, dwX)
			if eRetCode == 1 then
				OnExchangeItem(dwBox, dwX, INVENTORY_INDEX.EQUIP, nEquipPos)
				OutputWarningMessage("MSG_WARNING_GREEN", "[" .. item.szName .. "] đã trang bị!", 1)
			end
		end
	end
end)

AppendCommand("use", function(szText)

	local szCondition, szContent = szText:match("%s*[%[](.+)[%]]%s*(.+)")
	if not szContent then print("Tham số sai") return end
	if ProcessCondition(szCondition) then
		local me = MeCache:Get()
		for k, v in ipairs(GetEquipmentPosList()) do
			local item = me.GetItem(INVENTORY_INDEX.EQUIP, v)
			if item and item.szName == szContent then
				local bCool, nLeft, nTotal, bBroken = me.GetItemCDProgress(item.dwID)
				if nLeft == 0 then
					OnUseItem(INVENTORY_INDEX.EQUIP ,v)
				end
			end
		end
	end
end)

AppendCommand("item", function(szText)
	local szCondition, szContent = szText:match("%s*[%[](.+)[%]]%s*(.+)")
	if not szContent then print("Tham số sai") return end
	if ProcessCondition(szCondition) then
		local me = MeCache:Get()
		local dwBox, dwX = GetItemPos(szContent)
		local item = GetPlayerItem(me, dwBox, dwX)
		if item then
			local bCool, nLeft, nTotal, bBroken = me.GetItemCDProgress(item.dwID)
			if nLeft == 0 then
				OnUseItem(dwBox, dwX)
				OutputWarningMessage("MSG_WARNING_GREEN", "Sử dụng [" .. item.szName .. "]!", 1)
			end
		end
	end
end)

AppendCommand("cbuff", function(szText)
	local szCondition, szContent = szText:match("%s*[%[](.+)[%]]%s*(.+)")
	szText = szContent or szText
	if not szCondition or ProcessCondition(szCondition) then
		local me = MeCache:Get()
		local tName = SplitString(szText, ",")
		for _, szName in ipairs(tName) do
			local tCache = MyGetBuffList(me) or {}
			for _, v in pairs(tCache) do
				local szBuffName = Table_GetBuffName(v.dwID, v.nLevel)
				if szBuffName == szName then
					me.CancelBuff(v.nIndex)
				end
			end
		end
	end
end)

AppendCommand("talk", function(szText)
	local szCondition, szContent = szText:match("%s*[%[](.+)[%]]%s*(.+)")
	szText = szContent or szText
	if not szCondition or ProcessCondition(szCondition) then
		local me = MeCache:Get()
		me.Talk(PLAYER_TALK_CHANNEL.NEARBY, "", {{type = "text", text = szText}})
	end
end)

AppendCommand("print", function(szText)
	local szCondition, szContent = szText:match("%s*[%[](.+)[%]]%s*(.+)")
	szText = szContent or szText
	if not szCondition or ProcessCondition(szCondition) then
		Output(szCondition, szText)
	end
end)

-- DEBUG: kiểm tra trực tiếp một điều kiện, ví dụ /testcond [nombuff:Thương Dương Chỉ]
AppendCommand("testcond", function(szText)
	local cond = nil
	if szText then
		cond = szText:match("%s*%[(.+)%]%s*") or szText
	end
	if not cond or cond == "" then
		print("Dung: /testcond [dieu_kien]")
		return
	end
	local ok, ret = pcall(function() return ProcessCondition(cond) end)
	if ok then
		print("COND [" .. cond .. "] = " .. tostring(ret))
	else
		print("COND ERROR [" .. cond .. "] = " .. tostring(ret))
	end
end)

-- DEBUG: in danh sách buff/debuff và ID ra chat, không cần /script
AppendCommand("buffid", function(szText)
	local me = GetClientPlayer()
	local obj = me
	if szText and StringFindW(szText, "target") then
		obj = GetTargetHandle(me.GetTarget())
	end
	if not obj then
		print("Khong co muc tieu")
		return
	end
	local list = MyGetBuffList(obj) or {}
	print("===== BUFF LIST =====")
	for _, v in pairs(list) do
		local lv = v.nLevel or v.dwLevel or 1
		local name = Table_GetBuffName(v.dwID, lv) or "?"
		print("ID=" .. tostring(v.dwID) .. " LV=" .. tostring(lv) .. " NAME=" .. tostring(name) .. " STACK=" .. tostring(v.nStackNum) .. " SRC=" .. tostring(v.dwSkillSrcID))
	end
	print("=====================")
end)

-- DEBUG: in ID các kỹ năng đang học
AppendCommand("skillid", function(szText)
	local me = GetClientPlayer()
	local all = me.GetAllSkillList() or {}
	print("===== SKILL LIST =====")
	for id, lv in pairs(all) do
		local name = Table_GetSkillName(id, lv) or "?"
		if not szText or szText == "" or StringFindW(name, szText) then
			print("ID=" .. tostring(id) .. " LV=" .. tostring(lv) .. " NAME=" .. tostring(name))
		end
	end
	print("=====================")
end)



-- ================================================================
-- xMacro Generic Core 1.5 NAME TEST
-- Muc tieu: 1 Macro.lua dung chung cho moi phai.
-- Core chi cung cap primitives; rotation/logic phai viet o macro text.
--
-- Commands:
--   /xver
--   /stopcast [condition]
--   /skillraw [condition] Skill Name
--   /equipwp [condition] Weapon Name
--   /equipwpforce [condition] Weapon Name
--   /usependant [condition]
--   /usependantforce [condition]
--   /useequip [condition] pendant|amulet|weapon
--   /wpcycle Main|Aux|StackBuff|Goal|SafeTime|ProcBuff|HoldSec
--   /wpcyclestatus
--
-- Conditions:
--   wp:Weapon Name
--   nowp:Weapon Name
--   bufflv:Buff=Level
--   tbufflv:Buff=Level
--   mbufflv:Buff=Level
--
-- Buff token in /wpcycle:
--   4761
--   4761@3
--   Ten Buff
--   Ten Buff@3
-- ================================================================

local function XMCore_Sys(msg)
    if OutputMessage then
        OutputMessage("MSG_SYS", tostring(msg) .. "\n")
    else
        print(msg)
    end
end

AppendCommand("xver", function(szText)
    XMCore_Sys("[xMacro] Core 1.5")
end)

local function XMCore_IsBusy(me)
    if not me then return false end
    local ok, state = pcall(function() return me.GetOTActionState() end)
    return ok and tonumber(state or 0) ~= 0
end

local function XMCore_CurrentWeapon(me)
    me = me or GetClientPlayer() or MeCache:Get()
    if not me then return nil end

    local item = me.GetItem(INVENTORY_INDEX.EQUIP, EQUIPMENT_INVENTORY.MELEE_WEAPON)
    if item then return item.szName end

    item = me.GetItem(INVENTORY_INDEX.EQUIP, EQUIPMENT_INVENTORY.BIG_SWORD)
    if item then return item.szName end

    item = me.GetItem(INVENTORY_INDEX.EQUIP, EQUIPMENT_INVENTORY.RANGE_WEAPON)
    return item and item.szName or nil
end

local function XMCore_NormalizeName(s)
    if s == nil then return "" end
    s = tostring(s)
    s = string.gsub(s, "%s+", "")
    s = string.gsub(s, "%-", "")
    s = string.gsub(s, "·", "")
    s = string.gsub(s, "•", "")
    s = string.gsub(s, "．", "")
    return s
end

local function XMCore_SameName(a, b)
    return XMCore_NormalizeName(a) == XMCore_NormalizeName(b)
end

tOptions["wp"] = function(szCmp, szVal, me, tar)
    return XMCore_SameName(XMCore_CurrentWeapon(me), szVal)
end
tOptions["weapon"] = tOptions["wp"]

tOptions["nowp"] = function(szCmp, szVal, me, tar)
    return not XMCore_SameName(XMCore_CurrentWeapon(me), szVal)
end
tOptions["noweapon"] = tOptions["nowp"]

local function XMCore_ParseBuffToken(token)
    if token == nil then return nil, nil, nil end
    token = tostring(token):gsub("^%s+", ""):gsub("%s+$", "")
    local base, lv = token:match("^(.-)@(%d+)$")
    if base then
        token = base
        lv = tonumber(lv)
    end
    local id = tonumber(token:match("^%d+$") and token or nil)
    return token, id, lv
end

local function XMCore_FindBuff(obj, token, ownOnly)
    if not obj or token == nil or token == "" then return nil end

    local raw, id, needLv = XMCore_ParseBuffToken(token)
    local list = MyGetBuffList(obj) or {}
    local myID = UI_GetClientPlayerID and UI_GetClientPlayerID() or nil

    if not id and tStaticBuffNames and token then
        id = tStaticBuffNames[token] or tStaticBuffNames[string.lower(tostring(token))]
    end

    for _, v in pairs(list) do
        local lv = tonumber(v.nLevel or v.dwLevel or 1) or 1
        local src = tonumber(v.dwSkillSrcID or v.dwSrcID or v.dwSourceID or v.dwCasterID or v.dwSkillSrcId or 0) or 0
        local sourceOK = (not ownOnly) or (myID ~= nil and src > 0 and src == tonumber(myID))

        if sourceOK and (not needLv or lv == needLv) then
            if id and tonumber(v.dwID) == id then
                return v
            else
                local name = Table_GetBuffName and Table_GetBuffName(v.dwID, lv)
                if name and XMCore_SameName(name, raw) then return v end
            end
        end
    end
    return nil
end

local function XMCore_BuffTime(v)
    if not v then return 0 end
    local ef = tonumber(v.nEndFrame or v.dwEndFrame or 0) or 0
    if ef <= 0 or type(GetLogicFrameCount) ~= "function" then return 0 end
    local fps = (GLOBAL and GLOBAL.GAME_FPS and GLOBAL.GAME_FPS > 0) and GLOBAL.GAME_FPS or 16
    local t = (ef - GetLogicFrameCount()) / fps
    return t > 0 and t or 0
end

local function XMCore_BuffStack(v)
    if not v then return 0 end
    return tonumber(v.nStackNum or v.dwStackNum or 1) or 1
end

local function XMCore_BuffLevel(v)
    if not v then return 0 end
    return tonumber(v.nLevel or v.dwLevel or 1) or 1
end

local function XMCore_CheckBuffLevel(obj, expr, ownOnly)
    if not obj or not expr then return false end

    local oper, isAnd = "|", false
    if StringFindW(expr, "-") then
        oper, isAnd = "-", true
    end

    local parts = SplitString(expr, oper)
    for _, cmd in ipairs(parts) do
        local token, cmp, val = cmd:match("(.-)([<>=]+)(.+)")
        local ok = false

        if token and cmp and val then
            local b = XMCore_FindBuff(obj, token, ownOnly)
            ok = b and Compare(cmp, XMCore_BuffLevel(b), val) or false
        else
            ok = XMCore_FindBuff(obj, cmd, ownOnly) ~= nil
        end

        if ok and oper == "|" then return true end
        if not ok and oper == "-" then return false end
    end

    return isAnd
end

tOptions["bufflv"] = function(szCmp, szVal, me, tar)
    return XMCore_CheckBuffLevel(me, szVal, false)
end

tOptions["tbufflv"] = function(szCmp, szVal, me, tar)
    return XMCore_CheckBuffLevel(tar, szVal, false)
end

tOptions["mbufflv"] = function(szCmp, szVal, me, tar)
    return XMCore_CheckBuffLevel(tar, szVal, true)
end

-- Generic cast stop. Chi dung khi macro text tu quyet dinh dieu kien can ngat.
RegisterNativeCastCommand("stopcast", function(szText)
    local cond = nil
    if szText and szText ~= "" then
        cond = szText:match("^%s*%[(.+)%]%s*$")
        if not cond and not szText:match("^%s*$") then return end
    end
    if cond and not ProcessCondition(cond) then return end

    local me = GetClientPlayer() or MeCache:Get()
    if me and type(me.StopCurrentAction) == "function" and XMCore_IsBusy(me) then
        pcall(me.StopCurrentAction)
    end
end)

-- Direct skill request, bo qua UITestCast.
-- Dung cho cac hieu ung dac biet ma server cho phep cast instant/reset CD
-- nhung client 80 cap nhat CD cham. Macro thu cong phai tu dat condition an toan.
AppendCommand("skillraw", function(szText)
    szText = szText or ""
    local cond, content = szText:match("^[ \t]*[%[](.+)[%]][ \t]*(.-)[ \t]*$")
    content = content or szText
    content = string.gsub(content, "^[ \t]*(.-)[ \t]*$", "%1")
    if not content or content == "" then return end
    if cond and not ProcessCondition(cond) then return end
    if szBeforeCmd ~= "" and not ProcessCondition(szBeforeCmd) then return end

    local id, lv = GetPlayerSkillInfo(content)
    if id then
        OnAddOnUseSkill(id, lv)
        return true
    end
    return false
end)

local XMCore_LastSwapFrame = -999999

local function XMCore_FindItemPosByName(me, name)
    if not me or not name or name == "" then return nil end
    for box = 1, 6 do
        local size = me.GetBoxSize(box) or 0
        for x = 0, size - 1 do
            local item = me.GetItem(box, x)
            if item and XMCore_SameName(item.szName, name) then
                return box, x
            end
        end
    end
    return nil
end

local function XMCore_EquipWeapon(name, force)
    local me = GetClientPlayer() or MeCache:Get()
    if not me or not name or name == "" then return false end

    if not force and XMCore_IsBusy(me) then
        return false
    end

    if XMCore_SameName(XMCore_CurrentWeapon(me), name) then
        return true
    end

    local box, x = XMCore_FindItemPosByName(me, name)
    if not box then return false end

    local item = me.GetItem(box, x)
    if not item or not XMCore_SameName(item.szName, name) then return false end

    local code, equipPos = me.GetEquipPos(box, x)
    if code ~= 1 or not equipPos then return false end

    local now = type(GetLogicFrameCount) == "function" and GetLogicFrameCount() or 0
    if now >= XMCore_LastSwapFrame and now - XMCore_LastSwapFrame < 2 then return false end

    local result = OnExchangeItem(box, x, INVENTORY_INDEX.EQUIP, equipPos)
    XMCore_LastSwapFrame = now
    -- The slot identifies an attempted exchange, not a confirmed equip.
    return result ~= false, equipPos
end

local function XMCore_ParseCondContent(szText)
    if not szText then return nil, nil end
    local cond, content = szText:match("%s*[%[](.+)[%]]%s*(.+)")
    if content then return cond, content end
    return nil, szText:gsub("^%s+", ""):gsub("%s+$", "")
end

AppendCommand("equipwp", function(szText)
    local cond, name = XMCore_ParseCondContent(szText)
    if not name or name == "" then return end
    if cond and not ProcessCondition(cond) then return end
    if szBeforeCmd ~= "" and not ProcessCondition(szBeforeCmd) then return end
    XMCore_EquipWeapon(name, false)
end)

local function XMCore_EquipWeaponForce(szText)
    local cond, name = XMCore_ParseCondContent(szText)
    if not name or name == "" then return end
    if cond and not ProcessCondition(cond) then return end
    if szBeforeCmd ~= "" and not ProcessCondition(szBeforeCmd) then return end
    local accepted, slot = XMCore_EquipWeapon(name, true)
    if slot then return name, slot, accepted end
end

-- Public equipment lines must not stop execution of the remaining macro.
AppendCommand("equipwpforce", function(szText)
    XMCore_EquipWeaponForce(szText)
end)

local function XMCore_UseEquipSlot(pos, force)
    local me = GetClientPlayer() or MeCache:Get()
    if not me or not pos then return false end
    if not force and XMCore_IsBusy(me) then return false end

    local item = me.GetItem(INVENTORY_INDEX.EQUIP, pos)
    if not item then return false end

    local ok, bCool, nLeft = pcall(function()
        return me.GetItemCDProgress(item.dwID)
    end)
    if not ok or tonumber(nLeft or 0) ~= 0 then return false end

    OnUseItem(INVENTORY_INDEX.EQUIP, pos)
    return true
end

AppendCommand("usependant", function(szText)
    szText = szText or ""
    local cond = szText:match("^[ \t]*%[(.+)%][ \t]*$")
    if cond and not ProcessCondition(cond) then return end
    if szBeforeCmd ~= "" and not ProcessCondition(szBeforeCmd) then return end
    XMCore_UseEquipSlot(EQUIPMENT_INVENTORY.PENDANT, false)
end)

AppendCommand("usependantforce", function(szText)
    szText = szText or ""
    local cond = szText:match("^[ \t]*%[(.+)%][ \t]*$")
    if cond and not ProcessCondition(cond) then return end
    if szBeforeCmd ~= "" and not ProcessCondition(szBeforeCmd) then return end
    XMCore_UseEquipSlot(EQUIPMENT_INVENTORY.PENDANT, true)
end)

AppendCommand("useequip", function(szText)
    local cond, slot = XMCore_ParseCondContent(szText)
    if not slot or slot == "" then return end
    if cond and not ProcessCondition(cond) then return end
    if szBeforeCmd ~= "" and not ProcessCondition(szBeforeCmd) then return end

    slot = string.lower(slot)
    local pos = nil
    if slot == "pendant" then
        pos = EQUIPMENT_INVENTORY.PENDANT
    elseif slot == "amulet" then
        pos = EQUIPMENT_INVENTORY.AMULET
    elseif slot == "weapon" or slot == "melee" then
        pos = EQUIPMENT_INVENTORY.MELEE_WEAPON
    end

    if pos then XMCore_UseEquipSlot(pos, false) end
end)

-- Generic stateful weapon cycle.
-- /wpcycle Main|Aux|StackBuff|Goal|SafeTime|ProcBuff|HoldSec
--
-- Vi du:
-- /wpcycle MAIN|AUX|4761@3|10|1.7|PROC_NAME|10
--
-- Core khong biet phai nao, skill nao, proc nao.
-- Neu stack da du nhung time < SafeTime => GIU AUX, macro text tu cuu buff.
-- Khi stack du va time >= SafeTime => swap MAIN.
-- Sau swap, stack co the mat; core van giu MAIN trong HoldSec de cho proc.
local XMCore_WPCycle = {
    key = "",
    main = "",
    aux = "",
    stackToken = "",
    goal = 0,
    safeTime = 0,
    procToken = "",
    holdSec = 10,
    primed = false,
    sawProc = false,
    holdUntil = 0,
}

AppendCommand("wpcycle", function(szText)
    local fields = SplitString(szText or "", "|")
    if #fields < 6 then
        XMCore_Sys("[xMacro] /wpcycle Main|Aux|StackBuff|Goal|SafeTime|ProcBuff|HoldSec")
        return
    end

    local main = fields[1]
    local aux = fields[2]
    local stackToken = fields[3]
    local goal = tonumber(fields[4]) or 0
    local safeTime = tonumber(fields[5]) or 0
    local procToken = fields[6]
    local holdSec = tonumber(fields[7]) or 10

    local me = GetClientPlayer() or MeCache:Get()
    if not me then return end

    local key = table.concat({main, aux, stackToken, tostring(goal), tostring(safeTime), procToken, tostring(holdSec)}, "|")
    if XMCore_WPCycle.key ~= key then
        XMCore_WPCycle = {
            key = key,
            main = main,
            aux = aux,
            stackToken = stackToken,
            goal = goal,
            safeTime = safeTime,
            procToken = procToken,
            holdSec = holdSec,
            primed = false,
            sawProc = false,
            holdUntil = 0,
        }
    end

    -- Never interrupt an existing cast/channel by swapping.
    if XMCore_IsBusy(me) then return end

    local now = type(GetLogicFrameCount) == "function" and GetLogicFrameCount() or 0
    local fps = (GLOBAL and GLOBAL.GAME_FPS and GLOBAL.GAME_FPS > 0) and GLOBAL.GAME_FPS or 16

    local stackBuff = XMCore_FindBuff(me, stackToken, false)
    local stack = XMCore_BuffStack(stackBuff)
    local left = XMCore_BuffTime(stackBuff)
    local proc = XMCore_FindBuff(me, procToken, false) ~= nil

    if proc then
        XMCore_WPCycle.primed = true
        XMCore_WPCycle.sawProc = true
        XMCore_WPCycle.holdUntil = now + math.floor(fps * holdSec)
        XMCore_EquipWeapon(main, false)
        return
    end

    -- Proc ended => reset cycle and rebuild stack on AUX.
    if XMCore_WPCycle.sawProc then
        XMCore_WPCycle.primed = false
        XMCore_WPCycle.sawProc = false
        XMCore_WPCycle.holdUntil = 0
        XMCore_EquipWeapon(aux, false)
        return
    end

    -- Enough stacks, but too little KNOWN time: do NOT swap yet.
    -- Some level-80 clients do not expose nEndFrame; in that case left=0 means
    -- "time unknown", NOT "buff expired". Full stack must still be allowed to swap.
    local timeKnown = left > 0

    if stack >= goal and safeTime > 0 and timeKnown and left < safeTime then
        XMCore_EquipWeapon(aux, false)
        return
    end

    -- Safe to enter proc weapon.
    -- If time is unknown, full stack alone is enough to swap.
    if stack >= goal and (safeTime <= 0 or not timeKnown or left >= safeTime) then
        XMCore_WPCycle.primed = true
        XMCore_WPCycle.holdUntil = now + math.floor(fps * holdSec)
        XMCore_EquipWeapon(main, false)
        return
    end

    -- After swap, the stack buff can disappear; hold MAIN while waiting for proc.
    if XMCore_WPCycle.primed and now < (XMCore_WPCycle.holdUntil or 0) then
        XMCore_EquipWeapon(main, false)
        return
    end

    XMCore_WPCycle.primed = false
    XMCore_EquipWeapon(aux, false)
end)

AppendCommand("wpcyclestatus", function(szText)
    local me = GetClientPlayer() or MeCache:Get()
    if not me then return end

    local b = XMCore_FindBuff(me, XMCore_WPCycle.stackToken, false)
    local stack = XMCore_BuffStack(b)
    local left = XMCore_BuffTime(b)
    local proc = XMCore_FindBuff(me, XMCore_WPCycle.procToken, false) ~= nil

    local found = b ~= nil
    local lv = b and XMCore_BuffLevel(b) or 0
    local timeText = (left and left > 0) and string.format("%.2f", left) or "?"
    XMCore_Sys(string.format(
        "[xMacro] WP=%s | buff=%s lv=%d | stack=%d | time=%s | primed=%s | proc=%s",
        tostring(XMCore_CurrentWeapon(me)),
        tostring(found),
        tonumber(lv or 0),
        tonumber(stack or 0),
        tostring(timeText),
        tostring(XMCore_WPCycle.primed),
        tostring(proc)
    ))
end)

XMCore_Sys("[xMacro] Generic Core 1.5 NAME TEST ready")
-- ================================================================


-- ================================================================
-- Name-only test extension 1.5
-- Text macro can use names only for buffs, skills and weapons.
-- ================================================================

local function XMCore_CompareBuffValue(obj, expr, getter)
    if not obj or not expr then return false end
    local token, cmp, val = tostring(expr):match("^(.-)([<>=]+)(.+)$")
    if not token or not cmp or not val then return false end
    local b = XMCore_FindBuff(obj, token, false)
    if not b then return false end
    return Compare(cmp, getter(b), val)
end

tOptions["xmbuff"] = function(szCmp, szVal, me, tar)
    return XMCore_FindBuff(me, szVal, false) ~= nil
end

tOptions["xmnobuff"] = function(szCmp, szVal, me, tar)
    return XMCore_FindBuff(me, szVal, false) == nil
end

tOptions["xmtbuff"] = function(szCmp, szVal, me, tar)
    return XMCore_FindBuff(tar, szVal, false) ~= nil
end

tOptions["xmtnobuff"] = function(szCmp, szVal, me, tar)
    return XMCore_FindBuff(tar, szVal, false) == nil
end

tOptions["xmbufftime"] = function(szCmp, szVal, me, tar)
    return XMCore_CompareBuffValue(me, szVal, XMCore_BuffTime)
end

tOptions["xmtbufftime"] = function(szCmp, szVal, me, tar)
    return XMCore_CompareBuffValue(tar, szVal, XMCore_BuffTime)
end

tOptions["xmbuffstack"] = function(szCmp, szVal, me, tar)
    return XMCore_CompareBuffValue(me, szVal, XMCore_BuffStack)
end

tOptions["xmtbuffstack"] = function(szCmp, szVal, me, tar)
    return XMCore_CompareBuffValue(tar, szVal, XMCore_BuffStack)
end

-- Print exact client buff names. No buff ID is required in macro input.
AppendCommand("buffnames", function(szText)
    local me = GetClientPlayer() or MeCache:Get()
    if not me then return end
    local targetMode = szText and XMCore_NormalizeName(szText) == "target"
    local obj = targetMode and GetTargetHandle(me.GetTarget()) or me
    if not obj then
        XMCore_Sys("[xMacro] buffnames: target not found")
        return
    end
    local list = MyGetBuffList(obj) or {}
    XMCore_Sys(targetMode and "[xMacro] TARGET BUFF NAMES:" or "[xMacro] SELF BUFF NAMES:")
    for _, v in pairs(list) do
        local lv = tonumber(v.nLevel or v.dwLevel or 1) or 1
        local name = Table_GetBuffName(v.dwID, lv)
        local stack = XMCore_BuffStack(v)
        local left = XMCore_BuffTime(v)
        local timeText = (left and left > 0) and string.format("%.2f", left) or "?"
        XMCore_Sys(string.format("NAME=%s | stack=%d | lv=%d | time=%s", tostring(name), tonumber(stack or 0), tonumber(lv or 0), tostring(timeText)))
    end
end)

AppendCommand("skillname", function(szText)
    local name = (szText or ""):gsub("^%s+", ""):gsub("%s+$", "")
    if name == "" then return end
    local id, lv = GetPlayerSkillInfo(name)
    if id then
        XMCore_Sys("[xMacro] SKILL OK: " .. name .. " | level=" .. tostring(lv))
    else
        XMCore_Sys("[xMacro] SKILL NOT FOUND: " .. name)
    end
end)

local XMCore_NameWPWatch = {
    enabled=false, key="", main="", aux="", stackToken="", goal=0,
    minSafe=0, procToken="", holdSec=4,
    primed=false, sawProc=false, holdUntil=0,
}

local XMCore_NameProcWatch = {
    enabled=false, key="", buffToken="", procSkill="", interruptSkill="",
    activeLast=false, interrupted=false, lastTry=0,
}

local XMCore_WatchLastSwap = 0
local XMCore_WatchLastError = {wp=0, proc=0}

local function XMCore_WatchError(kind, err)
    local now = GetTime and GetTime() or 0
    if now - (XMCore_WatchLastError[kind] or 0) >= 3000 then
        XMCore_WatchLastError[kind] = now
        XMCore_Sys("[xMacro] " .. string.upper(kind) .. "WATCH ERROR: " .. tostring(err))
    end
end

local function XMCore_WatchEquip(name)
    local me = GetClientPlayer() or MeCache:Get()
    if not me or not name or name == "" then return false end
    if XMCore_SameName(XMCore_CurrentWeapon(me), name) then return true end

    local now = GetTime and GetTime() or 0
    if now - XMCore_WatchLastSwap < 500 then return false end

    local box, x = XMCore_FindItemPosByName(me, name)
    if not box then return false end
    local item = me.GetItem(box, x)
    if not item then return false end
    local code, equipPos = me.GetEquipPos(box, x)
    if code ~= 1 or not equipPos then return false end

    -- Deliberately does NOT StopCurrentAction: weapon swap must not interrupt Đại Huyền.
    OnExchangeItem(box, x, INVENTORY_INDEX.EQUIP, equipPos)
    XMCore_WatchLastSwap = now
    return true
end

-- /wpwatch Main|Aux|StackBuffName|Goal|MinSafeTime|ProcBuffName|HoldSec
AppendCommand("wpwatch", function(szText)
    local f = SplitString(szText or "", "|")
    if #f < 6 then
        XMCore_Sys("[xMacro] /wpwatch Main|Aux|StackBuffName|Goal|MinSafeTime|ProcBuffName|HoldSec")
        return
    end
    local main, aux, stackToken = f[1], f[2], f[3]
    local goal = tonumber(f[4]) or 0
    local minSafe = tonumber(f[5]) or 0
    local procToken = f[6]
    local holdSec = tonumber(f[7]) or 4
    local key = table.concat({main,aux,stackToken,tostring(goal),tostring(minSafe),procToken,tostring(holdSec)}, "|")
    if XMCore_NameWPWatch.key ~= key then
        XMCore_NameWPWatch = {
            enabled=true, key=key, main=main, aux=aux, stackToken=stackToken,
            goal=goal, minSafe=minSafe, procToken=procToken, holdSec=holdSec,
            primed=false, sawProc=false, holdUntil=0,
        }
    else
        XMCore_NameWPWatch.enabled = true
    end
end)

AppendCommand("wpwatchstatus", function()
    local me = GetClientPlayer() or MeCache:Get()
    if not me then return end
    local b = XMCore_FindBuff(me, XMCore_NameWPWatch.stackToken, false)
    local p = XMCore_FindBuff(me, XMCore_NameWPWatch.procToken, false)
    local left = XMCore_BuffTime(b)
    local timeText = left > 0 and string.format("%.2f", left) or "?"
    XMCore_Sys(string.format(
        "[xMacro] wpwatch=%s WP=%s stackBuff=%s found=%s stack=%d time=%s primed=%s proc=%s",
        tostring(XMCore_NameWPWatch.enabled), tostring(XMCore_CurrentWeapon(me)),
        tostring(XMCore_NameWPWatch.stackToken), tostring(b ~= nil),
        tonumber(XMCore_BuffStack(b) or 0), tostring(timeText),
        tostring(XMCore_NameWPWatch.primed), tostring(p ~= nil)
    ))
end)

-- /procwatch ProcBuffName|ProcSkillName|InterruptSkillName
AppendCommand("procwatch", function(szText)
    local f = SplitString(szText or "", "|")
    if #f < 2 then
        XMCore_Sys("[xMacro] /procwatch ProcBuffName|ProcSkillName|InterruptSkillName")
        return
    end
    local buffToken = f[1]
    local procSkill = f[2]
    local interruptSkill = f[3] or ""
    local key = table.concat({buffToken,procSkill,interruptSkill}, "|")
    if XMCore_NameProcWatch.key ~= key then
        XMCore_NameProcWatch = {
            enabled=true, key=key, buffToken=buffToken,
            procSkill=procSkill, interruptSkill=interruptSkill,
            activeLast=false, interrupted=false, lastTry=0,
        }
    else
        XMCore_NameProcWatch.enabled = true
    end
end)

AppendCommand("procwatchstatus", function()
    local me = GetClientPlayer() or MeCache:Get()
    if not me then return end
    local active = XMCore_FindBuff(me, XMCore_NameProcWatch.buffToken, false) ~= nil
    local procID = GetPlayerSkillInfo(XMCore_NameProcWatch.procSkill)
    local interruptID = GetPlayerSkillInfo(XMCore_NameProcWatch.interruptSkill)
    XMCore_Sys(string.format(
        "[xMacro] procwatch=%s buff=%s active=%s procSkill=%s(%s) interrupt=%s(%s)",
        tostring(XMCore_NameProcWatch.enabled), tostring(XMCore_NameProcWatch.buffToken),
        tostring(active), tostring(XMCore_NameProcWatch.procSkill), tostring(procID ~= nil),
        tostring(XMCore_NameProcWatch.interruptSkill), tostring(interruptID ~= nil)
    ))
end)

local function XMCore_NameWPWatchTick()
    if not XMCore_NameWPWatch.enabled then return end
    local me = GetClientPlayer() or MeCache:Get()
    if not me then return end

    local nowFrame = GetLogicFrameCount and GetLogicFrameCount() or 0
    local fps = (GLOBAL and GLOBAL.GAME_FPS and GLOBAL.GAME_FPS > 0) and GLOBAL.GAME_FPS or 16
    local b = XMCore_FindBuff(me, XMCore_NameWPWatch.stackToken, false)
    local stack = XMCore_BuffStack(b)
    local left = XMCore_BuffTime(b)
    local proc = XMCore_FindBuff(me, XMCore_NameWPWatch.procToken, false) ~= nil

    if proc then
        XMCore_NameWPWatch.primed = true
        XMCore_NameWPWatch.sawProc = true
        XMCore_NameWPWatch.holdUntil = nowFrame + math.floor(fps * XMCore_NameWPWatch.holdSec)
        XMCore_WatchEquip(XMCore_NameWPWatch.main)
        return
    end

    if XMCore_NameWPWatch.sawProc then
        XMCore_NameWPWatch.primed = false
        XMCore_NameWPWatch.sawProc = false
        XMCore_NameWPWatch.holdUntil = 0
        XMCore_WatchEquip(XMCore_NameWPWatch.aux)
        return
    end

    if XMCore_NameWPWatch.primed then
        -- If the stack buff still exists and is about to expire, go back AUX to refresh.
        -- This swaps weapon only; it NEVER interrupts the current cast/channel.
        if b and XMCore_NameWPWatch.minSafe > 0 and left > 0 and left <= XMCore_NameWPWatch.minSafe then
            XMCore_NameWPWatch.primed = false
            XMCore_NameWPWatch.holdUntil = 0
            XMCore_WatchEquip(XMCore_NameWPWatch.aux)
            return
        end
        -- If the stack buff disappears because MAIN was equipped, hold MAIN and wait proc.
        if nowFrame < (XMCore_NameWPWatch.holdUntil or 0) then
            XMCore_WatchEquip(XMCore_NameWPWatch.main)
            return
        end
        XMCore_NameWPWatch.primed = false
        XMCore_WatchEquip(XMCore_NameWPWatch.aux)
        return
    end

    local timeKnown = left > 0
    local safe = XMCore_NameWPWatch.minSafe <= 0 or not timeKnown or left > XMCore_NameWPWatch.minSafe
    if b and stack >= XMCore_NameWPWatch.goal and safe then
        XMCore_NameWPWatch.primed = true
        XMCore_NameWPWatch.holdUntil = nowFrame + math.floor(fps * XMCore_NameWPWatch.holdSec)
        XMCore_WatchEquip(XMCore_NameWPWatch.main)
        return
    end

    XMCore_WatchEquip(XMCore_NameWPWatch.aux)
end

local function XMCore_NameProcWatchTick()
    if not XMCore_NameProcWatch.enabled then return end
    local me = GetClientPlayer() or MeCache:Get()
    if not me then return end

    local active = XMCore_FindBuff(me, XMCore_NameProcWatch.buffToken, false) ~= nil
    if not active then
        XMCore_NameProcWatch.activeLast = false
        XMCore_NameProcWatch.interrupted = false
        XMCore_NameProcWatch.lastTry = 0
        return
    end

    if not XMCore_NameProcWatch.activeLast then
        XMCore_NameProcWatch.activeLast = true
        XMCore_NameProcWatch.interrupted = false
        XMCore_NameProcWatch.lastTry = 0
    end

    -- The only allowed interrupt is the configured skill name (e.g. Đại Huyền Cấp Khúc).
    if XMCore_NameProcWatch.interruptSkill ~= "" and CheckPrepare(me, XMCore_NameProcWatch.interruptSkill) then
        if not XMCore_NameProcWatch.interrupted then
            me.StopCurrentAction()
            XMCore_NameProcWatch.interrupted = true
        end
        return
    end

    -- If another skill is being prepared/channelled, do NOT interrupt it. Wait until idle.
    if XMCore_IsBusy(me) then return end

    local now = GetTime and GetTime() or 0
    if now - (XMCore_NameProcWatch.lastTry or 0) < 120 then return end
    XMCore_NameProcWatch.lastTry = now

    local id, lv = GetPlayerSkillInfo(XMCore_NameProcWatch.procSkill)
    if id and lv then
        -- Raw request: old client may keep stale CD while orange-weapon proc is active.
        OnAddOnUseSkill(id, lv)
    end
end

local function XMCore_NameBackgroundTick()
    local ok, err = pcall(XMCore_NameWPWatchTick)
    if not ok then XMCore_WatchError("wp", err) end
    ok, err = pcall(XMCore_NameProcWatchTick)
    if not ok then XMCore_WatchError("proc", err) end
end

xMacro = xMacro or {}
function xMacro.OnFrameBreathe()
    XMCore_NameBackgroundTick()
end

-- Khoi tao an toan UI xMacro.ini
if Wnd and Wnd.OpenWindow then
    pcall(Wnd.OpenWindow, "Interface/xMacro/xMacro.ini", "xMacro")
end

if RegisterEvent then
    pcall(RegisterEvent, "PLAYER_ENTER_SCENE", function()
        if Wnd and Wnd.OpenWindow then
            pcall(Wnd.OpenWindow, "Interface/xMacro/xMacro.ini", "xMacro")
        end
        if HookUserSelectPoint then pcall(HookUserSelectPoint) end
    end)
    pcall(RegisterEvent, "ON_BREATHE", function()
        if HookUserSelectPoint then pcall(HookUserSelectPoint) end
        pcall(xMacro.OnFrameBreathe)
    end)
end

-- =============================================================================
-- Kich ban Macro Mau: Van Hoa Hoa Gian PVE v80 (Tam Doc Ngoc Thach Luu Chuan Nhat)
-- =============================================================================
local szCurrentActiveMacroScript = nil

function SetActiveMacroScript(szScript)
    szCurrentActiveMacroScript = szScript
end

function GetActiveMacroScript()
    return szCurrentActiveMacroScript
end

function ExecuteMacroCommand(szMacroText)
    local szScript = szMacroText
    if not szScript or szScript == "" or szScript == "auto" then
        szScript = szCurrentActiveMacroScript
    end
    if not szScript or szScript == "" then
        return false
    end

    local me = GetClientPlayer() or MeCache:Get()
    if not me then return false end

    -- Chi chan khi dang thi trien chuan bi (prepare = 1).
    -- Dang dan dao (channel = 2) thi khong chan de macro quet skill va tu dong ngat dan dao khi danh chieu!
    if not IsOTStuck(me) then
        local okOT, nOT = pcall(function() return me.GetOTActionState() end)
        local nOTState = okOT and tonumber(nOT or 0) or 0
        if nOTState == 1 then
            return false
        end
        if nOTState ~= 2 and me.GetSkillPrepareState then
            local okP, bPrep, dwPrepID = pcall(function() return me.GetSkillPrepareState() end)
            if okP and bPrep and tonumber(dwPrepID or 0) ~= 300 then
                return false
            end
        end
    end

    local szPattern = "[^" .. string.char(10, 13) .. "]+"
    for line in string.gmatch(szScript, szPattern) do
        local clean = string.gsub(line, "^[ \t\r\n]*(.-)[ \t\r\n]*$", "%1")
        if clean ~= "" and string.sub(clean, 1, 2) ~= "--" and string.sub(clean, 1, 1) ~= ";" and string.sub(clean, 1, 1) ~= "#" then
            local cmd, arg = string.match(clean, "^/([^ \t\r\n]+)[ \t\r\n]*(.*)$")
            if not cmd then
                cmd, arg = string.match(clean, "^([^ \t\r\n]+)[ \t\r\n]*(.*)$")
            end
            if cmd then
                cmd = string.lower(cmd)
                local handler = _tCommands and _tCommands[cmd]
                if handler then
                    local ok, ret = pcall(handler, arg)
                    if ok and ret then return true end
                end
            end
        end
    end
    return false
end

function CheckTargetBuffs()
    local me = GetClientPlayer()
    if not me then return end
    local tar = nil
    if HM and HM.GetTarget then
        local ok, hTar = pcall(HM.GetTarget)
        if ok and hTar and hTar.dwID and hTar.dwID > 0 then tar = hTar end
    end
    if not tar and me.GetTarget then
        local ok, t1, t2 = pcall(me.GetTarget)
        if ok and t1 then
            local tarID = (type(t2) == "number" and t2 > 0) and t2 or ((type(t1) == "number" and t1 > 0) and t1 or nil)
            if tarID and GetNpc then
                local okNpc, npc = pcall(GetNpc, tarID)
                if okNpc and npc and npc.dwID then tar = npc end
            end
        end
    end
    if not tar then
        XMCore_Sys("[xMacro Debug] Khong co muc tieu (Target: nil)")
        return
    end
    local szName = (tar.szName and tostring(tar.szName)) or "NPC"
    XMCore_Sys(string.format("[xMacro Debug] Target: %s (ID: %d)", szName, tar.dwID or 0))
    if tar.GetBuffList then
        local ok, list = pcall(function() return tar.GetBuffList() end)
        if ok and list and type(list) == "table" then
            local nCount = 0
            local nCurFrame = (GetLogicFrameCount and GetLogicFrameCount()) or 0
            for _, b in pairs(list) do
                if b and b.dwID then
                    nCount = nCount + 1
                    local nLeftSec = 0
                    if b.nEndFrame and b.nEndFrame > nCurFrame then
                        nLeftSec = math.floor((b.nEndFrame - nCurFrame) / 16 * 10) / 10
                    end
                    local szBName = ""
                    if Table_GetBuffName then
                        local okN, bn = pcall(Table_GetBuffName, b.dwID, b.nLevel or 1)
                        if okN and bn then szBName = " (" .. tostring(bn) .. ")" end
                    end
                    XMCore_Sys(string.format("  -> Buff ID: %d%s | Lv: %d | Stack: %d | Con: %.1fs",
                        b.dwID, szBName, b.nLevel or 1, b.nStackNum or 1, nLeftSec))
                end
            end
            if nCount == 0 then
                XMCore_Sys("  -> Target hien chua co bat ky Buff/Debuff nao")
            end
        end
    end
end


local function RunMacroSlashCommand(szText)
    if type(szText) == "string" then
        szText = string.gsub(szText, "^%s*(.-)%s*$", "%1")
    else
        szText = nil
    end
    if not szText or szText == "" then
        return macro()
    end
    return macro(szText)
end

if AppendCommand then
    pcall(AppendCommand, "macro", RunMacroSlashCommand)
    pcall(AppendCommand, "xmacro", RunMacroSlashCommand)
    pcall(AppendCommand, "xm", RunMacroSlashCommand)
    pcall(AppendCommand, "checkbuff", CheckTargetBuffs)
    pcall(AppendCommand, "xmcheck", CheckTargetBuffs)
    pcall(AppendCommand, "reload", function() if ReloadUIAddon then ReloadUIAddon() end end)
    pcall(AppendCommand, "rl", function() if ReloadUIAddon then ReloadUIAddon() end end)
end

XMCore_Sys("[xMacro] Generic Core 1.5 San sang")
-- ================================================================

-- Private lexical dependencies shared with independently loaded school modules.
xMacro.Core = xMacro.Core or {}
-- Command codes are independent of installed rotations. Missing profiles fail closed.
xMacro.Core.SchoolAliases = {
-- @school-aliases
}

function xMacro.Core.SchoolDependencies()
    return {
        CheckPrepare = CheckPrepare,
        CheckPet = CheckPet,
        GetPetSkill = GetPetSkill,
        GetPlayerSkillInfo = GetPlayerSkillInfo,
        GetCurrentTargetObject = GetCurrentTargetObject,
        GetDistanceByTarget = GetDistanceByTarget,
        XMCore_Sys = XMCore_Sys,
        XMCore_UseEquipSlot = XMCore_UseEquipSlot,
        XMCore_EquipWeaponForce = XMCore_EquipWeaponForce,
        XMCore_SameName = XMCore_SameName,
        tLastCast = tLastCast,
        tSkillCastFrame = tSkillCastFrame,
        DoSmartSelectPoint = DoSmartSelectPoint,
        PrepareGroundSkillOnTarget = PrepareGroundSkillOnTarget,
        GetMouseTargetXYZ = GetMouseTargetXYZ,
        SyncAIOTLHelperBachTuc = SyncAIOTLHelperBachTuc,
    }
end
