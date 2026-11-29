import type { PrayerPhase } from "../types/models";

export interface PhaseVisual {
  arabicName: string;
  color: string;
  darkFrom: string;
  darkTo: string;
  lightFrom: string;
  lightTo: string;
}

export const PRAYER_PHASE_VISUALS: Record<PrayerPhase, PhaseVisual> = {
  fajr: {
    arabicName: "الفجر",
    color: "#3B82F6",
    darkFrom: "#152238",
    darkTo: "#2A3F66",
    lightFrom: "#D9E8F5",
    lightTo: "#E8F0FA",
  },
  dhuhr: {
    arabicName: "الظهر",
    color: "#F59E0B",
    darkFrom: "#545C66",
    darkTo: "#8E99A7",
    lightFrom: "#E5E8EC",
    lightTo: "#F2F4F7",
  },
  asr: {
    arabicName: "العصر",
    color: "#FF9500",
    darkFrom: "#78532D",
    darkTo: "#B1844A",
    lightFrom: "#F2E6D8",
    lightTo: "#FAF0E6",
  },
  maghrib: {
    arabicName: "المغرب",
    color: "#F43F5E",
    darkFrom: "#7A3D1A",
    darkTo: "#C46C3A",
    lightFrom: "#F5E4DC",
    lightTo: "#FAEFE8",
  },
  isha: {
    arabicName: "العشاء",
    color: "#7C3AED",
    darkFrom: "#0B1A33",
    darkTo: "#1A2A4A",
    lightFrom: "#DDE5F3",
    lightTo: "#EEF2FA",
  },
};

export const CALCULATION_METHODS: { id: string; label: string }[] = [
  { id: "egyptian", label: "الهيئة المصرية العامة للمساحة" },
  { id: "umm_al_qura", label: "أم القرى — مكة المكرمة" },
  { id: "dubai", label: "هيئة دبي" },
  { id: "muslim_world_league", label: "رابطة العالم الإسلامي" },
  { id: "karachi", label: "جامعة كراتشي" },
  { id: "kuwait", label: "الكويت" },
  { id: "qatar", label: "قطر" },
  { id: "north_america", label: "أمريكا الشمالية (ISNA)" },
];

export const MADHABS: { id: string; label: string }[] = [
  { id: "shafi", label: "الجمهور (الشافعي / المالكي / الحنبلي)" },
  { id: "hanafi", label: "الحنفي" },
];

export function formatArabicRemaining(totalSeconds: number): string {
  const safe = Math.max(0, Math.floor(totalSeconds));
  const hrs = Math.floor(safe / 3600);
  const mins = Math.floor((safe % 3600) / 60);
  const secs = safe % 60;
  if (hrs > 0) {
    return `${hrs}س ${mins}د`;
  }
  if (mins > 0) {
    return `${mins}د ${secs}ث`;
  }
  return `${secs}ث`;
}

export function formatCountdown(totalSeconds: number): string {
  const safe = Math.max(0, Math.floor(totalSeconds));
  const hrs = Math.floor(safe / 3600);
  const mins = Math.floor((safe % 3600) / 60);
  const secs = safe % 60;
  const pad = (n: number) => n.toString().padStart(2, "0");
  if (hrs > 0) return `${pad(hrs)}:${pad(mins)}:${pad(secs)}`;
  return `${pad(mins)}:${pad(secs)}`;
}
