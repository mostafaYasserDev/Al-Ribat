import { useState, type FormEvent } from "react";
import { BookOpen, Plus } from "lucide-react";

import type { ReflectionItem } from "../../types/models";

interface ReflectionsViewProps {
  reflections: ReflectionItem[];
  onAddReflection: (
    dateStr: string,
    mood: string,
    content: string
  ) => Promise<void>;
}

const MOODS = ["مطمئن", "منجز", "متفائل", "يحتاج تركيز", "مرهق"];

export function ReflectionsView({
  reflections,
  onAddReflection,
}: ReflectionsViewProps) {
  const [mood, setMood] = useState("مطمئن");
  const [content, setContent] = useState("");

  async function handleSubmit(e: FormEvent) {
    e.preventDefault();
    if (!content.trim()) return;
    const today = new Date().toISOString().slice(0, 10);
    await onAddReflection(today, mood, content.trim());
    setContent("");
  }

  return (
    <div className="space-y-6 pb-8 animate-spring-in">
      <div className="ribat-card p-6">
        <div className="flex items-center gap-3 pb-4 border-b border-[var(--border-hairline)]">
          <div className="flex h-10 w-10 items-center justify-center rounded-2xl bg-[#D8B26E]/15 text-[#D8B26E]">
            <BookOpen className="h-5 w-5" />
          </div>
          <div>
            <h2 className="text-xl font-bold">التأملات والمحاسبة اليومية</h2>
            <p className="text-xs text-[var(--text-muted)]">
              تدوين سريع بالكيبورد — محفوظ ومشفر محلياً
            </p>
          </div>
        </div>

        <form onSubmit={handleSubmit} className="mt-4 space-y-3">
          <div className="flex flex-wrap gap-2">
            {MOODS.map((m) => (
              <button
                key={m}
                type="button"
                onClick={() => setMood(m)}
                className={`pressable rounded-xl px-3 py-1.5 text-xs font-semibold ${
                  mood === m
                    ? "bg-[var(--accent-primary)] text-[#0D1321]"
                    : "bg-[var(--bg-input)] text-[var(--text-muted)]"
                }`}
              >
                {m}
              </button>
            ))}
          </div>
          <textarea
            rows={4}
            value={content}
            onChange={(e) => setContent(e.target.value)}
            placeholder="كيف كان رباطك اليوم بين الصلوات؟ ما الذي أنجزته وما الذي تتطلع لتحسينه؟"
            className="w-full rounded-2xl bg-[var(--bg-input)] p-4 text-sm outline-none focus:ring-1 focus:ring-[var(--accent-primary)]"
          />
          <button
            type="submit"
            disabled={!content.trim()}
            className="pressable inline-flex items-center gap-1.5 rounded-xl bg-[var(--accent-primary)] px-5 py-2.5 text-sm font-bold text-[#0D1321] disabled:opacity-40"
          >
            <Plus className="h-4 w-4" />
            <span>حفظ التأمل</span>
          </button>
        </form>
      </div>

      <div className="space-y-3">
        {reflections.map((r) => (
          <div key={r.id} className="ribat-card p-5">
            <div className="flex items-center justify-between text-xs text-[var(--text-muted)]">
              <span className="rounded-lg bg-[#D8B26E]/15 px-2.5 py-0.5 font-semibold text-[#D8B26E]">
                {r.mood}
              </span>
              <span>{r.dateStr}</span>
            </div>
            <p className="mt-2.5 whitespace-pre-line text-sm leading-relaxed">
              {r.content}
            </p>
          </div>
        ))}
      </div>
    </div>
  );
}
