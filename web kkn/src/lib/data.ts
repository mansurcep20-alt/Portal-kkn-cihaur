import { createClient } from "@/lib/supabase/server";

export async function getRows(table: string, limit = 6) {
  const supabase = await createClient();
  if (!supabase) return [];
  const { data } = await supabase.from(table).select("*").eq("is_published", true).order("created_at", { ascending: false }).limit(limit);
  return data ?? [];
}
export async function getCounts() {
  const supabase = await createClient();
  const tables = ["members","programs","activities","articles","galleries"];
  if (!supabase) return tables.map((label) => ({ label, count: null }));
  const results = await Promise.all(tables.map(async (table) => {
    const { count } = await supabase.from(table).select("*", { count:"exact", head:true });
    return { label: table, count: count ?? 0 };
  }));
  return results;
}