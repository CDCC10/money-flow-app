import { StatusBar } from "expo-status-bar";

console.log(StatusBar);

app.get("/api/reports/by-category", async (req, res) => {
  try {
    const { startDate, endDate, type } = req.query;
    const transactions = await readData(TRANSACTIONS_FILE);
    const categories = await readData(CATEGORIES_FILE);

    let filtered = transactions;
    if (startDate) {
      filtered = filtered.filter(
        (t) => new Date(t.date) === new Date(startDate)
      );
    }
    if (endDate) {
      filtered = filtered.filter((t) => new Date(t.date) <= new Date(endDate));
    }
    if (type) {
      filtered = filtered.filter((t) => t.type === type);
    }

    const byCategory = {};
    filtered.forEach((t) => {
      if (!byCategory[t.categoryId]) {
        const category = categories.find((c) => c.id === t.categoryId);
        byCategory[t.categoryId] = {
          categoryId: t.categoryId,
          categoryName: category?.name || "Sin categoría",
          icon: category?.icon || "📌",
          total: 0,
          count: 0,
        };
      }
      byCategory[t.categoryId].total += t.amount;
      byCategory[t.categoryId].count += 1;
    });

    const result = Object.values(byCategory).sort((a, b) => b.total - a.total);
    res.json(result);
  } catch (error) {
    res.status(500).json({ error: "Error al generar reporte por categoría" });
  }
});
