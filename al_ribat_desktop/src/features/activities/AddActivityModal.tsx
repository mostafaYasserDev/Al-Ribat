import { useState, type FormEvent } from "react";
import { Target, X } from "lucide-react";

import { PRAYER_PHASE_VISUALS } from "../../shared/prayerVisuals";
import type {
  ActivityRepetition,
  ActivityType,
  CreateActivityInput,
  PrayerPhase,
  ProjectItem,
} from "../../types/models";

interface AddActivityModalProps {
  open: boolean;
  defaultPhase: PrayerPhase;
  projects: ProjectItem[];
  onClose: () => void;
  onSubmit: (input: CreateActivityInput) => Promise<void>;
}

const WEEKDAYS = [
  { id: 6, label: "سبت" },
  { id: 7, label: "أحد" },
  { id: 1, label: "إثنين" },
  { id: 2, label: "ثلاثاء" },
  { id: 3, label: "أربعاء" },
  { id: 4, label: "خميس" },
  { id: 5, label: "جمعة" },
];

export function AddActivityModal({
  open,
  defaultPhase,
  projects,
  onClose,
  onSubmit,
}: AddActivityModalProps) {
  const [title, setTitle] = useState("");
  const [description, setDescription] = useState("");
  const [activityType, setActivityType] = useState<ActivityType>("afterPrayer");
  const [linkedPrayer, setLinkedPrayer] = useState<PrayerPhase>(defaultPhase);
  const [repetition, setRepetition] = useState<ActivityRepetition>("daily");
  const [repeatDays, setRepeatDays] = useState<number[]>([6, 1, 3]);
  const [targetDate, setTargetDate] = useState(
    new Date().toISOString().slice(0, 10)
  );
  const [isMeasurable, setIsMeasurable] = useState(false);
  const [targetGoal, setTargetGoal] = useState("20");
  const [goalUnit, setGoalUnit] = useState("صفحة");
  const [projectId, setProjectId] = useState<string>("");
  const [groupName, setGroupName] = useState<string>("");
  const [saving, setSaving] = useState(false);

  if (!open) return null;

  const selectedProject = projects.find((p) => p.id === projectId);

  function toggleDay(day: number) {
    setRepeatDays((prev) =>
      prev.includes(day) ? prev.filter((d) => d !== day) : [...prev, day]
    );
  }

  async function handleSubmit(e: FormEvent) {
    e.preventDefault();
    if (!title.trim() || saving) return;
    setSaving(true);
    try {
      await onSubmit({
        title: title.trim(),
        description: description.trim() || null,
        activityType,
        linkedPrayer: activityType === "independent" ? null : linkedPrayer,
        repetition,
        repeatDays: repetition === "weekly" ? repeatDays : [],
        targetDate: repetition === "once" ? targetDate : null,
        isMeasurable,
        targetGoal: isMeasurable ? Number(targetGoal) || 10 : null,
        goalUnit: isMeasurable ? goalUnit.trim() || "وحدة" : null,
        projectId: projectId || null,
        groupName: groupName || null,
      });
      setTitle("");
      setDescription("");
      setIsMeasurable(false);
      onClose();
    } finally {
      setSaving(false);
    }
  }

  return (
    <div
      className="fixed inset-0 z-50 flex items-center justify-center bg-black/50 p-4 backdrop-blur-sm"
      onClick={onClose}
    >
      <form
        onSubmit={handleSubmit}
        onClick={(e) => e.stopPropagation()}
        className="ribat-glass animate-spring-in max-h-[88vh] w-full max-w-xl overflow-y-auto rounded-[24px] p-6 shadow-2xl space-y-5"
      >
        <div className="flex items-center justify-between border-b border-[var(--border-hairline)] pb-3">
          <h3 className="text-lg font-extrabold">إضافة نشاط أو مهمة جديدة</h3>
          <button
            type="button"
            onClick={onClose}
            className="pressable rounded-xl bg-[var(--bg-input)] p-1.5 text-[var(--text-muted)]"
          >
            <X className="h-4 w-4" />
          </button>
        </div>

        {/* Title & Description */}
        <div className="space-y-2.5">
          <input
            autoFocus
            type="text"
            value={title}
            onChange={(e) => setTitle(e.target.value)}
            placeholder="عنوان النشاط (مثلاً: ورد القرآن، مراجعة الكود...)"
            className="w-full rounded-[14px] bg-[var(--bg-input)] px-4 py-3 text-sm font-semibold outline-none focus:ring-1 focus:ring-[var(--accent-primary)]"
          />
          <input
            type="text"
            value={description}
            onChange={(e) => setDescription(e.target.value)}
            placeholder="وصف أو ملاحظة إضافية (اختياري)"
            className="w-full rounded-[14px] bg-[var(--bg-input)] px-4 py-2.5 text-xs outline-none"
          />
        </div>

        {/* Activity Type (Before Prayer / After Prayer / Independent) */}
        <div className="space-y-2">
          <label className="text-xs font-bold text-[var(--text-muted)]">
            التوقيت والارتباط بالصلاة
          </label>
          <div className="grid grid-cols-3 gap-2">
            {(
              [
                { id: "beforePrayer", label: "قبل الصلاة" },
                { id: "afterPrayer", label: "بعد الصلاة" },
                { id: "independent", label: "نشاط مستقل" },
              ] as const
            ).map((opt) => (
              <button
                key={opt.id}
                type="button"
                onClick={() => setActivityType(opt.id)}
                className={`pressable rounded-xl py-2.5 text-xs font-bold ${
                  activityType === opt.id
                    ? "bg-[var(--accent-primary)] text-[#0D1321]"
                    : "bg-[var(--bg-input)] text-[var(--text-muted)]"
                }`}
              >
                {opt.label}
              </button>
            ))}
          </div>

          {activityType !== "independent" && (
            <div className="grid grid-cols-5 gap-1.5 pt-1">
              {(Object.keys(PRAYER_PHASE_VISUALS) as PrayerPhase[]).map((p) => (
                <button
                  key={p}
                  type="button"
                  onClick={() => setLinkedPrayer(p)}
                  className={`pressable rounded-xl py-2 text-xs font-semibold ${
                    linkedPrayer === p
                      ? "bg-[var(--accent-secondary)] text-[#1A1208]"
                      : "bg-[var(--bg-input)] text-[var(--text-muted)]"
                  }`}
                >
                  {PRAYER_PHASE_VISUALS[p].arabicName}
                </button>
              ))}
            </div>
          )}
        </div>

        {/* Repetition */}
        <div className="space-y-2">
          <label className="text-xs font-bold text-[var(--text-muted)]">
            التكرار
          </label>
          <div className="flex flex-wrap gap-1.5">
            {(
              [
                { id: "daily", label: "يومي" },
                { id: "once", label: "مرة واحدة" },
                { id: "weekly", label: "أسبوعي" },
                { id: "monthly", label: "شهري" },
                { id: "open", label: "مفتوح" },
              ] as const
            ).map((rep) => (
              <button
                key={rep.id}
                type="button"
                onClick={() => setRepetition(rep.id)}
                className={`pressable rounded-xl px-3.5 py-2 text-xs font-semibold ${
                  repetition === rep.id
                    ? "bg-[var(--accent-primary)] text-[#0D1321]"
                    : "bg-[var(--bg-input)] text-[var(--text-muted)]"
                }`}
              >
                {rep.label}
              </button>
            ))}
          </div>

          {repetition === "weekly" && (
            <div className="flex flex-wrap gap-1.5 pt-1">
              {WEEKDAYS.map((d) => (
                <button
                  key={d.id}
                  type="button"
                  onClick={() => toggleDay(d.id)}
                  className={`pressable rounded-lg px-2.5 py-1 text-xs font-semibold ${
                    repeatDays.includes(d.id)
                      ? "bg-[var(--accent-secondary)] text-[#1A1208]"
                      : "bg-[var(--bg-input)] text-[var(--text-muted)]"
                  }`}
                >
                  {d.label}
                </button>
              ))}
            </div>
          )}

          {repetition === "once" && (
            <input
              type="date"
              value={targetDate}
              onChange={(e) => setTargetDate(e.target.value)}
              className="rounded-xl bg-[var(--bg-input)] px-3 py-2 text-xs outline-none"
            />
          )}
        </div>

        {/* Measurable Goal */}
        <div className="rounded-2xl border border-[var(--border-hairline)] bg-[var(--bg-base)]/40 p-3.5 space-y-3">
          <div className="flex items-center justify-between">
            <span className="flex items-center gap-2 text-xs font-bold">
              <Target className="h-4 w-4 text-[var(--accent-primary)]" />
              هدف قابل للقياس (مثل صفحات، دقائق، تسبيحات)
            </span>
            <button
              type="button"
              onClick={() => setIsMeasurable((v) => !v)}
              className={`pressable rounded-full px-3 py-1 text-[11px] font-bold ${
                isMeasurable
                  ? "bg-[var(--accent-primary)] text-[#0D1321]"
                  : "bg-[var(--bg-input)] text-[var(--text-muted)]"
              }`}
            >
              {isMeasurable ? "مفعّل" : "تفعيل"}
            </button>
          </div>

          {isMeasurable && (
            <div className="grid grid-cols-2 gap-2.5">
              <input
                type="number"
                min={1}
                value={targetGoal}
                onChange={(e) => setTargetGoal(e.target.value)}
                placeholder="الهدف (مثلاً 20)"
                className="rounded-xl bg-[var(--bg-input)] px-3 py-2 text-xs outline-none"
              />
              <input
                type="text"
                value={goalUnit}
                onChange={(e) => setGoalUnit(e.target.value)}
                placeholder="الوحدة (صفحة، دقيقة...)"
                className="rounded-xl bg-[var(--bg-input)] px-3 py-2 text-xs outline-none"
              />
            </div>
          )}
        </div>

        {/* Optional Project Link */}
        {projects.length > 0 && (
          <div className="grid grid-cols-1 gap-2.5 sm:grid-cols-2">
            <select
              value={projectId}
              onChange={(e) => {
                setProjectId(e.target.value);
                setGroupName("");
              }}
              className="rounded-xl bg-[var(--bg-input)] px-3 py-2.5 text-xs outline-none"
            >
              <option value="">بدون مشروع (نشاط عام)</option>
              {projects.map((p) => (
                <option key={p.id} value={p.id}>
                  مشروع: {p.name}
                </option>
              ))}
            </select>

            {selectedProject && selectedProject.groups.length > 0 && (
              <select
                value={groupName}
                onChange={(e) => setGroupName(e.target.value)}
                className="rounded-xl bg-[var(--bg-input)] px-3 py-2.5 text-xs outline-none"
              >
                <option value="">المجموعة العامة</option>
                {selectedProject.groups.map((g) => (
                  <option key={g.name} value={g.name}>
                    {g.name}
                  </option>
                ))}
              </select>
            )}
          </div>
        )}

        <div className="flex justify-end gap-2 pt-2">
          <button
            type="button"
            onClick={onClose}
            className="pressable rounded-xl bg-[var(--bg-input)] px-4 py-2.5 text-xs font-bold"
          >
            إلغاء
          </button>
          <button
            type="submit"
            disabled={!title.trim() || saving}
            className="pressable rounded-xl bg-[var(--accent-primary)] px-6 py-2.5 text-xs font-extrabold text-[#0D1321] disabled:opacity-40"
          >
            {saving ? "جارٍ الحفظ..." : "حفظ النشاط"}
          </button>
        </div>
      </form>
    </div>
  );
}
