import json, re
from collections import Counter, OrderedDict
from pathlib import Path
D=Path('data')
units={u['id']:u for u in json.loads((D/'cf88.json').read_text())}
A=json.loads((D/'achados.json').read_text())

def human(uid):
    p=uid.split(':'); parte=p[0]; s=[]
    for x in p[1:]:
        if x.startswith('art'):
            n=x[3:]; s.append(f"art. {n}{'º' if re.fullmatch(r'\d',n) else ''}")
        elif x=='caput': pass
        elif x=='parunico': s.append('parágrafo único')
        elif x.startswith('par'): n=x[3:]; s.append(f"§ {n}{'º' if re.fullmatch(r'\d(-[A-Z])?',n) else ''}".replace('º-','º-'))
        elif x.startswith('inc'): s.append(x[3:])
        elif x.startswith('ali'): s.append(f"“{x[3:]}”")
    return ('ADCT, ' if parte=='ADCT' else 'CF, ')+', '.join(s)

# custom texts for script reference findings
REF={
 'CF:art144-A:par5':("forte","Remete aos “incisos I a VI do caput do art. 144”. A própria EC 142/2026 revogou o inciso III (art. 5º da EC) e incluiu o inciso VII, polícias municipais (art. 1º da EC): a faixa cita um inciso que não existe mais e deixa de fora o único órgão novo. Confirmado no texto publicado da EC 142."),
 'CF:art40:par4-B':("lapso","Remete aos “incisos I a IV do caput do art. 144”; o inciso III foi revogado pela EC 142/2026, que alterou o mesmo art. 40 (§ 7º, citando o § 4º-B) sem ajustar a faixa."),
 'ADCT:art107-A:par6':("forte","Exclui despesas “dos limites estabelecidos no art. 107” do ADCT — o teto de gastos, revogado pelo art. 9º da EC 126/2022 após a sanção da LC 200/2023."),
 'ADCT:art120:parunico:incI:alib':("lapso","Remete ao “inciso I do caput do art. 107” do ADCT, revogado (EC 126/2022, art. 9º)."),
 'ADCT:art121:parunico':("forte","Incluído pela própria EC 126/2022, destina os valores abandonados do PIS-Pasep a despesas “de que trata o § 6º-B do art. 107” e fora “dos limites previstos no art. 107” — artigo que a mesma emenda mandou revogar (art. 9º), revogação consumada com a LC 200/2023."),
 'ADCT:art10:par3':("lapso","Remete à comprovação “na forma do art. 233”, revogado pela EC 28/2000 (norma transitória já exaurida)."),
 'ADCT:art34:par6':("lapso","Cita “arts. 155, I, ‘a’ e ‘b’” na numeração original de 1988; a EC 3/1993 reorganizou o art. 155, que hoje não tem alíneas no inciso I (norma exaurida em 1989)."),
 'ADCT:art34:par8':("lapso","Cita o “art. 155, I, ‘b’” (ICMS na numeração original); hoje o ICMS está no art. 155, II (norma exaurida)."),
 'ADCT:art71:caput':("lapso","Cita o “§ 3º do art. 60” do ADCT, na redação da EC 14/1996; o art. 60 foi reescrito pelas EC 53/2006 e 108/2020 e não tem mais § 3º (FSE, exaurido em 1999)."),
}
SUBLBL={'ponto_no_meio':'Ponto final no meio da lista','fim_de_lista_sem_ponto':'Lista termina com “;”'}
out=OrderedDict()
for x in A:
    if x['sub']=='pontuacao_dupla': continue
    uid=x['id']
    if x['classe']=='remissao' and x['metodo']=='script':
        key=('ref',uid)
        if key in out: continue
        g,m=REF.get(uid,("lapso",x['msg']))
        out[key]=dict(id=uid,classe='remissao',tipo='Remissão a dispositivo revogado ou inexistente',grav=g,origem=x.get('origem_redacao'),msg=m,metodo='script + conferência')
    elif x['classe']=='pontuacao':
        m=re.search(r'Emenda Constitucional(?: de Revisão)? nº (\d+)',x['msg'])
        t=units[uid]['texto']
        msg=(f"Termina com ponto (“…{t[-60:]}”), mas a {('ECR' if 'Revisão' in x['msg'] else 'EC')} {m.group(1)} acrescentou depois dele um novo item sem trocar o ponto por ponto e vírgula." if m else f"Item não final da enumeração termina com ponto: “…{t[-60:]}”.") if x['sub']=='ponto_no_meio' else f"Último item vigente da enumeração termina com ponto e vírgula: “…{t[-60:]}”."
        out[('p',uid)]=dict(id=uid,classe='pontuacao',tipo=SUBLBL[x['sub']],grav='lapso',origem=('EC '+m.group(1)) if m else x.get('origem_redacao'),msg=msg,metodo='script',causada_por=('EC '+m.group(1)) if m else None)
    else:
        T={'valores':'Valores ou faixas conflitantes','regras':'Regras conflitantes ou inaplicáveis','texto':'Lapso de redação','temporal':'Norma temporária no corpo permanente','remissao':'Remissão desatualizada'}
        out[('s',uid)]=dict(id=uid,classe=x['classe'],tipo=T[x['classe']],grav=x.get('gravidade','lapso'),origem=x.get('origem_redacao'),msg=x['msg'],metodo='leitura + 2ª leitura')
rows=list(out.values())
for r in rows:
    u=units[r['id']]; r['local']=human(r['id']); r['parte']=u['parte']; r['art']=u['art']; r['texto']=u['texto'][:420]
    r['resp']=r.get('causada_por') or r['origem']
# article list for map
arts=[(u['parte'],u['art']) for u in units.values() if u['tipo']=='caput']
seen=[];[seen.append(a) for a in arts if a not in seen]
stats=dict(unidades=sum(1 for u in units.values() if u['tipo']!='orfao' and not u['revogado']),
  remissoes=len(json.loads((D/'refs.json').read_text())), pares_numerais=339, artigos=len(seen))
json.dump(dict(rows=rows,arts=seen,stats=stats),open(D/'report.json','w'),ensure_ascii=False)
print(len(rows),Counter(r['classe'] for r in rows),Counter(r['grav'] for r in rows))
print(Counter(r['resp'] for r in rows).most_common(12)); print(stats)

# ---- v3: títulos for the map + curated copy for the strong findings ----
import re as _re
H=json.loads((D/'headers.json').read_text())
tits=[]
for i,(s,t) in enumerate(H):
    if _re.match(r'T[ÍI]TULO',t) and (not tits or tits[-1][1]!=t):
        name=H[i+1][1]; name=name[0]+name[1:].lower() if name.isupper() else name
        tits.append((s,t,name))
def titulo_of(u):
    if u['parte']=='ADCT': return 'ADCT'
    cur=None
    for s,t,n in tits:
        if u['seq']>=s: cur=f"{t.replace('TÍTULO','Título')} · {n.replace(' e Das ',' e das ')}"
    return cur
art_t=[]
for u in units.values():
    if u['tipo']=='caput':
        k=(u['parte'],u['art'])
        if k not in [(a,b) for a,b,_ in art_t]: art_t.append((u['parte'],u['art'],titulo_of(u)))
STRONG={
 'CF:art144-A:par5':("Faixa de incisos que inclui um revogado e exclui o novo","incisos I a VI do caput do art. 144","A EC 142/2026 revogou o inciso III do art. 144 e criou o inciso VII (polícias municipais). No mesmo texto, escreveu “incisos I a VI”: cita o inciso que acabou de revogar e deixa de fora o órgão que acabou de criar."),
 'CF:art144:par8-A:incII:alid':("Condição que remete a um ato inexistente","pactuação, prevista no inciso I deste parágrafo","Para criar polícia municipal, o Município precisa ter feito “a pactuação prevista no inciso I”. O inciso I trata de acreditação pelo conselho estadual e não prevê pactuação nenhuma."),
 'ADCT:art123:caput':("Prazo adicional sem duração","terão assegurado prazo de vigência adicional","A EC 129/2023 garante às permissões lotéricas um prazo adicional, mas não diz de quanto tempo. A emenda tem um único artigo de mérito e a duração não aparece em lugar nenhum."),
 'ADCT:art117:caput':("Condição que Estados e consórcios não podem cumprir","vinculação do Fundo de Participação dos Municípios","Todos os parcelamentos dos arts. 115, 116 e 116-A dependem de vincular o FPM. A mesma EC 136/2025 estendeu o art. 115 a Estados e DF e criou o 116-A para consórcios: nenhum deles recebe FPM."),
 'ADCT:art121:parunico':("Remissão a um artigo que a mesma emenda revogou","§ 6º-B do art. 107","A EC 126/2022 criou este dispositivo apontando para o art. 107 do ADCT (teto de gastos) e, no art. 9º, mandou revogar o art. 107. A revogação se consumou com a LC 200/2023."),
 'ADCT:art107-A:par6':("Exclusão de um limite que já não existe","limites estabelecidos no art. 107","Exclui despesas dos limites do art. 107 do ADCT, revogado pela EC 126/2022 depois da sanção da LC 200/2023."),
 'CF:art135:caput':("Remissão que perdeu a Defensoria Pública","Seções II e III deste Capítulo","Escrito em 1998, quando a Seção III era “Da Advocacia e da Defensoria Pública”. A EC 80/2014 separou a Defensoria na Seção IV, que ficou fora da remissão; a Seção III hoje é só a advocacia privada."),
 'CF:art14:par8:incI':("Ninguém regula o militar com exatamente dez anos","menos de dez anos","O inciso I trata de quem tem “menos de dez anos” de serviço e o inciso II de quem tem “mais de dez anos”. Quem tem exatamente dez fica sem regra, no texto original de 1988."),
}
def tidy(m):
    m=_re.sub(r"\s+—\s+",": ",m); m=m.replace("—",",").replace("'","“",1) if False else m.replace(" — ",": ").replace("—",", ")
    return m
for r in rows:
    r['msg']=tidy(r['msg'])
    if r['id'] in STRONG:
        h,mark,txt=STRONG[r['id']]; r['titulo_curto']=h; r['grifo']=mark; r['msg']=txt
        full=units[r['id']]['texto']; i=full.find(mark)
        a=max(0,i-140); b=min(len(full),i+len(mark)+140)
        r['texto']=('…' if a>0 else '')+full[a:b]+('…' if b<len(full) else '')
json.dump(dict(rows=rows,arts=art_t,stats=stats),open(D/'report.json','w'),ensure_ascii=False)
print('v3 ok', sum(1 for r in rows if 'grifo' in r), 'strong w/ mark')
