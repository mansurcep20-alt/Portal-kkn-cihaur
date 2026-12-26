"use client";
import Link from "next/link";
import { useState } from "react";
import { Menu, X, MapPin, Instagram, Facebook } from "lucide-react";
const links = [["Beranda","/"],["Profil","/#profil"],["Program Kerja","/#program"],["Kegiatan","/#kegiatan"],["Berita","/#berita"],["Galeri","/#galeri"],["Data Desa","/#desa"],["Kontak","/#kontak"]];
export function SiteHeader(){
 const [open,setOpen]=useState(false);
 return <><div className="bg-[#073b31] text-white text-[11px]"><div className="container flex justify-between py-2"><span>UNIVERSITAS ISLAM KH. RUHIAT CIPASUNG</span><span className="hidden sm:flex items-center gap-2"><MapPin size={12}/> Desa Cihaur, Tasikmalaya <span className="text-[#c7a45b]">|</span> <Instagram size={12}/><Facebook size={12}/></span></div></div>
 <header className="sticky top-0 z-50 bg-white/95 backdrop-blur border-b border-[#e8ece8]"><div className="container h-[78px] flex items-center justify-between">
 <Link href="/" className="flex items-center gap-3"><div className="w-11 h-11 rounded-full bg-[#08765b] text-white grid place-items-center font-black text-sm border-2 border-[#c7a45b]">36</div><div><div className="font-extrabold text-[#073b31] tracking-tight">PORTAL KKN 36</div><div className="text-[10px] tracking-[.14em] text-[#78857e] uppercase">Desa Cihaur · Cipasung</div></div></Link>
 <nav className="hidden lg:flex items-center gap-6">{links.map(([label,href])=><Link key={label} href={href} className="text-[12px] font-bold text-[#40534b] hover:text-[#08765b]">{label}</Link>)}<Link href="/admin/login" className="bg-[#08765b] text-white rounded px-4 py-3 text-xs font-bold">Login Admin</Link></nav>
 <button className="lg:hidden p-2" onClick={()=>setOpen(!open)} aria-label="Buka navigasi">{open?<X/>:<Menu/>}</button></div>
 {open&&<nav className="lg:hidden border-t bg-white px-6 py-4 grid gap-4">{links.map(([label,href])=><Link onClick={()=>setOpen(false)} key={label} href={href} className="text-sm font-semibold">{label}</Link>)}<Link href="/admin/login" className="text-sm font-bold text-[#08765b]">Login Admin</Link></nav>}</header></>
}