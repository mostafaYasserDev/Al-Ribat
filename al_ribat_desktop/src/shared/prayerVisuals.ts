import type { PrayerPhase } from "../types/models";

export interface PhaseVisual {
  arabicName: string;
  color: string;
  gradientFrom: string;
  gradientTo: string;
  subtitle: string;
}

export const PRAYER_PHASE_VISUALS: Record<PrayerPhase, PhaseVisual> = {
  fajr: {
    arabicName: "الفجر",
    color: "#3B82F6",
    gradientFrom: "#152238",
    gradientTo: "#2A3F66",
    subtitle: "بركة البكور وبداية اليوم",
  },
  dhuhr: {
    arabicName: "الظهر",
    color: "#F59E0B",
    gradientFrom: "#545C66",
    gradientTo: "#8E99A7",
    subtitle: "ذروة العمل والإنجاز",
  },
  asr: {
    arabicName: "العصر",
    color: "#FF9500",
    gradientFrom: "#78532D",
    gradientTo: "#B1844A",
    subtitle: "إتمام المهام والمراجعة",
  },
  maghrib: {
    arabicName: "المغرب",
    color: "#F43F5E",
    gradientFrom: "#7A3D1A",
    gradientTo: "#C46C3A",
    subtitle: "سكينة المساء والأذكار",
  },
  isha: {
    arabicName: "العشاء",
    color: "#7C3AED",
    gradientFrom: "#0B1A33",
    gradientTo: "#1A2A4A",
    subtitle: "المحاسبة والختام الهادئ",
  },
};

export function formatCountdown(totalSeconds: number): string {
  const safe = Math.max(0, Math.floor(totalSeconds));
  const hrs = Math.floor(safe / 3600);
  const mins = Math.floor((safe % 3600) / 60);
  const secs = safe % 60;
  const pad = (n: number) => n.toString().padStart(2, "0");
  if (hrs > 0) return `${pad(hrs)}:${pad(mins)}:${pad(secs)}`;
  return `${pad(mins)}:${pad(secs)}`;
}
