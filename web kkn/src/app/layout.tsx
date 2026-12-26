import type { Metadata } from "next";
import "./globals.css";
import { Toaster } from "sonner";
export const metadata: Metadata = {
 title: { default:"Portal Resmi KKN Kelompok 36 Desa Cihaur", template:"%s | KKN 36 Cihaur" },
 description:"Portal resmi pengabdian Kuliah Kerja Nyata Kelompok 36 Universitas Islam KH. Ruhiat Cipasung di Desa Cihaur, Tasikmalaya.",
 keywords:["KKN 36","Desa Cihaur","Universitas Islam KH. Ruhiat Cipasung","Pengabdian masyarakat"],
 openGraph:{title:"Portal Resmi KKN Kelompok 36 Desa Cihaur",description:"Mengabdi dengan Ilmu, Bergerak dengan Aksi, Berdampak untuk Negeri.",type:"website"}
};
export default function RootLayout({children}:{children:React.ReactNode}){return <html lang="id"><body>{children}<Toaster richColors position="top-right"/></body></html>}