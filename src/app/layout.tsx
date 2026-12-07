import type { Metadata } from "next";
import "./globals.css";
export const metadata: Metadata = {
  title: "Nori Phone | الهواتف والإكسسوارات",
  description: "المعرض الرقمي لمحل Nori Phone. اكتشف الهواتف والإكسسوارات وخدمات الصيانة والاستبدال.",
  metadataBase: new URL("https://example.com")
};
export default function RootLayout({ children }: Readonly<{children: React.ReactNode}>) {
  return <html lang="ar" dir="rtl"><body>{children}</body></html>;
}
