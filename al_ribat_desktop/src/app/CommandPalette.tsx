import { useEffect, useState } from "react";
import { Search, Sparkles } from "lucide-react";

import type { NavTab } from "../types/models";

interface CommandItem {
  id: string;
  label: string;
  hint: string;
  action: () => void;
}

interface CommandPaletteProps {
  open: boolean;
  onClose: () => void;
  onNavigate: (tab: NavTab) => void;
  onToggleFocus: () => void;
  onToggleTheme: () => void;
}

export function CommandPalette({
  open,
  onClose,
  onNavigate,
  onToggleFocus,
  onToggleTheme,
}: CommandPaletteProps) {
  const [query, setQuery] = useState("");

  useEffect(() => {
    if (!open) setQuery("");
  }, [open]);

  if (!open) return null;

  const items: CommandItem[] = [
    {
      id: "home",
      label: "الانتقال إلى الرباط اليومي والصلاة",
      hint: "الرئيسية",
      action: () => onNavigate("home"),
    },
    {
      id: "team",
      label: "فتح لوحة مشاريع الفريق (Kanban)",
      hint: "الفريق",
      action: () => onNavigate("team"),
    },
    {
      id: "focus",
      label: "بدء / إيقاف جلسة التركيز",
      hint: "التركيز",
      action: onToggleFocus,
    },
    {
      id: "ai",
      label: "فتح منسق الفريق الذكي (AI)",
      hint: "الذكاء الاصطناعي",
      action: () => onNavigate("ai"),
    },
    {
      id: "reflections",
      label: "تدوين تأمل أو محاسبة يومية",
      hint: "التأملات",
      action: () => onNavigate("reflections"),
    },
    {
      id: "theme",
      label: "تبديل المظهر (داكن / فاتح)",
      hint: "المظهر",
      action: onToggleTheme,
    },
  ];

  const filtered = items.filter((item) =>
    item.label.toLowerCase().includes(query.trim().toLowerCase())
  );

  return (
    <div
      className="fixed inset-0 z-50 flex items-start justify-center bg-black/45 pt-24 backdrop-blur-sm"
      onClick={onClose}
    >
      <div
        className="ribat-glass animate-spring-in w-full max-w-lg overflow-hidden rounded-2xl shadow-2xl"
        onClick={(e) => e.stopPropagation()}
      >
        <div className="flex items-center gap-3 border-b border-[var(--border-hairline)] px-4 py-3.5">
          <Search className="h-4 w-4 text-[var(--accent-primary)]" />
          <input
            autoFocus
            type="text"
            value={query}
            onChange={(e) => setQuery(e.target.value)}
            placeholder="ابحث عن أمر أو انتقل سريعاً..."
            className="flex-1 bg-transparent text-sm outline-none"
          />
          <kbd className="rounded-md bg-[var(--bg-elevated)] px-2 py-0.5 text-[11px] text-[var(--text-muted)]">
            ESC
          </kbd>
        </div>

        <div className="max-h-72 overflow-y-auto p-2">
          {filtered.length === 0 ? (
            <div className="p-6 text-center text-xs text-[var(--text-muted)]">
              لا توجد أوامر مطابقة
            </div>
          ) : (
            filtered.map((item) => (
              <button
                key={item.id}
                type="button"
                onClick={() => {
                  item.action();
                  onClose();
                }}
                className="pressable flex w-full items-center justify-between rounded-xl px-3.5 py-2.5 text-right text-sm hover:bg-[var(--accent-primary)]/12"
              >
                <span className="flex items-center gap-2 font-medium">
                  <Sparkles className="h-3.5 w-3.5 text-[var(--accent-primary)]" />
                  {item.label}
                </span>
                <span className="text-xs text-[var(--text-muted)]">
                  {item.hint}
                </span>
              </button>
            ))
          )}
        </div>
      </div>
    </div>
  );
}
