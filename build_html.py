"""src/index.src.html + yazı tipi + hayvan sesleri -> app/src/main/assets/index.html"""
import base64,pathlib
k=pathlib.Path(__file__).parent;css=''
ar={'latin-ext':'U+0100-02AF,U+1E00-1EFF,U+20A0-20AB','latin':'U+0000-00FF,U+0131,U+0152-0153,U+2000-206F,U+20AC,U+2122'}
for w in (700,):
  for s,u in ar.items():
    b=base64.b64encode((k/f'src/font/baloo-2-{s}-{w}-normal.woff2').read_bytes()).decode()
    css+=f'@font-face{{font-family:"Baloo 2";font-weight:{w};src:url(data:font/woff2;base64,{b}) format("woff2");unicode-range:{u}}}\n'
t=(k/'src/index.src.html').read_text('utf8').replace('/*FONT*/',css)
sira='kedi kopek tavsan ayi tavuk inek koyun aslan kurbaga civciv fil horoz kus tilki domuz penguen karga'.split()
t=t.replace('/*SESLER*/',','.join('"'+base64.b64encode((k/f'src/ses/{s}.mp3').read_bytes()).decode()+'"' for s in sira))
(k/'app/src/main/assets/index.html').write_text(t,'utf8');print(len(t)//1024,'KB')
