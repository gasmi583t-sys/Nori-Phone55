export type Product = {
  id: string; name: string; brand: string | null; category: string;
  model: string | null; condition: "new" | "used"; price: number | null;
  price_status: "normal" | "updating"; availability: "available" | "unavailable" | "on_request";
  description: string | null; image_url: string | null; specs: Record<string,string> | null;
  featured: boolean; published?: boolean; created_at: string;
  ram?: string | null; storage?: string | null; colors?: string[] | null; battery_health?: number | null;
  store_notes?: string | null; gallery_urls?: string[] | null; priority?: number; sold?: boolean;
};
export type Banner = { id:string; title:string; description:string|null; image_url:string|null; active:boolean; sort_order:number; link_url:string|null };
