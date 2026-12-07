import Link from "next/link";
export default function Footer(){return <footer className="footer"><div className="container"><div className="footer-grid">
<div><div className="brand" style={{color:"white"}}><span className="brandmark">N</span>NORI PHONE</div><p style={{lineHeight:1.9,color:"#98a2b3",maxWidth:390}}>معرضك الرقمي لاكتشاف الهواتف الذكية والإكسسوارات وخدمات الصيانة والاستبدال. البيع والاستبدال يتمان داخل المحل.</p></div>
<div><strong>روابط سريعة</strong><Link href="/smartphones">الهواتف</Link><Link href="/accessories">الإكسسوارات</Link><Link href="/trade-in">خدمة الاستبدال</Link><Link href="/repairs">الصيانة</Link></div>
<div><strong>تواصل معنا</strong><a href="tel:+213540970220">0540970220</a><a href="https://wa.me/213540970220" target="_blank">واتساب</a><a href="https://maps.app.goo.gl/9oGwRFZcAn8C3BK39?g_st=ac" target="_blank">موقع المحل على الخريطة</a><Link href="/admin">لوحة الإدارة</Link></div>
</div><hr style={{borderColor:"#344054",margin:"30px 0 18px"}}/><small style={{color:"#98a2b3"}}>© {new Date().getFullYear()} Nori Phone. جميع الحقوق محفوظة.</small></div></footer>}
