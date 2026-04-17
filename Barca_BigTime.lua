-- ============================================
-- نظام التدمير الذاتي (ينتهي بعد 60 يوم)
-- ============================================
gg.setVisible(false)

local function getFirstRunDate()
    local file = io.open("/sdcard/script_expiry_" .. arg[0] .. ".txt", "r")
    if file then
        local date = file:read("*all")
        file:close()
        return date
    else
        local currentDate = os.date("%Y%m%d")
        file = io.open("/sdcard/script_expiry_" .. arg[0] .. ".txt", "w")
        file:write(currentDate)
        file:close()
        return currentDate
    end
end

local function daysDifference(date1, date2)
    local function toDays(yyyymmdd)
        local year = tonumber(string.sub(yyyymmdd, 1, 4))
        local month = tonumber(string.sub(yyyymmdd, 5, 6))
        local day = tonumber(string.sub(yyyymmdd, 7, 8))
        return os.time({year=year, month=month, day=day})
    end
    local diffSeconds = toDays(date2) - toDays(date1)
    return math.floor(diffSeconds / 86400)
end

local firstRun = getFirstRunDate()
local currentDate = os.date("%Y%m%d")
local daysPassed = daysDifference(firstRun, currentDate)

if daysPassed >= 60 then
    gg.alert(
        "⚠️ انتهت صلاحية السكربت ⚠️\\n\\n" ..
        "📅 تم تفعيل السكربت منذ " .. daysPassed .. " يوم\\n" ..
        "✅ الصلاحية: 60 يوم فقط\\n\\n" ..
        "🔴 للاشتراك والتجديد:\\n" ..
        "📲 تيليجرام: @haker_pes911\\n\\n" ..
        "👑 المطور: محمد @mahmed_911"
    )
    os.remove("/sdcard/script_expiry_" .. arg[0] .. ".txt")
    os.remove(gg.getFile())
    os.exit()
end

local remainingDays = 60 - daysPassed
gg.alert(
    "✅ تم تفعيل السكربت بنجاح ✅\\n\\n" ..
    "👑 المطور: محمد @mahmed_911\\n" ..
    "📲 قناة التيليجرام: @haker_pes911\\n\\n" ..
    "📅 الصلاحية المتبقية: " .. remainingDays .. " يوم\\n" ..
    "🔹 يبدأ العد من أول تشغيل للسكربت\\n\\n" ..
    "⚡ استمتع بالميزات الحصرية ⚡"
)


gg.alert(
    "🛡️ سكربت تشكيلات eFootball - محمد 🇪🇬 🛡️\\n\\n" ..
    "📌 طريقة الاستخدام:\\n" ..
    "• شغل السكربت من القائمة الرئيسية للعبة\\n" ..
    "• اختر التشكيلة المناسبة\\n" ..
    "• استنى ثواني وسيتم التحويل تلقائياً\\n\\n" ..
    "⚠️ تنبيه:\\n" ..
    "• السكربت يحول اللاعبين إلى نسخ EPIC\\n" ..
    "• يعمل بدون لاج أو تقطيع\\n\\n" ..
    "👑 المطور: محمد @mahmed_911\\n" ..
    "📲 قناة التيليجرام: @haker_pes911"
)


-- ==========================================
--        🏆 BARCA BIG TIME SQUAD 🏆
-- ==========================================

gg.setVisible(false)

function CONVERT(std, epic, name)
  if std == "0" or std == "" or std == nil then return end 
  
  gg.setRanges(gg.REGION_ANONYMOUS)
  gg.searchNumber(std, gg.TYPE_QWORD)
  
  if gg.getResultCount() > 0 then
      gg.getResults(5)
      gg.editAll(epic, gg.TYPE_QWORD)
      gg.toast("✅ " .. name)
  end
  gg.clearResults()
end

local menu = gg.choice({
    "🔥 تفعيل تشكيلة برشلونة Big Time",
    "❌ خروج",
}, nil, "🏆 BARCA BIG TIME BUILDER")

if menu == 1 then
    gg.toast("⏳ جاري التحويل...")

    -- تشكيلة برشلونة Big Time
    CONVERT("102080", "17605339484373", "PLAYER 1")
    CONVERT("162114", "17592186179051", "PLAYER 2")
    CONVERT("110644", "17592722922839", "PLAYER 3")
    CONVERT("110784", "8554053", "PLAYER 4")
    CONVERT("108662", "17592186179054", "PLAYER 5")
    CONVERT("132544", "17592722955680", "PLAYER 6")
    CONVERT("165696", "17592186045268", "PLAYER 7")
    CONVERT("147233", "17592186048489", "PLAYER 8")
    CONVERT("116751", "17592186179024", "PLAYER 9")
    CONVERT("110902", "17592186179023", "PLAYER 10")
    CONVERT("141038", "17592186179052", "PLAYER 11")

    gg.alert("✨ تم تحويل تشكيلة برشلونة Big Time!")
    os.exit() 
end

os.exit()
