/-  ARQUIVO GERADO por src/gen_lean.py a partir do texto compilado da CF/88 (Planalto, 9/12/2026).
    Não edite à mão. -/
namespace CF88.Dados

/-- Número de dispositivos (artigos, parágrafos, incisos, alíneas), vigentes ou revogados. -/
def totalDispositivos : Nat := 3460

/-- Rótulo de cada dispositivo, pelo índice (só para leitura humana; as provas não dependem dele). -/
def rotulos : Array String := #[
  "CF:art1:caput",
  "CF:art1:incI",
  "CF:art1:incII",
  "CF:art1:incIII",
  "CF:art1:incIV",
  "CF:art1:incV",
  "CF:art1:parunico",
  "CF:art2:caput",
  "CF:art3:caput",
  "CF:art3:incI",
  "CF:art3:incII",
  "CF:art3:incIII",
  "CF:art3:incIV",
  "CF:art4:caput",
  "CF:art4:incI",
  "CF:art4:incII",
  "CF:art4:incIII",
  "CF:art4:incIV",
  "CF:art4:incV",
  "CF:art4:incVI",
  "CF:art4:incVII",
  "CF:art4:incVIII",
  "CF:art4:incIX",
  "CF:art4:incX",
  "CF:art4:parunico",
  "CF:art5:caput",
  "CF:art5:incI",
  "CF:art5:incII",
  "CF:art5:incIII",
  "CF:art5:incIV",
  "CF:art5:incV",
  "CF:art5:incVI",
  "CF:art5:incVII",
  "CF:art5:incVIII",
  "CF:art5:incIX",
  "CF:art5:incX",
  "CF:art5:incXI",
  "CF:art5:incXII",
  "CF:art5:incXIII",
  "CF:art5:incXIV",
  "CF:art5:incXV",
  "CF:art5:incXVI",
  "CF:art5:incXVII",
  "CF:art5:incXVIII",
  "CF:art5:incXIX",
  "CF:art5:incXX",
  "CF:art5:incXXI",
  "CF:art5:incXXII",
  "CF:art5:incXXIII",
  "CF:art5:incXXIV",
  "CF:art5:incXXV",
  "CF:art5:incXXVI",
  "CF:art5:incXXVII",
  "CF:art5:incXXVIII",
  "CF:art5:incXXVIII:alia",
  "CF:art5:incXXVIII:alib",
  "CF:art5:incXXIX",
  "CF:art5:incXXX",
  "CF:art5:incXXXI",
  "CF:art5:incXXXII",
  "CF:art5:incXXXIII",
  "CF:art5:incXXXIV",
  "CF:art5:incXXXIV:alia",
  "CF:art5:incXXXIV:alib",
  "CF:art5:incXXXV",
  "CF:art5:incXXXVI",
  "CF:art5:incXXXVII",
  "CF:art5:incXXXVIII",
  "CF:art5:incXXXVIII:alia",
  "CF:art5:incXXXVIII:alib",
  "CF:art5:incXXXVIII:alic",
  "CF:art5:incXXXVIII:alid",
  "CF:art5:incXXXIX",
  "CF:art5:incXL",
  "CF:art5:incXLI",
  "CF:art5:incXLII",
  "CF:art5:incXLIII",
  "CF:art5:incXLIV",
  "CF:art5:incXLV",
  "CF:art5:incXLVI",
  "CF:art5:incXLVI:alia",
  "CF:art5:incXLVI:alib",
  "CF:art5:incXLVI:alic",
  "CF:art5:incXLVI:alid",
  "CF:art5:incXLVI:alie",
  "CF:art5:incXLVI-A",
  "CF:art5:incXLVI-A:alia",
  "CF:art5:incXLVI-A:alib",
  "CF:art5:incXLVI-A:alic",
  "CF:art5:incXLVI-A:alid",
  "CF:art5:incXLVI-A:alie",
  "CF:art5:incXLVI-A:alif",
  "CF:art5:incXLVI-A:alig",
  "CF:art5:incXLVII",
  "CF:art5:incXLVII:alia",
  "CF:art5:incXLVII:alib",
  "CF:art5:incXLVII:alic",
  "CF:art5:incXLVII:alid",
  "CF:art5:incXLVII:alie",
  "CF:art5:incXLVIII",
  "CF:art5:incXLIX",
  "CF:art5:incL",
  "CF:art5:incLI",
  "CF:art5:incLII",
  "CF:art5:incLIII",
  "CF:art5:incLIV",
  "CF:art5:incLV",
  "CF:art5:incLVI",
  "CF:art5:incLVII",
  "CF:art5:incLVIII",
  "CF:art5:incLIX",
  "CF:art5:incLX",
  "CF:art5:incLXI",
  "CF:art5:incLXII",
  "CF:art5:incLXIII",
  "CF:art5:incLXIV",
  "CF:art5:incLXV",
  "CF:art5:incLXVI",
  "CF:art5:incLXVII",
  "CF:art5:incLXVIII",
  "CF:art5:incLXIX",
  "CF:art5:incLXX",
  "CF:art5:incLXX:alia",
  "CF:art5:incLXX:alib",
  "CF:art5:incLXXI",
  "CF:art5:incLXXII",
  "CF:art5:incLXXII:alia",
  "CF:art5:incLXXII:alib",
  "CF:art5:incLXXIII",
  "CF:art5:incLXXIV",
  "CF:art5:incLXXV",
  "CF:art5:incLXXVI",
  "CF:art5:incLXXVI:alia",
  "CF:art5:incLXXVI:alib",
  "CF:art5:incLXXVII",
  "CF:art5:incLXXVIII",
  "CF:art5:incLXXIX",
  "CF:art5:incLXXX",
  "CF:art5:incLXXXI",
  "CF:art5:par1",
  "CF:art5:par2",
  "CF:art5:par3",
  "CF:art5:par4",
  "CF:art6:caput",
  "CF:art6:parunico",
  "CF:art7:caput",
  "CF:art7:incI",
  "CF:art7:incII",
  "CF:art7:incIII",
  "CF:art7:incIV",
  "CF:art7:incV",
  "CF:art7:incVI",
  "CF:art7:incVII",
  "CF:art7:incVIII",
  "CF:art7:incIX",
  "CF:art7:incX",
  "CF:art7:incXI",
  "CF:art7:incXII",
  "CF:art7:incXIII",
  "CF:art7:incXIV",
  "CF:art7:incXV",
  "CF:art7:incXVI",
  "CF:art7:incXVII",
  "CF:art7:incXVIII",
  "CF:art7:incXIX",
  "CF:art7:incXX",
  "CF:art7:incXXI",
  "CF:art7:incXXII",
  "CF:art7:incXXIII",
  "CF:art7:incXXIV",
  "CF:art7:incXXV",
  "CF:art7:incXXVI",
  "CF:art7:incXXVII",
  "CF:art7:incXXVIII",
  "CF:art7:incXXIX",
  "CF:art7:incXXIX:alia",
  "CF:art7:incXXIX:alib",
  "CF:art7:incXXX",
  "CF:art7:incXXXI",
  "CF:art7:incXXXII",
  "CF:art7:incXXXIII",
  "CF:art7:incXXXIV",
  "CF:art7:par1",
  "CF:art7:par2",
  "CF:art7:par3",
  "CF:art8:caput",
  "CF:art8:incI",
  "CF:art8:incII",
  "CF:art8:incIII",
  "CF:art8:incIV",
  "CF:art8:incV",
  "CF:art8:incVI",
  "CF:art8:incVII",
  "CF:art8:incVIII",
  "CF:art8:parunico",
  "CF:art9:caput",
  "CF:art9:par1",
  "CF:art9:par2",
  "CF:art10:caput",
  "CF:art11:caput",
  "CF:art12:caput",
  "CF:art12:incI",
  "CF:art12:incI:alia",
  "CF:art12:incI:alib",
  "CF:art12:incI:alic",
  "CF:art12:incII",
  "CF:art12:incII:alia",
  "CF:art12:incII:alib",
  "CF:art12:par1",
  "CF:art12:par2",
  "CF:art12:par3",
  "CF:art12:par3:incI",
  "CF:art12:par3:incII",
  "CF:art12:par3:incIII",
  "CF:art12:par3:incIV",
  "CF:art12:par3:incV",
  "CF:art12:par3:incVI",
  "CF:art12:par3:incVII",
  "CF:art12:par4",
  "CF:art12:par4:incI",
  "CF:art12:par4:incII",
  "CF:art12:par4:incII:alia",
  "CF:art12:par4:incII:alib",
  "CF:art12:par5",
  "CF:art13:caput",
  "CF:art13:par1",
  "CF:art13:par2",
  "CF:art14:caput",
  "CF:art14:incI",
  "CF:art14:incII",
  "CF:art14:incIII",
  "CF:art14:par1",
  "CF:art14:par1:incI",
  "CF:art14:par1:incII",
  "CF:art14:par1:incII:alia",
  "CF:art14:par1:incII:alib",
  "CF:art14:par1:incII:alic",
  "CF:art14:par2",
  "CF:art14:par3",
  "CF:art14:par3:incI",
  "CF:art14:par3:incII",
  "CF:art14:par3:incIII",
  "CF:art14:par3:incIV",
  "CF:art14:par3:incV",
  "CF:art14:par3:incVI",
  "CF:art14:par3:incVI:alia",
  "CF:art14:par3:incVI:alib",
  "CF:art14:par3:incVI:alic",
  "CF:art14:par3:incVI:alid",
  "CF:art14:par4",
  "CF:art14:par5",
  "CF:art14:par6",
  "CF:art14:par7",
  "CF:art14:par8",
  "CF:art14:par8:incI",
  "CF:art14:par8:incII",
  "CF:art14:par9",
  "CF:art14:par10",
  "CF:art14:par11",
  "CF:art14:par12",
  "CF:art14:par13",
  "CF:art15:caput",
  "CF:art15:incI",
  "CF:art15:incII",
  "CF:art15:incIII",
  "CF:art15:incIII-A",
  "CF:art15:incIV",
  "CF:art15:incV",
  "CF:art16:caput",
  "CF:art17:caput",
  "CF:art17:incI",
  "CF:art17:incII",
  "CF:art17:incIII",
  "CF:art17:incIV",
  "CF:art17:par1",
  "CF:art17:par2",
  "CF:art17:par3",
  "CF:art17:par3:incI",
  "CF:art17:par3:incII",
  "CF:art17:par4",
  "CF:art17:par5",
  "CF:art17:par6",
  "CF:art17:par7",
  "CF:art17:par8",
  "CF:art17:par9",
  "CF:art18:caput",
  "CF:art18:par1",
  "CF:art18:par2",
  "CF:art18:par3",
  "CF:art18:par4",
  "CF:art19:caput",
  "CF:art19:incI",
  "CF:art19:incII",
  "CF:art19:incIII",
  "CF:art20:caput",
  "CF:art20:incI",
  "CF:art20:incII",
  "CF:art20:incIII",
  "CF:art20:incIV",
  "CF:art20:incV",
  "CF:art20:incVI",
  "CF:art20:incVII",
  "CF:art20:incVIII",
  "CF:art20:incIX",
  "CF:art20:incX",
  "CF:art20:incXI",
  "CF:art20:par1",
  "CF:art20:par2",
  "CF:art21:caput",
  "CF:art21:incI",
  "CF:art21:incII",
  "CF:art21:incIII",
  "CF:art21:incIV",
  "CF:art21:incV",
  "CF:art21:incVI",
  "CF:art21:incVII",
  "CF:art21:incVIII",
  "CF:art21:incIX",
  "CF:art21:incX",
  "CF:art21:incXI",
  "CF:art21:incXII",
  "CF:art21:incXII:alia",
  "CF:art21:incXII:alib",
  "CF:art21:incXII:alic",
  "CF:art21:incXII:alid",
  "CF:art21:incXII:alie",
  "CF:art21:incXII:alif",
  "CF:art21:incXIII",
  "CF:art21:incXIV",
  "CF:art21:incXV",
  "CF:art21:incXVI",
  "CF:art21:incXVII",
  "CF:art21:incXVIII",
  "CF:art21:incXIX",
  "CF:art21:incXX",
  "CF:art21:incXXI",
  "CF:art21:incXXII",
  "CF:art21:incXXIII",
  "CF:art21:incXXIII:alia",
  "CF:art21:incXXIII:alib",
  "CF:art21:incXXIII:alic",
  "CF:art21:incXXIII:alid",
  "CF:art21:incXXIV",
  "CF:art21:incXXV",
  "CF:art21:incXXVI",
  "CF:art22:caput",
  "CF:art22:incI",
  "CF:art22:incII",
  "CF:art22:incIII",
  "CF:art22:incIV",
  "CF:art22:incV",
  "CF:art22:incVI",
  "CF:art22:incVII",
  "CF:art22:incVIII",
  "CF:art22:incIX",
  "CF:art22:incX",
  "CF:art22:incXI",
  "CF:art22:incXII",
  "CF:art22:incXIII",
  "CF:art22:incXIV",
  "CF:art22:incXV",
  "CF:art22:incXVI",
  "CF:art22:incXVII",
  "CF:art22:incXVIII",
  "CF:art22:incXIX",
  "CF:art22:incXX",
  "CF:art22:incXXI",
  "CF:art22:incXXII",
  "CF:art22:incXXIII",
  "CF:art22:incXXIV",
  "CF:art22:incXXV",
  "CF:art22:incXXVI",
  "CF:art22:incXXVII",
  "CF:art22:incXXVIII",
  "CF:art22:incXXIX",
  "CF:art22:incXXX",
  "CF:art22:incXXXI",
  "CF:art22:parunico",
  "CF:art23:caput",
  "CF:art23:incI",
  "CF:art23:incII",
  "CF:art23:incIII",
  "CF:art23:incIV",
  "CF:art23:incV",
  "CF:art23:incVI",
  "CF:art23:incVII",
  "CF:art23:incVIII",
  "CF:art23:incIX",
  "CF:art23:incX",
  "CF:art23:incXI",
  "CF:art23:incXII",
  "CF:art23:incXIII",
  "CF:art23:incXIV",
  "CF:art23:incXV",
  "CF:art23:parunico",
  "CF:art24:caput",
  "CF:art24:incI",
  "CF:art24:incII",
  "CF:art24:incIII",
  "CF:art24:incIV",
  "CF:art24:incV",
  "CF:art24:incVI",
  "CF:art24:incVII",
  "CF:art24:incVIII",
  "CF:art24:incIX",
  "CF:art24:incX",
  "CF:art24:incXI",
  "CF:art24:incXII",
  "CF:art24:incXIII",
  "CF:art24:incXIV",
  "CF:art24:incXV",
  "CF:art24:incXVI",
  "CF:art24:incXVII",
  "CF:art24:incXVIII",
  "CF:art24:incXIX",
  "CF:art24:incXX",
  "CF:art24:par1",
  "CF:art24:par2",
  "CF:art24:par3",
  "CF:art24:par4",
  "CF:art25:caput",
  "CF:art25:par1",
  "CF:art25:par2",
  "CF:art25:par3",
  "CF:art26:caput",
  "CF:art26:incI",
  "CF:art26:incII",
  "CF:art26:incIII",
  "CF:art26:incIV",
  "CF:art27:caput",
  "CF:art27:par1",
  "CF:art27:par2",
  "CF:art27:par3",
  "CF:art27:par4",
  "CF:art28:caput",
  "CF:art28:par1",
  "CF:art28:par2",
  "CF:art29:caput",
  "CF:art29:incI",
  "CF:art29:incII",
  "CF:art29:incIII",
  "CF:art29:incIV",
  "CF:art29:incIV:alia",
  "CF:art29:incIV:alib",
  "CF:art29:incIV:alic",
  "CF:art29:incIV:alid",
  "CF:art29:incIV:alie",
  "CF:art29:incIV:alif",
  "CF:art29:incIV:alig",
  "CF:art29:incIV:alih",
  "CF:art29:incIV:alii",
  "CF:art29:incIV:alij",
  "CF:art29:incIV:alik",
  "CF:art29:incIV:alil",
  "CF:art29:incIV:alim",
  "CF:art29:incIV:alin",
  "CF:art29:incIV:alio",
  "CF:art29:incIV:alip",
  "CF:art29:incIV:aliq",
  "CF:art29:incIV:alir",
  "CF:art29:incIV:alis",
  "CF:art29:incIV:alit",
  "CF:art29:incIV:aliu",
  "CF:art29:incIV:aliv",
  "CF:art29:incIV:aliw",
  "CF:art29:incIV:alix",
  "CF:art29:incV",
  "CF:art29:incVI",
  "CF:art29:incVI:alia",
  "CF:art29:incVI:alib",
  "CF:art29:incVI:alic",
  "CF:art29:incVI:alid",
  "CF:art29:incVI:alie",
  "CF:art29:incVI:alif",
  "CF:art29:incVII",
  "CF:art29:incVIII",
  "CF:art29:incIX",
  "CF:art29:incX",
  "CF:art29:incXI",
  "CF:art29:incXII",
  "CF:art29:incXIII",
  "CF:art29:incXIV",
  "CF:art29-A:caput",
  "CF:art29-A:incI",
  "CF:art29-A:incII",
  "CF:art29-A:incIII",
  "CF:art29-A:incIV",
  "CF:art29-A:incV",
  "CF:art29-A:incVI",
  "CF:art29-A:par1",
  "CF:art29-A:par2",
  "CF:art29-A:par2:incI",
  "CF:art29-A:par2:incII",
  "CF:art29-A:par2:incIII",
  "CF:art29-A:par3",
  "CF:art30:caput",
  "CF:art30:incI",
  "CF:art30:incII",
  "CF:art30:incIII",
  "CF:art30:incIV",
  "CF:art30:incV",
  "CF:art30:incVI",
  "CF:art30:incVII",
  "CF:art30:incVIII",
  "CF:art30:incIX",
  "CF:art31:caput",
  "CF:art31:par1",
  "CF:art31:par2",
  "CF:art31:par3",
  "CF:art31:par4",
  "CF:art32:caput",
  "CF:art32:par1",
  "CF:art32:par2",
  "CF:art32:par3",
  "CF:art32:par4",
  "CF:art33:caput",
  "CF:art33:par1",
  "CF:art33:par2",
  "CF:art33:par3",
  "CF:art34:caput",
  "CF:art34:incI",
  "CF:art34:incII",
  "CF:art34:incIII",
  "CF:art34:incIV",
  "CF:art34:incV",
  "CF:art34:incV:alia",
  "CF:art34:incV:alib",
  "CF:art34:incVI",
  "CF:art34:incVII",
  "CF:art34:incVII:alia",
  "CF:art34:incVII:alib",
  "CF:art34:incVII:alic",
  "CF:art34:incVII:alid",
  "CF:art34:incVII:alie",
  "CF:art35:caput",
  "CF:art35:incI",
  "CF:art35:incII",
  "CF:art35:incIII",
  "CF:art35:incIV",
  "CF:art36:caput",
  "CF:art36:incI",
  "CF:art36:incII",
  "CF:art36:incIII",
  "CF:art36:incIV",
  "CF:art36:par1",
  "CF:art36:par2",
  "CF:art36:par3",
  "CF:art36:par4",
  "CF:art37:caput",
  "CF:art37:incI",
  "CF:art37:incII",
  "CF:art37:incIII",
  "CF:art37:incIV",
  "CF:art37:incV",
  "CF:art37:incVI",
  "CF:art37:incVII",
  "CF:art37:incVIII",
  "CF:art37:incIX",
  "CF:art37:incX",
  "CF:art37:incXI",
  "CF:art37:incXII",
  "CF:art37:incXIII",
  "CF:art37:incXIV",
  "CF:art37:incXV",
  "CF:art37:incXVI",
  "CF:art37:incXVI:alia",
  "CF:art37:incXVI:alib",
  "CF:art37:incXVI:alic",
  "CF:art37:incXVII",
  "CF:art37:incXVIII",
  "CF:art37:incXIX",
  "CF:art37:incXX",
  "CF:art37:incXXI",
  "CF:art37:incXXII",
  "CF:art37:par1",
  "CF:art37:par2",
  "CF:art37:par3",
  "CF:art37:par3:incI",
  "CF:art37:par3:incII",
  "CF:art37:par3:incIII",
  "CF:art37:par4",
  "CF:art37:par5",
  "CF:art37:par6",
  "CF:art37:par7",
  "CF:art37:par8",
  "CF:art37:par8:incI",
  "CF:art37:par8:incII",
  "CF:art37:par8:incIII",
  "CF:art37:par9",
  "CF:art37:par10",
  "CF:art37:par11",
  "CF:art37:par12",
  "CF:art37:par13",
  "CF:art37:par14",
  "CF:art37:par15",
  "CF:art37:par16",
  "CF:art38:caput",
  "CF:art38:incI",
  "CF:art38:incII",
  "CF:art38:incIII",
  "CF:art38:incIV",
  "CF:art38:incV",
  "CF:art39:caput",
  "CF:art39:par1",
  "CF:art39:par1:incI",
  "CF:art39:par1:incII",
  "CF:art39:par1:incIII",
  "CF:art39:par2",
  "CF:art39:par3",
  "CF:art39:par4",
  "CF:art39:par5",
  "CF:art39:par6",
  "CF:art39:par7",
  "CF:art39:par8",
  "CF:art39:par9",
  "CF:art40:caput",
  "CF:art40:par1",
  "CF:art40:par1:incI",
  "CF:art40:par1:incII",
  "CF:art40:par1:incIII",
  "CF:art40:par2",
  "CF:art40:par3",
  "CF:art40:par4",
  "CF:art40:par4-A",
  "CF:art40:par4-B",
  "CF:art40:par4-C",
  "CF:art40:par5",
  "CF:art40:par5-A",
  "CF:art40:par6",
  "CF:art40:par7",
  "CF:art40:par8",
  "CF:art40:par9",
  "CF:art40:par10",
  "CF:art40:par11",
  "CF:art40:par12",
  "CF:art40:par13",
  "CF:art40:par14",
  "CF:art40:par15",
  "CF:art40:par16",
  "CF:art40:par17",
  "CF:art40:par18",
  "CF:art40:par19",
  "CF:art40:par20",
  "CF:art40:par21",
  "CF:art40:par22",
  "CF:art40:par22:incI",
  "CF:art40:par22:incII",
  "CF:art40:par22:incIII",
  "CF:art40:par22:incIV",
  "CF:art40:par22:incV",
  "CF:art40:par22:incVI",
  "CF:art40:par22:incVII",
  "CF:art40:par22:incVIII",
  "CF:art40:par22:incIX",
  "CF:art40:par22:incX",
  "CF:art41:caput",
  "CF:art41:par1",
  "CF:art41:par1:incI",
  "CF:art41:par1:incII",
  "CF:art41:par1:incIII",
  "CF:art41:par2",
  "CF:art41:par3",
  "CF:art41:par4",
  "CF:art42:caput",
  "CF:art42:par1",
  "CF:art42:par2",
  "CF:art42:par3",
  "CF:art43:caput",
  "CF:art43:par1",
  "CF:art43:par1:incI",
  "CF:art43:par1:incII",
  "CF:art43:par2",
  "CF:art43:par2:incI",
  "CF:art43:par2:incII",
  "CF:art43:par2:incIII",
  "CF:art43:par2:incIV",
  "CF:art43:par3",
  "CF:art43:par4",
  "CF:art44:caput",
  "CF:art44:parunico",
  "CF:art45:caput",
  "CF:art45:par1",
  "CF:art45:par2",
  "CF:art46:caput",
  "CF:art46:par1",
  "CF:art46:par2",
  "CF:art46:par3",
  "CF:art47:caput",
  "CF:art48:caput",
  "CF:art48:incI",
  "CF:art48:incII",
  "CF:art48:incIII",
  "CF:art48:incIV",
  "CF:art48:incV",
  "CF:art48:incVI",
  "CF:art48:incVII",
  "CF:art48:incVIII",
  "CF:art48:incIX",
  "CF:art48:incX",
  "CF:art48:incXI",
  "CF:art48:incXII",
  "CF:art48:incXIII",
  "CF:art48:incXIV",
  "CF:art48:incXV",
  "CF:art49:caput",
  "CF:art49:incI",
  "CF:art49:incII",
  "CF:art49:incIII",
  "CF:art49:incIV",
  "CF:art49:incV",
  "CF:art49:incV-A",
  "CF:art49:incVI",
  "CF:art49:incVII",
  "CF:art49:incVIII",
  "CF:art49:incIX",
  "CF:art49:incX",
  "CF:art49:incX-A",
  "CF:art49:incXI",
  "CF:art49:incXII",
  "CF:art49:incXIII",
  "CF:art49:incXIV",
  "CF:art49:incXV",
  "CF:art49:incXVI",
  "CF:art49:incXVII",
  "CF:art49:incXVIII",
  "CF:art50:caput",
  "CF:art50:par1",
  "CF:art50:par2",
  "CF:art51:caput",
  "CF:art51:incI",
  "CF:art51:incII",
  "CF:art51:incIII",
  "CF:art51:incIV",
  "CF:art51:incV",
  "CF:art52:caput",
  "CF:art52:incI",
  "CF:art52:incII",
  "CF:art52:incIII",
  "CF:art52:incIII:alia",
  "CF:art52:incIII:alib",
  "CF:art52:incIII:alic",
  "CF:art52:incIII:alid",
  "CF:art52:incIII:alie",
  "CF:art52:incIII:alif",
  "CF:art52:incIV",
  "CF:art52:incV",
  "CF:art52:incVI",
  "CF:art52:incVII",
  "CF:art52:incVIII",
  "CF:art52:incIX",
  "CF:art52:incX",
  "CF:art52:incXI",
  "CF:art52:incXII",
  "CF:art52:incXIII",
  "CF:art52:incXIV",
  "CF:art52:incXV",
  "CF:art52:parunico",
  "CF:art53:caput",
  "CF:art53:par1",
  "CF:art53:par2",
  "CF:art53:par3",
  "CF:art53:par4",
  "CF:art53:par5",
  "CF:art53:par6",
  "CF:art53:par7",
  "CF:art53:par8",
  "CF:art54:caput",
  "CF:art54:incI",
  "CF:art54:incI:alia",
  "CF:art54:incI:alib",
  "CF:art54:incII",
  "CF:art54:incII:alia",
  "CF:art54:incII:alib",
  "CF:art54:incII:alic",
  "CF:art54:incII:alid",
  "CF:art55:caput",
  "CF:art55:incI",
  "CF:art55:incII",
  "CF:art55:incIII",
  "CF:art55:incIV",
  "CF:art55:incV",
  "CF:art55:incVI",
  "CF:art55:par1",
  "CF:art55:par2",
  "CF:art55:par3",
  "CF:art55:par4",
  "CF:art56:caput",
  "CF:art56:incI",
  "CF:art56:incII",
  "CF:art56:par1",
  "CF:art56:par2",
  "CF:art56:par3",
  "CF:art57:caput",
  "CF:art57:par1",
  "CF:art57:par2",
  "CF:art57:par3",
  "CF:art57:par3:incI",
  "CF:art57:par3:incII",
  "CF:art57:par3:incIII",
  "CF:art57:par3:incIV",
  "CF:art57:par4",
  "CF:art57:par5",
  "CF:art57:par6",
  "CF:art57:par6:incI",
  "CF:art57:par6:incII",
  "CF:art57:par7",
  "CF:art57:par8",
  "CF:art58:caput",
  "CF:art58:par1",
  "CF:art58:par2",
  "CF:art58:par2:incI",
  "CF:art58:par2:incII",
  "CF:art58:par2:incIII",
  "CF:art58:par2:incIV",
  "CF:art58:par2:incV",
  "CF:art58:par2:incVI",
  "CF:art58:par3",
  "CF:art58:par4",
  "CF:art59:caput",
  "CF:art59:incI",
  "CF:art59:incII",
  "CF:art59:incIII",
  "CF:art59:incIV",
  "CF:art59:incV",
  "CF:art59:incVI",
  "CF:art59:incVII",
  "CF:art59:parunico",
  "CF:art60:caput",
  "CF:art60:incI",
  "CF:art60:incII",
  "CF:art60:incIII",
  "CF:art60:par1",
  "CF:art60:par2",
  "CF:art60:par3",
  "CF:art60:par4",
  "CF:art60:par4:incI",
  "CF:art60:par4:incII",
  "CF:art60:par4:incIII",
  "CF:art60:par4:incIV",
  "CF:art60:par5",
  "CF:art61:caput",
  "CF:art61:par1",
  "CF:art61:par1:incI",
  "CF:art61:par1:incII",
  "CF:art61:par1:incII:alia",
  "CF:art61:par1:incII:alib",
  "CF:art61:par1:incII:alic",
  "CF:art61:par1:incII:alid",
  "CF:art61:par1:incII:alie",
  "CF:art61:par1:incII:alif",
  "CF:art61:par2",
  "CF:art62:caput",
  "CF:art62:par1",
  "CF:art62:par1:incI",
  "CF:art62:par1:incI:alia",
  "CF:art62:par1:incI:alib",
  "CF:art62:par1:incI:alic",
  "CF:art62:par1:incI:alid",
  "CF:art62:par1:incII",
  "CF:art62:par1:incIII",
  "CF:art62:par1:incIV",
  "CF:art62:par2",
  "CF:art62:par3",
  "CF:art62:par4",
  "CF:art62:par5",
  "CF:art62:par6",
  "CF:art62:par7",
  "CF:art62:par8",
  "CF:art62:par9",
  "CF:art62:par10",
  "CF:art62:par11",
  "CF:art62:par12",
  "CF:art63:caput",
  "CF:art63:incI",
  "CF:art63:incII",
  "CF:art64:caput",
  "CF:art64:par1",
  "CF:art64:par2",
  "CF:art64:par3",
  "CF:art64:par4",
  "CF:art65:caput",
  "CF:art65:parunico",
  "CF:art66:caput",
  "CF:art66:par1",
  "CF:art66:par2",
  "CF:art66:par3",
  "CF:art66:par4",
  "CF:art66:par5",
  "CF:art66:par6",
  "CF:art66:par7",
  "CF:art67:caput",
  "CF:art68:caput",
  "CF:art68:par1",
  "CF:art68:par1:incI",
  "CF:art68:par1:incII",
  "CF:art68:par1:incIII",
  "CF:art68:par2",
  "CF:art68:par3",
  "CF:art69:caput",
  "CF:art70:caput",
  "CF:art70:parunico",
  "CF:art71:caput",
  "CF:art71:incI",
  "CF:art71:incII",
  "CF:art71:incIII",
  "CF:art71:incIV",
  "CF:art71:incV",
  "CF:art71:incVI",
  "CF:art71:incVII",
  "CF:art71:incVIII",
  "CF:art71:incIX",
  "CF:art71:incX",
  "CF:art71:incXI",
  "CF:art71:par1",
  "CF:art71:par2",
  "CF:art71:par3",
  "CF:art71:par4",
  "CF:art72:caput",
  "CF:art72:par1",
  "CF:art72:par2",
  "CF:art73:caput",
  "CF:art73:par1",
  "CF:art73:par1:incI",
  "CF:art73:par1:incII",
  "CF:art73:par1:incIII",
  "CF:art73:par1:incIV",
  "CF:art73:par2",
  "CF:art73:par2:incI",
  "CF:art73:par2:incII",
  "CF:art73:par3",
  "CF:art73:par4",
  "CF:art74:caput",
  "CF:art74:incI",
  "CF:art74:incII",
  "CF:art74:incIII",
  "CF:art74:incIV",
  "CF:art74:par1",
  "CF:art74:par2",
  "CF:art75:caput",
  "CF:art75:parunico",
  "CF:art76:caput",
  "CF:art77:caput",
  "CF:art77:par1",
  "CF:art77:par2",
  "CF:art77:par3",
  "CF:art77:par4",
  "CF:art77:par5",
  "CF:art78:caput",
  "CF:art78:parunico",
  "CF:art79:caput",
  "CF:art79:parunico",
  "CF:art80:caput",
  "CF:art81:caput",
  "CF:art81:par1",
  "CF:art81:par2",
  "CF:art82:caput",
  "CF:art83:caput",
  "CF:art84:caput",
  "CF:art84:incI",
  "CF:art84:incII",
  "CF:art84:incIII",
  "CF:art84:incIV",
  "CF:art84:incV",
  "CF:art84:incVI",
  "CF:art84:incVI:alia",
  "CF:art84:incVI:alib",
  "CF:art84:incVII",
  "CF:art84:incVIII",
  "CF:art84:incIX",
  "CF:art84:incX",
  "CF:art84:incXI",
  "CF:art84:incXII",
  "CF:art84:incXIII",
  "CF:art84:incXIV",
  "CF:art84:incXV",
  "CF:art84:incXVI",
  "CF:art84:incXVII",
  "CF:art84:incXVIII",
  "CF:art84:incXIX",
  "CF:art84:incXX",
  "CF:art84:incXXI",
  "CF:art84:incXXII",
  "CF:art84:incXXIII",
  "CF:art84:incXXIV",
  "CF:art84:incXXV",
  "CF:art84:incXXVI",
  "CF:art84:incXXVII",
  "CF:art84:incXXVIII",
  "CF:art84:incXXIX",
  "CF:art84:parunico",
  "CF:art85:caput",
  "CF:art85:incI",
  "CF:art85:incII",
  "CF:art85:incIII",
  "CF:art85:incIV",
  "CF:art85:incV",
  "CF:art85:incVI",
  "CF:art85:incVII",
  "CF:art85:parunico",
  "CF:art86:caput",
  "CF:art86:par1",
  "CF:art86:par1:incI",
  "CF:art86:par1:incII",
  "CF:art86:par2",
  "CF:art86:par3",
  "CF:art86:par4",
  "CF:art87:caput",
  "CF:art87:parunico",
  "CF:art87:parunico:incI",
  "CF:art87:parunico:incII",
  "CF:art87:parunico:incIII",
  "CF:art87:parunico:incIV",
  "CF:art88:caput",
  "CF:art89:caput",
  "CF:art89:incI",
  "CF:art89:incII",
  "CF:art89:incIII",
  "CF:art89:incIV",
  "CF:art89:incV",
  "CF:art89:incVI",
  "CF:art89:incVII",
  "CF:art90:caput",
  "CF:art90:incI",
  "CF:art90:incII",
  "CF:art90:par1",
  "CF:art90:par2",
  "CF:art91:caput",
  "CF:art91:incI",
  "CF:art91:incII",
  "CF:art91:incIII",
  "CF:art91:incIV",
  "CF:art91:incV",
  "CF:art91:incVI",
  "CF:art91:incVII",
  "CF:art91:incVIII",
  "CF:art91:par1",
  "CF:art91:par1:incI",
  "CF:art91:par1:incII",
  "CF:art91:par1:incIII",
  "CF:art91:par1:incIV",
  "CF:art91:par2",
  "CF:art92:caput",
  "CF:art92:incI",
  "CF:art92:incI-A",
  "CF:art92:incII",
  "CF:art92:incII-A",
  "CF:art92:incIII",
  "CF:art92:incIV",
  "CF:art92:incV",
  "CF:art92:incVI",
  "CF:art92:incVII",
  "CF:art92:par1",
  "CF:art92:par2",
  "CF:art93:caput",
  "CF:art93:incI",
  "CF:art93:incII",
  "CF:art93:incII:alia",
  "CF:art93:incII:alib",
  "CF:art93:incII:alic",
  "CF:art93:incII:alid",
  "CF:art93:incII:alie",
  "CF:art93:incIII",
  "CF:art93:incIV",
  "CF:art93:incV",
  "CF:art93:incVI",
  "CF:art93:incVII",
  "CF:art93:incVIII",
  "CF:art93:incVIII-A",
  "CF:art93:incVIII-B",
  "CF:art93:incIX",
  "CF:art93:incX",
  "CF:art93:incXI",
  "CF:art93:incXII",
  "CF:art93:incXIII",
  "CF:art93:incXIV",
  "CF:art93:incXV",
  "CF:art94:caput",
  "CF:art94:parunico",
  "CF:art95:caput",
  "CF:art95:incI",
  "CF:art95:incII",
  "CF:art95:incIII",
  "CF:art95:parunico",
  "CF:art95:parunico:incI",
  "CF:art95:parunico:incII",
  "CF:art95:parunico:incIII",
  "CF:art95:parunico:incIV",
  "CF:art95:parunico:incV",
  "CF:art96:caput",
  "CF:art96:incI",
  "CF:art96:incI:alia",
  "CF:art96:incI:alib",
  "CF:art96:incI:alic",
  "CF:art96:incI:alid",
  "CF:art96:incI:alie",
  "CF:art96:incI:alif",
  "CF:art96:incII",
  "CF:art96:incII:alia",
  "CF:art96:incII:alib",
  "CF:art96:incII:alic",
  "CF:art96:incII:alid",
  "CF:art96:incIII",
  "CF:art96:parunico",
  "CF:art97:caput",
  "CF:art98:caput",
  "CF:art98:incI",
  "CF:art98:incII",
  "CF:art98:par1",
  "CF:art98:par2",
  "CF:art99:caput",
  "CF:art99:par1",
  "CF:art99:par2",
  "CF:art99:par2:incI",
  "CF:art99:par2:incII",
  "CF:art99:par3",
  "CF:art99:par4",
  "CF:art99:par5",
  "CF:art100:caput",
  "CF:art100:par1",
  "CF:art100:par2",
  "CF:art100:par3",
  "CF:art100:par4",
  "CF:art100:par5",
  "CF:art100:par6",
  "CF:art100:par7",
  "CF:art100:par8",
  "CF:art100:par9",
  "CF:art100:par10",
  "CF:art100:par11",
  "CF:art100:par11:incI",
  "CF:art100:par11:incII",
  "CF:art100:par11:incIII",
  "CF:art100:par11:incIV",
  "CF:art100:par11:incV",
  "CF:art100:par12",
  "CF:art100:par13",
  "CF:art100:par14",
  "CF:art100:par15",
  "CF:art100:par16",
  "CF:art100:par17",
  "CF:art100:par18",
  "CF:art100:par18:incI",
  "CF:art100:par18:incII",
  "CF:art100:par18:incIII",
  "CF:art100:par19",
  "CF:art100:par19-A",
  "CF:art100:par20",
  "CF:art100:par21",
  "CF:art100:par21:incI",
  "CF:art100:par21:incII",
  "CF:art100:par21:incIII",
  "CF:art100:par21:incIV",
  "CF:art100:par22",
  "CF:art100:par22:incI",
  "CF:art100:par22:incII",
  "CF:art100:par23",
  "CF:art100:par23:incI",
  "CF:art100:par23:incII",
  "CF:art100:par23:incIII",
  "CF:art100:par23:incIV",
  "CF:art100:par23:incV",
  "CF:art100:par23:incVI",
  "CF:art100:par23:incVII",
  "CF:art100:par23:incVIII",
  "CF:art100:par23:incIX",
  "CF:art100:par24",
  "CF:art100:par25",
  "CF:art100:par26",
  "CF:art100:par27",
  "CF:art100:par27:incI",
  "CF:art100:par27:incII",
  "CF:art100:par27:incIII",
  "CF:art100:par27:incIV",
  "CF:art100:par28",
  "CF:art100:par29",
  "CF:art100:par30",
  "CF:art101:caput",
  "CF:art101:parunico",
  "CF:art102:caput",
  "CF:art102:incI",
  "CF:art102:incI:alia",
  "CF:art102:incI:alib",
  "CF:art102:incI:alic",
  "CF:art102:incI:alid",
  "CF:art102:incI:alie",
  "CF:art102:incI:alif",
  "CF:art102:incI:alig",
  "CF:art102:incI:alih",
  "CF:art102:incI:alii",
  "CF:art102:incI:alij",
  "CF:art102:incI:alil",
  "CF:art102:incI:alim",
  "CF:art102:incI:alin",
  "CF:art102:incI:alio",
  "CF:art102:incI:alip",
  "CF:art102:incI:aliq",
  "CF:art102:incI:alir",
  "CF:art102:incII",
  "CF:art102:incII:alia",
  "CF:art102:incII:alib",
  "CF:art102:incIII",
  "CF:art102:incIII:alia",
  "CF:art102:incIII:alib",
  "CF:art102:incIII:alic",
  "CF:art102:incIII:alid",
  "CF:art102:par1",
  "CF:art102:par2",
  "CF:art102:par3",
  "CF:art103:caput",
  "CF:art103:incI",
  "CF:art103:incII",
  "CF:art103:incIII",
  "CF:art103:incIV",
  "CF:art103:incV",
  "CF:art103:incVI",
  "CF:art103:incVII",
  "CF:art103:incVIII",
  "CF:art103:incIX",
  "CF:art103:par1",
  "CF:art103:par2",
  "CF:art103:par3",
  "CF:art103:par4",
  "CF:art103-A:caput",
  "CF:art103-A:par1",
  "CF:art103-A:par2",
  "CF:art103-A:par3",
  "CF:art103-B:caput",
  "CF:art103-B:incI",
  "CF:art103-B:incII",
  "CF:art103-B:incIII",
  "CF:art103-B:incIV",
  "CF:art103-B:incV",
  "CF:art103-B:incVI",
  "CF:art103-B:incVII",
  "CF:art103-B:incVIII",
  "CF:art103-B:incIX",
  "CF:art103-B:incX",
  "CF:art103-B:incXI",
  "CF:art103-B:incXII",
  "CF:art103-B:incXIII",
  "CF:art103-B:par1",
  "CF:art103-B:par2",
  "CF:art103-B:par3",
  "CF:art103-B:par4",
  "CF:art103-B:par4:incI",
  "CF:art103-B:par4:incII",
  "CF:art103-B:par4:incIII",
  "CF:art103-B:par4:incIV",
  "CF:art103-B:par4:incV",
  "CF:art103-B:par4:incVI",
  "CF:art103-B:par4:incVII",
  "CF:art103-B:par5",
  "CF:art103-B:par5:incI",
  "CF:art103-B:par5:incII",
  "CF:art103-B:par5:incIII",
  "CF:art103-B:par6",
  "CF:art103-B:par7",
  "CF:art104:caput",
  "CF:art104:parunico",
  "CF:art104:parunico:incI",
  "CF:art104:parunico:incII",
  "CF:art105:caput",
  "CF:art105:incI",
  "CF:art105:incI:alia",
  "CF:art105:incI:alib",
  "CF:art105:incI:alic",
  "CF:art105:incI:alid",
  "CF:art105:incI:alie",
  "CF:art105:incI:alif",
  "CF:art105:incI:alig",
  "CF:art105:incI:alih",
  "CF:art105:incI:alii",
  "CF:art105:incI:alij",
  "CF:art105:incII",
  "CF:art105:incII:alia",
  "CF:art105:incII:alib",
  "CF:art105:incII:alic",
  "CF:art105:incIII",
  "CF:art105:incIII:alia",
  "CF:art105:incIII:alib",
  "CF:art105:incIII:alic",
  "CF:art105:par1",
  "CF:art105:par1:incI",
  "CF:art105:par1:incII",
  "CF:art105:par2",
  "CF:art105:par3",
  "CF:art105:par3:incI",
  "CF:art105:par3:incII",
  "CF:art105:par3:incIII",
  "CF:art105:par3:incIV",
  "CF:art105:par3:incV",
  "CF:art105:par3:incVI",
  "CF:art106:caput",
  "CF:art106:incI",
  "CF:art106:incII",
  "CF:art107:caput",
  "CF:art107:incI",
  "CF:art107:incII",
  "CF:art107:par1",
  "CF:art107:par2",
  "CF:art107:par3",
  "CF:art108:caput",
  "CF:art108:incI",
  "CF:art108:incI:alia",
  "CF:art108:incI:alib",
  "CF:art108:incI:alic",
  "CF:art108:incI:alid",
  "CF:art108:incI:alie",
  "CF:art108:incII",
  "CF:art109:caput",
  "CF:art109:incI",
  "CF:art109:incII",
  "CF:art109:incIII",
  "CF:art109:incIV",
  "CF:art109:incV",
  "CF:art109:incV-A",
  "CF:art109:incVI",
  "CF:art109:incVII",
  "CF:art109:incVIII",
  "CF:art109:incIX",
  "CF:art109:incX",
  "CF:art109:incXI",
  "CF:art109:par1",
  "CF:art109:par2",
  "CF:art109:par3",
  "CF:art109:par4",
  "CF:art109:par5",
  "CF:art110:caput",
  "CF:art110:parunico",
  "CF:art111:caput",
  "CF:art111:incI",
  "CF:art111:incII",
  "CF:art111:incIII",
  "CF:art111:par1",
  "CF:art111:par2",
  "CF:art111:par3",
  "CF:art111-A:caput",
  "CF:art111-A:incI",
  "CF:art111-A:incII",
  "CF:art111-A:par1",
  "CF:art111-A:par2",
  "CF:art111-A:par2:incI",
  "CF:art111-A:par2:incII",
  "CF:art111-A:par3",
  "CF:art112:caput",
  "CF:art113:caput",
  "CF:art114:caput",
  "CF:art114:incI",
  "CF:art114:incII",
  "CF:art114:incIII",
  "CF:art114:incIV",
  "CF:art114:incV",
  "CF:art114:incVI",
  "CF:art114:incVII",
  "CF:art114:incVIII",
  "CF:art114:incIX",
  "CF:art114:par1",
  "CF:art114:par2",
  "CF:art114:par3",
  "CF:art115:caput",
  "CF:art115:incI",
  "CF:art115:incII",
  "CF:art115:par1",
  "CF:art115:par2",
  "CF:art116:caput",
  "CF:art116:parunico",
  "CF:art117:caput",
  "CF:art117:parunico",
  "CF:art118:caput",
  "CF:art118:incI",
  "CF:art118:incII",
  "CF:art118:incIII",
  "CF:art118:incIV",
  "CF:art119:caput",
  "CF:art119:incI",
  "CF:art119:incI:alia",
  "CF:art119:incI:alib",
  "CF:art119:incII",
  "CF:art119:parunico",
  "CF:art120:caput",
  "CF:art120:par1",
  "CF:art120:par1:incI",
  "CF:art120:par1:incI:alia",
  "CF:art120:par1:incI:alib",
  "CF:art120:par1:incII",
  "CF:art120:par1:incIII",
  "CF:art120:par2",
  "CF:art121:caput",
  "CF:art121:par1",
  "CF:art121:par2",
  "CF:art121:par3",
  "CF:art121:par4",
  "CF:art121:par4:incI",
  "CF:art121:par4:incII",
  "CF:art121:par4:incIII",
  "CF:art121:par4:incIV",
  "CF:art121:par4:incV",
  "CF:art122:caput",
  "CF:art122:incI",
  "CF:art122:incII",
  "CF:art123:caput",
  "CF:art123:parunico",
  "CF:art123:parunico:incI",
  "CF:art123:parunico:incII",
  "CF:art124:caput",
  "CF:art124:parunico",
  "CF:art125:caput",
  "CF:art125:par1",
  "CF:art125:par2",
  "CF:art125:par3",
  "CF:art125:par4",
  "CF:art125:par5",
  "CF:art125:par6",
  "CF:art125:par7",
  "CF:art126:caput",
  "CF:art126:parunico",
  "CF:art127:caput",
  "CF:art127:par1",
  "CF:art127:par2",
  "CF:art127:par3",
  "CF:art127:par4",
  "CF:art127:par5",
  "CF:art127:par6",
  "CF:art128:caput",
  "CF:art128:incI",
  "CF:art128:incI:alia",
  "CF:art128:incI:alib",
  "CF:art128:incI:alic",
  "CF:art128:incI:alid",
  "CF:art128:incII",
  "CF:art128:par1",
  "CF:art128:par2",
  "CF:art128:par3",
  "CF:art128:par4",
  "CF:art128:par5",
  "CF:art128:par5:incI",
  "CF:art128:par5:incI:alia",
  "CF:art128:par5:incI:alib",
  "CF:art128:par5:incI:alic",
  "CF:art128:par5:incII",
  "CF:art128:par5:incII:alia",
  "CF:art128:par5:incII:alib",
  "CF:art128:par5:incII:alic",
  "CF:art128:par5:incII:alid",
  "CF:art128:par5:incII:alie",
  "CF:art128:par5:incII:alif",
  "CF:art128:par6",
  "CF:art129:caput",
  "CF:art129:incI",
  "CF:art129:incII",
  "CF:art129:incIII",
  "CF:art129:incIV",
  "CF:art129:incV",
  "CF:art129:incVI",
  "CF:art129:incVII",
  "CF:art129:incVIII",
  "CF:art129:incIX",
  "CF:art129:par1",
  "CF:art129:par2",
  "CF:art129:par3",
  "CF:art129:par4",
  "CF:art129:par5",
  "CF:art130:caput",
  "CF:art130-A:caput",
  "CF:art130-A:incI",
  "CF:art130-A:incII",
  "CF:art130-A:incIII",
  "CF:art130-A:incIV",
  "CF:art130-A:incV",
  "CF:art130-A:incVI",
  "CF:art130-A:par1",
  "CF:art130-A:par2",
  "CF:art130-A:par2:incI",
  "CF:art130-A:par2:incII",
  "CF:art130-A:par2:incIII",
  "CF:art130-A:par2:incIV",
  "CF:art130-A:par2:incV",
  "CF:art130-A:par3",
  "CF:art130-A:par3:incI",
  "CF:art130-A:par3:incII",
  "CF:art130-A:par3:incIII",
  "CF:art130-A:par4",
  "CF:art130-A:par5",
  "CF:art131:caput",
  "CF:art131:par1",
  "CF:art131:par2",
  "CF:art131:par3",
  "CF:art132:caput",
  "CF:art132:parunico",
  "CF:art133:caput",
  "CF:art134:caput",
  "CF:art134:par1",
  "CF:art134:par2",
  "CF:art134:par3",
  "CF:art134:par4",
  "CF:art135:caput",
  "CF:art136:caput",
  "CF:art136:par1",
  "CF:art136:par1:incI",
  "CF:art136:par1:incI:alia",
  "CF:art136:par1:incI:alib",
  "CF:art136:par1:incI:alic",
  "CF:art136:par1:incII",
  "CF:art136:par2",
  "CF:art136:par3",
  "CF:art136:par3:incI",
  "CF:art136:par3:incII",
  "CF:art136:par3:incIII",
  "CF:art136:par3:incIV",
  "CF:art136:par4",
  "CF:art136:par5",
  "CF:art136:par6",
  "CF:art136:par7",
  "CF:art137:caput",
  "CF:art137:incI",
  "CF:art137:incII",
  "CF:art137:parunico",
  "CF:art138:caput",
  "CF:art138:par1",
  "CF:art138:par2",
  "CF:art138:par3",
  "CF:art139:caput",
  "CF:art139:incI",
  "CF:art139:incII",
  "CF:art139:incIII",
  "CF:art139:incIV",
  "CF:art139:incV",
  "CF:art139:incVI",
  "CF:art139:incVII",
  "CF:art139:parunico",
  "CF:art140:caput",
  "CF:art141:caput",
  "CF:art141:parunico",
  "CF:art142:caput",
  "CF:art142:par1",
  "CF:art142:par2",
  "CF:art142:par3",
  "CF:art142:par3:incI",
  "CF:art142:par3:incII",
  "CF:art142:par3:incIII",
  "CF:art142:par3:incIV",
  "CF:art142:par3:incV",
  "CF:art142:par3:incVI",
  "CF:art142:par3:incVII",
  "CF:art142:par3:incVIII",
  "CF:art142:par3:incIX",
  "CF:art142:par3:incX",
  "CF:art143:caput",
  "CF:art143:par1",
  "CF:art143:par2",
  "CF:art144:caput",
  "CF:art144:incI",
  "CF:art144:incII",
  "CF:art144:incIII",
  "CF:art144:incIV",
  "CF:art144:incV",
  "CF:art144:incVI",
  "CF:art144:incVII",
  "CF:art144:par1",
  "CF:art144:par1:incI",
  "CF:art144:par1:incI:alia",
  "CF:art144:par1:incI:alib",
  "CF:art144:par1:incII",
  "CF:art144:par1:incIII",
  "CF:art144:par1:incIV",
  "CF:art144:par2",
  "CF:art144:par2-A",
  "CF:art144:par2-A:incI",
  "CF:art144:par2-A:incII",
  "CF:art144:par2-A:incIII",
  "CF:art144:par3",
  "CF:art144:par4",
  "CF:art144:par5",
  "CF:art144:par5-A",
  "CF:art144:par5-B",
  "CF:art144:par6",
  "CF:art144:par7",
  "CF:art144:par8",
  "CF:art144:par8-A",
  "CF:art144:par8-A:incI",
  "CF:art144:par8-A:incII",
  "CF:art144:par8-A:incII:alia",
  "CF:art144:par8-A:incII:alib",
  "CF:art144:par8-A:incII:alic",
  "CF:art144:par8-A:incII:alid",
  "CF:art144:par8-A:incIII",
  "CF:art144:par8-B",
  "CF:art144:par9",
  "CF:art144:par10",
  "CF:art144:par10:incI",
  "CF:art144:par10:incII",
  "CF:art144:par11",
  "CF:art144:par12",
  "CF:art144:par12:incI",
  "CF:art144:par12:incII",
  "CF:art144:par13",
  "CF:art144:par14",
  "CF:art144:par15",
  "CF:art144:par15:incI",
  "CF:art144:par15:incII",
  "CF:art144:par15:incIII",
  "CF:art144-A:caput",
  "CF:art144-A:incI",
  "CF:art144-A:incII",
  "CF:art144-A:incIII",
  "CF:art144-A:incIV",
  "CF:art144-A:par1",
  "CF:art144-A:par2",
  "CF:art144-A:par2:incI",
  "CF:art144-A:par2:incII",
  "CF:art144-A:par2:incIII",
  "CF:art144-A:par2:incIV",
  "CF:art144-A:par2:incIV:alia",
  "CF:art144-A:par2:incIV:alib",
  "CF:art144-A:par2:incIV:alic",
  "CF:art144-A:par3",
  "CF:art144-A:par4",
  "CF:art144-A:par5",
  "CF:art144-B:caput",
  "CF:art144-B:incI",
  "CF:art144-B:incII",
  "CF:art144-B:incIII",
  "CF:art144-B:incIV",
  "CF:art144-B:incV",
  "CF:art145:caput",
  "CF:art145:incI",
  "CF:art145:incII",
  "CF:art145:incIII",
  "CF:art145:par1",
  "CF:art145:par2",
  "CF:art145:par3",
  "CF:art145:par4",
  "CF:art146:caput",
  "CF:art146:incI",
  "CF:art146:incII",
  "CF:art146:incIII",
  "CF:art146:incIII:alia",
  "CF:art146:incIII:alib",
  "CF:art146:incIII:alic",
  "CF:art146:incIII:alid",
  "CF:art146:par1",
  "CF:art146:par1:incI",
  "CF:art146:par1:incII",
  "CF:art146:par1:incIII",
  "CF:art146:par1:incIV",
  "CF:art146:par2",
  "CF:art146:par3",
  "CF:art146:par3:incI",
  "CF:art146:par3:incII",
  "CF:art146-A:caput",
  "CF:art147:caput",
  "CF:art148:caput",
  "CF:art148:incI",
  "CF:art148:incII",
  "CF:art148:parunico",
  "CF:art149:caput",
  "CF:art149:par1",
  "CF:art149:par1-A",
  "CF:art149:par1-B",
  "CF:art149:par1-C",
  "CF:art149:par2",
  "CF:art149:par2:incI",
  "CF:art149:par2:incII",
  "CF:art149:par2:incIII",
  "CF:art149:par2:incIII:alia",
  "CF:art149:par2:incIII:alib",
  "CF:art149:par3",
  "CF:art149:par4",
  "CF:art149-A:caput",
  "CF:art149-A:parunico",
  "CF:art149-B:caput",
  "CF:art149-B:incI",
  "CF:art149-B:incII",
  "CF:art149-B:incIII",
  "CF:art149-B:incIV",
  "CF:art149-B:parunico",
  "CF:art149-C:caput",
  "CF:art149-C:par1",
  "CF:art149-C:par2",
  "CF:art149-C:par3",
  "CF:art150:caput",
  "CF:art150:incI",
  "CF:art150:incII",
  "CF:art150:incIII",
  "CF:art150:incIII:alia",
  "CF:art150:incIII:alib",
  "CF:art150:incIII:alic",
  "CF:art150:incIV",
  "CF:art150:incV",
  "CF:art150:incVI",
  "CF:art150:incVI:alia",
  "CF:art150:incVI:alib",
  "CF:art150:incVI:alic",
  "CF:art150:incVI:alid",
  "CF:art150:incVI:alie",
  "CF:art150:par1",
  "CF:art150:par2",
  "CF:art150:par3",
  "CF:art150:par4",
  "CF:art150:par5",
  "CF:art150:par6",
  "CF:art150:par7",
  "CF:art151:caput",
  "CF:art151:incI",
  "CF:art151:incII",
  "CF:art151:incIII",
  "CF:art152:caput",
  "CF:art153:caput",
  "CF:art153:incI",
  "CF:art153:incII",
  "CF:art153:incIII",
  "CF:art153:incIV",
  "CF:art153:incV",
  "CF:art153:incVI",
  "CF:art153:incVII",
  "CF:art153:incVIII",
  "CF:art153:par1",
  "CF:art153:par2",
  "CF:art153:par2:incI",
  "CF:art153:par2:incII",
  "CF:art153:par3",
  "CF:art153:par3:incI",
  "CF:art153:par3:incII",
  "CF:art153:par3:incIII",
  "CF:art153:par3:incIV",
  "CF:art153:par4",
  "CF:art153:par4:incI",
  "CF:art153:par4:incII",
  "CF:art153:par4:incIII",
  "CF:art153:par5",
  "CF:art153:par5:incI",
  "CF:art153:par5:incII",
  "CF:art153:par6",
  "CF:art153:par6:incI",
  "CF:art153:par6:incII",
  "CF:art153:par6:incIII",
  "CF:art153:par6:incIV",
  "CF:art153:par6:incV",
  "CF:art153:par6:incVI",
  "CF:art153:par6:incVII",
  "CF:art154:caput",
  "CF:art154:incI",
  "CF:art154:incII",
  "CF:art155:caput",
  "CF:art155:incI",
  "CF:art155:incII",
  "CF:art155:incIII",
  "CF:art155:par1",
  "CF:art155:par1:incI",
  "CF:art155:par1:incII",
  "CF:art155:par1:incIII",
  "CF:art155:par1:incIII:alia",
  "CF:art155:par1:incIII:alib",
  "CF:art155:par1:incIV",
  "CF:art155:par1:incV",
  "CF:art155:par1:incVI",
  "CF:art155:par1:incVII",
  "CF:art155:par2",
  "CF:art155:par2:incI",
  "CF:art155:par2:incII",
  "CF:art155:par2:incII:alia",
  "CF:art155:par2:incII:alib",
  "CF:art155:par2:incIII",
  "CF:art155:par2:incIV",
  "CF:art155:par2:incV",
  "CF:art155:par2:incV:alia",
  "CF:art155:par2:incV:alib",
  "CF:art155:par2:incVI",
  "CF:art155:par2:incVII",
  "CF:art155:par2:incVII:alia",
  "CF:art155:par2:incVII:alib",
  "CF:art155:par2:incVIII",
  "CF:art155:par2:incVIII:alia",
  "CF:art155:par2:incVIII:alib",
  "CF:art155:par2:incIX",
  "CF:art155:par2:incIX:alia",
  "CF:art155:par2:incIX:alib",
  "CF:art155:par2:incX",
  "CF:art155:par2:incX:alia",
  "CF:art155:par2:incX:alib",
  "CF:art155:par2:incX:alic",
  "CF:art155:par2:incX:alid",
  "CF:art155:par2:incXI",
  "CF:art155:par2:incXII",
  "CF:art155:par2:incXII:alia",
  "CF:art155:par2:incXII:alib",
  "CF:art155:par2:incXII:alic",
  "CF:art155:par2:incXII:alid",
  "CF:art155:par2:incXII:alie",
  "CF:art155:par2:incXII:alif",
  "CF:art155:par2:incXII:alig",
  "CF:art155:par2:incXII:alih",
  "CF:art155:par2:incXII:alii",
  "CF:art155:par3",
  "CF:art155:par4",
  "CF:art155:par4:incI",
  "CF:art155:par4:incII",
  "CF:art155:par4:incIII",
  "CF:art155:par4:incIV",
  "CF:art155:par4:incIV:alia",
  "CF:art155:par4:incIV:alib",
  "CF:art155:par4:incIV:alic",
  "CF:art155:par5",
  "CF:art155:par6",
  "CF:art155:par6:incI",
  "CF:art155:par6:incII",
  "CF:art155:par6:incIII",
  "CF:art155:par6:incIII:alia",
  "CF:art155:par6:incIII:alib",
  "CF:art155:par6:incIII:alic",
  "CF:art155:par6:incIII:alid",
  "CF:art155:par6:incIII:alie",
  "CF:art156:caput",
  "CF:art156:incI",
  "CF:art156:incII",
  "CF:art156:incIII",
  "CF:art156:incIV",
  "CF:art156:par1",
  "CF:art156:par1:incI",
  "CF:art156:par1:incII",
  "CF:art156:par1:incIII",
  "CF:art156:par1-A",
  "CF:art156:par2",
  "CF:art156:par2:incI",
  "CF:art156:par2:incII",
  "CF:art156:par3",
  "CF:art156:par3:incI",
  "CF:art156:par3:incII",
  "CF:art156:par3:incIII",
  "CF:art156:par4",
  "CF:art156:par4:incI",
  "CF:art156:par4:incII",
  "CF:art156-A:caput",
  "CF:art156-A:par1",
  "CF:art156-A:par1:incI",
  "CF:art156-A:par1:incII",
  "CF:art156-A:par1:incIII",
  "CF:art156-A:par1:incIV",
  "CF:art156-A:par1:incV",
  "CF:art156-A:par1:incVI",
  "CF:art156-A:par1:incVII",
  "CF:art156-A:par1:incVIII",
  "CF:art156-A:par1:incIX",
  "CF:art156-A:par1:incX",
  "CF:art156-A:par1:incXI",
  "CF:art156-A:par1:incXII",
  "CF:art156-A:par1:incXIII",
  "CF:art156-A:par2",
  "CF:art156-A:par3",
  "CF:art156-A:par4",
  "CF:art156-A:par4:incI",
  "CF:art156-A:par4:incII",
  "CF:art156-A:par5",
  "CF:art156-A:par5:incI",
  "CF:art156-A:par5:incI:alia",
  "CF:art156-A:par5:incI:alib",
  "CF:art156-A:par5:incI:alic",
  "CF:art156-A:par5:incII",
  "CF:art156-A:par5:incII:alia",
  "CF:art156-A:par5:incII:alib",
  "CF:art156-A:par5:incIII",
  "CF:art156-A:par5:incIV",
  "CF:art156-A:par5:incV",
  "CF:art156-A:par5:incV:alia",
  "CF:art156-A:par5:incV:alib",
  "CF:art156-A:par5:incV:alic",
  "CF:art156-A:par5:incVI",
  "CF:art156-A:par5:incVII",
  "CF:art156-A:par5:incVIII",
  "CF:art156-A:par5:incIX",
  "CF:art156-A:par6",
  "CF:art156-A:par6:incI",
  "CF:art156-A:par6:incI:alia",
  "CF:art156-A:par6:incI:alib",
  "CF:art156-A:par6:incI:alic",
  "CF:art156-A:par6:incII",
  "CF:art156-A:par6:incII:alia",
  "CF:art156-A:par6:incII:alib",
  "CF:art156-A:par6:incIII",
  "CF:art156-A:par6:incIII:alia",
  "CF:art156-A:par6:incIII:alib",
  "CF:art156-A:par6:incIV",
  "CF:art156-A:par6:incV",
  "CF:art156-A:par6:incVI",
  "CF:art156-A:par7",
  "CF:art156-A:par7:incI",
  "CF:art156-A:par7:incII",
  "CF:art156-A:par8",
  "CF:art156-A:par9",
  "CF:art156-A:par9:incI",
  "CF:art156-A:par9:incII",
  "CF:art156-A:par10",
  "CF:art156-A:par11",
  "CF:art156-A:par12",
  "CF:art156-A:par13",
  "CF:art156-B:caput",
  "CF:art156-B:incI",
  "CF:art156-B:incII",
  "CF:art156-B:incIII",
  "CF:art156-B:par1",
  "CF:art156-B:par2",
  "CF:art156-B:par2:incI",
  "CF:art156-B:par2:incII",
  "CF:art156-B:par2:incIII",
  "CF:art156-B:par2:incIV",
  "CF:art156-B:par2:incV",
  "CF:art156-B:par2:incVI",
  "CF:art156-B:par2:incVII",
  "CF:art156-B:par3",
  "CF:art156-B:par3:incI",
  "CF:art156-B:par3:incII",
  "CF:art156-B:par3:incII:alia",
  "CF:art156-B:par3:incII:alib",
  "CF:art156-B:par4",
  "CF:art156-B:par4:incI",
  "CF:art156-B:par4:incI:alia",
  "CF:art156-B:par4:incI:alib",
  "CF:art156-B:par4:incII",
  "CF:art156-B:par5",
  "CF:art156-B:par6",
  "CF:art156-B:par7",
  "CF:art156-B:par8",
  "CF:art157:caput",
  "CF:art157:incI",
  "CF:art157:incII",
  "CF:art158:caput",
  "CF:art158:incI",
  "CF:art158:incII",
  "CF:art158:incIII",
  "CF:art158:incIV",
  "CF:art158:incIV:alia",
  "CF:art158:incIV:alib",
  "CF:art158:par1",
  "CF:art158:par1:incI",
  "CF:art158:par1:incII",
  "CF:art158:par2",
  "CF:art158:par2:incI",
  "CF:art158:par2:incII",
  "CF:art158:par2:incIII",
  "CF:art158:par2:incIV",
  "CF:art159:caput",
  "CF:art159:incI",
  "CF:art159:incI:alia",
  "CF:art159:incI:alib",
  "CF:art159:incI:alic",
  "CF:art159:incI:alid",
  "CF:art159:incI:alie",
  "CF:art159:incI:alif",
  "CF:art159:incII",
  "CF:art159:incIII",
  "CF:art159:par1",
  "CF:art159:par2",
  "CF:art159:par3",
  "CF:art159:par4",
  "CF:art159-A:caput",
  "CF:art159-A:incI",
  "CF:art159-A:incII",
  "CF:art159-A:incIII",
  "CF:art159-A:par1",
  "CF:art159-A:par2",
  "CF:art159-A:par3",
  "CF:art159-A:par4",
  "CF:art159-A:par4:incI",
  "CF:art159-A:par4:incII",
  "CF:art159-A:par5",
  "CF:art160:caput",
  "CF:art160:par1",
  "CF:art160:par1:incI",
  "CF:art160:par1:incII",
  "CF:art160:par2",
  "CF:art161:caput",
  "CF:art161:incI",
  "CF:art161:incII",
  "CF:art161:incIII",
  "CF:art161:parunico",
  "CF:art162:caput",
  "CF:art162:parunico",
  "CF:art163:caput",
  "CF:art163:incI",
  "CF:art163:incII",
  "CF:art163:incIII",
  "CF:art163:incIV",
  "CF:art163:incV",
  "CF:art163:incVI",
  "CF:art163:incVII",
  "CF:art163:incVIII",
  "CF:art163:incVIII:alia",
  "CF:art163:incVIII:alib",
  "CF:art163:incVIII:alic",
  "CF:art163:incVIII:alid",
  "CF:art163:incVIII:alie",
  "CF:art163:incIX",
  "CF:art163:parunico",
  "CF:art163-A:caput",
  "CF:art164:caput",
  "CF:art164:par1",
  "CF:art164:par2",
  "CF:art164:par3",
  "CF:art164-A:caput",
  "CF:art164-A:parunico",
  "CF:art165:caput",
  "CF:art165:incI",
  "CF:art165:incII",
  "CF:art165:incIII",
  "CF:art165:par1",
  "CF:art165:par2",
  "CF:art165:par3",
  "CF:art165:par4",
  "CF:art165:par5",
  "CF:art165:par5:incI",
  "CF:art165:par5:incII",
  "CF:art165:par5:incIII",
  "CF:art165:par6",
  "CF:art165:par7",
  "CF:art165:par8",
  "CF:art165:par9",
  "CF:art165:par9:incI",
  "CF:art165:par9:incII",
  "CF:art165:par9:incIII",
  "CF:art165:par10",
  "CF:art165:par11",
  "CF:art165:par11:incI",
  "CF:art165:par11:incII",
  "CF:art165:par11:incIII",
  "CF:art165:par12",
  "CF:art165:par13",
  "CF:art165:par14",
  "CF:art165:par15",
  "CF:art165:par16",
  "CF:art165:par17",
  "CF:art165:par18",
  "CF:art165:par19",
  "CF:art165:par20",
  "CF:art165:par21",
  "CF:art165:par22",
  "CF:art166:caput",
  "CF:art166:par1",
  "CF:art166:par1:incI",
  "CF:art166:par1:incII",
  "CF:art166:par2",
  "CF:art166:par3",
  "CF:art166:par3:incI",
  "CF:art166:par3:incII",
  "CF:art166:par3:incII:alia",
  "CF:art166:par3:incII:alib",
  "CF:art166:par3:incII:alic",
  "CF:art166:par3:incIII",
  "CF:art166:par3:incIII:alia",
  "CF:art166:par3:incIII:alib",
  "CF:art166:par4",
  "CF:art166:par5",
  "CF:art166:par6",
  "CF:art166:par7",
  "CF:art166:par8",
  "CF:art166:par9",
  "CF:art166:par9-A",
  "CF:art166:par10",
  "CF:art166:par11",
  "CF:art166:par12",
  "CF:art166:par13",
  "CF:art166:par14",
  "CF:art166:par14:incI",
  "CF:art166:par14:incII",
  "CF:art166:par14:incIII",
  "CF:art166:par14:incIV",
  "CF:art166:par15",
  "CF:art166:par16",
  "CF:art166:par17",
  "CF:art166:par18",
  "CF:art166:par19",
  "CF:art166:par20",
  "CF:art166-A:caput",
  "CF:art166-A:incI",
  "CF:art166-A:incII",
  "CF:art166-A:par1",
  "CF:art166-A:par1:incI",
  "CF:art166-A:par1:incII",
  "CF:art166-A:par2",
  "CF:art166-A:par2:incI",
  "CF:art166-A:par2:incII",
  "CF:art166-A:par2:incIII",
  "CF:art166-A:par3",
  "CF:art166-A:par4",
  "CF:art166-A:par4:incI",
  "CF:art166-A:par4:incII",
  "CF:art166-A:par5",
  "CF:art167:caput",
  "CF:art167:incI",
  "CF:art167:incII",
  "CF:art167:incIII",
  "CF:art167:incIV",
  "CF:art167:incV",
  "CF:art167:incVI",
  "CF:art167:incVII",
  "CF:art167:incVIII",
  "CF:art167:incIX",
  "CF:art167:incX",
  "CF:art167:incXI",
  "CF:art167:incXII",
  "CF:art167:incXIII",
  "CF:art167:incXIV",
  "CF:art167:par1",
  "CF:art167:par2",
  "CF:art167:par3",
  "CF:art167:par4",
  "CF:art167:par5",
  "CF:art167:par6",
  "CF:art167:par7",
  "CF:art167-A:caput",
  "CF:art167-A:incI",
  "CF:art167-A:incII",
  "CF:art167-A:incIII",
  "CF:art167-A:incIV",
  "CF:art167-A:incIV:alia",
  "CF:art167-A:incIV:alib",
  "CF:art167-A:incIV:alic",
  "CF:art167-A:incIV:alid",
  "CF:art167-A:incV",
  "CF:art167-A:incVI",
  "CF:art167-A:incVII",
  "CF:art167-A:incVIII",
  "CF:art167-A:incIX",
  "CF:art167-A:incX",
  "CF:art167-A:par1",
  "CF:art167-A:par2",
  "CF:art167-A:par3",
  "CF:art167-A:par3:incI",
  "CF:art167-A:par3:incII",
  "CF:art167-A:par3:incIII",
  "CF:art167-A:par4",
  "CF:art167-A:par5",
  "CF:art167-A:par5:incI",
  "CF:art167-A:par5:incII",
  "CF:art167-A:par6",
  "CF:art167-A:par6:incI",
  "CF:art167-A:par6:incII",
  "CF:art167-B:caput",
  "CF:art167-C:caput",
  "CF:art167-D:caput",
  "CF:art167-D:parunico",
  "CF:art167-E:caput",
  "CF:art167-F:caput",
  "CF:art167-F:incI",
  "CF:art167-F:incII",
  "CF:art167-F:par1",
  "CF:art167-F:par2",
  "CF:art167-F:par2:incI",
  "CF:art167-F:par2:incII",
  "CF:art167-F:par2:incIII",
  "CF:art167-G:caput",
  "CF:art167-G:par1",
  "CF:art167-G:par2",
  "CF:art167-G:par3",
  "CF:art168:caput",
  "CF:art168:par1",
  "CF:art168:par2",
  "CF:art169:caput",
  "CF:art169:par1",
  "CF:art169:par1:incI",
  "CF:art169:par1:incII",
  "CF:art169:par2",
  "CF:art169:par3",
  "CF:art169:par3:incI",
  "CF:art169:par3:incII",
  "CF:art169:par4",
  "CF:art169:par5",
  "CF:art169:par6",
  "CF:art169:par7",
  "CF:art170:caput",
  "CF:art170:incI",
  "CF:art170:incII",
  "CF:art170:incIII",
  "CF:art170:incIV",
  "CF:art170:incV",
  "CF:art170:incVI",
  "CF:art170:incVII",
  "CF:art170:incVIII",
  "CF:art170:incIX",
  "CF:art170:parunico",
  "CF:art171:caput",
  "CF:art171:incI",
  "CF:art171:incII",
  "CF:art171:par1",
  "CF:art171:par1:incI",
  "CF:art171:par1:incII",
  "CF:art171:par1:incII:alia",
  "CF:art171:par1:incII:alib",
  "CF:art171:par2",
  "CF:art172:caput",
  "CF:art173:caput",
  "CF:art173:par1",
  "CF:art173:par1:incI",
  "CF:art173:par1:incII",
  "CF:art173:par1:incIII",
  "CF:art173:par1:incIV",
  "CF:art173:par1:incV",
  "CF:art173:par2",
  "CF:art173:par3",
  "CF:art173:par4",
  "CF:art173:par5",
  "CF:art174:caput",
  "CF:art174:par1",
  "CF:art174:par2",
  "CF:art174:par3",
  "CF:art174:par4",
  "CF:art175:caput",
  "CF:art175:parunico",
  "CF:art175:parunico:incI",
  "CF:art175:parunico:incII",
  "CF:art175:parunico:incIII",
  "CF:art175:parunico:incIV",
  "CF:art176:caput",
  "CF:art176:par1",
  "CF:art176:par2",
  "CF:art176:par3",
  "CF:art176:par4",
  "CF:art177:caput",
  "CF:art177:incI",
  "CF:art177:incII",
  "CF:art177:incIII",
  "CF:art177:incIV",
  "CF:art177:incV",
  "CF:art177:par1",
  "CF:art177:par2",
  "CF:art177:par2:incI",
  "CF:art177:par2:incII",
  "CF:art177:par2:incIII",
  "CF:art177:par3",
  "CF:art177:par4",
  "CF:art177:par4:incI",
  "CF:art177:par4:incI:alia",
  "CF:art177:par4:incI:alib",
  "CF:art177:par4:incII",
  "CF:art177:par4:incII:alia",
  "CF:art177:par4:incII:alib",
  "CF:art177:par4:incII:alic",
  "CF:art177:par4:incII:alid",
  "CF:art178:caput",
  "CF:art178:parunico",
  "CF:art179:caput",
  "CF:art180:caput",
  "CF:art181:caput",
  "CF:art182:caput",
  "CF:art182:par1",
  "CF:art182:par2",
  "CF:art182:par3",
  "CF:art182:par4",
  "CF:art182:par4:incI",
  "CF:art182:par4:incII",
  "CF:art182:par4:incIII",
  "CF:art183:caput",
  "CF:art183:par1",
  "CF:art183:par2",
  "CF:art183:par3",
  "CF:art184:caput",
  "CF:art184:par1",
  "CF:art184:par2",
  "CF:art184:par3",
  "CF:art184:par4",
  "CF:art184:par5",
  "CF:art185:caput",
  "CF:art185:incI",
  "CF:art185:incII",
  "CF:art185:parunico",
  "CF:art186:caput",
  "CF:art186:incI",
  "CF:art186:incII",
  "CF:art186:incIII",
  "CF:art186:incIV",
  "CF:art187:caput",
  "CF:art187:incI",
  "CF:art187:incII",
  "CF:art187:incIII",
  "CF:art187:incIV",
  "CF:art187:incV",
  "CF:art187:incVI",
  "CF:art187:incVII",
  "CF:art187:incVIII",
  "CF:art187:par1",
  "CF:art187:par2",
  "CF:art188:caput",
  "CF:art188:par1",
  "CF:art188:par2",
  "CF:art189:caput",
  "CF:art189:parunico",
  "CF:art190:caput",
  "CF:art191:caput",
  "CF:art191:parunico",
  "CF:art192:caput",
  "CF:art192:incI",
  "CF:art192:incII",
  "CF:art192:incIII",
  "CF:art192:incIII:alia",
  "CF:art192:incIII:alib",
  "CF:art192:incIV",
  "CF:art192:incV",
  "CF:art192:incVI",
  "CF:art192:incVII",
  "CF:art192:incVIII",
  "CF:art192:par1",
  "CF:art192:par2",
  "CF:art192:par3",
  "CF:art193:caput",
  "CF:art193:parunico",
  "CF:art194:caput",
  "CF:art194:parunico",
  "CF:art194:parunico:incI",
  "CF:art194:parunico:incII",
  "CF:art194:parunico:incIII",
  "CF:art194:parunico:incIV",
  "CF:art194:parunico:incV",
  "CF:art194:parunico:incVI",
  "CF:art194:parunico:incVII",
  "CF:art195:caput",
  "CF:art195:incI",
  "CF:art195:incI:alia",
  "CF:art195:incI:alib",
  "CF:art195:incI:alic",
  "CF:art195:incII",
  "CF:art195:incIII",
  "CF:art195:incIV",
  "CF:art195:incV",
  "CF:art195:par1",
  "CF:art195:par2",
  "CF:art195:par3",
  "CF:art195:par4",
  "CF:art195:par5",
  "CF:art195:par6",
  "CF:art195:par7",
  "CF:art195:par8",
  "CF:art195:par9",
  "CF:art195:par10",
  "CF:art195:par11",
  "CF:art195:par12",
  "CF:art195:par13",
  "CF:art195:par14",
  "CF:art195:par15",
  "CF:art195:par16",
  "CF:art195:par17",
  "CF:art195:par18",
  "CF:art195:par19",
  "CF:art196:caput",
  "CF:art197:caput",
  "CF:art198:caput",
  "CF:art198:incI",
  "CF:art198:incII",
  "CF:art198:incIII",
  "CF:art198:incIV",
  "CF:art198:par1",
  "CF:art198:par2",
  "CF:art198:par2:incI",
  "CF:art198:par2:incII",
  "CF:art198:par2:incIII",
  "CF:art198:par3",
  "CF:art198:par3:incI",
  "CF:art198:par3:incII",
  "CF:art198:par3:incIII",
  "CF:art198:par3:incIV",
  "CF:art198:par4",
  "CF:art198:par4-A",
  "CF:art198:par4-B",
  "CF:art198:par5",
  "CF:art198:par6",
  "CF:art198:par7",
  "CF:art198:par8",
  "CF:art198:par9",
  "CF:art198:par10",
  "CF:art198:par11",
  "CF:art198:par12",
  "CF:art198:par13",
  "CF:art198:par14",
  "CF:art198:par15",
  "CF:art199:caput",
  "CF:art199:par1",
  "CF:art199:par2",
  "CF:art199:par3",
  "CF:art199:par4",
  "CF:art200:caput",
  "CF:art200:incI",
  "CF:art200:incII",
  "CF:art200:incIII",
  "CF:art200:incIV",
  "CF:art200:incV",
  "CF:art200:incVI",
  "CF:art200:incVII",
  "CF:art200:incVIII",
  "CF:art201:caput",
  "CF:art201:incI",
  "CF:art201:incII",
  "CF:art201:incIII",
  "CF:art201:incIV",
  "CF:art201:incV",
  "CF:art201:par1",
  "CF:art201:par1:incI",
  "CF:art201:par1:incII",
  "CF:art201:par2",
  "CF:art201:par3",
  "CF:art201:par4",
  "CF:art201:par5",
  "CF:art201:par6",
  "CF:art201:par7",
  "CF:art201:par7:incI",
  "CF:art201:par7:incII",
  "CF:art201:par8",
  "CF:art201:par8-A",
  "CF:art201:par9",
  "CF:art201:par9-A",
  "CF:art201:par10",
  "CF:art201:par11",
  "CF:art201:par12",
  "CF:art201:par13",
  "CF:art201:par14",
  "CF:art201:par15",
  "CF:art201:par16",
  "CF:art202:caput",
  "CF:art202:par1",
  "CF:art202:par2",
  "CF:art202:par3",
  "CF:art202:par4",
  "CF:art202:par5",
  "CF:art202:par6",
  "CF:art203:caput",
  "CF:art203:incI",
  "CF:art203:incII",
  "CF:art203:incIII",
  "CF:art203:incIV",
  "CF:art203:incV",
  "CF:art203:incVI",
  "CF:art204:caput",
  "CF:art204:incI",
  "CF:art204:incII",
  "CF:art204:parunico",
  "CF:art204:parunico:incI",
  "CF:art204:parunico:incII",
  "CF:art204:parunico:incIII",
  "CF:art205:caput",
  "CF:art206:caput",
  "CF:art206:incI",
  "CF:art206:incII",
  "CF:art206:incIII",
  "CF:art206:incIV",
  "CF:art206:incV",
  "CF:art206:incVI",
  "CF:art206:incVII",
  "CF:art206:incVIII",
  "CF:art206:incIX",
  "CF:art206:parunico",
  "CF:art207:caput",
  "CF:art207:par1",
  "CF:art207:par2",
  "CF:art208:caput",
  "CF:art208:incI",
  "CF:art208:incII",
  "CF:art208:incIII",
  "CF:art208:incIV",
  "CF:art208:incV",
  "CF:art208:incVI",
  "CF:art208:incVII",
  "CF:art208:par1",
  "CF:art208:par2",
  "CF:art208:par3",
  "CF:art209:caput",
  "CF:art209:incI",
  "CF:art209:incII",
  "CF:art210:caput",
  "CF:art210:par1",
  "CF:art210:par2",
  "CF:art211:caput",
  "CF:art211:par1",
  "CF:art211:par2",
  "CF:art211:par3",
  "CF:art211:par4",
  "CF:art211:par5",
  "CF:art211:par6",
  "CF:art211:par7",
  "CF:art212:caput",
  "CF:art212:par1",
  "CF:art212:par2",
  "CF:art212:par3",
  "CF:art212:par4",
  "CF:art212:par5",
  "CF:art212:par6",
  "CF:art212:par7",
  "CF:art212:par8",
  "CF:art212:par9",
  "CF:art212-A:caput",
  "CF:art212-A:incI",
  "CF:art212-A:incII",
  "CF:art212-A:incII:alia",
  "CF:art212-A:incII:alib",
  "CF:art212-A:incII:alic",
  "CF:art212-A:incIII",
  "CF:art212-A:incIV",
  "CF:art212-A:incV",
  "CF:art212-A:incV:alia",
  "CF:art212-A:incV:alib",
  "CF:art212-A:incV:alic",
  "CF:art212-A:incVI",
  "CF:art212-A:incVII",
  "CF:art212-A:incVIII",
  "CF:art212-A:incIX",
  "CF:art212-A:incX",
  "CF:art212-A:incX:alia",
  "CF:art212-A:incX:alib",
  "CF:art212-A:incX:alic",
  "CF:art212-A:incX:alid",
  "CF:art212-A:incX:alie",
  "CF:art212-A:incXI",
  "CF:art212-A:incXII",
  "CF:art212-A:incXIII",
  "CF:art212-A:incXIV",
  "CF:art212-A:incXV",
  "CF:art212-A:par1",
  "CF:art212-A:par1:incI",
  "CF:art212-A:par1:incII",
  "CF:art212-A:par1:incIII",
  "CF:art212-A:par2",
  "CF:art212-A:par3",
  "CF:art213:caput",
  "CF:art213:incI",
  "CF:art213:incII",
  "CF:art213:par1",
  "CF:art213:par2",
  "CF:art214:caput",
  "CF:art214:incI",
  "CF:art214:incII",
  "CF:art214:incIII",
  "CF:art214:incIV",
  "CF:art214:incV",
  "CF:art214:incVI",
  "CF:art215:caput",
  "CF:art215:par1",
  "CF:art215:par2",
  "CF:art215:par3",
  "CF:art215:par3:incI",
  "CF:art215:par3:incII",
  "CF:art215:par3:incIII",
  "CF:art215:par3:incIV",
  "CF:art215:par3:incV",
  "CF:art216:caput",
  "CF:art216:incI",
  "CF:art216:incII",
  "CF:art216:incIII",
  "CF:art216:incIV",
  "CF:art216:incV",
  "CF:art216:par1",
  "CF:art216:par2",
  "CF:art216:par3",
  "CF:art216:par4",
  "CF:art216:par5",
  "CF:art216:par6",
  "CF:art216:par6:incI",
  "CF:art216:par6:incII",
  "CF:art216:par6:incIII",
  "CF:art216-A:caput",
  "CF:art216-A:par1",
  "CF:art216-A:par1:incI",
  "CF:art216-A:par1:incII",
  "CF:art216-A:par1:incIII",
  "CF:art216-A:par1:incIV",
  "CF:art216-A:par1:incV",
  "CF:art216-A:par1:incVI",
  "CF:art216-A:par1:incVII",
  "CF:art216-A:par1:incVIII",
  "CF:art216-A:par1:incIX",
  "CF:art216-A:par1:incX",
  "CF:art216-A:par1:incXI",
  "CF:art216-A:par1:incXII",
  "CF:art216-A:par2",
  "CF:art216-A:par2:incI",
  "CF:art216-A:par2:incII",
  "CF:art216-A:par2:incIII",
  "CF:art216-A:par2:incIV",
  "CF:art216-A:par2:incV",
  "CF:art216-A:par2:incVI",
  "CF:art216-A:par2:incVII",
  "CF:art216-A:par2:incVIII",
  "CF:art216-A:par2:incIX",
  "CF:art216-A:par3",
  "CF:art216-A:par4",
  "CF:art217:caput",
  "CF:art217:incI",
  "CF:art217:incII",
  "CF:art217:incIII",
  "CF:art217:incIV",
  "CF:art217:par1",
  "CF:art217:par2",
  "CF:art217:par3",
  "CF:art218:caput",
  "CF:art218:par1",
  "CF:art218:par2",
  "CF:art218:par3",
  "CF:art218:par4",
  "CF:art218:par5",
  "CF:art218:par6",
  "CF:art218:par7",
  "CF:art219:caput",
  "CF:art219:parunico",
  "CF:art219-A:caput",
  "CF:art219-B:caput",
  "CF:art219-B:par1",
  "CF:art219-B:par2",
  "CF:art220:caput",
  "CF:art220:par1",
  "CF:art220:par2",
  "CF:art220:par3",
  "CF:art220:par3:incI",
  "CF:art220:par3:incII",
  "CF:art220:par4",
  "CF:art220:par5",
  "CF:art220:par6",
  "CF:art221:caput",
  "CF:art221:incI",
  "CF:art221:incII",
  "CF:art221:incIII",
  "CF:art221:incIV",
  "CF:art222:caput",
  "CF:art222:par1",
  "CF:art222:par2",
  "CF:art222:par3",
  "CF:art222:par4",
  "CF:art222:par5",
  "CF:art223:caput",
  "CF:art223:par1",
  "CF:art223:par2",
  "CF:art223:par3",
  "CF:art223:par4",
  "CF:art223:par5",
  "CF:art224:caput",
  "CF:art225:caput",
  "CF:art225:par1",
  "CF:art225:par1:incI",
  "CF:art225:par1:incII",
  "CF:art225:par1:incIII",
  "CF:art225:par1:incIV",
  "CF:art225:par1:incV",
  "CF:art225:par1:incVI",
  "CF:art225:par1:incVII",
  "CF:art225:par1:incVIII",
  "CF:art225:par2",
  "CF:art225:par3",
  "CF:art225:par4",
  "CF:art225:par5",
  "CF:art225:par6",
  "CF:art225:par7",
  "CF:art226:caput",
  "CF:art226:par1",
  "CF:art226:par2",
  "CF:art226:par3",
  "CF:art226:par4",
  "CF:art226:par5",
  "CF:art226:par6",
  "CF:art226:par7",
  "CF:art226:par8",
  "CF:art227:caput",
  "CF:art227:par1",
  "CF:art227:par1:incI",
  "CF:art227:par1:incII",
  "CF:art227:par2",
  "CF:art227:par3",
  "CF:art227:par3:incI",
  "CF:art227:par3:incII",
  "CF:art227:par3:incIII",
  "CF:art227:par3:incIV",
  "CF:art227:par3:incV",
  "CF:art227:par3:incVI",
  "CF:art227:par3:incVII",
  "CF:art227:par4",
  "CF:art227:par5",
  "CF:art227:par6",
  "CF:art227:par7",
  "CF:art227:par8",
  "CF:art227:par8:incI",
  "CF:art227:par8:incII",
  "CF:art228:caput",
  "CF:art229:caput",
  "CF:art230:caput",
  "CF:art230:par1",
  "CF:art230:par2",
  "CF:art231:caput",
  "CF:art231:par1",
  "CF:art231:par2",
  "CF:art231:par3",
  "CF:art231:par4",
  "CF:art231:par5",
  "CF:art231:par6",
  "CF:art231:par7",
  "CF:art232:caput",
  "CF:art233:caput",
  "CF:art233:par1",
  "CF:art233:par2",
  "CF:art233:par3",
  "CF:art234:caput",
  "CF:art235:caput",
  "CF:art235:incI",
  "CF:art235:incII",
  "CF:art235:incIII",
  "CF:art235:incIV",
  "CF:art235:incV",
  "CF:art235:incV:alia",
  "CF:art235:incV:alib",
  "CF:art235:incVI",
  "CF:art235:incVII",
  "CF:art235:incVIII",
  "CF:art235:incIX",
  "CF:art235:incIX:alia",
  "CF:art235:incIX:alib",
  "CF:art235:incX",
  "CF:art235:incXI",
  "CF:art236:caput",
  "CF:art236:par1",
  "CF:art236:par2",
  "CF:art236:par3",
  "CF:art237:caput",
  "CF:art238:caput",
  "CF:art239:caput",
  "CF:art239:par1",
  "CF:art239:par2",
  "CF:art239:par3",
  "CF:art239:par3-A",
  "CF:art239:par4",
  "CF:art239:par5",
  "CF:art240:caput",
  "CF:art241:caput",
  "CF:art242:caput",
  "CF:art242:par1",
  "CF:art242:par2",
  "CF:art243:caput",
  "CF:art243:parunico",
  "CF:art244:caput",
  "CF:art245:caput",
  "CF:art246:caput",
  "CF:art247:caput",
  "CF:art247:parunico",
  "CF:art248:caput",
  "CF:art249:caput",
  "CF:art250:caput",
  "ADCT:art1:caput",
  "ADCT:art2:caput",
  "ADCT:art2:par1",
  "ADCT:art2:par2",
  "ADCT:art3:caput",
  "ADCT:art4:caput",
  "ADCT:art4:par1",
  "ADCT:art4:par2",
  "ADCT:art4:par3",
  "ADCT:art4:par4",
  "ADCT:art5:caput",
  "ADCT:art5:par1",
  "ADCT:art5:par2",
  "ADCT:art5:par3",
  "ADCT:art5:par4",
  "ADCT:art5:par5",
  "ADCT:art6:caput",
  "ADCT:art6:par1",
  "ADCT:art6:par2",
  "ADCT:art7:caput",
  "ADCT:art8:caput",
  "ADCT:art8:par1",
  "ADCT:art8:par2",
  "ADCT:art8:par3",
  "ADCT:art8:par4",
  "ADCT:art8:par5",
  "ADCT:art9:caput",
  "ADCT:art9:parunico",
  "ADCT:art10:caput",
  "ADCT:art10:incI",
  "ADCT:art10:incII",
  "ADCT:art10:incII:alia",
  "ADCT:art10:incII:alib",
  "ADCT:art10:par1",
  "ADCT:art10:par2",
  "ADCT:art10:par3",
  "ADCT:art11:caput",
  "ADCT:art11:parunico",
  "ADCT:art12:caput",
  "ADCT:art12:par1",
  "ADCT:art12:par2",
  "ADCT:art12:par3",
  "ADCT:art12:par4",
  "ADCT:art12:par5",
  "ADCT:art13:caput",
  "ADCT:art13:par1",
  "ADCT:art13:par2",
  "ADCT:art13:par3",
  "ADCT:art13:par3:incI",
  "ADCT:art13:par3:incII",
  "ADCT:art13:par3:incIII",
  "ADCT:art13:par3:incIV",
  "ADCT:art13:par4",
  "ADCT:art13:par5",
  "ADCT:art13:par6",
  "ADCT:art13:par7",
  "ADCT:art14:caput",
  "ADCT:art14:par1",
  "ADCT:art14:par2",
  "ADCT:art14:par3",
  "ADCT:art14:par4",
  "ADCT:art15:caput",
  "ADCT:art16:caput",
  "ADCT:art16:par1",
  "ADCT:art16:par2",
  "ADCT:art16:par3",
  "ADCT:art17:caput",
  "ADCT:art17:par1",
  "ADCT:art17:par2",
  "ADCT:art18:caput",
  "ADCT:art18-A:caput",
  "ADCT:art19:caput",
  "ADCT:art19:par1",
  "ADCT:art19:par2",
  "ADCT:art19:par3",
  "ADCT:art20:caput",
  "ADCT:art21:caput",
  "ADCT:art21:parunico",
  "ADCT:art22:caput",
  "ADCT:art23:caput",
  "ADCT:art23:parunico",
  "ADCT:art24:caput",
  "ADCT:art25:caput",
  "ADCT:art25:incI",
  "ADCT:art25:incII",
  "ADCT:art25:par1",
  "ADCT:art25:par1:incI",
  "ADCT:art25:par1:incII",
  "ADCT:art25:par1:incIII",
  "ADCT:art25:par2",
  "ADCT:art26:caput",
  "ADCT:art26:par1",
  "ADCT:art26:par2",
  "ADCT:art27:caput",
  "ADCT:art27:par1",
  "ADCT:art27:par2",
  "ADCT:art27:par2:incI",
  "ADCT:art27:par2:incII",
  "ADCT:art27:par3",
  "ADCT:art27:par4",
  "ADCT:art27:par5",
  "ADCT:art27:par6",
  "ADCT:art27:par7",
  "ADCT:art27:par8",
  "ADCT:art27:par9",
  "ADCT:art27:par10",
  "ADCT:art27:par11",
  "ADCT:art28:caput",
  "ADCT:art28:parunico",
  "ADCT:art29:caput",
  "ADCT:art29:par1",
  "ADCT:art29:par2",
  "ADCT:art29:par3",
  "ADCT:art29:par4",
  "ADCT:art29:par5",
  "ADCT:art30:caput",
  "ADCT:art31:caput",
  "ADCT:art32:caput",
  "ADCT:art33:caput",
  "ADCT:art33:parunico",
  "ADCT:art34:caput",
  "ADCT:art34:par1",
  "ADCT:art34:par2",
  "ADCT:art34:par2:incI",
  "ADCT:art34:par2:incII",
  "ADCT:art34:par2:incIII",
  "ADCT:art34:par3",
  "ADCT:art34:par4",
  "ADCT:art34:par5",
  "ADCT:art34:par6",
  "ADCT:art34:par7",
  "ADCT:art34:par8",
  "ADCT:art34:par9",
  "ADCT:art34:par10",
  "ADCT:art34:par10:incI",
  "ADCT:art34:par10:incII",
  "ADCT:art34:par10:incIII",
  "ADCT:art34:par11",
  "ADCT:art34:par12",
  "ADCT:art35:caput",
  "ADCT:art35:par1",
  "ADCT:art35:par1:incI",
  "ADCT:art35:par1:incII",
  "ADCT:art35:par1:incIII",
  "ADCT:art35:par1:incIV",
  "ADCT:art35:par1:incV",
  "ADCT:art35:par2",
  "ADCT:art35:par2:incI",
  "ADCT:art35:par2:incII",
  "ADCT:art35:par2:incIII",
  "ADCT:art36:caput",
  "ADCT:art37:caput",
  "ADCT:art38:caput",
  "ADCT:art38:par1",
  "ADCT:art38:par2",
  "ADCT:art38:par2:incI",
  "ADCT:art38:par2:incII",
  "ADCT:art38:par2:incIII",
  "ADCT:art39:caput",
  "ADCT:art39:parunico",
  "ADCT:art40:caput",
  "ADCT:art40:parunico",
  "ADCT:art41:caput",
  "ADCT:art41:par1",
  "ADCT:art41:par2",
  "ADCT:art41:par3",
  "ADCT:art42:caput",
  "ADCT:art42:incI",
  "ADCT:art42:incII",
  "ADCT:art42:parunico",
  "ADCT:art43:caput",
  "ADCT:art44:caput",
  "ADCT:art44:par1",
  "ADCT:art44:par2",
  "ADCT:art44:par3",
  "ADCT:art45:caput",
  "ADCT:art45:parunico",
  "ADCT:art46:caput",
  "ADCT:art46:parunico",
  "ADCT:art46:parunico:incI",
  "ADCT:art46:parunico:incII",
  "ADCT:art46:parunico:incIII",
  "ADCT:art46:parunico:incIV",
  "ADCT:art47:caput",
  "ADCT:art47:incI",
  "ADCT:art47:incII",
  "ADCT:art47:par1",
  "ADCT:art47:par2",
  "ADCT:art47:par3",
  "ADCT:art47:par3:incI",
  "ADCT:art47:par3:incII",
  "ADCT:art47:par3:incIII",
  "ADCT:art47:par3:incIV",
  "ADCT:art47:par3:incV",
  "ADCT:art47:par4",
  "ADCT:art47:par5",
  "ADCT:art47:par6",
  "ADCT:art47:par7",
  "ADCT:art48:caput",
  "ADCT:art49:caput",
  "ADCT:art49:par1",
  "ADCT:art49:par2",
  "ADCT:art49:par3",
  "ADCT:art49:par4",
  "ADCT:art50:caput",
  "ADCT:art51:caput",
  "ADCT:art51:par1",
  "ADCT:art51:par2",
  "ADCT:art51:par3",
  "ADCT:art52:caput",
  "ADCT:art52:incI",
  "ADCT:art52:incII",
  "ADCT:art52:parunico",
  "ADCT:art53:caput",
  "ADCT:art53:incI",
  "ADCT:art53:incII",
  "ADCT:art53:incIII",
  "ADCT:art53:incIV",
  "ADCT:art53:incV",
  "ADCT:art53:incVI",
  "ADCT:art53:parunico",
  "ADCT:art54:caput",
  "ADCT:art54:par1",
  "ADCT:art54:par2",
  "ADCT:art54:par3",
  "ADCT:art54-A:caput",
  "ADCT:art55:caput",
  "ADCT:art56:caput",
  "ADCT:art57:caput",
  "ADCT:art57:par1",
  "ADCT:art57:par2",
  "ADCT:art57:par3",
  "ADCT:art57:par4",
  "ADCT:art58:caput",
  "ADCT:art58:parunico",
  "ADCT:art59:caput",
  "ADCT:art59:parunico",
  "ADCT:art60:caput",
  "ADCT:art60:incI",
  "ADCT:art60:incII",
  "ADCT:art60:incIII",
  "ADCT:art60:incIV",
  "ADCT:art60:incV",
  "ADCT:art60:incVI",
  "ADCT:art60:par1",
  "ADCT:art60:par1:incI",
  "ADCT:art60:par1:incII",
  "ADCT:art60:par1:incIII",
  "ADCT:art60:par1:incIV",
  "ADCT:art60:par1:incV",
  "ADCT:art60:par1:incVI",
  "ADCT:art60:par2",
  "ADCT:art60:par2:incI",
  "ADCT:art60:par2:incII",
  "ADCT:art60:par2:incIII",
  "ADCT:art60:par2:incIV",
  "ADCT:art60-A:caput",
  "ADCT:art61:caput",
  "ADCT:art62:caput",
  "ADCT:art63:caput",
  "ADCT:art63:parunico",
  "ADCT:art64:caput",
  "ADCT:art65:caput",
  "ADCT:art66:caput",
  "ADCT:art67:caput",
  "ADCT:art68:caput",
  "ADCT:art69:caput",
  "ADCT:art70:caput",
  "ADCT:art71:caput",
  "ADCT:art71:par1",
  "ADCT:art71:par2",
  "ADCT:art71:par3",
  "ADCT:art72:caput",
  "ADCT:art72:incI",
  "ADCT:art72:incII",
  "ADCT:art72:incIII",
  "ADCT:art72:incIV",
  "ADCT:art72:incV",
  "ADCT:art72:incVI",
  "ADCT:art72:par1",
  "ADCT:art72:par2",
  "ADCT:art72:par3",
  "ADCT:art72:par4",
  "ADCT:art72:par5",
  "ADCT:art73:caput",
  "ADCT:art74:caput",
  "ADCT:art74:par1",
  "ADCT:art74:par2",
  "ADCT:art74:par3",
  "ADCT:art74:par4",
  "ADCT:art75:caput",
  "ADCT:art75:par1",
  "ADCT:art75:par2",
  "ADCT:art75:par3",
  "ADCT:art76:caput",
  "ADCT:art76:par1",
  "ADCT:art76:par2",
  "ADCT:art76:par3",
  "ADCT:art76:par4",
  "ADCT:art76:par5",
  "ADCT:art76:par6",
  "ADCT:art76-A:caput",
  "ADCT:art76-A:parunico",
  "ADCT:art76-A:parunico:incI",
  "ADCT:art76-A:parunico:incII",
  "ADCT:art76-A:parunico:incIII",
  "ADCT:art76-A:parunico:incIV",
  "ADCT:art76-A:parunico:incV",
  "ADCT:art76-B:caput",
  "ADCT:art76-B:incI",
  "ADCT:art76-B:incII",
  "ADCT:art76-B:par1",
  "ADCT:art76-B:par1:incI",
  "ADCT:art76-B:par1:incII",
  "ADCT:art76-B:par1:incIII",
  "ADCT:art76-B:par1:incIV",
  "ADCT:art76-B:par2",
  "ADCT:art77:caput",
  "ADCT:art77:incI",
  "ADCT:art77:incI:alia",
  "ADCT:art77:incI:alib",
  "ADCT:art77:incII",
  "ADCT:art77:incIII",
  "ADCT:art77:par1",
  "ADCT:art77:par2",
  "ADCT:art77:par3",
  "ADCT:art77:par4",
  "ADCT:art78:caput",
  "ADCT:art78:par1",
  "ADCT:art78:par2",
  "ADCT:art78:par3",
  "ADCT:art78:par4",
  "ADCT:art79:caput",
  "ADCT:art79:parunico",
  "ADCT:art80:caput",
  "ADCT:art80:incI",
  "ADCT:art80:incII",
  "ADCT:art80:incIII",
  "ADCT:art80:incIV",
  "ADCT:art80:incV",
  "ADCT:art80:incVI",
  "ADCT:art80:par1",
  "ADCT:art80:par2",
  "ADCT:art81:caput",
  "ADCT:art81:par1",
  "ADCT:art81:par2",
  "ADCT:art81:par3",
  "ADCT:art82:caput",
  "ADCT:art82:par1",
  "ADCT:art82:par2",
  "ADCT:art83:caput",
  "ADCT:art84:caput",
  "ADCT:art84:par1",
  "ADCT:art84:par2",
  "ADCT:art84:par2:incI",
  "ADCT:art84:par2:incII",
  "ADCT:art84:par2:incIII",
  "ADCT:art84:par3",
  "ADCT:art84:par3:incI",
  "ADCT:art84:par3:incII",
  "ADCT:art85:caput",
  "ADCT:art85:incI",
  "ADCT:art85:incI:alia",
  "ADCT:art85:incI:alib",
  "ADCT:art85:incI:alic",
  "ADCT:art85:incII",
  "ADCT:art85:incII:alia",
  "ADCT:art85:incII:alib",
  "ADCT:art85:incIII",
  "ADCT:art85:par1",
  "ADCT:art85:par2",
  "ADCT:art85:par3",
  "ADCT:art86:caput",
  "ADCT:art86:incI",
  "ADCT:art86:incII",
  "ADCT:art86:incIII",
  "ADCT:art86:par1",
  "ADCT:art86:par2",
  "ADCT:art86:par3",
  "ADCT:art87:caput",
  "ADCT:art87:incI",
  "ADCT:art87:incII",
  "ADCT:art87:parunico",
  "ADCT:art88:caput",
  "ADCT:art88:incI",
  "ADCT:art88:incII",
  "ADCT:art89:caput",
  "ADCT:art89:par1",
  "ADCT:art89:par2",
  "ADCT:art90:caput",
  "ADCT:art90:par1",
  "ADCT:art90:par2",
  "ADCT:art91:caput",
  "ADCT:art91:par1",
  "ADCT:art91:par2",
  "ADCT:art91:par3",
  "ADCT:art91:par4",
  "ADCT:art92:caput",
  "ADCT:art92-A:caput",
  "ADCT:art92-B:caput",
  "ADCT:art92-B:par1",
  "ADCT:art92-B:par2",
  "ADCT:art92-B:par3",
  "ADCT:art92-B:par3:incI",
  "ADCT:art92-B:par3:incII",
  "ADCT:art92-B:par4",
  "ADCT:art92-B:par5",
  "ADCT:art92-B:par6",
  "ADCT:art92-B:par7",
  "ADCT:art93:caput",
  "ADCT:art94:caput",
  "ADCT:art95:caput",
  "ADCT:art96:caput",
  "ADCT:art97:caput",
  "ADCT:art97:par1",
  "ADCT:art97:par1:incI",
  "ADCT:art97:par1:incII",
  "ADCT:art97:par2",
  "ADCT:art97:par2:incI",
  "ADCT:art97:par2:incI:alia",
  "ADCT:art97:par2:incI:alib",
  "ADCT:art97:par2:incII",
  "ADCT:art97:par2:incII:alia",
  "ADCT:art97:par2:incII:alib",
  "ADCT:art97:par3",
  "ADCT:art97:par3:incI",
  "ADCT:art97:par3:incII",
  "ADCT:art97:par4",
  "ADCT:art97:par5",
  "ADCT:art97:par6",
  "ADCT:art97:par7",
  "ADCT:art97:par8",
  "ADCT:art97:par8:incI",
  "ADCT:art97:par8:incII",
  "ADCT:art97:par8:incIII",
  "ADCT:art97:par9",
  "ADCT:art97:par9:incI",
  "ADCT:art97:par9:incII",
  "ADCT:art97:par9:incIII",
  "ADCT:art97:par9:incIV",
  "ADCT:art97:par9:incV",
  "ADCT:art97:par9:incVI",
  "ADCT:art97:par9:incVII",
  "ADCT:art97:par9:incVIII",
  "ADCT:art97:par9:incIX",
  "ADCT:art97:par10",
  "ADCT:art97:par10:incI",
  "ADCT:art97:par10:incII",
  "ADCT:art97:par10:incIII",
  "ADCT:art97:par10:incIV",
  "ADCT:art97:par10:incIV:alia",
  "ADCT:art97:par10:incIV:alib",
  "ADCT:art97:par10:incV",
  "ADCT:art97:par11",
  "ADCT:art97:par12",
  "ADCT:art97:par12:incI",
  "ADCT:art97:par12:incII",
  "ADCT:art97:par13",
  "ADCT:art97:par14",
  "ADCT:art97:par15",
  "ADCT:art97:par16",
  "ADCT:art97:par16-A",
  "ADCT:art97:par17",
  "ADCT:art97:par18",
  "ADCT:art98:caput",
  "ADCT:art98:par1",
  "ADCT:art98:par2",
  "ADCT:art99:caput",
  "ADCT:art99:incI",
  "ADCT:art99:incII",
  "ADCT:art99:incIII",
  "ADCT:art99:incIV",
  "ADCT:art99:incV",
  "ADCT:art100:caput",
  "ADCT:art101:caput",
  "ADCT:art101:par1",
  "ADCT:art101:par1:incI",
  "ADCT:art101:par1:incII",
  "ADCT:art101:par2",
  "ADCT:art101:par2:incI",
  "ADCT:art101:par2:incII",
  "ADCT:art101:par2:incII:alia",
  "ADCT:art101:par2:incII:alib",
  "ADCT:art101:par2:incIII",
  "ADCT:art101:par2:incIV",
  "ADCT:art101:par3",
  "ADCT:art101:par4",
  "ADCT:art101:par4:incI",
  "ADCT:art101:par4:incII",
  "ADCT:art101:par4:incIII",
  "ADCT:art101:par4:incIV",
  "ADCT:art101:par5",
  "ADCT:art101:par6",
  "ADCT:art102:caput",
  "ADCT:art102:par1",
  "ADCT:art102:par2",
  "ADCT:art103:caput",
  "ADCT:art103:parunico",
  "ADCT:art104:caput",
  "ADCT:art104:incI",
  "ADCT:art104:incII",
  "ADCT:art104:incIII",
  "ADCT:art104:incIV",
  "ADCT:art104:parunico",
  "ADCT:art105:caput",
  "ADCT:art105:par1",
  "ADCT:art105:par2",
  "ADCT:art105:par3",
  "ADCT:art106:caput",
  "ADCT:art107:caput",
  "ADCT:art107-A:caput",
  "ADCT:art107-A:incI",
  "ADCT:art107-A:incII",
  "ADCT:art107-A:incIII",
  "ADCT:art107-A:par1",
  "ADCT:art107-A:par2",
  "ADCT:art107-A:par3",
  "ADCT:art107-A:par4",
  "ADCT:art107-A:par5",
  "ADCT:art107-A:par6",
  "ADCT:art107-A:par7",
  "ADCT:art107-A:par8",
  "ADCT:art107-A:par8:incI",
  "ADCT:art107-A:par8:incII",
  "ADCT:art107-A:par8:incIII",
  "ADCT:art107-A:par8:incIV",
  "ADCT:art107-A:par8:incV",
  "ADCT:art108:caput",
  "ADCT:art108:parunico",
  "ADCT:art109:caput",
  "ADCT:art110:caput",
  "ADCT:art111:caput",
  "ADCT:art111-A:caput",
  "ADCT:art112:caput",
  "ADCT:art113:caput",
  "ADCT:art114:caput",
  "ADCT:art115:caput",
  "ADCT:art115:incI",
  "ADCT:art115:incII",
  "ADCT:art115:incIII",
  "ADCT:art115:incIV",
  "ADCT:art115:par1",
  "ADCT:art115:par2",
  "ADCT:art115:par3",
  "ADCT:art116:caput",
  "ADCT:art116:par1",
  "ADCT:art116:par2",
  "ADCT:art116:par3",
  "ADCT:art116:par3:incI",
  "ADCT:art116:par3:incII",
  "ADCT:art116:par3:incIII",
  "ADCT:art116:par3:incIV",
  "ADCT:art116:par3:incV",
  "ADCT:art116:par4",
  "ADCT:art116:par5",
  "ADCT:art116:par6",
  "ADCT:art116:par7",
  "ADCT:art116:par8",
  "ADCT:art116:par9",
  "ADCT:art116:par10",
  "ADCT:art116:par11",
  "ADCT:art116:par12",
  "ADCT:art116:par12:incI",
  "ADCT:art116:par12:incII",
  "ADCT:art116:par12:incIII",
  "ADCT:art116:par12:incIV",
  "ADCT:art116:par12:incV",
  "ADCT:art116:par12:incVI",
  "ADCT:art116:par12:incVI:alia",
  "ADCT:art116:par12:incVI:alib",
  "ADCT:art116:par12:incVI:alic",
  "ADCT:art116:par12:incVI:alid",
  "ADCT:art116:par12:incVI:alie",
  "ADCT:art116:par12:incVI:alif",
  "ADCT:art116:par12:incVI:alig",
  "ADCT:art116:par12:incVII",
  "ADCT:art116:par12:incVIII",
  "ADCT:art116-A:caput",
  "ADCT:art116-A:parunico",
  "ADCT:art117:caput",
  "ADCT:art117:incI",
  "ADCT:art117:incII",
  "ADCT:art117:incIII",
  "ADCT:art118:caput",
  "ADCT:art119:caput",
  "ADCT:art119:parunico",
  "ADCT:art120:caput",
  "ADCT:art120:parunico",
  "ADCT:art120:parunico:incI",
  "ADCT:art120:parunico:incI:alia",
  "ADCT:art120:parunico:incI:alib",
  "ADCT:art120:parunico:incI:alic",
  "ADCT:art120:parunico:incII",
  "ADCT:art120:parunico:incIII",
  "ADCT:art120:parunico:incIII:alia",
  "ADCT:art120:parunico:incIII:alib",
  "ADCT:art121:caput",
  "ADCT:art121:parunico",
  "ADCT:art122:caput",
  "ADCT:art123:caput",
  "ADCT:art124:caput",
  "ADCT:art124:parunico",
  "ADCT:art125:caput",
  "ADCT:art125:par1",
  "ADCT:art125:par2",
  "ADCT:art125:par3",
  "ADCT:art125:par3:incI",
  "ADCT:art125:par3:incII",
  "ADCT:art125:par4",
  "ADCT:art126:caput",
  "ADCT:art126:incI",
  "ADCT:art126:incI:alia",
  "ADCT:art126:incI:alib",
  "ADCT:art126:incII",
  "ADCT:art126:incIII",
  "ADCT:art126:incIII:alia",
  "ADCT:art126:incIII:alib",
  "ADCT:art127:caput",
  "ADCT:art127:parunico",
  "ADCT:art128:caput",
  "ADCT:art128:incI",
  "ADCT:art128:incII",
  "ADCT:art128:incIII",
  "ADCT:art128:incIV",
  "ADCT:art128:par1",
  "ADCT:art128:par2",
  "ADCT:art128:par3",
  "ADCT:art129:caput",
  "ADCT:art130:caput",
  "ADCT:art130:incI",
  "ADCT:art130:incI:alia",
  "ADCT:art130:incI:alib",
  "ADCT:art130:incI:alic",
  "ADCT:art130:incII",
  "ADCT:art130:incII:alia",
  "ADCT:art130:incII:alib",
  "ADCT:art130:incIII",
  "ADCT:art130:par1",
  "ADCT:art130:par2",
  "ADCT:art130:par3",
  "ADCT:art130:par3:incI",
  "ADCT:art130:par3:incII",
  "ADCT:art130:par3:incIII",
  "ADCT:art130:par3:incIV",
  "ADCT:art130:par3:incV",
  "ADCT:art130:par3:incV:alia",
  "ADCT:art130:par3:incV:alib",
  "ADCT:art130:par3:incV:alic",
  "ADCT:art130:par3:incV:alid",
  "ADCT:art130:par3:incV:alie",
  "ADCT:art130:par4",
  "ADCT:art130:par5",
  "ADCT:art130:par6",
  "ADCT:art130:par6:incI",
  "ADCT:art130:par6:incII",
  "ADCT:art130:par7",
  "ADCT:art130:par8",
  "ADCT:art130:par9",
  "ADCT:art130:par10",
  "ADCT:art131:caput",
  "ADCT:art131:par1",
  "ADCT:art131:par1:incI",
  "ADCT:art131:par1:incII",
  "ADCT:art131:par1:incIII",
  "ADCT:art131:par2",
  "ADCT:art131:par2:incI",
  "ADCT:art131:par2:incI:alia",
  "ADCT:art131:par2:incI:alib",
  "ADCT:art131:par2:incII",
  "ADCT:art131:par2:incII:alia",
  "ADCT:art131:par2:incII:alib",
  "ADCT:art131:par2:incIII",
  "ADCT:art131:par2:incIII:alia",
  "ADCT:art131:par2:incIII:alib",
  "ADCT:art131:par3",
  "ADCT:art131:par4",
  "ADCT:art131:par5",
  "ADCT:art131:par5:incI",
  "ADCT:art131:par5:incI:alia",
  "ADCT:art131:par5:incI:alib",
  "ADCT:art131:par5:incI:alic",
  "ADCT:art131:par5:incII",
  "ADCT:art131:par5:incIII",
  "ADCT:art131:par6",
  "ADCT:art132:caput",
  "ADCT:art132:incI",
  "ADCT:art132:incII",
  "ADCT:art132:par1",
  "ADCT:art132:par1:incI",
  "ADCT:art132:par1:incII",
  "ADCT:art132:par2",
  "ADCT:art132:par3",
  "ADCT:art133:caput",
  "ADCT:art134:caput",
  "ADCT:art134:par1",
  "ADCT:art134:par1:incI",
  "ADCT:art134:par1:incII",
  "ADCT:art134:par2",
  "ADCT:art134:par3",
  "ADCT:art134:par3:incI",
  "ADCT:art134:par3:incII",
  "ADCT:art134:par4",
  "ADCT:art134:par5",
  "ADCT:art134:par6",
  "ADCT:art134:par6:incI",
  "ADCT:art134:par6:incII",
  "ADCT:art134:par6:incIII",
  "ADCT:art135:caput",
  "ADCT:art136:caput",
  "ADCT:art136:incI",
  "ADCT:art136:incII",
  "ADCT:art136:incIII",
  "ADCT:art136:incIV",
  "ADCT:art136:parunico",
  "ADCT:art137:caput",
  "ADCT:art138:caput",
  "ADCT:art139:caput",
  "ADCT:art139:incI",
  "ADCT:art139:incII",
  "ADCT:art139:incIII",
  "ADCT:art140:caput",
  "ADCT:art140:par1",
  "ADCT:art140:par2"
]

/-- Bit i = 1 sse o dispositivo i está vigente. -/
def mascaraVigente : Nat := 3662562102850841659228086496617557935885860105695947430645861843786351339203848655866620408321042731858196301180148332534211086522798242342015973401328211012087812931800098869317974701888428133980918350624171328855007512038551472520950336536479783763797708845820084703091916942425687897853724913166854660735122887688213894865935133006692803906728291730119915328966295588641246478812835162578987529245025548678609724601683252111608502248061905325603085068625638131822175352030849146284447224184013327351591061611892852513241089070878901606760478153994687094390629585959583802502382469048132794571728168277982537517483643957119689417008191514178872710536129280404159549380050354647665749747682334384245015843068468295654747488102154840738256381172839604647206295132356595555881887934896234595233697368340738981959392368897640664293148224303028421082687844075831335992965126069481180001234684568843233075364784541713436987252697685144527019079271495698767957202549644892154697097209185827470057998658653666393741642493506175847460071280989962239

/-- Remissão interna: dispositivo de origem e alvo (none = rótulo citado inexistente na árvore). -/
structure Remissao where
  origem : Nat
  alvo : Option Nat
  citado : String
deriving Repr

/-- 1014 remissões (ok). -/
def remissoesValidas : List Remissao := [
    ⟨94, some 978, "CF:art84:incXIX"⟩  -- CF:art5:incXLVII:alia
  , ⟨141, some 141, "CF:art5:par3"⟩  -- CF:art5:par3
  , ⟨182, some 149, "CF:art7:incIV"⟩  -- CF:art7:par1
  , ⟨182, some 151, "CF:art7:incVI"⟩  -- CF:art7:par1
  , ⟨182, some 152, "CF:art7:incVII"⟩  -- CF:art7:par1
  , ⟨182, some 153, "CF:art7:incVIII"⟩  -- CF:art7:par1
  , ⟨182, some 155, "CF:art7:incX"⟩  -- CF:art7:par1
  , ⟨182, some 158, "CF:art7:incXIII"⟩  -- CF:art7:par1
  , ⟨182, some 160, "CF:art7:incXV"⟩  -- CF:art7:par1
  , ⟨182, some 161, "CF:art7:incXVI"⟩  -- CF:art7:par1
  , ⟨182, some 162, "CF:art7:incXVII"⟩  -- CF:art7:par1
  , ⟨182, some 163, "CF:art7:incXVIII"⟩  -- CF:art7:par1
  , ⟨182, some 164, "CF:art7:incXIX"⟩  -- CF:art7:par1
  , ⟨182, some 166, "CF:art7:incXXI"⟩  -- CF:art7:par1
  , ⟨182, some 167, "CF:art7:incXXII"⟩  -- CF:art7:par1
  , ⟨182, some 169, "CF:art7:incXXIV"⟩  -- CF:art7:par1
  , ⟨182, some 171, "CF:art7:incXXVI"⟩  -- CF:art7:par1
  , ⟨182, some 177, "CF:art7:incXXX"⟩  -- CF:art7:par1
  , ⟨182, some 178, "CF:art7:incXXXI"⟩  -- CF:art7:par1
  , ⟨182, some 180, "CF:art7:incXXXIII"⟩  -- CF:art7:par1
  , ⟨182, some 146, "CF:art7:incI"⟩  -- CF:art7:par1
  , ⟨182, some 147, "CF:art7:incII"⟩  -- CF:art7:par1
  , ⟨182, some 148, "CF:art7:incIII"⟩  -- CF:art7:par1
  , ⟨182, some 154, "CF:art7:incIX"⟩  -- CF:art7:par1
  , ⟨182, some 157, "CF:art7:incXII"⟩  -- CF:art7:par1
  , ⟨182, some 170, "CF:art7:incXXV"⟩  -- CF:art7:par1
  , ⟨182, some 173, "CF:art7:incXXVIII"⟩  -- CF:art7:par1
  , ⟨184, some 158, "CF:art7:incXIII"⟩  -- CF:art7:par3
  , ⟨184, some 159, "CF:art7:incXIV"⟩  -- CF:art7:par3
  , ⟨184, some 160, "CF:art7:incXV"⟩  -- CF:art7:par3
  , ⟨223, some 220, "CF:art12:par4:incII"⟩  -- CF:art12:par5
  , ⟨266, some 33, "CF:art5:incVIII"⟩  -- CF:art15:incIV
  , ⟨267, some 580, "CF:art37:par4"⟩  -- CF:art15:incV
  , ⟨289, some 1088, "CF:art96:caput"⟩  -- CF:art18:par4
  , ⟨298, some 426, "CF:art26:incII"⟩  -- CF:art20:incIV
  , ⟨372, some 572, "CF:art37:incXXI"⟩  -- CF:art22:incXXVII
  , ⟨372, some 2193, "CF:art173:par1:incIII"⟩  -- CF:art22:incXXVII
  , ⟨431, some 609, "CF:art39:par4"⟩  -- CF:art27:par2
  , ⟨431, some 805, "CF:art57:par7"⟩  -- CF:art27:par2
  , ⟨431, some 1682, "CF:art150:incII"⟩  -- CF:art27:par2
  , ⟨431, some 1710, "CF:art153:incIII"⟩  -- CF:art27:par2
  , ⟨434, some 941, "CF:art77:caput"⟩  -- CF:art28:caput
  , ⟨435, some 597, "CF:art38:incI"⟩  -- CF:art28:par1
  , ⟨435, some 600, "CF:art38:incIV"⟩  -- CF:art28:par1
  , ⟨435, some 601, "CF:art38:incV"⟩  -- CF:art28:par1
  , ⟨436, some 559, "CF:art37:incXI"⟩  -- CF:art28:par2
  , ⟨436, some 609, "CF:art39:par4"⟩  -- CF:art28:par2
  , ⟨436, some 1682, "CF:art150:incII"⟩  -- CF:art28:par2
  , ⟨436, some 1710, "CF:art153:incIII"⟩  -- CF:art28:par2
  , ⟨439, some 941, "CF:art77:caput"⟩  -- CF:art29:incII
  , ⟨466, some 559, "CF:art37:incXI"⟩  -- CF:art29:incV
  , ⟨466, some 609, "CF:art39:par4"⟩  -- CF:art29:incV
  , ⟨466, some 1682, "CF:art150:incII"⟩  -- CF:art29:incV
  , ⟨466, some 1710, "CF:art153:incIII"⟩  -- CF:art29:incV
  , ⟨481, some 434, "CF:art28:caput"⟩  -- CF:art29:incXIV
  , ⟨482, some 1729, "CF:art153:par5"⟩  -- CF:art29-A:caput
  , ⟨482, some 1925, "CF:art158:caput"⟩  -- CF:art29-A:caput
  , ⟨482, some 1940, "CF:art159:caput"⟩  -- CF:art29-A:caput
  , ⟨512, some 941, "CF:art77:caput"⟩  -- CF:art32:par2
  , ⟨513, some 429, "CF:art27:caput"⟩  -- CF:art32:par3
  , ⟨540, some 523, "CF:art34:incIV"⟩  -- CF:art36:incI
  , ⟨542, some 528, "CF:art34:incVII"⟩  -- CF:art36:incIII
  , ⟨546, some 527, "CF:art34:incVI"⟩  -- CF:art36:par3
  , ⟨546, some 528, "CF:art34:incVII"⟩  -- CF:art36:par3
  , ⟨546, some 538, "CF:art35:incIV"⟩  -- CF:art36:par3
  , ⟨558, some 609, "CF:art39:par4"⟩  -- CF:art37:incX
  , ⟨563, some 609, "CF:art39:par4"⟩  -- CF:art37:incXV
  , ⟨563, some 1682, "CF:art150:incII"⟩  -- CF:art37:incXV
  , ⟨563, some 1710, "CF:art153:incIII"⟩  -- CF:art37:incXV
  , ⟨563, some 559, "CF:art37:incXI"⟩  -- CF:art37:incXV
  , ⟨563, some 562, "CF:art37:incXIV"⟩  -- CF:art37:incXV
  , ⟨564, some 559, "CF:art37:incXI"⟩  -- CF:art37:incXVI
  , ⟨575, some 550, "CF:art37:incII"⟩  -- CF:art37:par2
  , ⟨575, some 551, "CF:art37:incIII"⟩  -- CF:art37:par2
  , ⟨578, some 35, "CF:art5:incX"⟩  -- CF:art37:par3:incII
  , ⟨578, some 60, "CF:art5:incXXXIII"⟩  -- CF:art37:par3:incII
  , ⟨588, some 559, "CF:art37:incXI"⟩  -- CF:art37:par9
  , ⟨589, some 615, "CF:art40:caput"⟩  -- CF:art37:par10
  , ⟨589, some 663, "CF:art42:caput"⟩  -- CF:art37:par10
  , ⟨589, some 1533, "CF:art142:caput"⟩  -- CF:art37:par10
  , ⟨590, some 559, "CF:art37:incXI"⟩  -- CF:art37:par11
  , ⟨591, some 559, "CF:art37:incXI"⟩  -- CF:art37:par12
  , ⟨594, some 636, "CF:art40:par14"⟩  -- CF:art37:par15
  , ⟨594, some 637, "CF:art40:par15"⟩  -- CF:art37:par15
  , ⟨594, some 638, "CF:art40:par16"⟩  -- CF:art37:par15
  , ⟨608, some 149, "CF:art7:incIV"⟩  -- CF:art39:par3
  , ⟨608, some 152, "CF:art7:incVII"⟩  -- CF:art39:par3
  , ⟨608, some 153, "CF:art7:incVIII"⟩  -- CF:art39:par3
  , ⟨608, some 154, "CF:art7:incIX"⟩  -- CF:art39:par3
  , ⟨608, some 157, "CF:art7:incXII"⟩  -- CF:art39:par3
  , ⟨608, some 158, "CF:art7:incXIII"⟩  -- CF:art39:par3
  , ⟨608, some 160, "CF:art7:incXV"⟩  -- CF:art39:par3
  , ⟨608, some 161, "CF:art7:incXVI"⟩  -- CF:art39:par3
  , ⟨608, some 162, "CF:art7:incXVII"⟩  -- CF:art39:par3
  , ⟨608, some 163, "CF:art7:incXVIII"⟩  -- CF:art39:par3
  , ⟨608, some 164, "CF:art7:incXIX"⟩  -- CF:art39:par3
  , ⟨608, some 165, "CF:art7:incXX"⟩  -- CF:art39:par3
  , ⟨608, some 167, "CF:art7:incXXII"⟩  -- CF:art39:par3
  , ⟨608, some 177, "CF:art7:incXXX"⟩  -- CF:art39:par3
  , ⟨609, some 558, "CF:art37:incX"⟩  -- CF:art39:par4
  , ⟨609, some 559, "CF:art37:incXI"⟩  -- CF:art39:par4
  , ⟨610, some 559, "CF:art37:incXI"⟩  -- CF:art39:par5
  , ⟨620, some 2395, "CF:art201:par2"⟩  -- CF:art40:par2
  , ⟨624, some 732, "CF:art51:incIV"⟩  -- CF:art40:par4-B
  , ⟨624, some 753, "CF:art52:incXIII"⟩  -- CF:art40:par4-B
  , ⟨624, some 1551, "CF:art144:incI"⟩  -- CF:art40:par4-B
  , ⟨624, some 1552, "CF:art144:incII"⟩  -- CF:art40:par4-B
  , ⟨624, some 1554, "CF:art144:incIV"⟩  -- CF:art40:par4-B
  , ⟨626, some 619, "CF:art40:par1:incIII"⟩  -- CF:art40:par5
  , ⟨627, some 619, "CF:art40:par1:incIII"⟩  -- CF:art40:par5-A
  , ⟨629, some 2395, "CF:art201:par2"⟩  -- CF:art40:par7
  , ⟨631, some 2405, "CF:art201:par9"⟩  -- CF:art40:par9
  , ⟨631, some 2406, "CF:art201:par9-A"⟩  -- CF:art40:par9
  , ⟨633, some 559, "CF:art37:incXI"⟩  -- CF:art40:par11
  , ⟨637, some 2414, "CF:art202:caput"⟩  -- CF:art40:par15
  , ⟨640, some 2386, "CF:art201:caput"⟩  -- CF:art40:par18
  , ⟨649, some 2735, "CF:art249:caput"⟩  -- CF:art40:par22:incV
  , ⟨664, some 253, "CF:art14:par8"⟩  -- CF:art42:par1
  , ⟨664, some 631, "CF:art40:par9"⟩  -- CF:art42:par1
  , ⟨664, some 1535, "CF:art142:par2"⟩  -- CF:art42:par1
  , ⟨664, some 1536, "CF:art142:par3"⟩  -- CF:art42:par1
  , ⟨664, some 1536, "CF:art142:par3"⟩  -- CF:art42:par1
  , ⟨666, some 548, "CF:art37:caput"⟩  -- CF:art42:par3
  , ⟨688, some 704, "CF:art49:caput"⟩  -- CF:art48:caput
  , ⟨688, some 728, "CF:art51:caput"⟩  -- CF:art48:caput
  , ⟨688, some 734, "CF:art52:caput"⟩  -- CF:art48:caput
  , ⟨698, some 965, "CF:art84:incVI:alib"⟩  -- CF:art48:incX
  , ⟨703, some 609, "CF:art39:par4"⟩  -- CF:art48:incXV
  , ⟨712, some 559, "CF:art37:incXI"⟩  -- CF:art49:incVII
  , ⟨712, some 609, "CF:art39:par4"⟩  -- CF:art49:incVII
  , ⟨712, some 1682, "CF:art150:incII"⟩  -- CF:art49:incVII
  , ⟨712, some 1710, "CF:art153:incIII"⟩  -- CF:art49:incVII
  , ⟨713, some 559, "CF:art37:incXI"⟩  -- CF:art49:incVIII
  , ⟨713, some 609, "CF:art39:par4"⟩  -- CF:art49:incVIII
  , ⟨713, some 1682, "CF:art150:incII"⟩  -- CF:art49:incVIII
  , ⟨713, some 1710, "CF:art153:incIII"⟩  -- CF:art49:incVIII
  , ⟨724, some 2136, "CF:art167-B:caput"⟩  -- CF:art49:incXVIII
  , ⟨724, some 2137, "CF:art167-C:caput"⟩  -- CF:art49:incXVIII
  , ⟨724, some 2138, "CF:art167-D:caput"⟩  -- CF:art49:incXVIII
  , ⟨724, some 2140, "CF:art167-E:caput"⟩  -- CF:art49:incXVIII
  , ⟨724, some 2141, "CF:art167-F:caput"⟩  -- CF:art49:incXVIII
  , ⟨724, some 2149, "CF:art167-G:caput"⟩  -- CF:art49:incXVIII
  , ⟨733, some 1020, "CF:art89:incVII"⟩  -- CF:art51:incV
  , ⟨754, some 1020, "CF:art89:incVII"⟩  -- CF:art52:incXIV
  , ⟨756, some 735, "CF:art52:incI"⟩  -- CF:art52:parunico
  , ⟨756, some 736, "CF:art52:incII"⟩  -- CF:art52:parunico
  , ⟨772, some 767, "CF:art54:incI"⟩  -- CF:art54:incII:alib
  , ⟨773, some 767, "CF:art54:incI"⟩  -- CF:art54:incII:alic
  , ⟨783, some 776, "CF:art55:incI"⟩  -- CF:art55:par2
  , ⟨783, some 777, "CF:art55:incII"⟩  -- CF:art55:par2
  , ⟨783, some 781, "CF:art55:incVI"⟩  -- CF:art55:par2
  , ⟨784, some 778, "CF:art55:incIII"⟩  -- CF:art55:par3
  , ⟨784, some 779, "CF:art55:incIV"⟩  -- CF:art55:par3
  , ⟨784, some 780, "CF:art55:incV"⟩  -- CF:art55:par3
  , ⟨791, some 787, "CF:art56:incI"⟩  -- CF:art56:par3
  , ⟨848, some 963, "CF:art84:incVI"⟩  -- CF:art61:par1:incII:alie
  , ⟨857, some 2103, "CF:art167:par3"⟩  -- CF:art62:par1:incI:alid
  , ⟨861, some 1708, "CF:art153:incI"⟩  -- CF:art62:par2
  , ⟨861, some 1709, "CF:art153:incII"⟩  -- CF:art62:par2
  , ⟨861, some 1711, "CF:art153:incIV"⟩  -- CF:art62:par2
  , ⟨861, some 1712, "CF:art153:incV"⟩  -- CF:art62:par2
  , ⟨873, some 2040, "CF:art166:par3"⟩  -- CF:art63:incI
  , ⟨873, some 2049, "CF:art166:par4"⟩  -- CF:art63:incI
  , ⟨905, some 903, "CF:art71:incII"⟩  -- CF:art71:incIV
  , ⟨917, some 2036, "CF:art166:par1"⟩  -- CF:art72:caput
  , ⟨920, some 1088, "CF:art96:caput"⟩  -- CF:art73:caput
  , ⟨929, some 615, "CF:art40:caput"⟩  -- CF:art73:par3
  , ⟨974, some 920, "CF:art73:caput"⟩  -- CF:art84:incXV
  , ⟨976, some 1020, "CF:art89:incVII"⟩  -- CF:art84:incXVII
  , ⟨985, some 851, "CF:art62:caput"⟩  -- CF:art84:incXXVI
  , ⟨987, some 2136, "CF:art167-B:caput"⟩  -- CF:art84:incXXVIII
  , ⟨987, some 2137, "CF:art167-C:caput"⟩  -- CF:art84:incXXVIII
  , ⟨987, some 2138, "CF:art167-D:caput"⟩  -- CF:art84:incXXVIII
  , ⟨987, some 2140, "CF:art167-E:caput"⟩  -- CF:art84:incXXVIII
  , ⟨987, some 2141, "CF:art167-F:caput"⟩  -- CF:art84:incXXVIII
  , ⟨987, some 2149, "CF:art167-G:caput"⟩  -- CF:art84:incXXVIII
  , ⟨989, some 963, "CF:art84:incVI"⟩  -- CF:art84:parunico
  , ⟨989, some 971, "CF:art84:incXII"⟩  -- CF:art84:parunico
  , ⟨989, some 984, "CF:art84:incXXV"⟩  -- CF:art84:parunico
  , ⟨1063, some 559, "CF:art37:incXI"⟩  -- CF:art93:incV
  , ⟨1064, some 615, "CF:art40:caput"⟩  -- CF:art93:incVI
  , ⟨1067, some 1076, "CF:art94:caput"⟩  -- CF:art93:incVIII-A
  , ⟨1067, some 1056, "CF:art93:incII:alia"⟩  -- CF:art93:incVIII-A
  , ⟨1067, some 1057, "CF:art93:incII:alib"⟩  -- CF:art93:incVIII-A
  , ⟨1067, some 1058, "CF:art93:incII:alic"⟩  -- CF:art93:incVIII-A
  , ⟨1067, some 1060, "CF:art93:incII:alie"⟩  -- CF:art93:incVIII-A
  , ⟨1068, some 1076, "CF:art94:caput"⟩  -- CF:art93:incVIII-B
  , ⟨1068, some 1056, "CF:art93:incII:alia"⟩  -- CF:art93:incVIII-B
  , ⟨1068, some 1057, "CF:art93:incII:alib"⟩  -- CF:art93:incVIII-B
  , ⟨1068, some 1058, "CF:art93:incII:alic"⟩  -- CF:art93:incVIII-B
  , ⟨1068, some 1060, "CF:art93:incII:alie"⟩  -- CF:art93:incVIII-B
  , ⟨1080, some 1066, "CF:art93:incVIII"⟩  -- CF:art95:incII
  , ⟨1081, some 558, "CF:art37:incX"⟩  -- CF:art95:incIII
  , ⟨1081, some 559, "CF:art37:incXI"⟩  -- CF:art95:incIII
  , ⟨1081, some 609, "CF:art39:par4"⟩  -- CF:art95:incIII
  , ⟨1081, some 1682, "CF:art150:incII"⟩  -- CF:art95:incIII
  , ⟨1081, some 1710, "CF:art153:incIII"⟩  -- CF:art95:incIII
  , ⟨1094, some 2156, "CF:art169:caput"⟩  -- CF:art96:incI:alie
  , ⟨1096, some 2156, "CF:art169:caput"⟩  -- CF:art96:incII
  , ⟨1102, some 1090, "CF:art96:incI:alia"⟩  -- CF:art96:parunico
  , ⟨1140, some 306, "CF:art20:par1"⟩  -- CF:art100:par18
  , ⟨1143, some 2405, "CF:art201:par9"⟩  -- CF:art100:par18:incIII
  , ⟨1144, some 746, "CF:art52:incVI"⟩  -- CF:art100:par19
  , ⟨1144, some 747, "CF:art52:incVII"⟩  -- CF:art100:par19
  , ⟨1144, some 2090, "CF:art167:incIV"⟩  -- CF:art100:par19
  , ⟨1165, some 1156, "CF:art100:par23:incI"⟩  -- CF:art100:par24
  , ⟨1165, some 1157, "CF:art100:par23:incII"⟩  -- CF:art100:par24
  , ⟨1165, some 1158, "CF:art100:par23:incIII"⟩  -- CF:art100:par24
  , ⟨1165, some 1159, "CF:art100:par23:incIV"⟩  -- CF:art100:par24
  , ⟨1165, some 1160, "CF:art100:par23:incV"⟩  -- CF:art100:par24
  , ⟨1165, some 1161, "CF:art100:par23:incVI"⟩  -- CF:art100:par24
  , ⟨1165, some 1162, "CF:art100:par23:incVII"⟩  -- CF:art100:par24
  , ⟨1165, some 1163, "CF:art100:par23:incVIII"⟩  -- CF:art100:par24
  , ⟨1165, some 1164, "CF:art100:par23:incIX"⟩  -- CF:art100:par24
  , ⟨1182, some 735, "CF:art52:incI"⟩  -- CF:art102:incI:alic
  , ⟨1245, some 548, "CF:art37:caput"⟩  -- CF:art103-B:par4:incII
  , ⟨1260, some 1076, "CF:art94:caput"⟩  -- CF:art104:parunico:incII
  , ⟨1265, some 1263, "CF:art105:incI:alia"⟩  -- CF:art105:incI:alic
  , ⟨1266, some 1193, "CF:art102:incI:alio"⟩  -- CF:art105:incI:alid
  , ⟨1272, some 1832, "CF:art156-A:caput"⟩  -- CF:art105:incI:alij
  , ⟨1272, some 2321, "CF:art195:incV"⟩  -- CF:art105:incI:alij
  , ⟨1337, some 1076, "CF:art94:caput"⟩  -- CF:art111-A:incI
  , ⟨1351, some 1193, "CF:art102:incI:alio"⟩  -- CF:art114:incV
  , ⟨1354, some 2315, "CF:art195:incI:alia"⟩  -- CF:art114:incVIII
  , ⟨1360, some 1076, "CF:art94:caput"⟩  -- CF:art115:incI
  , ⟨1418, some 2156, "CF:art169:caput"⟩  -- CF:art127:par2
  , ⟨1438, some 609, "CF:art39:par4"⟩  -- CF:art128:par5:incI:alic
  , ⟨1438, some 558, "CF:art37:incX"⟩  -- CF:art128:par5:incI:alic
  , ⟨1438, some 559, "CF:art37:incXI"⟩  -- CF:art128:par5:incI:alic
  , ⟨1438, some 1682, "CF:art150:incII"⟩  -- CF:art128:par5:incI:alic
  , ⟨1438, some 1710, "CF:art153:incIII"⟩  -- CF:art128:par5:incI:alic
  , ⟨1438, some 1718, "CF:art153:par2:incI"⟩  -- CF:art128:par5:incI:alic
  , ⟨1446, some 1078, "CF:art95:caput"⟩  -- CF:art128:par6
  , ⟨1460, some 1053, "CF:art93:caput"⟩  -- CF:art129:par4
  , ⟨1473, some 548, "CF:art37:caput"⟩  -- CF:art130-A:par2:incII
  , ⟨1476, some 970, "CF:art84:incXI"⟩  -- CF:art130-A:par2:incV
  , ⟨1490, some 129, "CF:art5:incLXXIV"⟩  -- CF:art134:caput
  , ⟨1492, some 1111, "CF:art99:par2"⟩  -- CF:art134:par2
  , ⟨1494, some 1053, "CF:art93:caput"⟩  -- CF:art134:par4
  , ⟨1494, some 1096, "CF:art96:incII"⟩  -- CF:art134:par4
  , ⟨1495, some 609, "CF:art39:par4"⟩  -- CF:art135:caput
  , ⟨1518, some 1514, "CF:art137:incI"⟩  -- CF:art138:par1
  , ⟨1521, some 1514, "CF:art137:incI"⟩  -- CF:art139:caput
  , ⟨1529, some 1524, "CF:art139:incIII"⟩  -- CF:art139:parunico
  , ⟨1538, some 548, "CF:art37:caput"⟩  -- CF:art142:par3:incII
  , ⟨1539, some 548, "CF:art37:caput"⟩  -- CF:art142:par3:incIII
  , ⟨1544, some 145, "CF:art7:caput"⟩  -- CF:art142:par3:incVIII
  , ⟨1544, some 548, "CF:art37:caput"⟩  -- CF:art142:par3:incVIII
  , ⟨1544, some 548, "CF:art37:caput"⟩  -- CF:art142:par3:incVIII
  , ⟨1560, some 728, "CF:art51:caput"⟩  -- CF:art144:par1:incI:alia
  , ⟨1584, some 1579, "CF:art144:par8-A:incI"⟩  -- CF:art144:par8-A:incII:alid
  , ⟨1587, some 609, "CF:art39:par4"⟩  -- CF:art144:par9
  , ⟨1607, some 1576, "CF:art144:par7"⟩  -- CF:art144-A:par2
  , ⟨1617, some 1551, "CF:art144:incI"⟩  -- CF:art144-A:par5
  , ⟨1617, some 1552, "CF:art144:incII"⟩  -- CF:art144-A:par5
  , ⟨1617, some 1554, "CF:art144:incIV"⟩  -- CF:art144-A:par5
  , ⟨1617, some 1555, "CF:art144:incV"⟩  -- CF:art144-A:par5
  , ⟨1617, some 1556, "CF:art144:incVI"⟩  -- CF:art144-A:par5
  , ⟨1618, some 1573, "CF:art144:par5-A"⟩  -- CF:art144-B:caput
  , ⟨1638, some 1832, "CF:art156-A:caput"⟩  -- CF:art146:incIII:alic
  , ⟨1638, some 2321, "CF:art195:incV"⟩  -- CF:art146:incIII:alic
  , ⟨1639, some 1745, "CF:art155:incII"⟩  -- CF:art146:incIII:alid
  , ⟨1639, some 2314, "CF:art195:incI"⟩  -- CF:art146:incIII:alid
  , ⟨1639, some 2321, "CF:art195:incV"⟩  -- CF:art146:incIII:alid
  , ⟨1639, some 2715, "CF:art239:caput"⟩  -- CF:art146:incIII:alid
  , ⟨1640, some 1643, "CF:art146:par1:incIII"⟩  -- CF:art146:par1
  , ⟨1645, some 1832, "CF:art156-A:caput"⟩  -- CF:art146:par2
  , ⟨1645, some 2321, "CF:art195:incV"⟩  -- CF:art146:par2
  , ⟨1646, some 1832, "CF:art156-A:caput"⟩  -- CF:art146:par3
  , ⟨1646, some 2321, "CF:art195:incV"⟩  -- CF:art146:par3
  , ⟨1647, some 1832, "CF:art156-A:caput"⟩  -- CF:art146:par3:incI
  , ⟨1647, some 2321, "CF:art195:incV"⟩  -- CF:art146:par3:incI
  , ⟨1648, some 1832, "CF:art156-A:caput"⟩  -- CF:art146:par3:incII
  , ⟨1648, some 2321, "CF:art195:incV"⟩  -- CF:art146:par3:incII
  , ⟨1653, some 1685, "CF:art150:incIII:alib"⟩  -- CF:art148:incII
  , ⟨1655, some 1635, "CF:art146:incIII"⟩  -- CF:art149:caput
  , ⟨1655, some 2327, "CF:art195:par6"⟩  -- CF:art149:caput
  , ⟨1668, some 1681, "CF:art150:incI"⟩  -- CF:art149-A:caput
  , ⟨1668, some 1683, "CF:art150:incIII"⟩  -- CF:art149-A:caput
  , ⟨1670, some 1832, "CF:art156-A:caput"⟩  -- CF:art149-B:caput
  , ⟨1670, some 2321, "CF:art195:incV"⟩  -- CF:art149-B:caput
  , ⟨1675, some 1689, "CF:art150:incVI"⟩  -- CF:art149-B:parunico
  , ⟨1675, some 2328, "CF:art195:par7"⟩  -- CF:art149-B:parunico
  , ⟨1676, some 1832, "CF:art156-A:caput"⟩  -- CF:art149-C:caput
  , ⟨1676, some 2321, "CF:art195:incV"⟩  -- CF:art149-C:caput
  , ⟨1679, some 1690, "CF:art150:incVI:alia"⟩  -- CF:art149-C:par3
  , ⟨1686, some 1685, "CF:art150:incIII:alib"⟩  -- CF:art150:incIII:alic
  , ⟨1695, some 1652, "CF:art148:incI"⟩  -- CF:art150:par1
  , ⟨1695, some 1708, "CF:art153:incI"⟩  -- CF:art150:par1
  , ⟨1695, some 1709, "CF:art153:incII"⟩  -- CF:art150:par1
  , ⟨1695, some 1711, "CF:art153:incIV"⟩  -- CF:art150:par1
  , ⟨1695, some 1712, "CF:art153:incV"⟩  -- CF:art150:par1
  , ⟨1695, some 1652, "CF:art148:incI"⟩  -- CF:art150:par1
  , ⟨1695, some 1708, "CF:art153:incI"⟩  -- CF:art150:par1
  , ⟨1695, some 1709, "CF:art153:incII"⟩  -- CF:art150:par1
  , ⟨1695, some 1710, "CF:art153:incIII"⟩  -- CF:art150:par1
  , ⟨1695, some 1712, "CF:art153:incV"⟩  -- CF:art150:par1
  , ⟨1695, some 1746, "CF:art155:incIII"⟩  -- CF:art150:par1
  , ⟨1695, some 1683, "CF:art150:incIII"⟩  -- CF:art150:par1
  , ⟨1695, some 1683, "CF:art150:incIII"⟩  -- CF:art150:par1
  , ⟨1696, some 1689, "CF:art150:incVI"⟩  -- CF:art150:par2
  , ⟨1697, some 1689, "CF:art150:incVI"⟩  -- CF:art150:par3
  , ⟨1698, some 1689, "CF:art150:incVI"⟩  -- CF:art150:par4
  , ⟨1698, some 1691, "CF:art150:incVI:alib"⟩  -- CF:art150:par4
  , ⟨1698, some 1692, "CF:art150:incVI:alic"⟩  -- CF:art150:par4
  , ⟨1700, some 1757, "CF:art155:par2"⟩  -- CF:art150:par6
  , ⟨1716, some 1708, "CF:art153:incI"⟩  -- CF:art153:par1
  , ⟨1716, some 1709, "CF:art153:incII"⟩  -- CF:art153:par1
  , ⟨1716, some 1711, "CF:art153:incIV"⟩  -- CF:art153:par1
  , ⟨1716, some 1712, "CF:art153:incV"⟩  -- CF:art153:par1
  , ⟨1717, some 1710, "CF:art153:incIII"⟩  -- CF:art153:par2
  , ⟨1720, some 1724, "CF:art153:par3:incIV"⟩  -- CF:art153:par3
  , ⟨1725, some 1713, "CF:art153:incVI"⟩  -- CF:art153:par4
  , ⟨1729, some 1712, "CF:art153:incV"⟩  -- CF:art153:par5
  , ⟨1732, some 1715, "CF:art153:incVIII"⟩  -- CF:art153:par6
  , ⟨1736, some 1745, "CF:art155:incII"⟩  -- CF:art153:par6:incIV
  , ⟨1736, some 1815, "CF:art156:incIII"⟩  -- CF:art153:par6:incIV
  , ⟨1736, some 1832, "CF:art156-A:caput"⟩  -- CF:art153:par6:incIV
  , ⟨1736, some 2321, "CF:art195:incV"⟩  -- CF:art153:par6:incIV
  , ⟨1747, some 1748, "CF:art155:par1:incI"⟩  -- CF:art155:par1
  , ⟨1757, some 1759, "CF:art155:par2:incII"⟩  -- CF:art155:par2
  , ⟨1767, some 1783, "CF:art155:par2:incXII"⟩  -- CF:art155:par2:incVI
  , ⟨1771, some 1768, "CF:art155:par2:incVII"⟩  -- CF:art155:par2:incVIII
  , ⟨1780, some 1729, "CF:art153:par5"⟩  -- CF:art155:par2:incX:alic
  , ⟨1788, some 1777, "CF:art155:par2:incX"⟩  -- CF:art155:par2:incXII:alie
  , ⟨1791, some 1777, "CF:art155:par2:incX"⟩  -- CF:art155:par2:incXII:alih
  , ⟨1793, some 1708, "CF:art153:incI"⟩  -- CF:art155:par3
  , ⟨1793, some 1709, "CF:art153:incII"⟩  -- CF:art155:par3
  , ⟨1793, some 1715, "CF:art153:incVIII"⟩  -- CF:art155:par3
  , ⟨1793, some 1745, "CF:art155:incII"⟩  -- CF:art155:par3
  , ⟨1794, some 1783, "CF:art155:par2:incXII"⟩  -- CF:art155:par4
  , ⟨1796, some 1795, "CF:art155:par4:incI"⟩  -- CF:art155:par4:incII
  , ⟨1797, some 1795, "CF:art155:par4:incI"⟩  -- CF:art155:par4:incIII
  , ⟨1801, some 1685, "CF:art150:incIII:alib"⟩  -- CF:art155:par4:incIV:alic
  , ⟨1803, some 1806, "CF:art155:par6:incIII"⟩  -- CF:art155:par6
  , ⟨1815, some 1745, "CF:art155:incII"⟩  -- CF:art156:incIII
  , ⟨1817, some 2246, "CF:art182:par4"⟩  -- CF:art156:par1
  , ⟨1821, some 1691, "CF:art150:incVI:alib"⟩  -- CF:art156:par1-A
  , ⟨1821, some 1813, "CF:art156:incI"⟩  -- CF:art156:par1-A
  , ⟨1822, some 1824, "CF:art156:par2:incII"⟩  -- CF:art156:par2
  , ⟨1825, some 1815, "CF:art156:incIII"⟩  -- CF:art156:par3
  , ⟨1837, some 1838, "CF:art156-A:par1:incV"⟩  -- CF:art156-A:par1:incIV
  , ⟨1839, some 1838, "CF:art156-A:par1:incV"⟩  -- CF:art156-A:par1:incVI
  , ⟨1842, some 1715, "CF:art153:incVIII"⟩  -- CF:art156-A:par1:incIX
  , ⟨1842, some 2715, "CF:art239:caput"⟩  -- CF:art156-A:par1:incIX
  , ⟨1851, some 1850, "CF:art156-A:par4:incI"⟩  -- CF:art156-A:par4:incII
  , ⟨1874, some 1873, "CF:art156-A:par6:incI:alib"⟩  -- CF:art156-A:par6:incI:alic
  , ⟨1886, some 1844, "CF:art156-A:par1:incXI"⟩  -- CF:art156-A:par7:incII
  , ⟨1890, some 1889, "CF:art156-A:par9:incI"⟩  -- CF:art156-A:par9:incII
  , ⟨1893, some 482, "CF:art29-A:caput"⟩  -- CF:art156-A:par12
  , ⟨1893, some 2349, "CF:art198:par2"⟩  -- CF:art156-A:par12
  , ⟨1893, some 2428, "CF:art204:caput"⟩  -- CF:art156-A:par12
  , ⟨1893, some 1931, "CF:art158:incIV:alib"⟩  -- CF:art156-A:par12
  , ⟨1895, some 1832, "CF:art156-A:caput"⟩  -- CF:art156-B:caput
  , ⟨1919, some 1832, "CF:art156-A:caput"⟩  -- CF:art156-B:par6
  , ⟨1919, some 2321, "CF:art195:incV"⟩  -- CF:art156-B:par6
  , ⟨1920, some 1832, "CF:art156-A:caput"⟩  -- CF:art156-B:par7
  , ⟨1920, some 2321, "CF:art195:incV"⟩  -- CF:art156-B:par7
  , ⟨1921, some 1832, "CF:art156-A:caput"⟩  -- CF:art156-B:par8
  , ⟨1921, some 2321, "CF:art195:incV"⟩  -- CF:art156-B:par8
  , ⟨1924, some 1741, "CF:art154:incI"⟩  -- CF:art157:incII
  , ⟨1927, some 1728, "CF:art153:par4:incIII"⟩  -- CF:art158:incII
  , ⟨1931, some 1832, "CF:art156-A:caput"⟩  -- CF:art158:incIV:alib
  , ⟨1932, some 1929, "CF:art158:incIV"⟩  -- CF:art158:par1
  , ⟨1935, some 1939, "CF:art158:par2:incIV"⟩  -- CF:art158:par2
  , ⟨1941, some 1715, "CF:art153:incVIII"⟩  -- CF:art159:incI
  , ⟨1941, some 725, "CF:art50:caput"⟩  -- CF:art159:incI
  , ⟨1948, some 1715, "CF:art153:incVIII"⟩  -- CF:art159:incII
  , ⟨1948, some 198, "CF:art10:caput"⟩  -- CF:art159:incII
  , ⟨1949, some 2228, "CF:art177:par4"⟩  -- CF:art159:incIII
  , ⟨1949, some 437, "CF:art29:caput"⟩  -- CF:art159:incIII
  , ⟨1950, some 1923, "CF:art157:incI"⟩  -- CF:art159:par1
  , ⟨1950, some 1941, "CF:art159:incI"⟩  -- CF:art159:par1
  , ⟨1951, some 1948, "CF:art159:incII"⟩  -- CF:art159:par2
  , ⟨1952, some 1932, "CF:art158:par1"⟩  -- CF:art159:par3
  , ⟨1952, some 1935, "CF:art158:par2"⟩  -- CF:art159:par3
  , ⟨1952, some 1715, "CF:art153:incVIII"⟩  -- CF:art159:par3
  , ⟨1952, some 1948, "CF:art159:incII"⟩  -- CF:art159:par3
  , ⟨1953, some 1949, "CF:art159:incIII"⟩  -- CF:art159:par4
  , ⟨1954, some 11, "CF:art3:incIII"⟩  -- CF:art159-A:caput
  , ⟨1963, some 1942, "CF:art159:incI:alia"⟩  -- CF:art159-A:par4:incII
  , ⟨1968, some 2349, "CF:art198:par2"⟩  -- CF:art160:par1:incII
  , ⟨1971, some 1933, "CF:art158:par1:incI"⟩  -- CF:art161:incI
  , ⟨1972, some 1940, "CF:art159:caput"⟩  -- CF:art161:incII
  , ⟨1973, some 1922, "CF:art157:caput"⟩  -- CF:art161:incIII
  , ⟨1973, some 1925, "CF:art158:caput"⟩  -- CF:art161:incIII
  , ⟨1973, some 1940, "CF:art159:caput"⟩  -- CF:art161:incIII
  , ⟨1974, some 1972, "CF:art161:incII"⟩  -- CF:art161:parunico
  , ⟨1992, some 2108, "CF:art167-A:caput"⟩  -- CF:art163:parunico
  , ⟨1992, some 1985, "CF:art163:incVIII"⟩  -- CF:art163:parunico
  , ⟨1998, some 1985, "CF:art163:incVIII"⟩  -- CF:art164-A:caput
  , ⟨2018, some 2057, "CF:art166:par11"⟩  -- CF:art165:par9:incIII
  , ⟨2018, some 2058, "CF:art166:par12"⟩  -- CF:art165:par9:incIII
  , ⟨2025, some 2018, "CF:art165:par9:incIII"⟩  -- CF:art165:par13
  , ⟨2028, some 595, "CF:art37:par16"⟩  -- CF:art165:par16
  , ⟨2029, some 2021, "CF:art165:par11:incI"⟩  -- CF:art165:par17
  , ⟨2031, some 3247, "ADCT:art107-A:caput"⟩  -- CF:art165:par19
  , ⟨2033, some 1117, "CF:art100:caput"⟩  -- CF:art165:par21
  , ⟨2034, some 3247, "ADCT:art107-A:caput"⟩  -- CF:art165:par22
  , ⟨2038, some 807, "CF:art58:caput"⟩  -- CF:art166:par1:incII
  , ⟨2051, some 2015, "CF:art165:par9"⟩  -- CF:art166:par6
  , ⟨2056, some 2350, "CF:art198:par2:incI"⟩  -- CF:art166:par10
  , ⟨2057, some 2015, "CF:art165:par9"⟩  -- CF:art166:par11
  , ⟨2066, some 2156, "CF:art169:caput"⟩  -- CF:art166:par16
  , ⟨2074, some 2066, "CF:art166:par16"⟩  -- CF:art166-A:par1
  , ⟨2077, some 2072, "CF:art166-A:incI"⟩  -- CF:art166-A:par2
  , ⟨2081, some 2072, "CF:art166-A:incI"⟩  -- CF:art166-A:par3
  , ⟨2082, some 2073, "CF:art166-A:incII"⟩  -- CF:art166-A:par4
  , ⟨2085, some 2072, "CF:art166-A:incI"⟩  -- CF:art166-A:par5
  , ⟨2085, some 2076, "CF:art166-A:par1:incII"⟩  -- CF:art166-A:par5
  , ⟨2090, some 1925, "CF:art158:caput"⟩  -- CF:art167:incIV
  , ⟨2090, some 1940, "CF:art159:caput"⟩  -- CF:art167:incIV
  , ⟨2090, some 2349, "CF:art198:par2"⟩  -- CF:art167:incIV
  , ⟨2090, some 2475, "CF:art212:caput"⟩  -- CF:art167:incIV
  , ⟨2090, some 573, "CF:art37:incXXII"⟩  -- CF:art167:incIV
  , ⟨2090, some 2014, "CF:art165:par8"⟩  -- CF:art167:incIV
  , ⟨2094, some 2008, "CF:art165:par5"⟩  -- CF:art167:incVIII
  , ⟨2097, some 2315, "CF:art195:incI:alia"⟩  -- CF:art167:incXI
  , ⟨2097, some 2386, "CF:art201:caput"⟩  -- CF:art167:incXI
  , ⟨2098, some 644, "CF:art40:par22"⟩  -- CF:art167:incXII
  , ⟨2098, some 2735, "CF:art249:caput"⟩  -- CF:art167:incXII
  , ⟨2103, some 851, "CF:art62:caput"⟩  -- CF:art167:par3
  , ⟨2104, some 1743, "CF:art155:caput"⟩  -- CF:art167:par4
  , ⟨2104, some 1812, "CF:art156:caput"⟩  -- CF:art167:par4
  , ⟨2104, some 1832, "CF:art156-A:caput"⟩  -- CF:art167:par4
  , ⟨2104, some 1922, "CF:art157:caput"⟩  -- CF:art167:par4
  , ⟨2104, some 1925, "CF:art158:caput"⟩  -- CF:art167:par4
  , ⟨2104, some 1948, "CF:art159:incII"⟩  -- CF:art167:par4
  , ⟨2105, some 2092, "CF:art167:incVI"⟩  -- CF:art167:par5
  , ⟨2106, some 2089, "CF:art167:incIII"⟩  -- CF:art167:par6
  , ⟨2107, some 149, "CF:art7:incIV"⟩  -- CF:art167:par7
  , ⟨2115, some 557, "CF:art37:incIX"⟩  -- CF:art167-A:incIV:alic
  , ⟨2117, some 2112, "CF:art167-A:incIV"⟩  -- CF:art167-A:incV
  , ⟨2120, some 149, "CF:art7:incIV"⟩  -- CF:art167-A:incVIII
  , ⟨2136, some 2137, "CF:art167-C:caput"⟩  -- CF:art167-B:caput
  , ⟨2136, some 2138, "CF:art167-D:caput"⟩  -- CF:art167-B:caput
  , ⟨2136, some 2140, "CF:art167-E:caput"⟩  -- CF:art167-B:caput
  , ⟨2136, some 2141, "CF:art167-F:caput"⟩  -- CF:art167-B:caput
  , ⟨2136, some 2149, "CF:art167-G:caput"⟩  -- CF:art167-B:caput
  , ⟨2137, some 2157, "CF:art169:par1"⟩  -- CF:art167-C:caput
  , ⟨2137, some 557, "CF:art37:incIX"⟩  -- CF:art167-C:caput
  , ⟨2139, some 2136, "CF:art167-B:caput"⟩  -- CF:art167-D:parunico
  , ⟨2139, some 2324, "CF:art195:par3"⟩  -- CF:art167-D:parunico
  , ⟨2140, some 2089, "CF:art167:incIII"⟩  -- CF:art167-E:caput
  , ⟨2141, some 2136, "CF:art167-B:caput"⟩  -- CF:art167-F:caput
  , ⟨2145, some 2143, "CF:art167-F:incII"⟩  -- CF:art167-F:par2
  , ⟨2147, some 2313, "CF:art195:caput"⟩  -- CF:art167-F:par2:incII
  , ⟨2147, some 2343, "CF:art198:caput"⟩  -- CF:art167-F:par2:incII
  , ⟨2147, some 2386, "CF:art201:caput"⟩  -- CF:art167-F:par2:incII
  , ⟨2147, some 2475, "CF:art212:caput"⟩  -- CF:art167-F:par2:incII
  , ⟨2147, some 2485, "CF:art212-A:caput"⟩  -- CF:art167-F:par2:incII
  , ⟨2147, some 2715, "CF:art239:caput"⟩  -- CF:art167-F:par2:incII
  , ⟨2149, some 2136, "CF:art167-B:caput"⟩  -- CF:art167-G:caput
  , ⟨2149, some 2108, "CF:art167-A:caput"⟩  -- CF:art167-G:caput
  , ⟨2150, some 2110, "CF:art167-A:incII"⟩  -- CF:art167-G:par1
  , ⟨2150, some 2112, "CF:art167-A:incIV"⟩  -- CF:art167-G:par1
  , ⟨2150, some 2119, "CF:art167-A:incVII"⟩  -- CF:art167-G:par1
  , ⟨2150, some 2121, "CF:art167-A:incIX"⟩  -- CF:art167-G:par1
  , ⟨2150, some 2122, "CF:art167-A:incX"⟩  -- CF:art167-G:par1
  , ⟨2151, some 2136, "CF:art167-B:caput"⟩  -- CF:art167-G:par2
  , ⟨2151, some 1944, "CF:art159:incI:alic"⟩  -- CF:art167-G:par2
  , ⟨2152, some 2133, "CF:art167-A:par6"⟩  -- CF:art167-G:par3
  , ⟨2153, some 2015, "CF:art165:par9"⟩  -- CF:art168:caput
  , ⟨2204, some 343, "CF:art21:incXXV"⟩  -- CF:art174:par4
  , ⟨2221, some 339, "CF:art21:incXXIII:alib"⟩  -- CF:art177:incV
  , ⟨2221, some 340, "CF:art21:incXXIII:alic"⟩  -- CF:art177:incV
  , ⟨2222, some 2217, "CF:art177:incI"⟩  -- CF:art177:par1
  , ⟨2222, some 2218, "CF:art177:incII"⟩  -- CF:art177:par1
  , ⟨2222, some 2219, "CF:art177:incIII"⟩  -- CF:art177:par1
  , ⟨2222, some 2220, "CF:art177:incIV"⟩  -- CF:art177:par1
  , ⟨2231, some 1685, "CF:art150:incIII:alib"⟩  -- CF:art177:par4:incI:alib
  , ⟨2325, some 1741, "CF:art154:incI"⟩  -- CF:art195:par4
  , ⟨2327, some 1685, "CF:art150:incIII:alib"⟩  -- CF:art195:par6
  , ⟨2330, some 2314, "CF:art195:incI"⟩  -- CF:art195:par9
  , ⟨2330, some 2316, "CF:art195:incI:alib"⟩  -- CF:art195:par9
  , ⟨2330, some 2317, "CF:art195:incI:alic"⟩  -- CF:art195:par9
  , ⟨2332, some 2315, "CF:art195:incI:alia"⟩  -- CF:art195:par11
  , ⟨2332, some 2318, "CF:art195:incII"⟩  -- CF:art195:par11
  , ⟨2333, some 2314, "CF:art195:incI"⟩  -- CF:art195:par12
  , ⟨2336, some 2321, "CF:art195:incV"⟩  -- CF:art195:par15
  , ⟨2337, some 1834, "CF:art156-A:par1:incI"⟩  -- CF:art195:par16
  , ⟨2337, some 1834, "CF:art156-A:par1:incI"⟩  -- CF:art195:par16
  , ⟨2337, some 1835, "CF:art156-A:par1:incII"⟩  -- CF:art195:par16
  , ⟨2337, some 1836, "CF:art156-A:par1:incIII"⟩  -- CF:art195:par16
  , ⟨2337, some 1837, "CF:art156-A:par1:incIV"⟩  -- CF:art195:par16
  , ⟨2337, some 1838, "CF:art156-A:par1:incV"⟩  -- CF:art195:par16
  , ⟨2337, some 1839, "CF:art156-A:par1:incVI"⟩  -- CF:art195:par16
  , ⟨2337, some 1841, "CF:art156-A:par1:incVIII"⟩  -- CF:art195:par16
  , ⟨2337, some 1843, "CF:art156-A:par1:incX"⟩  -- CF:art195:par16
  , ⟨2337, some 1843, "CF:art156-A:par1:incX"⟩  -- CF:art195:par16
  , ⟨2337, some 1844, "CF:art156-A:par1:incXI"⟩  -- CF:art195:par16
  , ⟨2337, some 1845, "CF:art156-A:par1:incXII"⟩  -- CF:art195:par16
  , ⟨2337, some 1846, "CF:art156-A:par1:incXIII"⟩  -- CF:art195:par16
  , ⟨2337, some 1848, "CF:art156-A:par3"⟩  -- CF:art195:par16
  , ⟨2337, some 1857, "CF:art156-A:par5:incII"⟩  -- CF:art195:par16
  , ⟨2337, some 1857, "CF:art156-A:par5:incII"⟩  -- CF:art195:par16
  , ⟨2337, some 1860, "CF:art156-A:par5:incIII"⟩  -- CF:art195:par16
  , ⟨2337, some 1861, "CF:art156-A:par5:incIV"⟩  -- CF:art195:par16
  , ⟨2337, some 1862, "CF:art156-A:par5:incV"⟩  -- CF:art195:par16
  , ⟨2337, some 1866, "CF:art156-A:par5:incVI"⟩  -- CF:art195:par16
  , ⟨2337, some 1869, "CF:art156-A:par5:incIX"⟩  -- CF:art195:par16
  , ⟨2337, some 2321, "CF:art195:incV"⟩  -- CF:art195:par16
  , ⟨2338, some 1715, "CF:art153:incVIII"⟩  -- CF:art195:par17
  , ⟨2338, some 1832, "CF:art156-A:caput"⟩  -- CF:art195:par17
  , ⟨2338, some 2316, "CF:art195:incI:alib"⟩  -- CF:art195:par17
  , ⟨2338, some 2715, "CF:art239:caput"⟩  -- CF:art195:par17
  , ⟨2338, some 2321, "CF:art195:incV"⟩  -- CF:art195:par17
  , ⟨2339, some 2321, "CF:art195:incV"⟩  -- CF:art195:par18
  , ⟨2340, some 1137, "CF:art100:par15"⟩  -- CF:art195:par19
  , ⟨2340, some 2054, "CF:art166:par9"⟩  -- CF:art195:par19
  , ⟨2340, some 200, "CF:art12:caput"⟩  -- CF:art195:par19
  , ⟨2340, some 269, "CF:art17:caput"⟩  -- CF:art195:par19
  , ⟨2348, some 2313, "CF:art195:caput"⟩  -- CF:art198:par1
  , ⟨2351, some 1743, "CF:art155:caput"⟩  -- CF:art198:par2:incII
  , ⟨2351, some 1832, "CF:art156-A:caput"⟩  -- CF:art198:par2:incII
  , ⟨2351, some 1922, "CF:art157:caput"⟩  -- CF:art198:par2:incII
  , ⟨2351, some 1942, "CF:art159:incI:alia"⟩  -- CF:art198:par2:incII
  , ⟨2352, some 1812, "CF:art156:caput"⟩  -- CF:art198:par2:incIII
  , ⟨2352, some 1832, "CF:art156-A:caput"⟩  -- CF:art198:par2:incIII
  , ⟨2352, some 1925, "CF:art158:caput"⟩  -- CF:art198:par2:incIII
  , ⟨2352, some 1943, "CF:art159:incI:alib"⟩  -- CF:art198:par2:incIII
  , ⟨2354, some 2351, "CF:art198:par2:incII"⟩  -- CF:art198:par3:incI
  , ⟨2354, some 2352, "CF:art198:par2:incIII"⟩  -- CF:art198:par3:incI
  , ⟨2362, some 656, "CF:art41:par1"⟩  -- CF:art198:par6
  , ⟨2362, some 2164, "CF:art169:par4"⟩  -- CF:art198:par6
  , ⟨2366, some 627, "CF:art40:par5-A"⟩  -- CF:art198:par10
  , ⟨2366, some 2404, "CF:art201:par8-A"⟩  -- CF:art198:par10
  , ⟨2403, some 2401, "CF:art201:par7:incI"⟩  -- CF:art201:par8
  , ⟨2404, some 2401, "CF:art201:par7:incI"⟩  -- CF:art201:par8-A
  , ⟨2406, some 663, "CF:art42:caput"⟩  -- CF:art201:par9-A
  , ⟨2406, some 1533, "CF:art142:caput"⟩  -- CF:art201:par9-A
  , ⟨2406, some 1547, "CF:art143:caput"⟩  -- CF:art201:par9-A
  , ⟨2413, some 618, "CF:art40:par1:incII"⟩  -- CF:art201:par16
  , ⟨2428, some 2313, "CF:art195:caput"⟩  -- CF:art204:caput
  , ⟨2474, some 394, "CF:art23:parunico"⟩  -- CF:art211:par7
  , ⟨2477, some 2518, "CF:art213:caput"⟩  -- CF:art212:par2
  , ⟨2479, some 2457, "CF:art208:incVII"⟩  -- CF:art212:par4
  , ⟨2483, some 2487, "CF:art212-A:incII"⟩  -- CF:art212:par8
  , ⟨2483, some 2485, "CF:art212-A:caput"⟩  -- CF:art212:par8
  , ⟨2485, some 2475, "CF:art212:caput"⟩  -- CF:art212-A:caput
  , ⟨2487, some 2486, "CF:art212-A:incI"⟩  -- CF:art212-A:incII
  , ⟨2488, some 1832, "CF:art156-A:caput"⟩  -- CF:art212-A:incII:alia
  , ⟨2489, some 1832, "CF:art156-A:caput"⟩  -- CF:art212-A:incII:alib
  , ⟨2489, some 1847, "CF:art156-A:par2"⟩  -- CF:art212-A:incII:alib
  , ⟨2490, some 1744, "CF:art155:incI"⟩  -- CF:art212-A:incII:alic
  , ⟨2490, some 1745, "CF:art155:incII"⟩  -- CF:art212-A:incII:alic
  , ⟨2490, some 1746, "CF:art155:incIII"⟩  -- CF:art212-A:incII:alic
  , ⟨2490, some 1924, "CF:art157:incII"⟩  -- CF:art212-A:incII:alic
  , ⟨2490, some 1927, "CF:art158:incII"⟩  -- CF:art212-A:incII:alic
  , ⟨2490, some 1928, "CF:art158:incIII"⟩  -- CF:art212-A:incII:alic
  , ⟨2490, some 1929, "CF:art158:incIV"⟩  -- CF:art212-A:incII:alic
  , ⟨2490, some 1948, "CF:art159:incII"⟩  -- CF:art212-A:incII:alic
  , ⟨2491, some 2469, "CF:art211:par2"⟩  -- CF:art212-A:incIII
  , ⟨2491, some 2470, "CF:art211:par3"⟩  -- CF:art212-A:incIII
  , ⟨2491, some 2487, "CF:art212-A:incII"⟩  -- CF:art212-A:incIII
  , ⟨2491, some 2502, "CF:art212-A:incX:alia"⟩  -- CF:art212-A:incIII
  , ⟨2492, some 2487, "CF:art212-A:incII"⟩  -- CF:art212-A:incIV
  , ⟨2493, some 2487, "CF:art212-A:incII"⟩  -- CF:art212-A:incV
  , ⟨2494, some 2491, "CF:art212-A:incIII"⟩  -- CF:art212-A:incV:alia
  , ⟨2495, some 2497, "CF:art212-A:incVI"⟩  -- CF:art212-A:incV:alib
  , ⟨2497, some 2501, "CF:art212-A:incX"⟩  -- CF:art212-A:incVI
  , ⟨2497, some 2487, "CF:art212-A:incII"⟩  -- CF:art212-A:incVI
  , ⟨2497, some 2491, "CF:art212-A:incIII"⟩  -- CF:art212-A:incVI
  , ⟨2498, some 2469, "CF:art211:par2"⟩  -- CF:art212-A:incVII
  , ⟨2498, some 2470, "CF:art211:par3"⟩  -- CF:art212-A:incVII
  , ⟨2498, some 2487, "CF:art212-A:incII"⟩  -- CF:art212-A:incVII
  , ⟨2498, some 2492, "CF:art212-A:incIV"⟩  -- CF:art212-A:incVII
  , ⟨2499, some 2475, "CF:art212:caput"⟩  -- CF:art212-A:incVIII
  , ⟨2499, some 2493, "CF:art212-A:incV"⟩  -- CF:art212-A:incVIII
  , ⟨2500, some 1965, "CF:art160:caput"⟩  -- CF:art212-A:incIX
  , ⟨2500, some 2487, "CF:art212-A:incII"⟩  -- CF:art212-A:incIX
  , ⟨2500, some 2492, "CF:art212-A:incIV"⟩  -- CF:art212-A:incIX
  , ⟨2501, some 2458, "CF:art208:par1"⟩  -- CF:art212-A:incX
  , ⟨2501, some 2523, "CF:art214:caput"⟩  -- CF:art212-A:incX
  , ⟨2502, some 2486, "CF:art212-A:incI"⟩  -- CF:art212-A:incX:alia
  , ⟨2503, some 2491, "CF:art212-A:incIII"⟩  -- CF:art212-A:incX:alib
  , ⟨2503, some 2497, "CF:art212-A:incVI"⟩  -- CF:art212-A:incX:alib
  , ⟨2504, some 2496, "CF:art212-A:incV:alic"⟩  -- CF:art212-A:incX:alic
  , ⟨2505, some 2486, "CF:art212-A:incI"⟩  -- CF:art212-A:incX:alid
  , ⟨2507, some 2486, "CF:art212-A:incI"⟩  -- CF:art212-A:incXI
  , ⟨2507, some 2496, "CF:art212-A:incV:alic"⟩  -- CF:art212-A:incXI
  , ⟨2507, some 2495, "CF:art212-A:incV:alib"⟩  -- CF:art212-A:incXI
  , ⟨2509, some 2480, "CF:art212:par5"⟩  -- CF:art212-A:incXIII
  , ⟨2509, some 2493, "CF:art212-A:incV"⟩  -- CF:art212-A:incXIII
  , ⟨2510, some 2493, "CF:art212-A:incV"⟩  -- CF:art212-A:incXIV
  , ⟨2510, some 2494, "CF:art212-A:incV:alia"⟩  -- CF:art212-A:incXIV
  , ⟨2510, some 2495, "CF:art212-A:incV:alib"⟩  -- CF:art212-A:incXIV
  , ⟨2510, some 2496, "CF:art212-A:incV:alic"⟩  -- CF:art212-A:incXIV
  , ⟨2511, some 2486, "CF:art212-A:incI"⟩  -- CF:art212-A:incXV
  , ⟨2512, some 2497, "CF:art212-A:incVI"⟩  -- CF:art212-A:par1
  , ⟨2512, some 2487, "CF:art212-A:incII"⟩  -- CF:art212-A:par1
  , ⟨2513, some 2486, "CF:art212-A:incI"⟩  -- CF:art212-A:par1:incI
  , ⟨2514, some 2481, "CF:art212:par6"⟩  -- CF:art212-A:par1:incII
  , ⟨2515, some 2494, "CF:art212-A:incV:alia"⟩  -- CF:art212-A:par1:incIII
  , ⟨2516, some 2502, "CF:art212-A:incX:alia"⟩  -- CF:art212-A:par2
  , ⟨2517, some 2495, "CF:art212-A:incV:alib"⟩  -- CF:art212-A:par3
  , ⟨2603, some 29, "CF:art5:incIV"⟩  -- CF:art220:par1
  , ⟨2603, some 30, "CF:art5:incV"⟩  -- CF:art220:par1
  , ⟨2603, some 35, "CF:art5:incX"⟩  -- CF:art220:par1
  , ⟨2603, some 38, "CF:art5:incXIII"⟩  -- CF:art220:par1
  , ⟨2603, some 39, "CF:art5:incXIV"⟩  -- CF:art220:par1
  , ⟨2607, some 2611, "CF:art221:caput"⟩  -- CF:art220:par3:incII
  , ⟨2608, some 2607, "CF:art220:par3:incII"⟩  -- CF:art220:par4
  , ⟨2619, some 2611, "CF:art221:caput"⟩  -- CF:art222:par3
  , ⟨2623, some 877, "CF:art64:par2"⟩  -- CF:art223:par1
  , ⟨2623, some 879, "CF:art64:par4"⟩  -- CF:art223:par1
  , ⟨2638, some 2316, "CF:art195:incI:alib"⟩  -- CF:art225:par1:incVIII
  , ⟨2638, some 2320, "CF:art195:incIV"⟩  -- CF:art225:par1:incVIII
  , ⟨2638, some 2321, "CF:art195:incV"⟩  -- CF:art225:par1:incVIII
  , ⟨2638, some 2715, "CF:art239:caput"⟩  -- CF:art225:par1:incVIII
  , ⟨2638, some 1745, "CF:art155:incII"⟩  -- CF:art225:par1:incVIII
  , ⟨2644, some 2531, "CF:art215:par1"⟩  -- CF:art225:par7
  , ⟨2644, some 2637, "CF:art225:par1:incVII"⟩  -- CF:art225:par7
  , ⟨2660, some 180, "CF:art7:incXXXIII"⟩  -- CF:art227:par3:incI
  , ⟨2670, some 2428, "CF:art204:caput"⟩  -- CF:art227:par7
  , ⟨2686, some 2203, "CF:art174:par3"⟩  -- CF:art231:par7
  , ⟨2686, some 2204, "CF:art174:par4"⟩  -- CF:art231:par7
  , ⟨2721, some 2036, "CF:art166:par1"⟩  -- CF:art239:par5
  , ⟨2722, some 2313, "CF:art195:caput"⟩  -- CF:art240:caput
  , ⟨2724, some 2440, "CF:art206:incIV"⟩  -- CF:art242:caput
  , ⟨2727, some 25, "CF:art5:caput"⟩  -- CF:art243:caput
  , ⟨2729, some 2658, "CF:art227:par2"⟩  -- CF:art244:caput
  , ⟨2732, some 659, "CF:art41:par1:incIII"⟩  -- CF:art247:caput
  , ⟨2732, some 2167, "CF:art169:par7"⟩  -- CF:art247:caput
  , ⟨2734, some 559, "CF:art37:incXI"⟩  -- CF:art248:caput
  , ⟨2743, some 268, "CF:art16:caput"⟩  -- ADCT:art4:par1
  , ⟨2747, some 2799, "ADCT:art16:caput"⟩  -- ADCT:art5:caput
  , ⟨2747, some 941, "CF:art77:caput"⟩  -- ADCT:art5:caput
  , ⟨2751, some 441, "CF:art29:incIV"⟩  -- ADCT:art5:par4
  , ⟨2765, some 146, "CF:art7:incI"⟩  -- ADCT:art10:caput
  , ⟨2766, some 2753, "ADCT:art6:caput"⟩  -- ADCT:art10:incI
  , ⟨2770, some 164, "CF:art7:incXIX"⟩  -- ADCT:art10:par1
  , ⟨2791, some 2692, "CF:art234:caput"⟩  -- ADCT:art13:par6
  , ⟨2797, some 1942, "CF:art159:incI:alia"⟩  -- ADCT:art14:par4
  , ⟨2799, some 512, "CF:art32:par2"⟩  -- ADCT:art16:caput
  , ⟨2801, some 917, "CF:art72:caput"⟩  -- ADCT:art16:par2
  , ⟨2808, some 548, "CF:art37:caput"⟩  -- ADCT:art19:caput
  , ⟨2815, some 3430, "ADCT:art134:caput"⟩  -- ADCT:art22:caput
  , ⟨2816, some 330, "CF:art21:incXVI"⟩  -- ADCT:art23:caput
  , ⟨2818, some 602, "CF:art39:caput"⟩  -- ADCT:art24:caput
  , ⟨2825, some 2823, "ADCT:art25:par1:incI"⟩  -- ADCT:art25:par1:incIII
  , ⟨2825, some 2824, "ADCT:art25:par1:incII"⟩  -- ADCT:art25:par1:incIII
  , ⟨2826, some 2995, "ADCT:art62:caput"⟩  -- ADCT:art25:par2
  , ⟨2837, some 3235, "ADCT:art104:caput"⟩  -- ADCT:art27:par5
  , ⟨2841, some 1297, "CF:art107:incII"⟩  -- ADCT:art27:par9
  , ⟨2852, some 1106, "CF:art98:incII"⟩  -- ADCT:art30:caput
  , ⟨2854, some 2709, "CF:art236:caput"⟩  -- ADCT:art32:caput
  , ⟨2858, some 1651, "CF:art148:caput"⟩  -- ADCT:art34:par1
  , ⟨2858, some 1655, "CF:art149:caput"⟩  -- ADCT:art34:par1
  , ⟨2858, some 1680, "CF:art150:caput"⟩  -- ADCT:art34:par1
  , ⟨2858, some 1741, "CF:art154:incI"⟩  -- ADCT:art34:par1
  , ⟨2858, some 1815, "CF:art156:incIII"⟩  -- ADCT:art34:par1
  , ⟨2858, some 2825, "ADCT:art25:par1:incIII"⟩  -- ADCT:art34:par1
  , ⟨2860, some 1710, "CF:art153:incIII"⟩  -- ADCT:art34:par2:incI
  , ⟨2860, some 1711, "CF:art153:incIV"⟩  -- ADCT:art34:par2:incI
  , ⟨2860, some 1972, "CF:art161:incII"⟩  -- ADCT:art34:par2:incI
  , ⟨2861, some 1942, "CF:art159:incI:alia"⟩  -- ADCT:art34:par2:incII
  , ⟨2862, some 1943, "CF:art159:incI:alib"⟩  -- ADCT:art34:par2:incIII
  , ⟨2866, some 1685, "CF:art150:incIII:alib"⟩  -- ADCT:art34:par6
  , ⟨2870, some 1944, "CF:art159:incI:alic"⟩  -- ADCT:art34:par10
  , ⟨2874, some 1944, "CF:art159:incI:alic"⟩  -- ADCT:art34:par11
  , ⟨2875, some 1653, "CF:art148:incII"⟩  -- ADCT:art34:par12
  , ⟨2876, some 2013, "CF:art165:par7"⟩  -- ADCT:art35:caput
  , ⟨2883, some 2016, "CF:art165:par9:incI"⟩  -- ADCT:art35:par2
  , ⟨2883, some 2017, "CF:art165:par9:incII"⟩  -- ADCT:art35:par2
  , ⟨2888, some 2089, "CF:art167:incIII"⟩  -- ADCT:art37:caput
  , ⟨2889, some 2156, "CF:art169:caput"⟩  -- ADCT:art38:caput
  , ⟨2891, some 2368, "CF:art198:par12"⟩  -- ADCT:art38:par2
  , ⟨2891, some 2369, "CF:art198:par13"⟩  -- ADCT:art38:par2
  , ⟨2891, some 2370, "CF:art198:par14"⟩  -- ADCT:art38:par2
  , ⟨2891, some 2371, "CF:art198:par15"⟩  -- ADCT:art38:par2
  , ⟨2891, some 2156, "CF:art169:caput"⟩  -- ADCT:art38:par2
  , ⟨2894, some 2893, "ADCT:art38:par2:incII"⟩  -- ADCT:art38:par2:incIII
  , ⟨2896, some 1972, "CF:art161:incII"⟩  -- ADCT:art39:parunico
  , ⟨2906, some 2904, "ADCT:art42:incI"⟩  -- ADCT:art42:parunico
  , ⟨2906, some 2905, "ADCT:art42:incII"⟩  -- ADCT:art42:parunico
  , ⟨2908, some 2212, "CF:art176:par1"⟩  -- ADCT:art44:caput
  , ⟨2909, some 2212, "CF:art176:par1"⟩  -- ADCT:art44:par1
  , ⟨2910, some 2212, "CF:art176:par1"⟩  -- ADCT:art44:par2
  , ⟨2912, some 2218, "CF:art177:incII"⟩  -- ADCT:art45:caput
  , ⟨2912, some 2907, "ADCT:art43:caput"⟩  -- ADCT:art45:caput
  , ⟨2913, some 2222, "CF:art177:par1"⟩  -- ADCT:art45:parunico
  , ⟨2946, some 2288, "CF:art192:caput"⟩  -- ADCT:art52:caput
  , ⟨2957, some 2952, "ADCT:art53:incII"⟩  -- ADCT:art53:parunico
  , ⟨2962, some 2958, "ADCT:art54:caput"⟩  -- ADCT:art54-A:caput
  , ⟨2964, some 2314, "CF:art195:incI"⟩  -- ADCT:art56:caput
  , ⟨2974, some 2492, "CF:art212-A:incIV"⟩  -- ADCT:art60:caput
  , ⟨2981, some 2495, "CF:art212-A:incV:alib"⟩  -- ADCT:art60:par1
  , ⟨2988, some 2496, "CF:art212-A:incV:alic"⟩  -- ADCT:art60:par2
  , ⟨2993, some 2486, "CF:art212-A:incI"⟩  -- ADCT:art60-A:caput
  , ⟨2994, some 2518, "CF:art213:caput"⟩  -- ADCT:art61:caput
  , ⟨2999, some 2608, "CF:art220:par4"⟩  -- ADCT:art65:caput
  , ⟨3004, some 1407, "CF:art125:par1"⟩  -- ADCT:art70:caput
  , ⟨3006, some 2017, "CF:art165:par9:incII"⟩  -- ADCT:art71:par1
  , ⟨3013, some 3010, "ADCT:art72:incI"⟩  -- ADCT:art72:incIV
  , ⟨3013, some 3011, "ADCT:art72:incII"⟩  -- ADCT:art72:incIV
  , ⟨3013, some 3012, "ADCT:art72:incIII"⟩  -- ADCT:art72:incIV
  , ⟨3014, some 3012, "ADCT:art72:incIII"⟩  -- ADCT:art72:incV
  , ⟨3016, some 3012, "ADCT:art72:incIII"⟩  -- ADCT:art72:par1
  , ⟨3016, some 3014, "ADCT:art72:incV"⟩  -- ADCT:art72:par1
  , ⟨3017, some 3010, "ADCT:art72:incI"⟩  -- ADCT:art72:par2
  , ⟨3017, some 3011, "ADCT:art72:incII"⟩  -- ADCT:art72:par2
  , ⟨3017, some 3012, "ADCT:art72:incIII"⟩  -- ADCT:art72:par2
  , ⟨3017, some 3014, "ADCT:art72:incV"⟩  -- ADCT:art72:par2
  , ⟨3018, some 3013, "ADCT:art72:incIV"⟩  -- ADCT:art72:par3
  , ⟨3020, some 3011, "ADCT:art72:incII"⟩  -- ADCT:art72:par5
  , ⟨3021, some 823, "CF:art59:incV"⟩  -- ADCT:art73:caput
  , ⟨3024, some 1729, "CF:art153:par5"⟩  -- ADCT:art74:par2
  , ⟨3026, some 2327, "CF:art195:par6"⟩  -- ADCT:art74:par4
  , ⟨3027, some 3022, "ADCT:art74:caput"⟩  -- ADCT:art75:caput
  , ⟨3028, some 2327, "CF:art195:par6"⟩  -- ADCT:art75:par1
  , ⟨3033, some 2480, "CF:art212:par5"⟩  -- ADCT:art76:par2
  , ⟨3037, some 1591, "CF:art144:par11"⟩  -- ADCT:art76:par6
  , ⟨3040, some 2351, "CF:art198:par2:incII"⟩  -- ADCT:art76-A:parunico:incI
  , ⟨3040, some 2352, "CF:art198:par2:incIII"⟩  -- ADCT:art76-A:parunico:incI
  , ⟨3040, some 2475, "CF:art212:caput"⟩  -- ADCT:art76-A:parunico:incI
  , ⟨3049, some 2352, "CF:art198:par2:incIII"⟩  -- ADCT:art76-B:par1:incI
  , ⟨3049, some 2475, "CF:art212:caput"⟩  -- ADCT:art76-B:par1:incI
  , ⟨3058, some 1743, "CF:art155:caput"⟩  -- ADCT:art77:incII
  , ⟨3058, some 1922, "CF:art157:caput"⟩  -- ADCT:art77:incII
  , ⟨3058, some 1940, "CF:art159:caput"⟩  -- ADCT:art77:incII
  , ⟨3059, some 1812, "CF:art156:caput"⟩  -- ADCT:art77:incIII
  , ⟨3059, some 1925, "CF:art158:caput"⟩  -- ADCT:art77:incIII
  , ⟨3059, some 1940, "CF:art159:caput"⟩  -- ADCT:art77:incIII
  , ⟨3060, some 3058, "ADCT:art77:incII"⟩  -- ADCT:art77:par1
  , ⟨3060, some 3059, "ADCT:art77:incIII"⟩  -- ADCT:art77:par1
  , ⟨3062, some 931, "CF:art74:caput"⟩  -- ADCT:art77:par3
  , ⟨3063, some 2353, "CF:art198:par3"⟩  -- ADCT:art77:par4
  , ⟨3064, some 2855, "ADCT:art33:caput"⟩  -- ADCT:art78:caput
  , ⟨3072, some 3027, "ADCT:art75:caput"⟩  -- ADCT:art80:incI
  , ⟨3074, some 1707, "CF:art153:caput"⟩  -- ADCT:art80:incIII
  , ⟨3078, some 1940, "CF:art159:caput"⟩  -- ADCT:art80:par1
  , ⟨3078, some 2086, "CF:art167:caput"⟩  -- ADCT:art80:par1
  , ⟨3079, some 3069, "ADCT:art79:caput"⟩  -- ADCT:art80:par2
  , ⟨3079, some 3072, "ADCT:art80:incI"⟩  -- ADCT:art80:par2
  , ⟨3081, some 3071, "ADCT:art80:caput"⟩  -- ADCT:art81:par1
  , ⟨3083, some 2015, "CF:art165:par9"⟩  -- ADCT:art81:par3
  , ⟨3085, some 1783, "CF:art155:par2:incXII"⟩  -- ADCT:art82:par1
  , ⟨3085, some 1929, "CF:art158:incIV"⟩  -- ADCT:art82:par1
  , ⟨3087, some 3073, "ADCT:art80:incII"⟩  -- ADCT:art83:caput
  , ⟨3088, some 3022, "ADCT:art74:caput"⟩  -- ADCT:art84:caput
  , ⟨3088, some 3027, "ADCT:art75:caput"⟩  -- ADCT:art84:caput
  , ⟨3088, some 3072, "ADCT:art80:incI"⟩  -- ADCT:art84:caput
  , ⟨3093, some 3071, "ADCT:art80:caput"⟩  -- ADCT:art84:par2:incIII
  , ⟨3093, some 3080, "ADCT:art81:caput"⟩  -- ADCT:art84:par2:incIII
  , ⟨3097, some 3088, "ADCT:art84:caput"⟩  -- ADCT:art85:caput
  , ⟨3105, some 3102, "ADCT:art85:incII"⟩  -- ADCT:art85:incIII
  , ⟨3107, some 3098, "ADCT:art85:incI"⟩  -- ADCT:art85:par2
  , ⟨3108, some 3102, "ADCT:art85:incII"⟩  -- ADCT:art85:par3
  , ⟨3109, some 1117, "CF:art100:caput"⟩  -- ADCT:art86:caput
  , ⟨3109, some 3064, "ADCT:art78:caput"⟩  -- ADCT:art86:caput
  , ⟨3111, some 1120, "CF:art100:par3"⟩  -- ADCT:art86:incII
  , ⟨3111, some 3116, "ADCT:art87:caput"⟩  -- ADCT:art86:incII
  , ⟨3114, some 3064, "ADCT:art78:caput"⟩  -- ADCT:art86:par2
  , ⟨3116, some 1120, "CF:art100:par3"⟩  -- ADCT:art87:caput
  , ⟨3116, some 3064, "ADCT:art78:caput"⟩  -- ADCT:art87:caput
  , ⟨3116, some 1121, "CF:art100:par4"⟩  -- ADCT:art87:caput
  , ⟨3119, some 1120, "CF:art100:par3"⟩  -- ADCT:art87:parunico
  , ⟨3120, some 1826, "CF:art156:par3:incI"⟩  -- ADCT:art88:caput
  , ⟨3120, some 1828, "CF:art156:par3:incIII"⟩  -- ADCT:art88:caput
  , ⟨3122, some 3121, "ADCT:art88:incI"⟩  -- ADCT:art88:incII
  , ⟨3126, some 3088, "ADCT:art84:caput"⟩  -- ADCT:art90:caput
  , ⟨3128, some 3088, "ADCT:art84:caput"⟩  -- ADCT:art90:par2
  , ⟨3134, some 2897, "ADCT:art40:caput"⟩  -- ADCT:art92:caput
  , ⟨3135, some 3134, "ADCT:art92:caput"⟩  -- ADCT:art92-A:caput
  , ⟨3136, some 1832, "CF:art156-A:caput"⟩  -- ADCT:art92-B:caput
  , ⟨3136, some 2321, "CF:art195:incV"⟩  -- ADCT:art92-B:caput
  , ⟨3136, some 2897, "ADCT:art40:caput"⟩  -- ADCT:art92-B:caput
  , ⟨3136, some 3135, "ADCT:art92-A:caput"⟩  -- ADCT:art92-B:caput
  , ⟨3136, some 3346, "ADCT:art126:caput"⟩  -- ADCT:art92-B:caput
  , ⟨3136, some 3346, "ADCT:art126:caput"⟩  -- ADCT:art92-B:caput
  , ⟨3136, some 3354, "ADCT:art127:caput"⟩  -- ADCT:art92-B:caput
  , ⟨3136, some 3356, "ADCT:art128:caput"⟩  -- ADCT:art92-B:caput
  , ⟨3136, some 3364, "ADCT:art129:caput"⟩  -- ADCT:art92-B:caput
  , ⟨3141, some 1832, "CF:art156-A:caput"⟩  -- ADCT:art92-B:par3:incII
  , ⟨3141, some 2321, "CF:art195:incV"⟩  -- ADCT:art92-B:par3:incII
  , ⟨3143, some 1673, "CF:art149-B:incIII"⟩  -- ADCT:art92-B:par5
  , ⟨3143, some 1674, "CF:art149-B:incIV"⟩  -- ADCT:art92-B:par5
  , ⟨3146, some 1949, "CF:art159:incIII"⟩  -- ADCT:art93:caput
  , ⟨3147, some 1639, "CF:art146:incIII:alid"⟩  -- ADCT:art94:caput
  , ⟨3150, some 1137, "CF:art100:par15"⟩  -- ADCT:art97:caput
  , ⟨3150, some 1117, "CF:art100:caput"⟩  -- ADCT:art97:caput
  , ⟨3161, some 306, "CF:art20:par1"⟩  -- ADCT:art97:par3
  , ⟨3163, some 2405, "CF:art201:par9"⟩  -- ADCT:art97:par3:incII
  , ⟨3166, some 1119, "CF:art100:par2"⟩  -- ADCT:art97:par6
  , ⟨3170, some 3169, "ADCT:art97:par8:incI"⟩  -- ADCT:art97:par8:incII
  , ⟨3172, some 3169, "ADCT:art97:par8:incI"⟩  -- ADCT:art97:par9
  , ⟨3174, some 1126, "CF:art100:par9"⟩  -- ADCT:art97:par9:incII
  , ⟨3176, some 3174, "ADCT:art97:par9:incII"⟩  -- ADCT:art97:par9:incIV
  , ⟨3182, some 3153, "ADCT:art97:par1:incII"⟩  -- ADCT:art97:par10
  , ⟨3190, some 1120, "CF:art100:par3"⟩  -- ADCT:art97:par11
  , ⟨3191, some 1121, "CF:art100:par4"⟩  -- ADCT:art97:par12
  , ⟨3194, some 3153, "ADCT:art97:par1:incII"⟩  -- ADCT:art97:par13
  , ⟨3195, some 3152, "ADCT:art97:par1:incI"⟩  -- ADCT:art97:par14
  , ⟨3195, some 3153, "ADCT:art97:par1:incII"⟩  -- ADCT:art97:par14
  , ⟨3196, some 2855, "ADCT:art33:caput"⟩  -- ADCT:art97:par15
  , ⟨3196, some 3064, "ADCT:art78:caput"⟩  -- ADCT:art97:par15
  , ⟨3199, some 1119, "CF:art100:par2"⟩  -- ADCT:art97:par17
  , ⟨3199, some 1119, "CF:art100:par2"⟩  -- ADCT:art97:par17
  , ⟨3199, some 3169, "ADCT:art97:par8:incI"⟩  -- ADCT:art97:par17
  , ⟨3199, some 3170, "ADCT:art97:par8:incII"⟩  -- ADCT:art97:par17
  , ⟨3199, some 3171, "ADCT:art97:par8:incIII"⟩  -- ADCT:art97:par17
  , ⟨3204, some 1768, "CF:art155:par2:incVII"⟩  -- ADCT:art99:caput
  , ⟨3210, some 618, "CF:art40:par1:incII"⟩  -- ADCT:art100:caput
  , ⟨3210, some 734, "CF:art52:caput"⟩  -- ADCT:art100:caput
  , ⟨3212, some 306, "CF:art20:par1"⟩  -- ADCT:art101:par1
  , ⟨3214, some 2405, "CF:art201:par9"⟩  -- ADCT:art101:par1:incII
  , ⟨3220, some 746, "CF:art52:incVI"⟩  -- ADCT:art101:par2:incIII
  , ⟨3220, some 747, "CF:art52:incVII"⟩  -- ADCT:art101:par2:incIII
  , ⟨3220, some 2090, "CF:art167:incIV"⟩  -- ADCT:art101:par2:incIII
  , ⟨3222, some 3216, "ADCT:art101:par2:incI"⟩  -- ADCT:art101:par3
  , ⟨3222, some 3217, "ADCT:art101:par2:incII"⟩  -- ADCT:art101:par3
  , ⟨3222, some 3221, "ADCT:art101:par2:incIV"⟩  -- ADCT:art101:par3
  , ⟨3228, some 3171, "ADCT:art97:par8:incIII"⟩  -- ADCT:art101:par5
  , ⟨3228, some 3220, "ADCT:art101:par2:incIII"⟩  -- ADCT:art101:par5
  , ⟨3229, some 1155, "CF:art100:par23"⟩  -- ADCT:art101:par6
  , ⟨3229, some 1165, "CF:art100:par24"⟩  -- ADCT:art101:par6
  , ⟨3229, some 1166, "CF:art100:par25"⟩  -- ADCT:art101:par6
  , ⟨3229, some 1167, "CF:art100:par26"⟩  -- ADCT:art101:par6
  , ⟨3229, some 1168, "CF:art100:par27"⟩  -- ADCT:art101:par6
  , ⟨3229, some 1173, "CF:art100:par28"⟩  -- ADCT:art101:par6
  , ⟨3229, some 1174, "CF:art100:par29"⟩  -- ADCT:art101:par6
  , ⟨3229, some 1175, "CF:art100:par30"⟩  -- ADCT:art101:par6
  , ⟨3230, some 3211, "ADCT:art101:caput"⟩  -- ADCT:art102:caput
  , ⟨3230, some 1119, "CF:art100:par2"⟩  -- ADCT:art102:caput
  , ⟨3232, some 3211, "ADCT:art101:caput"⟩  -- ADCT:art102:par2
  , ⟨3232, some 1120, "CF:art100:par3"⟩  -- ADCT:art102:par2
  , ⟨3233, some 3211, "ADCT:art101:caput"⟩  -- ADCT:art103:caput
  , ⟨3234, some 3211, "ADCT:art101:caput"⟩  -- ADCT:art103:parunico
  , ⟨3235, some 3211, "ADCT:art101:caput"⟩  -- ADCT:art104:caput
  , ⟨3238, some 3211, "ADCT:art101:caput"⟩  -- ADCT:art104:incIII
  , ⟨3239, some 1932, "CF:art158:par1"⟩  -- ADCT:art104:incIV
  , ⟨3239, some 1935, "CF:art158:par2"⟩  -- ADCT:art104:incIV
  , ⟨3239, some 3211, "ADCT:art101:caput"⟩  -- ADCT:art104:incIV
  , ⟨3240, some 3215, "ADCT:art101:par2"⟩  -- ADCT:art104:parunico
  , ⟨3241, some 3211, "ADCT:art101:caput"⟩  -- ADCT:art105:caput
  , ⟨3247, some 1117, "CF:art100:caput"⟩  -- ADCT:art107-A:caput
  , ⟨3247, some 144, "CF:art6:parunico"⟩  -- ADCT:art107-A:caput
  , ⟨3247, some 2304, "CF:art194:caput"⟩  -- ADCT:art107-A:caput
  , ⟨3248, some 144, "CF:art6:parunico"⟩  -- ADCT:art107-A:incI
  , ⟨3248, some 2304, "CF:art194:caput"⟩  -- ADCT:art107-A:incI
  , ⟨3253, some 1128, "CF:art100:par11"⟩  -- ADCT:art107-A:par3
  , ⟨3255, some 1128, "CF:art100:par11"⟩  -- ADCT:art107-A:par5
  , ⟨3255, some 1146, "CF:art100:par20"⟩  -- ADCT:art107-A:par5
  , ⟨3255, some 1147, "CF:art100:par21"⟩  -- ADCT:art107-A:par5
  , ⟨3256, some 1128, "CF:art100:par11"⟩  -- ADCT:art107-A:par6
  , ⟨3256, some 1146, "CF:art100:par20"⟩  -- ADCT:art107-A:par6
  , ⟨3256, some 1147, "CF:art100:par21"⟩  -- ADCT:art107-A:par6
  , ⟨3258, some 1117, "CF:art100:caput"⟩  -- ADCT:art107-A:par8
  , ⟨3259, some 1120, "CF:art100:par3"⟩  -- ADCT:art107-A:par8:incI
  , ⟨3262, some 3261, "ADCT:art107-A:par8:incIII"⟩  -- ADCT:art107-A:par8:incIV
  , ⟨3274, some 621, "CF:art40:par3"⟩  -- ADCT:art115:incI
  , ⟨3274, some 622, "CF:art40:par4"⟩  -- ADCT:art115:incI
  , ⟨3274, some 626, "CF:art40:par5"⟩  -- ADCT:art115:incI
  , ⟨3274, some 629, "CF:art40:par7"⟩  -- ADCT:art115:incI
  , ⟨3274, some 630, "CF:art40:par8"⟩  -- ADCT:art115:incI
  , ⟨3278, some 3274, "ADCT:art115:incI"⟩  -- ADCT:art115:par1
  , ⟨3278, some 3275, "ADCT:art115:incII"⟩  -- ADCT:art115:par1
  , ⟨3278, some 3276, "ADCT:art115:incIII"⟩  -- ADCT:art115:par1
  , ⟨3278, some 3277, "ADCT:art115:incIV"⟩  -- ADCT:art115:par1
  , ⟨3282, some 3274, "ADCT:art115:incI"⟩  -- ADCT:art116:par1
  , ⟨3282, some 3275, "ADCT:art115:incII"⟩  -- ADCT:art116:par1
  , ⟨3282, some 3276, "ADCT:art115:incIII"⟩  -- ADCT:art116:par1
  , ⟨3282, some 3277, "ADCT:art115:incIV"⟩  -- ADCT:art116:par1
  , ⟨3289, some 3286, "ADCT:art116:par3:incII"⟩  -- ADCT:art116:par3:incV
  , ⟨3289, some 3287, "ADCT:art116:par3:incIII"⟩  -- ADCT:art116:par3:incV
  , ⟨3289, some 3288, "ADCT:art116:par3:incIV"⟩  -- ADCT:art116:par3:incV
  , ⟨3308, some 3305, "ADCT:art116:par12:incVI:alia"⟩  -- ADCT:art116:par12:incVI:alid
  , ⟨3315, some 3283, "ADCT:art116:par2"⟩  -- ADCT:art116-A:parunico
  , ⟨3315, some 3284, "ADCT:art116:par3"⟩  -- ADCT:art116-A:parunico
  , ⟨3315, some 3290, "ADCT:art116:par4"⟩  -- ADCT:art116-A:parunico
  , ⟨3315, some 3291, "ADCT:art116:par5"⟩  -- ADCT:art116-A:parunico
  , ⟨3315, some 3292, "ADCT:art116:par6"⟩  -- ADCT:art116-A:parunico
  , ⟨3316, some 3273, "ADCT:art115:caput"⟩  -- ADCT:art117:caput
  , ⟨3316, some 3281, "ADCT:art116:caput"⟩  -- ADCT:art117:caput
  , ⟨3316, some 3314, "ADCT:art116-A:caput"⟩  -- ADCT:art117:caput
  , ⟨3317, some 2104, "CF:art167:par4"⟩  -- ADCT:art117:incI
  , ⟨3320, some 144, "CF:art6:parunico"⟩  -- ADCT:art118:caput
  , ⟨3320, some 2427, "CF:art203:incVI"⟩  -- ADCT:art118:caput
  , ⟨3321, some 2475, "CF:art212:caput"⟩  -- ADCT:art119:caput
  , ⟨3328, some 2089, "CF:art167:incIII"⟩  -- ADCT:art120:parunico:incI:alic
  , ⟨3329, some 2103, "CF:art167:par3"⟩  -- ADCT:art120:parunico:incII
  , ⟨3333, some 2717, "CF:art239:par2"⟩  -- ADCT:art121:caput
  , ⟨3337, some 1832, "CF:art156-A:caput"⟩  -- ADCT:art124:caput
  , ⟨3337, some 2321, "CF:art195:incV"⟩  -- ADCT:art124:caput
  , ⟨3337, some 3339, "ADCT:art125:caput"⟩  -- ADCT:art124:caput
  , ⟨3337, some 3339, "ADCT:art125:caput"⟩  -- ADCT:art124:caput
  , ⟨3337, some 3346, "ADCT:art126:caput"⟩  -- ADCT:art124:caput
  , ⟨3337, some 3354, "ADCT:art127:caput"⟩  -- ADCT:art124:caput
  , ⟨3337, some 3356, "ADCT:art128:caput"⟩  -- ADCT:art124:caput
  , ⟨3337, some 3364, "ADCT:art129:caput"⟩  -- ADCT:art124:caput
  , ⟨3337, some 3365, "ADCT:art130:caput"⟩  -- ADCT:art124:caput
  , ⟨3337, some 3396, "ADCT:art131:caput"⟩  -- ADCT:art124:caput
  , ⟨3337, some 3421, "ADCT:art132:caput"⟩  -- ADCT:art124:caput
  , ⟨3337, some 3429, "ADCT:art133:caput"⟩  -- ADCT:art124:caput
  , ⟨3338, some 2321, "CF:art195:incV"⟩  -- ADCT:art124:parunico
  , ⟨3338, some 1832, "CF:art156-A:caput"⟩  -- ADCT:art124:parunico
  , ⟨3339, some 1832, "CF:art156-A:caput"⟩  -- ADCT:art125:caput
  , ⟨3339, some 2321, "CF:art195:incV"⟩  -- ADCT:art125:caput
  , ⟨3340, some 2316, "CF:art195:incI:alib"⟩  -- ADCT:art125:par1
  , ⟨3340, some 2715, "CF:art239:caput"⟩  -- ADCT:art125:par1
  , ⟨3343, some 1903, "CF:art156-B:par2:incIII"⟩  -- ADCT:art125:par3:incI
  , ⟨3344, some 1745, "CF:art155:incII"⟩  -- ADCT:art125:par3:incII
  , ⟨3348, some 2321, "CF:art195:incV"⟩  -- ADCT:art126:incI:alia
  , ⟨3349, some 1715, "CF:art153:incVIII"⟩  -- ADCT:art126:incI:alib
  , ⟨3350, some 2316, "CF:art195:incI:alib"⟩  -- ADCT:art126:incII
  , ⟨3350, some 2715, "CF:art239:caput"⟩  -- ADCT:art126:incII
  , ⟨3350, some 3348, "ADCT:art126:incI:alia"⟩  -- ADCT:art126:incII
  , ⟨3351, some 1711, "CF:art153:incIV"⟩  -- ADCT:art126:incIII
  , ⟨3353, some 1715, "CF:art153:incVIII"⟩  -- ADCT:art126:incIII:alib
  , ⟨3354, some 1832, "CF:art156-A:caput"⟩  -- ADCT:art127:caput
  , ⟨3355, some 2321, "CF:art195:incV"⟩  -- ADCT:art127:parunico
  , ⟨3356, some 1745, "CF:art155:incII"⟩  -- ADCT:art128:caput
  , ⟨3361, some 1745, "CF:art155:incII"⟩  -- ADCT:art128:par1
  , ⟨3364, some 1745, "CF:art155:incII"⟩  -- ADCT:art129:caput
  , ⟨3365, some 1832, "CF:art156-A:caput"⟩  -- ADCT:art130:caput
  , ⟨3365, some 2321, "CF:art195:incV"⟩  -- ADCT:art130:caput
  , ⟨3366, some 2321, "CF:art195:incV"⟩  -- ADCT:art130:incI
  , ⟨3366, some 1715, "CF:art153:incVIII"⟩  -- ADCT:art130:incI
  , ⟨3367, some 2316, "CF:art195:incI:alib"⟩  -- ADCT:art130:incI:alia
  , ⟨3367, some 2715, "CF:art239:caput"⟩  -- ADCT:art130:incI:alia
  , ⟨3368, some 1711, "CF:art153:incIV"⟩  -- ADCT:art130:incI:alib
  , ⟨3369, some 1712, "CF:art153:incV"⟩  -- ADCT:art130:incI:alic
  , ⟨3370, some 1832, "CF:art156-A:caput"⟩  -- ADCT:art130:incII
  , ⟨3371, some 1745, "CF:art155:incII"⟩  -- ADCT:art130:incII:alia
  , ⟨3372, some 1745, "CF:art155:incII"⟩  -- ADCT:art130:incII:alib
  , ⟨3372, some 3445, "ADCT:art136:caput"⟩  -- ADCT:art130:incII:alib
  , ⟨3373, some 1832, "CF:art156-A:caput"⟩  -- ADCT:art130:incIII
  , ⟨3373, some 1815, "CF:art156:incIII"⟩  -- ADCT:art130:incIII
  , ⟨3374, some 1686, "CF:art150:incIII:alic"⟩  -- ADCT:art130:par1
  , ⟨3377, some 1711, "CF:art153:incIV"⟩  -- ADCT:art130:par3:incI
  , ⟨3377, some 2316, "CF:art195:incI:alib"⟩  -- ADCT:art130:par3:incI
  , ⟨3377, some 2715, "CF:art239:caput"⟩  -- ADCT:art130:par3:incI
  , ⟨3377, some 1712, "CF:art153:incV"⟩  -- ADCT:art130:par3:incI
  , ⟨3378, some 1711, "CF:art153:incIV"⟩  -- ADCT:art130:par3:incII
  , ⟨3378, some 1745, "CF:art155:incII"⟩  -- ADCT:art130:par3:incII
  , ⟨3378, some 1815, "CF:art156:incIII"⟩  -- ADCT:art130:par3:incII
  , ⟨3378, some 2316, "CF:art195:incI:alib"⟩  -- ADCT:art130:par3:incII
  , ⟨3378, some 2715, "CF:art239:caput"⟩  -- ADCT:art130:par3:incII
  , ⟨3378, some 1712, "CF:art153:incV"⟩  -- ADCT:art130:par3:incII
  , ⟨3379, some 2321, "CF:art195:incV"⟩  -- ADCT:art130:par3:incIII
  , ⟨3379, some 1715, "CF:art153:incVIII"⟩  -- ADCT:art130:par3:incIII
  , ⟨3380, some 1832, "CF:art156-A:caput"⟩  -- ADCT:art130:par3:incIV
  , ⟨3380, some 3372, "ADCT:art130:incII:alib"⟩  -- ADCT:art130:par3:incIV
  , ⟨3387, some 2321, "CF:art195:incV"⟩  -- ADCT:art130:par4
  , ⟨3388, some 2321, "CF:art195:incV"⟩  -- ADCT:art130:par5
  , ⟨3388, some 1832, "CF:art156-A:caput"⟩  -- ADCT:art130:par5
  , ⟨3394, some 1832, "CF:art156-A:caput"⟩  -- ADCT:art130:par9
  , ⟨3394, some 2321, "CF:art195:incV"⟩  -- ADCT:art130:par9
  , ⟨3394, some 3366, "ADCT:art130:incI"⟩  -- ADCT:art130:par9
  , ⟨3394, some 3370, "ADCT:art130:incII"⟩  -- ADCT:art130:par9
  , ⟨3394, some 3373, "ADCT:art130:incIII"⟩  -- ADCT:art130:par9
  , ⟨3396, some 1832, "CF:art156-A:caput"⟩  -- ADCT:art131:caput
  , ⟨3397, some 3365, "ADCT:art130:caput"⟩  -- ADCT:art131:par1
  , ⟨3397, some 1676, "CF:art149-C:caput"⟩  -- ADCT:art131:par1
  , ⟨3397, some 1851, "CF:art156-A:par4:incII"⟩  -- ADCT:art131:par1
  , ⟨3397, some 1931, "CF:art158:incIV:alib"⟩  -- ADCT:art131:par1
  , ⟨3403, some 1745, "CF:art155:incII"⟩  -- ADCT:art131:par2:incI:alia
  , ⟨3403, some 1930, "CF:art158:incIV:alia"⟩  -- ADCT:art131:par2:incI:alia
  , ⟨3404, some 3372, "ADCT:art130:incII:alib"⟩  -- ADCT:art131:par2:incI:alib
  , ⟨3406, some 1745, "CF:art155:incII"⟩  -- ADCT:art131:par2:incII:alia
  , ⟨3407, some 1815, "CF:art156:incIII"⟩  -- ADCT:art131:par2:incII:alib
  , ⟨3409, some 1815, "CF:art156:incIII"⟩  -- ADCT:art131:par2:incIII:alia
  , ⟨3410, some 1930, "CF:art158:incIV:alia"⟩  -- ADCT:art131:par2:incIII:alib
  , ⟨3411, some 1931, "CF:art158:incIV:alib"⟩  -- ADCT:art131:par3
  , ⟨3412, some 3421, "ADCT:art132:caput"⟩  -- ADCT:art131:par4
  , ⟨3412, some 1853, "CF:art156-A:par5:incI"⟩  -- ADCT:art131:par4
  , ⟨3414, some 2487, "CF:art212-A:incII"⟩  -- ADCT:art131:par5:incI
  , ⟨3415, some 2487, "CF:art212-A:incII"⟩  -- ADCT:art131:par5:incI:alia
  , ⟨3416, some 2487, "CF:art212-A:incII"⟩  -- ADCT:art131:par5:incI:alib
  , ⟨3417, some 2487, "CF:art212-A:incII"⟩  -- ADCT:art131:par5:incI:alic
  , ⟨3418, some 482, "CF:art29-A:caput"⟩  -- ADCT:art131:par5:incII
  , ⟨3418, some 2349, "CF:art198:par2"⟩  -- ADCT:art131:par5:incII
  , ⟨3418, some 2428, "CF:art204:caput"⟩  -- ADCT:art131:par5:incII
  , ⟨3419, some 2014, "CF:art165:par8"⟩  -- ADCT:art131:par5:incIII
  , ⟨3419, some 2104, "CF:art167:par4"⟩  -- ADCT:art131:par5:incIII
  , ⟨3420, some 1832, "CF:art156-A:caput"⟩  -- ADCT:art131:par6
  , ⟨3420, some 3421, "ADCT:art132:caput"⟩  -- ADCT:art131:par6
  , ⟨3421, some 3365, "ADCT:art130:caput"⟩  -- ADCT:art132:caput
  , ⟨3421, some 3397, "ADCT:art131:par1"⟩  -- ADCT:art132:caput
  , ⟨3422, some 1676, "CF:art149-C:caput"⟩  -- ADCT:art132:incI
  , ⟨3422, some 1851, "CF:art156-A:par4:incII"⟩  -- ADCT:art132:incI
  , ⟨3422, some 1931, "CF:art158:incIV:alib"⟩  -- ADCT:art132:incI
  , ⟨3423, some 3402, "ADCT:art131:par2:incI"⟩  -- ADCT:art132:incII
  , ⟨3423, some 3405, "ADCT:art131:par2:incII"⟩  -- ADCT:art132:incII
  , ⟨3423, some 3408, "ADCT:art131:par2:incIII"⟩  -- ADCT:art132:incII
  , ⟨3425, some 3422, "ADCT:art132:incI"⟩  -- ADCT:art132:par1:incI
  , ⟨3426, some 3423, "ADCT:art132:incII"⟩  -- ADCT:art132:par1:incII
  , ⟨3427, some 3413, "ADCT:art131:par5"⟩  -- ADCT:art132:par2
  , ⟨3429, some 1711, "CF:art153:incIV"⟩  -- ADCT:art133:caput
  , ⟨3429, some 1745, "CF:art155:incII"⟩  -- ADCT:art133:caput
  , ⟨3429, some 1815, "CF:art156:incIII"⟩  -- ADCT:art133:caput
  , ⟨3429, some 2715, "CF:art239:caput"⟩  -- ADCT:art133:caput
  , ⟨3429, some 1832, "CF:art156-A:caput"⟩  -- ADCT:art133:caput
  , ⟨3429, some 2321, "CF:art195:incV"⟩  -- ADCT:art133:caput
  , ⟨3430, some 1745, "CF:art155:incII"⟩  -- ADCT:art134:caput
  , ⟨3433, some 3432, "ADCT:art134:par1:incI"⟩  -- ADCT:art134:par1:incII
  , ⟨3435, some 1832, "CF:art156-A:caput"⟩  -- ADCT:art134:par3
  , ⟨3438, some 1832, "CF:art156-A:caput"⟩  -- ADCT:art134:par4
  , ⟨3438, some 1929, "CF:art158:incIV"⟩  -- ADCT:art134:par4
  , ⟨3438, some 2349, "CF:art198:par2"⟩  -- ADCT:art134:par4
  , ⟨3438, some 2428, "CF:art204:caput"⟩  -- ADCT:art134:par4
  , ⟨3444, some 1711, "CF:art153:incIV"⟩  -- ADCT:art135:caput
  , ⟨3444, some 2316, "CF:art195:incI:alib"⟩  -- ADCT:art135:caput
  , ⟨3444, some 2715, "CF:art239:caput"⟩  -- ADCT:art135:caput
  , ⟨3444, some 2321, "CF:art195:incV"⟩  -- ADCT:art135:caput
  , ⟨3445, some 1745, "CF:art155:incII"⟩  -- ADCT:art136:caput
  , ⟨3447, some 1745, "CF:art155:incII"⟩  -- ADCT:art136:incII
  , ⟨3450, some 3372, "ADCT:art130:incII:alib"⟩  -- ADCT:art136:parunico
  , ⟨3454, some 1591, "CF:art144:par11"⟩  -- ADCT:art139:incI
  , ⟨3455, some 3454, "ADCT:art139:incI"⟩  -- ADCT:art139:incII
  , ⟨3456, some 3454, "ADCT:art139:incI"⟩  -- ADCT:art139:incIII
  , ⟨3457, some 1591, "CF:art144:par11"⟩  -- ADCT:art140:caput
  , ⟨3458, some 1592, "CF:art144:par12"⟩  -- ADCT:art140:par1
]

/-- 5 remissões (revogado). -/
def remissoesARevogado : List Remissao := [
    ⟨624, some 1553, "CF:art144:incIII"⟩  -- CF:art40:par4-B
  , ⟨1617, some 1553, "CF:art144:incIII"⟩  -- CF:art144-A:par5
  , ⟨2772, some 2688, "CF:art233:caput"⟩  -- ADCT:art10:par3
  , ⟨3256, some 3246, "ADCT:art107:caput"⟩  -- ADCT:art107-A:par6
  , ⟨3334, some 3246, "ADCT:art107:caput"⟩  -- ADCT:art121:parunico
]

/-- 6 remissões (inexistente_sub, inexistente_art). -/
def remissoesAInexistente : List Remissao := [
    ⟨2866, none, "ADCT:art155:incI:alia"⟩  -- ADCT:art34:par6
  , ⟨2866, none, "ADCT:art155:incI:alib"⟩  -- ADCT:art34:par6
  , ⟨2868, none, "ADCT:art155:incI:alib"⟩  -- ADCT:art34:par8
  , ⟨3005, none, "ADCT:art60:par3"⟩  -- ADCT:art71:caput
  , ⟨3327, none, "ADCT:art107:incI"⟩  -- ADCT:art120:parunico:incI:alib
  , ⟨3334, none, "ADCT:art107:par6-B"⟩  -- ADCT:art121:parunico
]

/-- Rótulo de numeração: (base, sufixo). Sufixo 0 = sem letra; 1 = -A; 2 = -B … -/
abbrev Rotulo := Nat × Nat

inductive Nivel | artigo | paragrafo | inciso | alinea
deriving Repr, DecidableEq

/-- 614 grupos de dispositivos irmãos, na ordem do texto. -/
def grupos : List (Nivel × List Rotulo) := [
    (Nivel.artigo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (11, 0), (12, 0), (13, 0), (14, 0), (15, 0), (16, 0), (17, 0), (18, 0), (19, 0), (20, 0), (21, 0), (22, 0), (23, 0), (24, 0), (25, 0), (26, 0), (27, 0), (28, 0), (29, 0), (29, 1), (30, 0), (31, 0), (32, 0), (33, 0), (34, 0), (35, 0), (36, 0), (37, 0), (38, 0), (39, 0), (40, 0), (41, 0), (42, 0), (43, 0), (44, 0), (45, 0), (46, 0), (47, 0), (48, 0), (49, 0), (50, 0), (51, 0), (52, 0), (53, 0), (54, 0), (55, 0), (56, 0), (57, 0), (58, 0), (59, 0), (60, 0), (61, 0), (62, 0), (63, 0), (64, 0), (65, 0), (66, 0), (67, 0), (68, 0), (69, 0), (70, 0), (71, 0), (72, 0), (73, 0), (74, 0), (75, 0), (76, 0), (77, 0), (78, 0), (79, 0), (80, 0), (81, 0), (82, 0), (83, 0), (84, 0), (85, 0), (86, 0), (87, 0), (88, 0), (89, 0), (90, 0), (91, 0), (92, 0), (93, 0), (94, 0), (95, 0), (96, 0), (97, 0), (98, 0), (99, 0), (100, 0), (101, 0), (102, 0), (103, 0), (103, 1), (103, 2), (104, 0), (105, 0), (106, 0), (107, 0), (108, 0), (109, 0), (110, 0), (111, 0), (111, 1), (112, 0), (113, 0), (114, 0), (115, 0), (116, 0), (117, 0), (118, 0), (119, 0), (120, 0), (121, 0), (122, 0), (123, 0), (124, 0), (125, 0), (126, 0), (127, 0), (128, 0), (129, 0), (130, 0), (130, 1), (131, 0), (132, 0), (133, 0), (134, 0), (135, 0), (136, 0), (137, 0), (138, 0), (139, 0), (140, 0), (141, 0), (142, 0), (143, 0), (144, 0), (144, 1), (144, 2), (145, 0), (146, 0), (146, 1), (147, 0), (148, 0), (149, 0), (149, 1), (149, 2), (149, 3), (150, 0), (151, 0), (152, 0), (153, 0), (154, 0), (155, 0), (156, 0), (156, 1), (156, 2), (157, 0), (158, 0), (159, 0), (159, 1), (160, 0), (161, 0), (162, 0), (163, 0), (163, 1), (164, 0), (164, 1), (165, 0), (166, 0), (166, 1), (167, 0), (167, 1), (167, 2), (167, 3), (167, 4), (167, 5), (167, 6), (167, 7), (168, 0), (169, 0), (170, 0), (171, 0), (172, 0), (173, 0), (174, 0), (175, 0), (176, 0), (177, 0), (178, 0), (179, 0), (180, 0), (181, 0), (182, 0), (183, 0), (184, 0), (185, 0), (186, 0), (187, 0), (188, 0), (189, 0), (190, 0), (191, 0), (192, 0), (193, 0), (194, 0), (195, 0), (196, 0), (197, 0), (198, 0), (199, 0), (200, 0), (201, 0), (202, 0), (203, 0), (204, 0), (205, 0), (206, 0), (207, 0), (208, 0), (209, 0), (210, 0), (211, 0), (212, 0), (212, 1), (213, 0), (214, 0), (215, 0), (216, 0), (216, 1), (217, 0), (218, 0), (219, 0), (219, 1), (219, 2), (220, 0), (221, 0), (222, 0), (223, 0), (224, 0), (225, 0), (226, 0), (227, 0), (228, 0), (229, 0), (230, 0), (231, 0), (232, 0), (233, 0), (234, 0), (235, 0), (236, 0), (237, 0), (238, 0), (239, 0), (240, 0), (241, 0), (242, 0), (243, 0), (244, 0), (245, 0), (246, 0), (247, 0), (248, 0), (249, 0), (250, 0)])  -- artigos CF
  , (Nivel.artigo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (11, 0), (12, 0), (13, 0), (14, 0), (15, 0), (16, 0), (17, 0), (18, 0), (18, 1), (19, 0), (20, 0), (21, 0), (22, 0), (23, 0), (24, 0), (25, 0), (26, 0), (27, 0), (28, 0), (29, 0), (30, 0), (31, 0), (32, 0), (33, 0), (34, 0), (35, 0), (36, 0), (37, 0), (38, 0), (39, 0), (40, 0), (41, 0), (42, 0), (43, 0), (44, 0), (45, 0), (46, 0), (47, 0), (48, 0), (49, 0), (50, 0), (51, 0), (52, 0), (53, 0), (54, 0), (54, 1), (55, 0), (56, 0), (57, 0), (58, 0), (59, 0), (60, 0), (60, 1), (61, 0), (62, 0), (63, 0), (64, 0), (65, 0), (66, 0), (67, 0), (68, 0), (69, 0), (70, 0), (71, 0), (72, 0), (73, 0), (74, 0), (75, 0), (76, 0), (76, 1), (76, 2), (77, 0), (78, 0), (79, 0), (80, 0), (81, 0), (82, 0), (83, 0), (84, 0), (85, 0), (86, 0), (87, 0), (88, 0), (89, 0), (90, 0), (91, 0), (92, 0), (92, 1), (92, 2), (93, 0), (94, 0), (95, 0), (96, 0), (97, 0), (98, 0), (99, 0), (100, 0), (101, 0), (102, 0), (103, 0), (104, 0), (105, 0), (106, 0), (107, 0), (107, 1), (108, 0), (109, 0), (110, 0), (111, 0), (111, 1), (112, 0), (113, 0), (114, 0), (115, 0), (116, 0), (116, 1), (117, 0), (118, 0), (119, 0), (120, 0), (121, 0), (122, 0), (123, 0), (124, 0), (125, 0), (126, 0), (127, 0), (128, 0), (129, 0), (130, 0), (131, 0), (132, 0), (133, 0), (134, 0), (135, 0), (136, 0), (137, 0), (138, 0), (139, 0), (140, 0)])  -- artigos ADCT
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- CF:art1
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art3
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0)])  -- CF:art4
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (11, 0), (12, 0), (13, 0), (14, 0), (15, 0), (16, 0), (17, 0), (18, 0), (19, 0), (20, 0), (21, 0), (22, 0), (23, 0), (24, 0), (25, 0), (26, 0), (27, 0), (28, 0), (29, 0), (30, 0), (31, 0), (32, 0), (33, 0), (34, 0), (35, 0), (36, 0), (37, 0), (38, 0), (39, 0), (40, 0), (41, 0), (42, 0), (43, 0), (44, 0), (45, 0), (46, 0), (46, 1), (47, 0), (48, 0), (49, 0), (50, 0), (51, 0), (52, 0), (53, 0), (54, 0), (55, 0), (56, 0), (57, 0), (58, 0), (59, 0), (60, 0), (61, 0), (62, 0), (63, 0), (64, 0), (65, 0), (66, 0), (67, 0), (68, 0), (69, 0), (70, 0), (71, 0), (72, 0), (73, 0), (74, 0), (75, 0), (76, 0), (77, 0), (78, 0), (79, 0), (80, 0), (81, 0)])  -- CF:art5
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- CF:art5:incXXVIII
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- CF:art5:incXXXIV
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art5:incXXXVIII
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- CF:art5:incXLVI
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0)])  -- CF:art5:incXLVI-A
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- CF:art5:incXLVII
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- CF:art5:incLXX
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- CF:art5:incLXXII
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- CF:art5:incLXXVI
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art5
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (11, 0), (12, 0), (13, 0), (14, 0), (15, 0), (16, 0), (17, 0), (18, 0), (19, 0), (20, 0), (21, 0), (22, 0), (23, 0), (24, 0), (25, 0), (26, 0), (27, 0), (28, 0), (29, 0), (30, 0), (31, 0), (32, 0), (33, 0), (34, 0)])  -- CF:art7
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- CF:art7:incXXIX
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- CF:art7
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0)])  -- CF:art8
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- CF:art9
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art12
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0)])  -- CF:art12:incI
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- CF:art12:incII
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- CF:art12
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0)])  -- CF:art12:par3
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art12:par4
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- CF:art12:par4:incII
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- CF:art13
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art14
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (11, 0), (12, 0), (13, 0)])  -- CF:art14
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art14:par1
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0)])  -- CF:art14:par1:incII
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0)])  -- CF:art14:par3
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art14:par3:incVI
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art14:par8
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (3, 1), (4, 0), (5, 0)])  -- CF:art15
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art17
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0)])  -- CF:art17
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art17:par3
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art18
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art19
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (11, 0)])  -- CF:art20
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- CF:art20
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (11, 0), (12, 0), (13, 0), (14, 0), (15, 0), (16, 0), (17, 0), (18, 0), (19, 0), (20, 0), (21, 0), (22, 0), (23, 0), (24, 0), (25, 0), (26, 0)])  -- CF:art21
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0)])  -- CF:art21:incXII
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art21:incXXIII
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (11, 0), (12, 0), (13, 0), (14, 0), (15, 0), (16, 0), (17, 0), (18, 0), (19, 0), (20, 0), (21, 0), (22, 0), (23, 0), (24, 0), (25, 0), (26, 0), (27, 0), (28, 0), (29, 0), (30, 0), (31, 0)])  -- CF:art22
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (11, 0), (12, 0), (13, 0), (14, 0), (15, 0)])  -- CF:art23
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (11, 0), (12, 0), (13, 0), (14, 0), (15, 0), (16, 0), (17, 0), (18, 0), (19, 0), (20, 0)])  -- CF:art24
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art24
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- CF:art25
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art26
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art27
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- CF:art28
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (11, 0), (12, 0), (13, 0), (14, 0)])  -- CF:art29
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (11, 0), (12, 0), (13, 0), (14, 0), (15, 0), (16, 0), (17, 0), (18, 0), (19, 0), (20, 0), (21, 0), (22, 0), (23, 0), (24, 0)])  -- CF:art29:incIV
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0)])  -- CF:art29:incVI
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0)])  -- CF:art29-A
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- CF:art29-A
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art29-A:par2
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0)])  -- CF:art30
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art31
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art32
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- CF:art33
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0)])  -- CF:art34
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- CF:art34:incV
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- CF:art34:incVII
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art35
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art36
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art36
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (11, 0), (12, 0), (13, 0), (14, 0), (15, 0), (16, 0), (17, 0), (18, 0), (19, 0), (20, 0), (21, 0), (22, 0)])  -- CF:art37
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0)])  -- CF:art37:incXVI
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (11, 0), (12, 0), (13, 0), (14, 0), (15, 0), (16, 0)])  -- CF:art37
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art37:par3
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art37:par8
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- CF:art38
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0)])  -- CF:art39
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art39:par1
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (4, 1), (4, 2), (4, 3), (5, 0), (5, 1), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (11, 0), (12, 0), (13, 0), (14, 0), (15, 0), (16, 0), (17, 0), (18, 0), (19, 0), (20, 0), (21, 0), (22, 0)])  -- CF:art40
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art40:par1
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0)])  -- CF:art40:par22
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art41
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art41:par1
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- CF:art42
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art43
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art43:par1
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art43:par2
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- CF:art45
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- CF:art46
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (11, 0), (12, 0), (13, 0), (14, 0), (15, 0)])  -- CF:art48
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (5, 1), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (10, 1), (11, 0), (12, 0), (13, 0), (14, 0), (15, 0), (16, 0), (17, 0), (18, 0)])  -- CF:art49
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- CF:art50
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- CF:art51
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (11, 0), (12, 0), (13, 0), (14, 0), (15, 0)])  -- CF:art52
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0)])  -- CF:art52:incIII
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0)])  -- CF:art53
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art54
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- CF:art54:incI
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art54:incII
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0)])  -- CF:art55
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art55
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art56
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- CF:art56
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0)])  -- CF:art57
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art57:par3
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art57:par6
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art58
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0)])  -- CF:art58:par2
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0)])  -- CF:art59
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art60
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- CF:art60
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art60:par4
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- CF:art61
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art61:par1
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0)])  -- CF:art61:par1:incII
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (11, 0), (12, 0)])  -- CF:art62
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art62:par1
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art62:par1:incI
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art63
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art64
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0)])  -- CF:art66
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- CF:art68
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art68:par1
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (11, 0)])  -- CF:art71
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art71
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- CF:art72
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art73
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art73:par1
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art73:par2
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art74
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- CF:art74
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- CF:art77
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- CF:art81
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (11, 0), (12, 0), (13, 0), (14, 0), (15, 0), (16, 0), (17, 0), (18, 0), (19, 0), (20, 0), (21, 0), (22, 0), (23, 0), (24, 0), (25, 0), (26, 0), (27, 0), (28, 0), (29, 0)])  -- CF:art84
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- CF:art84:incVI
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0)])  -- CF:art85
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art86
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art86:par1
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art87:parunico
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0)])  -- CF:art89
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art90
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- CF:art90
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0)])  -- CF:art91
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- CF:art91
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art91:par1
  , (Nivel.inciso, [(1, 0), (1, 1), (2, 0), (2, 1), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0)])  -- CF:art92
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- CF:art92
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (8, 1), (8, 2), (9, 0), (10, 0), (11, 0), (12, 0), (13, 0), (14, 0), (15, 0)])  -- CF:art93
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- CF:art93:incII
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art95
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- CF:art95:parunico
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art96
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0)])  -- CF:art96:incI
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art96:incII
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art98
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- CF:art98
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- CF:art99
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art99:par2
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (11, 0), (12, 0), (13, 0), (14, 0), (15, 0), (16, 0), (17, 0), (18, 0), (19, 0), (19, 1), (20, 0), (21, 0), (22, 0), (23, 0), (24, 0), (25, 0), (26, 0), (27, 0), (28, 0), (29, 0), (30, 0)])  -- CF:art100
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- CF:art100:par11
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art100:par18
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art100:par21
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art100:par22
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0)])  -- CF:art100:par23
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art100:par27
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art102
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (12, 0), (13, 0), (14, 0), (15, 0), (16, 0), (17, 0), (18, 0)])  -- CF:art102:incI
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- CF:art102:incII
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art102:incIII
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- CF:art102
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0)])  -- CF:art103
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art103
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- CF:art103-A
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (11, 0), (12, 0), (13, 0)])  -- CF:art103-B
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0)])  -- CF:art103-B
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0)])  -- CF:art103-B:par4
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art103-B:par5
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art104:parunico
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art105
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0)])  -- CF:art105:incI
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0)])  -- CF:art105:incII
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0)])  -- CF:art105:incIII
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- CF:art105
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art105:par1
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0)])  -- CF:art105:par3
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art106
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art107
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- CF:art107
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art108
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- CF:art108:incI
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (5, 1), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (11, 0)])  -- CF:art109
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- CF:art109
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art111
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- CF:art111
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art111-A
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- CF:art111-A
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art111-A:par2
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0)])  -- CF:art114
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- CF:art114
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art115
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- CF:art115
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art118
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art119
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- CF:art119:incI
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- CF:art120
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art120:par1
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- CF:art120:par1:incI
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art121
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- CF:art121:par4
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art122
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art123:parunico
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0)])  -- CF:art125
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0)])  -- CF:art127
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art128
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art128:incI
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0)])  -- CF:art128
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art128:par5
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0)])  -- CF:art128:par5:incI
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0)])  -- CF:art128:par5:incII
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0)])  -- CF:art129
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- CF:art129
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0)])  -- CF:art130-A
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- CF:art130-A
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- CF:art130-A:par2
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art130-A:par3
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- CF:art131
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art134
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0)])  -- CF:art136
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art136:par1
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0)])  -- CF:art136:par1:incI
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art136:par3
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art137
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- CF:art138
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0)])  -- CF:art139
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- CF:art142
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0)])  -- CF:art142:par3
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- CF:art143
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0)])  -- CF:art144
  , (Nivel.paragrafo, [(1, 0), (2, 0), (2, 1), (3, 0), (4, 0), (5, 0), (5, 1), (5, 2), (6, 0), (7, 0), (8, 0), (8, 1), (8, 2), (9, 0), (10, 0), (11, 0), (12, 0), (13, 0), (14, 0), (15, 0)])  -- CF:art144
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art144:par1
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- CF:art144:par1:incI
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art144:par2-A
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art144:par8-A
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art144:par8-A:incII
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art144:par10
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art144:par12
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art144:par15
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art144-A
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- CF:art144-A
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art144-A:par2
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0)])  -- CF:art144-A:par2:incIV
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- CF:art144-B
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art145
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art145
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art146
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art146:incIII
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- CF:art146
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art146:par1
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art146:par3
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art148
  , (Nivel.paragrafo, [(1, 0), (1, 1), (1, 2), (1, 3), (2, 0), (3, 0), (4, 0)])  -- CF:art149
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art149:par2
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- CF:art149:par2:incIII
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art149-B
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- CF:art149-C
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0)])  -- CF:art150
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0)])  -- CF:art150:incIII
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- CF:art150:incVI
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0)])  -- CF:art150
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art151
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0)])  -- CF:art153
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0)])  -- CF:art153
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art153:par2
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art153:par3
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art153:par4
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art153:par5
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0)])  -- CF:art153:par6
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art154
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art155
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0)])  -- CF:art155
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0)])  -- CF:art155:par1
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- CF:art155:par1:incIII
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (11, 0), (12, 0)])  -- CF:art155:par2
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- CF:art155:par2:incII
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- CF:art155:par2:incV
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- CF:art155:par2:incVII
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- CF:art155:par2:incVIII
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- CF:art155:par2:incIX
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art155:par2:incX
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0)])  -- CF:art155:par2:incXII
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art155:par4
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0)])  -- CF:art155:par4:incIV
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art155:par6
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- CF:art155:par6:incIII
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art156
  , (Nivel.paragrafo, [(1, 0), (1, 1), (2, 0), (3, 0), (4, 0)])  -- CF:art156
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art156:par1
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art156:par2
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art156:par3
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art156:par4
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (11, 0), (12, 0), (13, 0)])  -- CF:art156-A
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (11, 0), (12, 0), (13, 0)])  -- CF:art156-A:par1
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art156-A:par4
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0)])  -- CF:art156-A:par5
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0)])  -- CF:art156-A:par5:incI
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- CF:art156-A:par5:incII
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0)])  -- CF:art156-A:par5:incV
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0)])  -- CF:art156-A:par6
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0)])  -- CF:art156-A:par6:incI
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- CF:art156-A:par6:incII
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- CF:art156-A:par6:incIII
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art156-A:par7
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art156-A:par9
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art156-B
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0)])  -- CF:art156-B
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0)])  -- CF:art156-B:par2
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art156-B:par3
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- CF:art156-B:par3:incII
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art156-B:par4
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- CF:art156-B:par4:incI
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art157
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art158
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- CF:art158:incIV
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- CF:art158
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art158:par1
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art158:par2
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art159
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0)])  -- CF:art159:incI
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art159
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art159-A
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- CF:art159-A
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art159-A:par4
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- CF:art160
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art160:par1
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art161
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0)])  -- CF:art163
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- CF:art163:incVIII
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- CF:art164
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art165
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (11, 0), (12, 0), (13, 0), (14, 0), (15, 0), (16, 0), (17, 0), (18, 0), (19, 0), (20, 0), (21, 0), (22, 0)])  -- CF:art165
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art165:par5
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art165:par9
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art165:par11
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (9, 1), (10, 0), (11, 0), (12, 0), (13, 0), (14, 0), (15, 0), (16, 0), (17, 0), (18, 0), (19, 0), (20, 0)])  -- CF:art166
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art166:par1
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art166:par3
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0)])  -- CF:art166:par3:incII
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- CF:art166:par3:incIII
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art166:par14
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art166-A
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- CF:art166-A
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art166-A:par1
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art166-A:par2
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art166-A:par4
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (11, 0), (12, 0), (13, 0), (14, 0)])  -- CF:art167
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0)])  -- CF:art167
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0)])  -- CF:art167-A
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art167-A:incIV
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0)])  -- CF:art167-A
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art167-A:par3
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art167-A:par5
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art167-A:par6
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art167-F
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- CF:art167-F
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art167-F:par2
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- CF:art167-G
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- CF:art168
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0)])  -- CF:art169
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art169:par1
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art169:par3
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0)])  -- CF:art170
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art171
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- CF:art171
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art171:par1
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- CF:art171:par1:incII
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- CF:art173
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- CF:art173:par1
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art174
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art175:parunico
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art176
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- CF:art177
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art177
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art177:par2
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art177:par4
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- CF:art177:par4:incI
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art177:par4:incII
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art182
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art182:par4
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- CF:art183
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- CF:art184
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art185
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art186
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0)])  -- CF:art187
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- CF:art187
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- CF:art188
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0)])  -- CF:art192
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- CF:art192:incIII
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- CF:art192
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0)])  -- CF:art194:parunico
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- CF:art195
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0)])  -- CF:art195:incI
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (11, 0), (12, 0), (13, 0), (14, 0), (15, 0), (16, 0), (17, 0), (18, 0), (19, 0)])  -- CF:art195
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art198
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (4, 1), (4, 2), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (11, 0), (12, 0), (13, 0), (14, 0), (15, 0)])  -- CF:art198
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art198:par2
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art198:par3
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art199
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0)])  -- CF:art200
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- CF:art201
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (8, 1), (9, 0), (9, 1), (10, 0), (11, 0), (12, 0), (13, 0), (14, 0), (15, 0), (16, 0)])  -- CF:art201
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art201:par1
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art201:par7
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0)])  -- CF:art202
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0)])  -- CF:art203
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art204
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art204:parunico
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0)])  -- CF:art206
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- CF:art207
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0)])  -- CF:art208
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- CF:art208
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art209
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- CF:art210
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0)])  -- CF:art211
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0)])  -- CF:art212
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (11, 0), (12, 0), (13, 0), (14, 0), (15, 0)])  -- CF:art212-A
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0)])  -- CF:art212-A:incII
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0)])  -- CF:art212-A:incV
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- CF:art212-A:incX
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- CF:art212-A
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art212-A:par1
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art213
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- CF:art213
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0)])  -- CF:art214
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- CF:art215
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- CF:art215:par3
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- CF:art216
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0)])  -- CF:art216
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- CF:art216:par6
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art216-A
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (11, 0), (12, 0)])  -- CF:art216-A:par1
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0)])  -- CF:art216-A:par2
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art217
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- CF:art217
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0)])  -- CF:art218
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- CF:art219-B
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0)])  -- CF:art220
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art220:par3
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- CF:art221
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- CF:art222
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- CF:art223
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0)])  -- CF:art225
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0)])  -- CF:art225:par1
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0)])  -- CF:art226
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0)])  -- CF:art227
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art227:par1
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0)])  -- CF:art227:par3
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- CF:art227:par8
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- CF:art230
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0)])  -- CF:art231
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- CF:art233
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (11, 0)])  -- CF:art235
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- CF:art235:incV
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- CF:art235:incIX
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- CF:art236
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (3, 1), (4, 0), (5, 0)])  -- CF:art239
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- CF:art242
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- ADCT:art2
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- ADCT:art4
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- ADCT:art5
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- ADCT:art6
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- ADCT:art8
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- ADCT:art10
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- ADCT:art10:incII
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art10
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- ADCT:art12
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0)])  -- ADCT:art13
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- ADCT:art13:par3
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- ADCT:art14
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art16
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- ADCT:art17
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art19
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- ADCT:art25
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- ADCT:art25
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art25:par1
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- ADCT:art26
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (11, 0)])  -- ADCT:art27
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- ADCT:art27:par2
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- ADCT:art29
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (11, 0), (12, 0)])  -- ADCT:art34
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art34:par2
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art34:par10
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- ADCT:art35
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- ADCT:art35:par1
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art35:par2
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- ADCT:art38
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art38:par2
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art41
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- ADCT:art42
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art44
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- ADCT:art46:parunico
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- ADCT:art47
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0)])  -- ADCT:art47
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- ADCT:art47:par3
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- ADCT:art49
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art51
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- ADCT:art52
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0)])  -- ADCT:art53
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art54
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- ADCT:art57
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0)])  -- ADCT:art60
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- ADCT:art60
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0)])  -- ADCT:art60:par1
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- ADCT:art60:par2
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art71
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0)])  -- ADCT:art72
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- ADCT:art72
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- ADCT:art74
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art75
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0)])  -- ADCT:art76
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- ADCT:art76-A:parunico
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- ADCT:art76-B
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- ADCT:art76-B
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- ADCT:art76-B:par1
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art77
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- ADCT:art77:incI
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- ADCT:art77
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- ADCT:art78
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0)])  -- ADCT:art80
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- ADCT:art80
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art81
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- ADCT:art82
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art84
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art84:par2
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- ADCT:art84:par3
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art85
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art85:incI
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- ADCT:art85:incII
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art85
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art86
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art86
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- ADCT:art87
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- ADCT:art88
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- ADCT:art89
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- ADCT:art90
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- ADCT:art91
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0)])  -- ADCT:art92-B
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- ADCT:art92-B:par3
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (11, 0), (12, 0), (13, 0), (14, 0), (15, 0), (16, 0), (16, 1), (17, 0), (18, 0)])  -- ADCT:art97
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- ADCT:art97:par1
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- ADCT:art97:par2
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- ADCT:art97:par2:incI
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- ADCT:art97:par2:incII
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- ADCT:art97:par3
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art97:par8
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0)])  -- ADCT:art97:par9
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- ADCT:art97:par10
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- ADCT:art97:par10:incIV
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- ADCT:art97:par12
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- ADCT:art98
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- ADCT:art99
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0)])  -- ADCT:art101
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- ADCT:art101:par1
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- ADCT:art101:par2
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- ADCT:art101:par2:incII
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- ADCT:art101:par4
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- ADCT:art102
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- ADCT:art104
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art105
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art107-A
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0)])  -- ADCT:art107-A
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- ADCT:art107-A:par8
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- ADCT:art115
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art115
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (11, 0), (12, 0)])  -- ADCT:art116
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- ADCT:art116:par3
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0)])  -- ADCT:art116:par12
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0)])  -- ADCT:art116:par12:incVI
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art117
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art120:parunico
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art120:parunico:incI
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- ADCT:art120:parunico:incIII
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- ADCT:art125
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- ADCT:art125:par3
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art126
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- ADCT:art126:incI
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- ADCT:art126:incIII
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- ADCT:art128
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art128
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art130
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art130:incI
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- ADCT:art130:incII
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0)])  -- ADCT:art130
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- ADCT:art130:par3
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0)])  -- ADCT:art130:par3:incV
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- ADCT:art130:par6
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0)])  -- ADCT:art131
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art131:par1
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art131:par2
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- ADCT:art131:par2:incI
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- ADCT:art131:par2:incII
  , (Nivel.alinea, [(1, 0), (2, 0)])  -- ADCT:art131:par2:incIII
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art131:par5
  , (Nivel.alinea, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art131:par5:incI
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- ADCT:art132
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art132
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- ADCT:art132:par1
  , (Nivel.paragrafo, [(1, 0), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0)])  -- ADCT:art134
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- ADCT:art134:par1
  , (Nivel.inciso, [(1, 0), (2, 0)])  -- ADCT:art134:par3
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art134:par6
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0), (4, 0)])  -- ADCT:art136
  , (Nivel.inciso, [(1, 0), (2, 0), (3, 0)])  -- ADCT:art139
  , (Nivel.paragrafo, [(1, 0), (2, 0)])  -- ADCT:art140
]

/-- 186 pares (algarismos, extenso). -/
def numerais : List (Nat × List String) := [
    (8, ["oito"])  -- CF:art7:incXIII
  , (40, ["quarenta"])  -- CF:art7:incXIII
  , (5, ["cinco"])  -- CF:art7:incXXV
  , (2, ["dois"])  -- CF:art7:par2
  , (1, ["um"])  -- CF:art7:par2
  , (1, ["uma"])  -- CF:art7:par2
  , (90, ["noventa"])  -- CF:art14:par12
  , (4, ["quatro"])  -- CF:art28:caput
  , (9, ["nove"])  -- CF:art29:incIV:alia
  , (15000, ["quinze", "mil"])  -- CF:art29:incIV:alia
  , (11, ["onze"])  -- CF:art29:incIV:alib
  , (15000, ["quinze", "mil"])  -- CF:art29:incIV:alib
  , (30000, ["trinta", "mil"])  -- CF:art29:incIV:alib
  , (13, ["treze"])  -- CF:art29:incIV:alic
  , (30000, ["trinta", "mil"])  -- CF:art29:incIV:alic
  , (50000, ["cinquenta", "mil"])  -- CF:art29:incIV:alic
  , (15, ["quinze"])  -- CF:art29:incIV:alid
  , (50000, ["cinquenta", "mil"])  -- CF:art29:incIV:alid
  , (80000, ["oitenta", "mil"])  -- CF:art29:incIV:alid
  , (17, ["dezessete"])  -- CF:art29:incIV:alie
  , (80000, ["oitenta", "mil"])  -- CF:art29:incIV:alie
  , (120000, ["cento", "e", "vinte", "mil"])  -- CF:art29:incIV:alie
  , (19, ["dezenove"])  -- CF:art29:incIV:alif
  , (120000, ["cento", "e", "vinte", "mil"])  -- CF:art29:incIV:alif
  , (160000, ["cento", "sessenta", "mil"])  -- CF:art29:incIV:alif
  , (21, ["vinte", "e", "um"])  -- CF:art29:incIV:alig
  , (160000, ["cento", "e", "sessenta", "mil"])  -- CF:art29:incIV:alig
  , (300000, ["trezentos", "mil"])  -- CF:art29:incIV:alig
  , (23, ["vinte", "e", "três"])  -- CF:art29:incIV:alih
  , (300000, ["trezentos", "mil"])  -- CF:art29:incIV:alih
  , (450000, ["quatrocentos", "e", "cinquenta", "mil"])  -- CF:art29:incIV:alih
  , (25, ["vinte", "e", "cinco"])  -- CF:art29:incIV:alii
  , (450000, ["quatrocentos", "e", "cinquenta", "mil"])  -- CF:art29:incIV:alii
  , (600000, ["seiscentos", "mil"])  -- CF:art29:incIV:alii
  , (27, ["vinte", "e", "sete"])  -- CF:art29:incIV:alij
  , (600000, ["seiscentos", "mil"])  -- CF:art29:incIV:alij
  , (750000, ["setecentos", "cinquenta", "mil"])  -- CF:art29:incIV:alij
  , (29, ["vinte", "e", "nove"])  -- CF:art29:incIV:alik
  , (750000, ["setecentos", "e", "cinquenta", "mil"])  -- CF:art29:incIV:alik
  , (900000, ["novecentos", "mil"])  -- CF:art29:incIV:alik
  , (31, ["trinta", "e", "um"])  -- CF:art29:incIV:alil
  , (900000, ["novecentos", "mil"])  -- CF:art29:incIV:alil
  , (1050000, ["um", "milhão", "e", "cinquenta", "mil"])  -- CF:art29:incIV:alil
  , (33, ["trinta", "e", "três"])  -- CF:art29:incIV:alim
  , (1050000, ["um", "milhão", "e", "cinquenta", "mil"])  -- CF:art29:incIV:alim
  , (1200000, ["um", "milhão", "e", "duzentos", "mil"])  -- CF:art29:incIV:alim
  , (35, ["trinta", "e", "cinco"])  -- CF:art29:incIV:alin
  , (1200000, ["um", "milhão", "e", "duzentos", "mil"])  -- CF:art29:incIV:alin
  , (1350000, ["um", "milhão", "e", "trezentos", "e", "cinquenta", "mil"])  -- CF:art29:incIV:alin
  , (37, ["trinta", "e", "sete"])  -- CF:art29:incIV:alio
  , (1350000, ["um", "milhão", "e", "trezentos", "e", "cinquenta", "mil"])  -- CF:art29:incIV:alio
  , (1500000, ["um", "milhão", "e", "quinhentos", "mil"])  -- CF:art29:incIV:alio
  , (39, ["trinta", "e", "nove"])  -- CF:art29:incIV:alip
  , (1500000, ["um", "milhão", "e", "quinhentos", "mil"])  -- CF:art29:incIV:alip
  , (1800000, ["um", "milhão", "e", "oitocentos", "mil"])  -- CF:art29:incIV:alip
  , (41, ["quarenta", "e", "um"])  -- CF:art29:incIV:aliq
  , (1800000, ["um", "milhão", "e", "oitocentos", "mil"])  -- CF:art29:incIV:aliq
  , (2400000, ["dois", "milhões", "e", "quatrocentos", "mil"])  -- CF:art29:incIV:aliq
  , (43, ["quarenta", "e", "três"])  -- CF:art29:incIV:alir
  , (2400000, ["dois", "milhões", "e", "quatrocentos", "mil"])  -- CF:art29:incIV:alir
  , (3000000, ["três", "milhões"])  -- CF:art29:incIV:alir
  , (45, ["quarenta", "e", "cinco"])  -- CF:art29:incIV:alis
  , (3000000, ["três", "milhões"])  -- CF:art29:incIV:alis
  , (4000000, ["quatro", "milhões"])  -- CF:art29:incIV:alis
  , (47, ["quarenta", "e", "sete"])  -- CF:art29:incIV:alit
  , (4000000, ["quatro", "milhões"])  -- CF:art29:incIV:alit
  , (5000000, ["cinco", "milhões"])  -- CF:art29:incIV:alit
  , (49, ["quarenta", "e", "nove"])  -- CF:art29:incIV:aliu
  , (5000000, ["cinco", "milhões"])  -- CF:art29:incIV:aliu
  , (6000000, ["seis", "milhões"])  -- CF:art29:incIV:aliu
  , (51, ["cinquenta", "e", "um"])  -- CF:art29:incIV:aliv
  , (6000000, ["seis", "milhões"])  -- CF:art29:incIV:aliv
  , (7000000, ["sete", "milhões"])  -- CF:art29:incIV:aliv
  , (53, ["cinquenta", "e", "três"])  -- CF:art29:incIV:aliw
  , (7000000, ["sete", "milhões"])  -- CF:art29:incIV:aliw
  , (8000000, ["oito", "milhões"])  -- CF:art29:incIV:aliw
  , (55, ["cinquenta", "e", "cinco"])  -- CF:art29:incIV:alix
  , (8000000, ["oito", "milhões"])  -- CF:art29:incIV:alix
  , (100000, ["cem", "mil"])  -- CF:art29-A:incI
  , (100000, ["cem", "mil"])  -- CF:art29-A:incII
  , (300000, ["trezentos", "mil"])  -- CF:art29-A:incII
  , (300001, ["trezentos", "mil", "e", "um"])  -- CF:art29-A:incIII
  , (500000, ["quinhentos", "mil"])  -- CF:art29-A:incIII
  , (500001, ["quinhentos", "mil", "e", "um"])  -- CF:art29-A:incIV
  , (3000000, ["três", "milhões"])  -- CF:art29-A:incIV
  , (3000001, ["três", "milhões", "e", "um"])  -- CF:art29-A:incV
  , (8000000, ["oito", "milhões"])  -- CF:art29-A:incV
  , (8000001, ["oito", "milhões", "e", "um"])  -- CF:art29-A:incVI
  , (70, ["setenta"])  -- CF:art40:par1:incII
  , (75, ["setenta", "e", "cinco"])  -- CF:art40:par1:incII
  , (62, ["sessenta", "e", "dois"])  -- CF:art40:par1:incIII
  , (65, ["sessenta", "e", "cinco"])  -- CF:art40:par1:incIII
  , (5, ["cinco"])  -- CF:art40:par5
  , (57, ["cinquenta", "e", "sete"])  -- CF:art40:par5-A
  , (60, ["sessenta"])  -- CF:art40:par5-A
  , (25, ["vinte", "e", "cinco"])  -- CF:art40:par5-A
  , (2, ["dois"])  -- CF:art57:par4
  , (4, ["quatro"])  -- CF:art82:caput
  , (170, ["cento", "e", "setenta"])  -- CF:art96:parunico
  , (2, ["dois"])  -- CF:art96:parunico
  , (1, ["uma"])  -- CF:art96:parunico
  , (60, ["sessenta"])  -- CF:art100:par2
  , (30, ["trinta"])  -- CF:art100:par10
  , (11, ["onze"])  -- CF:art100:par18
  , (12, ["doze"])  -- CF:art100:par19
  , (5, ["cinco"])  -- CF:art100:par19
  , (10, ["dez"])  -- CF:art100:par24
  , (15, ["quinze"])  -- CF:art103-B:caput
  , (2, ["dois"])  -- CF:art103-B:caput
  , (1, ["uma"])  -- CF:art103-B:caput
  , (500, ["quinhentos"])  -- CF:art105:par3:incIII
  , (20, ["vinte"])  -- CF:art155:par6:incIII:alie
  , (27, ["vinte", "e", "sete"])  -- CF:art156-B:par3:incI
  , (27, ["vinte", "e", "sete"])  -- CF:art156-B:par3:incII
  , (14, ["quatorze"])  -- CF:art156-B:par3:incII:alia
  , (13, ["treze"])  -- CF:art156-B:par3:incII:alib
  , (10, ["dez"])  -- CF:art158:par1:incII
  , (2, ["dois"])  -- CF:art165:par12
  , (1, ["um"])  -- CF:art166:par20
  , (12, ["doze"])  -- CF:art167-A:caput
  , (180, ["cento", "e", "oitenta"])  -- CF:art167-A:par3:incII
  , (60, ["sessenta"])  -- CF:art195:par11
  , (2, ["dois"])  -- CF:art198:par9
  , (65, ["sessenta", "e", "cinco"])  -- CF:art201:par7:incI
  , (62, ["sessenta", "e", "dois"])  -- CF:art201:par7:incI
  , (60, ["sessenta"])  -- CF:art201:par7:incII
  , (55, ["cinquenta", "e", "cinco"])  -- CF:art201:par7:incII
  , (5, ["cinco"])  -- CF:art201:par8
  , (57, ["cinquenta", "e", "sete"])  -- CF:art201:par8-A
  , (60, ["sessenta"])  -- CF:art201:par8-A
  , (25, ["vinte", "e", "cinco"])  -- CF:art201:par8-A
  , (1, ["um"])  -- CF:art201:par13
  , (4, ["quatro"])  -- CF:art208:incI
  , (17, ["dezessete"])  -- CF:art208:incI
  , (5, ["cinco"])  -- CF:art208:incIV
  , (10, ["dez"])  -- CF:art212-A:incV:alia
  , (2, ["duas"])  -- CF:art239:par3
  , (1, ["um"])  -- CF:art239:par3
  , (5, ["cinco"])  -- ADCT:art18-A:caput
  , (40, ["quarenta"])  -- ADCT:art42:caput
  , (2, ["dois"])  -- ADCT:art60:par1:incI
  , (5, ["cinco"])  -- ADCT:art60:par1:incII
  , (9, ["nove"])  -- ADCT:art60:par1:incV
  , (2, ["dois"])  -- ADCT:art60:par2:incIII
  , (10, ["dez"])  -- ADCT:art60-A:caput
  , (50, ["cinquenta"])  -- ADCT:art92-A:caput
  , (3, ["três"])  -- ADCT:art92-B:par4
  , (15, ["quinze"])  -- ADCT:art97:par1:incII
  , (11, ["onze"])  -- ADCT:art97:par3
  , (2, ["dois"])  -- ADCT:art97:par7
  , (180, ["cento", "e", "oitenta"])  -- ADCT:art97:par12
  , (40, ["quarenta"])  -- ADCT:art97:par12:incI
  , (30, ["trinta"])  -- ADCT:art97:par12:incII
  , (15, ["quinze"])  -- ADCT:art97:par14
  , (60, ["sessenta"])  -- ADCT:art97:par18
  , (8, ["oito"])  -- ADCT:art98:par1
  , (75, ["setenta", "e", "cinco"])  -- ADCT:art100:caput
  , (11, ["onze"])  -- ADCT:art101:par1
  , (60, ["sessenta"])  -- ADCT:art107-A:par8:incII
  , (300, ["trezentas"])  -- ADCT:art115:caput
  , (15, ["quinze"])  -- ADCT:art115:caput
  , (15, ["quinze"])  -- ADCT:art115:par2
  , (3, ["três"])  -- ADCT:art115:par3
  , (6, ["seis"])  -- ADCT:art115:par3
  , (300, ["trezentas"])  -- ADCT:art116:caput
  , (18, ["dezoito"])  -- ADCT:art116:par3:incII
  , (18, ["dezoito"])  -- ADCT:art116:par3:incIII
  , (18, ["dezoito"])  -- ADCT:art116:par3:incIV
  , (3, ["três"])  -- ADCT:art116:par6
  , (6, ["seis"])  -- ADCT:art116:par6
  , (300, ["trezentas"])  -- ADCT:art116:par10
  , (60, ["sessenta"])  -- ADCT:art116:par11
  , (300, ["trezentas"])  -- ADCT:art116-A:caput
  , (20, ["vinte"])  -- ADCT:art121:caput
  , (60, ["sessenta"])  -- ADCT:art121:caput
  , (5, ["cinco"])  -- ADCT:art121:parunico
  , (60, ["sessenta"])  -- ADCT:art125:par2
  , (10, ["dez"])  -- ADCT:art130:par3:incV:alia
  , (5, ["cinco"])  -- ADCT:art130:par3:incV:alib
  , (10, ["dez"])  -- ADCT:art130:par3:incV:alic
  , (3, ["três"])  -- ADCT:art130:par3:incV:alic
  , (10, ["dez"])  -- ADCT:art130:par3:incV:alid
  , (4, ["quatro"])  -- ADCT:art130:par3:incV:alid
  , (1, ["um"])  -- ADCT:art130:par3:incV:alie
  , (3, ["três"])  -- ADCT:art132:incII
  , (240, ["duzentos", "e", "quarenta"])  -- ADCT:art134:par3:incII
]

/-- Índices de dispositivos citados nos teoremas de exemplo (conferidos contra `rotulos` nas provas). -/
def i_cf144_I : Nat := 1551  -- CF:art144:incI
def i_cf144_III : Nat := 1553  -- CF:art144:incIII
def i_cf144_VI : Nat := 1556  -- CF:art144:incVI
def i_cf144_VII : Nat := 1557  -- CF:art144:incVII
def i_cf144A_par5 : Nat := 1617  -- CF:art144-A:par5
def i_adct107 : Nat := 3246  -- ADCT:art107:caput
def i_adct107A_par6 : Nat := 3256  -- ADCT:art107-A:par6
def i_adct121_parunico : Nat := 3334  -- ADCT:art121:parunico

/-! ## Textos de apoio aos erros graves (palavras em minúsculas, na ordem do texto) -/
/-- CF:art144:par8-A -/
def p_cf144_8A : List String := ["os", "municípios", "poderão", "constituir", "polícias", "municipais", "de", "natureza", "civil", "organizadas", "em", "carreira", "para", "a", "realização", "de", "ações", "de", "policiamento", "ostensivo", "e", "comunitário", "obedecido", "o", "seguinte"]
def i_cf144_8A : Nat := 1578
/-- CF:art144:par8-A:incI -/
def p_cf144_8A_I : List String := ["será", "realizada", "a", "acreditação", "periódica", "pelo", "conselho", "estadual", "de", "segurança", "pública", "e", "defesa", "social", "em", "conformidade", "com", "a", "padronização", "nacional", "prevista", "em", "lei", "federal"]
def i_cf144_8A_I : Nat := 1579
/-- CF:art144:par8-A:incII -/
def p_cf144_8A_II : List String := ["para", "a", "criação", "da", "polícia", "municipal", "são", "elegíveis", "os", "municípios", "que"]
def i_cf144_8A_II : Nat := 1580
/-- CF:art144:par8-A:incII:alia -/
def p_cf144_8A_II_a : List String := ["demonstrem", "capacidade", "financeira", "por", "meio", "de", "receita", "própria", "compatível", "com", "a", "manutenção", "da", "corporação"]
def i_cf144_8A_II_a : Nat := 1581
/-- CF:art144:par8-A:incII:alib -/
def p_cf144_8A_II_b : List String := ["demonstrem", "o", "cumprimento", "integral", "da", "legislação", "a", "que", "se", "refere", "o", "8º", "deste", "artigo", "na", "hipótese", "de", "já", "existir", "guarda", "municipal"]
def i_cf144_8A_II_b : Nat := 1582
/-- CF:art144:par8-A:incII:alic -/
def p_cf144_8A_II_c : List String := ["realizem", "a", "formação", "de", "acordo", "com", "os", "parâmetros", "nacionais", "básicos"]
def i_cf144_8A_II_c : Nat := 1583
/-- CF:art144:par8-A:incII:alid -/
def p_cf144_8A_II_d : List String := ["já", "tenham", "realizado", "a", "pactuação", "prevista", "no", "inciso", "i", "deste", "parágrafo", "que", "assegure", "a", "integração", "das", "ações", "de", "policiamento", "ostensivo", "e", "comunitário"]
def i_cf144_8A_II_d : Nat := 1584
/-- CF:art144:par8-A:incIII -/
def p_cf144_8A_III : List String := ["é", "vedada", "a", "coexistência", "no", "âmbito", "do", "mesmo", "município", "de", "órgão", "municipal", "de", "segurança", "pública", "com", "atribuições", "sobrepostas"]
def i_cf144_8A_III : Nat := 1585
/-- ADCT:art115:caput -/
def p_adct115 : List String := ["fica", "excepcionalmente", "autorizado", "o", "parcelamento", "das", "contribuições", "previdenciárias", "e", "dos", "demais", "débitos", "dos", "estados", "do", "distrito", "federal", "e", "dos", "municípios", "incluídas", "suas", "autarquias", "e", "fundações", "com", "os", "respectivos", "regimes", "próprios", "de", "previdência", "social", "com", "vencimento", "até", "31", "de", "agosto", "de", "2025", "inclusive", "os", "parcelados", "anteriormente", "no", "prazo", "máximo", "de", "300", "trezentas", "prestações", "mensais", "mediante", "autorização", "em", "lei", "específica", "do", "ente", "federativo", "desde", "que", "comprovem", "em", "até", "15", "quinze", "meses", "após", "a", "data", "da", "promulgação", "da", "alteração", "deste", "caput", "ter", "aderido", "ao", "programa", "de", "regularidade", "previdenciária", "junto", "ao", "ministério", "da", "previdência", "social", "e", "alterado", "a", "respectiva", "legislação", "do", "regime", "próprio", "de", "previdência", "social", "para", "atendimento", "das", "seguintes", "condições", "cumulativamente"]
def i_adct115 : Nat := 3273
/-- ADCT:art116:caput -/
def p_adct116 : List String := ["fica", "excepcionalmente", "autorizado", "o", "parcelamento", "dos", "débitos", "decorrentes", "de", "contribuições", "previdenciárias", "dos", "municípios", "incluídas", "suas", "autarquias", "e", "fundações", "com", "o", "regime", "geral", "de", "previdência", "social", "com", "vencimento", "até", "31", "de", "agosto", "de", "2025", "ainda", "que", "em", "fase", "de", "execução", "fiscal", "ajuizada", "inclusive", "os", "decorrentes", "do", "descumprimento", "de", "obrigações", "acessórias", "e", "os", "que", "tenham", "sido", "objeto", "de", "parcelamento", "anterior", "não", "integralmente", "quitado", "no", "prazo", "máximo", "de", "300", "trezentas", "prestações", "mensais"]
def i_adct116 : Nat := 3281
/-- ADCT:art116-A:caput -/
def p_adct116A : List String := ["fica", "excepcionalmente", "autorizado", "o", "parcelamento", "dos", "débitos", "decorrentes", "de", "contribuições", "previdenciárias", "dos", "consórcios", "públicos", "intermunicipais", "com", "o", "regime", "geral", "de", "previdência", "social", "até", "31", "de", "agosto", "de", "2025", "ainda", "que", "em", "fase", "de", "execução", "fiscal", "ajuizada", "inclusive", "os", "decorrentes", "do", "descumprimento", "de", "obrigações", "acessórias", "e", "os", "que", "tenham", "sido", "objeto", "de", "parcelamento", "anterior", "não", "integralmente", "quitado", "no", "prazo", "máximo", "de", "300", "trezentas", "prestações", "mensais"]
def i_adct116A : Nat := 3314
/-- ADCT:art117:caput -/
def p_adct117 : List String := ["a", "formalização", "dos", "parcelamentos", "de", "que", "tratam", "os", "arts", "115", "116", "e", "116-a", "deste", "ato", "das", "disposições", "constitucionais", "transitórias", "deverá", "ocorrer", "até", "31", "de", "agosto", "de", "2026", "e", "ficará", "condicionada", "à", "autorização", "de", "vinculação", "do", "fundo", "de", "participação", "dos", "municípios", "para", "fins", "de", "pagamento", "das", "prestações", "acordadas", "nos", "termos", "de", "parcelamento", "observada", "a", "seguinte", "ordem", "de", "preferência"]
def i_adct117 : Nat := 3316
/-- ADCT:art123:caput -/
def p_adct123 : List String := ["todos", "os", "termos", "de", "credenciamentos", "contratos", "aditivos", "e", "outras", "formas", "de", "ajuste", "de", "permissão", "lotérica", "em", "vigor", "indistintamente", "na", "data", "de", "publicação", "deste", "dispositivo", "destinados", "a", "viabilizar", "a", "venda", "de", "serviços", "lotéricos", "disciplinados", "em", "lei", "ou", "em", "outros", "instrumentos", "de", "alcance", "específico", "terão", "assegurado", "prazo", "de", "vigência", "adicional", "contado", "do", "término", "do", "prazo", "do", "instrumento", "vigente", "independentemente", "da", "data", "de", "seu", "termo", "inicial"]
def i_adct123 : Nat := 3336
/-- CF:art159:incI:alia -/
def p_cf159_I_a : List String := ["vinte", "e", "um", "inteiros", "e", "cinco", "décimos", "por", "cento", "ao", "fundo", "de", "participação", "dos", "estados", "e", "do", "distrito", "federal"]
def i_cf159_I_a : Nat := 1942
/-- CF:art159:incI:alib -/
def p_cf159_I_b : List String := ["vinte", "e", "dois", "inteiros", "e", "cinco", "décimos", "por", "cento", "ao", "fundo", "de", "participação", "dos", "municípios"]
def i_cf159_I_b : Nat := 1943
/-- CF:art135:caput -/
def p_cf135 : List String := ["os", "servidores", "integrantes", "das", "carreiras", "disciplinadas", "nas", "seções", "ii", "e", "iii", "deste", "capítulo", "serão", "remunerados", "na", "forma", "do", "art", "39", "4º"]
def i_cf135 : Nat := 1495

/-- Dispositivos do art. 123 do ADCT: ['ADCT:art123:caput']. -/
def dispositivosADCT123 : List Nat := [3336]

/-- Títulos vigentes das Seções do Capítulo IV do Título IV (Das Funções Essenciais à Justiça). -/
def secoesFuncoesEssenciais : List (Nat × List String) := [(1, ["do", "ministério", "público"]), (2, ["da", "advocacia", "pública"]), (3, ["da", "advocacia"]), (4, ["da", "defensoria", "pública"])]
/-- Títulos em 1998, quando a EC 19 deu ao art. 135 a redação atual. O da Seção II é da própria EC 19;
    o da Seção III foi trocado pela EC 80/2014 e aparece riscado no HTML do Planalto. A Seção IV não existia. -/
def secoesFuncoesEssenciais1998 : List (Nat × List String) := [(1, ["do", "ministério", "público"]), (2, ["da", "advocacia", "pública"]), (3, ["da", "advocacia", "e", "da", "defensoria", "pública"])]

/-- Contagens de referência, calculadas pelo pipeline em Python, para o Lean reconferir. -/
def esperadoVigentes : Nat := 3383

end CF88.Dados