import { MapPin, Moon, ShieldCheck, Sun } from "lucide-react";

import type { UserLocation } from "../../types/models";

interface SettingsViewProps {
  location: UserLocation;
  isLight: boolean;
  onToggleTheme: () => void;
  onSelectCity: (city: string, lat: number, lon: number) => Promise<void>;
}

const CITY_PRESETS = [
  { name: "القاهرة", lat: 30.0444, lon: 31.2357 },
  { name: "مكة المكرمة", lat: 21.3891, lon: 39.8579 },
  { name: "المدينة المنورة", lat: 24.5247, lon: 39.5692 },
  { name: "الرياض", lat: 24.7136, lon: 46.6753 },
  { name: "دبي", lat: 25.2048, lon: 55.2708 },
  { name: "إسطنبول", lat: 41.0082, lon: 28.9784 },
];

export function SettingsView({
  location,
  isLight,
  onToggleTheme,
  onSelectCity,
}: SettingsViewProps) {
  return (
    <div className="space-y-6 pb-8 animate-spring-in">
      <div className="ribat-card divide-y divide-[var(--border-hairline)] overflow-hidden">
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

        <div className="p-5 space-y-3">
          <div className="flex items-center gap-3">
            <div className="flex h-10 w-10 items-center justify-center rounded-2xl bg-[#D8B26E]/15 text-[#D8B26E]">
              <MapPin className="h-5 w-5" />
            </div>
            <div>
              <h3 className="text-base font-bold">
                موقع حساب الصلاة ({location.cityName})
              </h3>
              <p className="text-xs text-[var(--text-muted)]">
                اختر المدينة لضبط أوقات الصلاة والعد التنازلي بدقة
              </p>
            </div>
          </div>

          <div className="flex flex-wrap gap-2 pt-1">
            {CITY_PRESETS.map((city) => (
              <button
                key={city.name}
                type="button"
                onClick={() => void onSelectCity(city.name, city.lat, city.lon)}
                className={`pressable rounded-xl px-3.5 py-2 text-xs font-semibold ${
                  location.cityName === city.name
                    ? "bg-[var(--accent-primary)] text-[#0D1321]"
                    : "bg-[var(--bg-input)] text-[var(--text-muted)]"
                }`}
              >
                {city.name}
              </button>
            ))}
          </div>
        </div>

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
