import type { Product } from "./types";

export const sampleProducts: Product[] = [
  { id:"sample-1", name:"Samsung Galaxy Series", brand:"Samsung", category:"smartphones", model:null, condition:"new", price:null, price_status:"normal", availability:"on_request", description:"أضف تفاصيل الهاتف وصوره وسعره الحقيقي من لوحة التحكم بعد ربط قاعدة البيانات.", image_url:null, specs:{}, featured:true, created_at:new Date().toISOString() },
  { id:"sample-2", name:"iPhone Series", brand:"Apple", category:"smartphones", model:null, condition:"new", price:null, price_status:"updating", availability:"on_request", description:"صفحة عرض تجريبية بدون سعر افتراضي. السعر يحدده المحل.", image_url:null, specs:{}, featured:true, created_at:new Date().toISOString() },
  { id:"sample-3", name:"Accessories", brand:null, category:"accessories", model:null, condition:"new", price:null, price_status:"normal", availability:"on_request", description:"أضف الإكسسوارات الفعلية من لوحة الإدارة.", image_url:null, specs:{}, featured:false, created_at:new Date().toISOString() }
];
