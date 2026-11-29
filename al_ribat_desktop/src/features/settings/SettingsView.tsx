import { useState, type FormEvent } from "react";
import {
  Compass,
  LocateFixed,
  MapPin,
  Moon,
  Search,
  ShieldCheck,
  Sun,
} from "lucide-react";

import { CALCULATION_METHODS, MADHABS } from "../../shared/prayerVisuals";
import type { CitySearchResult, UserLocation } from "../../types/models";

interface SettingsViewProps {
  location: UserLocation;
  isLight: boolean;
  onToggleTheme: () => void;
  onDetectAuto: () => Promise<void>;
  onSearchCities: (query: string) => Promise<CitySearchResult[]>;
  onSelectLocation: (
    city: string,
    lat: number,
    lon: number
  ) => Promise<void>;
  onUpdatePrayerConfig: (method: string, madhab: string) => Promise<void>;
}

export function SettingsView({
  location,
  isLight,
  onToggleTheme,
  onDetectAuto,
  onSearchCities,
  onSelectLocation,
  onUpdatePrayerConfig,
}: SettingsViewProps) {
  const [detecting, setDetecting] = useState(false);
  const [searchQuery, setSearchQuery] = useState("");
  const [searchResults, setSearchResults] = useState<CitySearchResult[]>([]);
  const [searching, setSearching] = useState(false);

  const [manualCity, setManualCity] = useState(location.cityName);
  const [manualLat, setManualLat] = useState(String(location.latitude));
  const [manualLon, setManualLon] = useState(String(location.longitude));
  const [statusMsg, setStatusMsg] = useState<string | null>(null);

  async function handleAutoDetect() {
    setDetecting(true);
    setStatusMsg(null);
    try {
      await onDetectAuto();
      setStatusMsg("تم تحديد الموقع وتحديث أوقات الصلاة وطريقة الحساب تلقائياً.");
    } catch (err) {
      setStatusMsg(err instanceof Error ? err.message : String(err));
    } finally {
      setDetecting(false);
    }
  }

  async function handleSearch(e: FormEvent) {
    e.preventDefault();
    if (!searchQuery.trim()) return;
    setSearching(true);
    try {
      const res = await onSearchCities(searchQuery);
      setSearchResults(res);
    } finally {
      setSearching(false);
    }
  }

  async function handleManualSave(e: FormEvent) {
    e.preventDefault();
    const lat = Number(manualLat);
    const lon = Number(manualLon);
    if (!manualCity.trim() || Number.isNaN(lat) || Number.isNaN(lon)) {
      setStatusMsg("يرجى إدخال اسم مدينة وخط عرض وطول صحيحين.");
      return;
    }
    await onSelectLocation(manualCity.trim(), lat, lon);
    setStatusMsg("تم حفظ الموقع اليدوي وتحديث المواقيت.");
  }

  return (
    <div className="space-y-6 pb-8 animate-spring-in">
      <div className="ribat-card divide-y divide-[var(--border-hairline)] overflow-hidden">
        {/* Theme */}
        <div className="flex items-center justify-between p-5">
          <div className="flex items-center gap-3">
            <div className="flex h-10 w-10 items-center justify-center rounded-2xl bg-[var(--accent-primary)]/15 text-[var(--accent-primary)]">
              {isLight ? (
                <Sun className="h-5 w-5" />
              ) : (
                <Moon className="h-5 w-5" />
              )}
            </div>
            <div>
              <h3 className="text-base font-bold">المظهر</h3>
              <p className="text-xs text-[var(--text-muted)]">
                التبديل بين الوضع الداكن والفاتح بهوية الرباط
              </p>
            </div>
          </div>
          <button
            type="button"
            onClick={onToggleTheme}
            className="pressable rounded-xl bg-[var(--bg-input)] px-4 py-2 text-xs font-bold"
          >
            {isLight ? "التحويل للداكن" : "التحويل للفاتح"}
          </button>
        </div>

        {/* Auto + Manual Location */}
        <div className="space-y-4 p-5">
          <div className="flex flex-wrap items-center justify-between gap-3">
            <div className="flex items-center gap-3">
              <div className="flex h-10 w-10 items-center justify-center rounded-2xl bg-[#D8B26E]/15 text-[#D8B26E]">
                <MapPin className="h-5 w-5" />
              </div>
              <div>
                <h3 className="text-base font-bold">
                  موقع حساب الصلاة ({location.cityName})
                </h3>
                <p className="text-xs text-[var(--text-muted)]">
                  الإحداثيات الحالية: {location.latitude.toFixed(4)}° ,{" "}
                  {location.longitude.toFixed(4)}°
                </p>
              </div>
            </div>

            <button
              type="button"
              disabled={detecting}
              onClick={() => void handleAutoDetect()}
              className="pressable inline-flex items-center gap-2 rounded-xl bg-[var(--accent-primary)] px-4 py-2 text-xs font-extrabold text-[#0D1321] disabled:opacity-50"
            >
              <LocateFixed className="h-4 w-4" />
              <span>
                {detecting ? "جارٍ التحديد..." : "تحديد الموقع تلقائياً"}
              </span>
            </button>
          </div>

          {statusMsg && (
            <div className="rounded-xl bg-[var(--accent-primary)]/12 px-3.5 py-2 text-xs font-semibold text-[var(--accent-primary)]">
              {statusMsg}
            </div>
          )}

          {/* Search City by Name */}
          <form onSubmit={handleSearch} className="flex gap-2">
            <input
              type="text"
              value={searchQuery}
              onChange={(e) => setSearchQuery(e.target.value)}
              placeholder="ابحث عن مدينتك بالاسم (مثلاً: القاهرة، جدة، الإسكندرية، لندن...)"
              className="flex-1 rounded-xl bg-[var(--bg-input)] px-3.5 py-2 text-xs outline-none"
            />
            <button
              type="submit"
              disabled={searching}
              className="pressable inline-flex items-center gap-1.5 rounded-xl bg-[var(--bg-elevated)] px-4 py-2 text-xs font-bold"
            >
              <Search className="h-3.5 w-3.5" />
              <span>{searching ? "بحث..." : "بحث"}</span>
            </button>
          </form>

          {searchResults.length > 0 && (
            <div className="flex flex-wrap gap-2">
              {searchResults.map((c, idx) => (
                <button
                  key={`${c.name}-${idx}`}
                  type="button"
                  onClick={() => {
                    setManualCity(c.name);
                    setManualLat(String(c.latitude));
                    setManualLon(String(c.longitude));
                    setSearchResults([]);
                    void onSelectLocation(c.name, c.latitude, c.longitude);
                  }}
                  className="pressable rounded-xl bg-[var(--bg-input)] px-3 py-1.5 text-xs font-semibold hover:bg-[var(--accent-primary)]/20"
                >
                  {c.name} {c.country ? `— ${c.country}` : ""}
                </button>
              ))}
            </div>
          )}

          {/* Manual Coordinates Form */}
          <form
            onSubmit={handleManualSave}
            className="grid grid-cols-1 gap-2 rounded-2xl border border-[var(--border-hairline)] bg-[var(--bg-base)]/40 p-3.5 sm:grid-cols-4"
          >
            <input
              type="text"
              value={manualCity}
              onChange={(e) => setManualCity(e.target.value)}
              placeholder="اسم المدينة يدوياً"
              className="rounded-xl bg-[var(--bg-input)] px-3 py-2 text-xs outline-none"
            />
            <input
              type="text"
              value={manualLat}
              onChange={(e) => setManualLat(e.target.value)}
              placeholder="خط العرض (Latitude)"
              className="rounded-xl bg-[var(--bg-input)] px-3 py-2 text-xs outline-none"
            />
            <input
              type="text"
              value={manualLon}
              onChange={(e) => setManualLon(e.target.value)}
              placeholder="خط الطول (Longitude)"
              className="rounded-xl bg-[var(--bg-input)] px-3 py-2 text-xs outline-none"
            />
            <button
              type="submit"
              className="pressable rounded-xl bg-[var(--bg-elevated)] px-3 py-2 text-xs font-bold hover:bg-[var(--accent-primary)] hover:text-[#0D1321]"
            >
              حفظ يدوي
            </button>
          </form>
        </div>

        {/* Calculation Method & Madhab */}
        <div className="space-y-3 p-5">
          <div className="flex items-center gap-3">
            <div className="flex h-10 w-10 items-center justify-center rounded-2xl bg-[#3B82F6]/15 text-[#3B82F6]">
              <Compass className="h-5 w-5" />
            </div>
            <div>
              <h3 className="text-base font-bold">طريقة الحساب والمذهب</h3>
              <p className="text-xs text-[var(--text-muted)]">
                تُضبط تلقائياً حسب منطقتك أو يمكنك تخصيصها يدوياً
              </p>
            </div>
          </div>

          <div className="grid grid-cols-1 gap-3 sm:grid-cols-2">
            <select
              value={location.calculationMethod}
              onChange={(e) =>
                void onUpdatePrayerConfig(e.target.value, location.madhab)
              }
              className="rounded-xl bg-[var(--bg-input)] px-3.5 py-2.5 text-xs font-semibold outline-none"
            >
              {CALCULATION_METHODS.map((m) => (
                <option key={m.id} value={m.id}>
                  {m.label}
                </option>
              ))}
            </select>

            <select
              value={location.madhab}
              onChange={(e) =>
                void onUpdatePrayerConfig(
                  location.calculationMethod,
                  e.target.value
                )
              }
              className="rounded-xl bg-[var(--bg-input)] px-3.5 py-2.5 text-xs font-semibold outline-none"
            >
              {MADHABS.map((m) => (
                <option key={m.id} value={m.id}>
                  {m.label}
                </option>
              ))}
            </select>
          </div>
        </div>

        {/* E2EE Status */}
        <div className="flex items-center justify-between p-5">
          <div className="flex items-center gap-3">
            <div className="flex h-10 w-10 items-center justify-center rounded-2xl bg-[#76C893]/15 text-[#76C893]">
              <ShieldCheck className="h-5 w-5" />
            </div>
            <div>
              <h3 className="text-base font-bold">
                التشفير والمزامنة (E2EE Protocol v1)
              </h3>
              <p className="text-xs text-[var(--text-muted)]">
                نواة Rust تدعم AES-256-GCM + zstd + PBKDF2 ومهيأة للربط مع
                Google Drive و WebDAV وغرف الفريق
              </p>
            </div>
          </div>
          <span className="rounded-full bg-[#76C893]/15 px-3 py-1 text-xs font-bold text-[#76C893]">
            نشط محلياً
          </span>
        </div>
      </div>
    </div>
  );
}
