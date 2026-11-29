import { useState } from "react";
import { Bot, Cpu, KeyRound, Send, Sparkles } from "lucide-react";

import type { ActivityItem, TeamTaskItem } from "../../types/models";

interface AiCoordinatorViewProps {
  activities: ActivityItem[];
  teamTasks: TeamTaskItem[];
}

export function AiCoordinatorView({
  activities,
  teamTasks,
}: AiCoordinatorViewProps) {
  const [provider, setProvider] = useState<"ollama" | "api">("ollama");
  const [endpoint, setEndpoint] = useState("http://localhost:11434");
  const [model, setModel] = useState("qwen2.5:7b");
  const [apiKey, setApiKey] = useState("");
  const [prompt, setPrompt] = useState("");
  const [reply, setReply] = useState(
    "مرحباً! أنا منسق «الرباط» الذكي. أستطيع قراءة مهامك ومهام الفريق وتنسيقها حول أوقات الصلاة عبر Ollama محلياً أو عبر مفتاح API خاص بك."
  );

  function buildLocalAnalysis(query: string): string {
    const openTeam = teamTasks.filter((t) => t.status !== "done");
    const donePersonal = activities.filter((a) => a.isDone).length;
    return [
      `تحليل سريع لطلبك: «${query}»`,
      `• المهام الشخصية المنجزة اليوم: ${donePersonal} من ${activities.length}.`,
      `• مهام الفريق المفتوحة حالياً: ${openTeam.length} مهام.`,
      openTeam.length > 0
        ? `• أولوية مقترحة للمرحلة الحالية: «${openTeam[0].title}» (المسؤول: ${openTeam[0].assignee}).`
        : "• جميع مهام الفريق منجزة بحمد الله!",
      `• المحرك المحدد: ${provider === "ollama" ? `Ollama (${model})` : "API خارجي"} — جاهز للربط المباشر.`,
    ].join("\n");
  }

  function handleAsk(customPrompt?: string) {
    const q = (customPrompt ?? prompt).trim();
    if (!q) return;
    setReply(buildLocalAnalysis(q));
    if (!customPrompt) setPrompt("");
  }

  return (
    <div className="space-y-6 pb-8 animate-spring-in">
      <div className="ribat-card p-6">
        <div className="flex flex-wrap items-center justify-between gap-4">
          <div className="flex items-center gap-3">
            <div className="flex h-11 w-11 items-center justify-center rounded-2xl bg-[#76C893]/15 text-[#76C893]">
              <Bot className="h-6 w-6" />
            </div>
            <div>
              <h2 className="text-xl font-bold">منسق الفريق والذكاء الاصطناعي</h2>
              <p className="text-xs text-[var(--text-muted)]">
                يدعم النماذج المحلية (Ollama / llama.cpp) أو مفتاح API اختياري
                للشركات والفرق
              </p>
            </div>
          </div>

          <div className="flex items-center gap-1.5 rounded-xl bg-[var(--bg-input)] p-1 text-xs">
            <button
              type="button"
              onClick={() => setProvider("ollama")}
              className={`pressable inline-flex items-center gap-1.5 rounded-lg px-3 py-1.5 font-semibold ${
                provider === "ollama"
                  ? "bg-[var(--accent-primary)] text-[#0D1321]"
                  : "text-[var(--text-muted)]"
              }`}
            >
              <Cpu className="h-3.5 w-3.5" />
              <span>محلي (Ollama)</span>
            </button>
            <button
              type="button"
              onClick={() => setProvider("api")}
              className={`pressable inline-flex items-center gap-1.5 rounded-lg px-3 py-1.5 font-semibold ${
                provider === "api"
                  ? "bg-[var(--accent-primary)] text-[#0D1321]"
                  : "text-[var(--text-muted)]"
              }`}
            >
              <KeyRound className="h-3.5 w-3.5" />
              <span>API خارجي</span>
            </button>
          </div>
        </div>

        <div className="mt-4 grid grid-cols-1 gap-3 md:grid-cols-2">
          <input
            type="text"
            value={endpoint}
            onChange={(e) => setEndpoint(e.target.value)}
            placeholder="رابط الخادم (مثلاً http://localhost:11434)"
            className="rounded-xl bg-[var(--bg-input)] px-3.5 py-2 text-xs outline-none"
          />
          {provider === "ollama" ? (
            <input
              type="text"
              value={model}
              onChange={(e) => setModel(e.target.value)}
              placeholder="اسم النموذج المحلي (مثلاً qwen2.5:7b)"
              className="rounded-xl bg-[var(--bg-input)] px-3.5 py-2 text-xs outline-none"
            />
          ) : (
            <input
              type="password"
              value={apiKey}
              onChange={(e) => setApiKey(e.target.value)}
              placeholder="مفتاح API الخاص بك أو بالفريق"
              className="rounded-xl bg-[var(--bg-input)] px-3.5 py-2 text-xs outline-none"
            />
          )}
        </div>
      </div>

      <div className="ribat-card space-y-4 p-6">
        <div className="flex flex-wrap gap-2">
          {[
            "لخّص مهام الفريق اليوم",
            "ما المهام المتوقفة؟",
            "رتّب أولوياتي بين الظهر والعصر",
          ].map((preset) => (
            <button
              key={preset}
              type="button"
              onClick={() => handleAsk(preset)}
              className="pressable inline-flex items-center gap-1.5 rounded-xl bg-[var(--bg-input)] px-3.5 py-2 text-xs font-medium text-[var(--accent-primary)] hover:bg-[var(--bg-elevated)]"
            >
              <Sparkles className="h-3.5 w-3.5" />
              <span>{preset}</span>
            </button>
          ))}
        </div>

        <div className="whitespace-pre-line rounded-2xl border border-[var(--border-hairline)] bg-[var(--bg-base)]/50 p-4 text-sm leading-relaxed">
          {reply}
        </div>

        <div className="flex gap-2.5">
          <input
            type="text"
            value={prompt}
            onChange={(e) => setPrompt(e.target.value)}
            onKeyDown={(e) => {
              if (e.key === "Enter") handleAsk();
            }}
            placeholder="اسأل منسق الرباط عن مشروعك أو جدولك..."
            className="flex-1 rounded-xl bg-[var(--bg-input)] px-4 py-2.5 text-sm outline-none"
          />
          <button
            type="button"
            onClick={() => handleAsk()}
            className="pressable inline-flex items-center gap-1.5 rounded-xl bg-[var(--accent-primary)] px-4 py-2.5 text-sm font-bold text-[#0D1321]"
          >
            <Send className="h-4 w-4" />
            <span>إرسال</span>
          </button>
        </div>
      </div>
    </div>
  );
}
