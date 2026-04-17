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
    "🛡️ سكربت eFootball - محمد 🇪🇬 🛡️\\n\\n" ..
    "📌 طريقة الاستخدام:\\n" ..
    "• شغل السكربت من القائمة الرئيسية\\n" ..
    "• اختر الميزة المناسبة\\n" ..
    "• استمتع\\n\\n" ..
    "👑 المطور: محمد @mahmed_911\\n" ..
    "📲 قناة التيليجرام: @haker_pes911"
)


gg.clearResults()
gg.setVisible(false)
gg.setRanges(gg.REGION_ANONYMOUS)
gg.searchNumber("90439680;90439680", gg.TYPE_QWORD)
local results = gg.getResults(80)
if #results == 0 then
    gg.alert("🔔 لم يتم العثور على القيم")
    os.exit()
end
gg.clearResults()
gg.searchNumber("0", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, results[1].address, results[#results].address)
local editResults = gg.getResults(99999)
if #editResults > 0 then
    for i, v in ipairs(editResults) do
        if i > 3055 then break end
        v.value = 940955731502173388819392803883840
        v.freeze = true
    end
    gg.setValues(editResults)
    gg.clearResults()
end
gg.searchNumber("1836008230;0::", gg.TYPE_DWORD)
gg.refineNumber("0", gg.TYPE_DWORD)
local refineResults = gg.getResults(99999)
if #refineResults > 0 then
    for _, v in ipairs(refineResults) do
        v.value = -1
        v.freeze = true
    end
    gg.setValues(refineResults)
    gg.clearResults()
end
while true do
    gg.sleep(20000)
    for _, v in ipairs(editResults) do
        v.value = 940955731502173388819392803883840
    end
    gg.setValues(editResults)
    for _, v in ipairs(editResults) do
        v.value = 0
    end
    gg.setValues(editResults)
    for _, v in ipairs(editResults) do
        v.value = -1
    end
    gg.setValues(editResults)
end
