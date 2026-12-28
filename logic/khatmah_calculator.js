export function calculateKhatmahPlan({
  targetKhatmahs = 1,
  totalDays = 30,
  pagesPerKhatmah = 604,
  pagesRead = 0,
  daysElapsed = 0,
  prayersPerDay = 5
}) {
  const totalPagesNeeded = Math.max(1, targetKhatmahs * pagesPerKhatmah);
  const remainingPages = Math.max(0, totalPagesNeeded - pagesRead);
  const remainingDays = Math.max(1, totalDays - daysElapsed);

  const pagesPerDay = Math.ceil(remainingPages / remainingDays);
  const pagesPerPrayer = Math.ceil(pagesPerDay / prayersPerDay);

  const avgPagesPerDay = daysElapsed > 0 ? pagesRead / daysElapsed : pagesPerDay;
  const estimatedDaysRemaining =
    avgPagesPerDay > 0 ? Math.ceil(remainingPages / avgPagesPerDay) : remainingDays;

  const isOnTrack = estimatedDaysRemaining <= remainingDays;

  return {
    totalPagesNeeded,
    remainingPages,
    remainingDays,
    pagesPerDay,
    pagesPerPrayer,
    averagePagesPerDay: Number(avgPagesPerDay.toFixed(1)),
    estimatedDaysRemaining,
    isOnTrack,
    statusMessage: remainingPages === 0
      ? "مبارك! أتممت الختمة المطلوبة."
      : isOnTrack
        ? `ممتاز، بهذا المعدل ستنهي خلال ${estimatedDaysRemaining} يوم.`
        : `تحتاج لزيادة وردك إلى ${pagesPerDay} صفحة يوميًا لتلحق بالموعد.`
  };
}
