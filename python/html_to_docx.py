from html.parser import HTMLParser
from zipfile import ZipFile, ZIP_DEFLATED
from xml.sax.saxutils import escape
from pathlib import Path

class Parser(HTMLParser):
    def __init__(self):
        super().__init__(); self.parts=[]; self.cur=[]; self.inrow=False; self.cells=[]; self.tagstack=[]; self.listdepth=0; self.pre=False; self.code=[]
    def handle_starttag(self,t,a):
        if t=='pre': self.pre=True; self.code=[]
        elif t=='tr': self.inrow=True; self.cells=[]; self.cur=[]
        elif t in ('td','th'): self.cur=[]
        elif t in ('h1','h2','h3','p','li'): self.cur=[]
        elif t=='li': self.listdepth+=1
    def handle_data(self,d):
        if self.pre: self.code.append(d)
        elif self.inrow: self.cur.append(d)
        else: self.cur.append(d)
    def handle_endtag(self,t):
        if t=='pre':
            self.parts.append(('code',''.join(self.code))); self.pre=False
        elif t in ('td','th') and self.inrow:
            self.cells.append(''.join(self.cur).strip()); self.cur=[]
        elif t=='tr':
            if self.cells:
                self.parts.append(('row',self.cells))
            self.inrow=False; self.cur=[]
        elif t in ('h1','h2','h3','p','li'):
            s=''.join(self.cur).strip()
            if s: self.parts.append((t,s))
            self.cur=[]

ROOT = Path(__file__).resolve().parent.parent
p=Parser(); p.feed((ROOT / 'data_description.html').read_text(encoding='utf-8'))
def run(text,bold=False,not_bold=False):
    return '<w:r><w:rPr>'+('<w:b w:val="0"/>' if not_bold else '<w:b/>' if bold else '')+'</w:rPr><w:t xml:space="preserve">'+escape(text)+'</w:t></w:r>'
paras=[]
i=0
chapter=0; section=0
def toc_field():
    return '<w:p><w:pPr><w:jc w:val="center"/></w:pPr><w:r><w:rPr><w:rFonts w:ascii="Times New Roman" w:hAnsi="Times New Roman"/><w:color w:val="000000"/><w:b/><w:sz w:val="28"/></w:rPr><w:t>ОГЛАВЛЕНИЕ</w:t></w:r></w:p><w:p><w:r><w:fldChar w:fldCharType="begin"/></w:r><w:r><w:instrText xml:space="preserve"> TOC \\o "1-3" \\h \\z \\u </w:instrText></w:r><w:r><w:fldChar w:fldCharType="separate"/></w:r><w:r><w:rPr><w:rFonts w:ascii="Times New Roman" w:hAnsi="Times New Roman"/><w:color w:val="000000"/><w:sz w:val="28"/></w:rPr><w:t>Оглавление будет сформировано при открытии или обновлении поля в Word.</w:t></w:r><w:r><w:fldChar w:fldCharType="end"/></w:r></w:p><w:p/>'
while i < len(p.parts):
    kind,text=p.parts[i]
    if kind=='row':
        rows=[]
        while i<len(p.parts) and p.parts[i][0]=='row':
            rows.append(p.parts[i][1]); i+=1
        trs=[]
        for ri,cells in enumerate(rows):
            tcs=[]
            for value in cells:
                bold='<w:b/>' if ri==0 else ''
                tcs.append('<w:tc><w:tcPr><w:tcW w:w="0" w:type="auto"/></w:tcPr><w:p><w:pPr><w:spacing w:after="40"/></w:pPr><w:r><w:rPr><w:rFonts w:ascii="Times New Roman" w:hAnsi="Times New Roman"/><w:color w:val="000000"/><w:sz w:val="28"/>'+bold+'</w:rPr><w:t xml:space="preserve">'+escape(value.upper() if ri==0 else value)+'</w:t></w:r></w:p></w:tc>')
            trs.append('<w:tr>'+''.join(tcs)+'</w:tr>')
        borders='<w:tblBorders><w:top w:val="single" w:sz="4" w:color="B8C5D1"/><w:left w:val="single" w:sz="4" w:color="B8C5D1"/><w:bottom w:val="single" w:sz="4" w:color="B8C5D1"/><w:right w:val="single" w:sz="4" w:color="B8C5D1"/><w:insideH w:val="single" w:sz="4" w:color="B8C5D1"/><w:insideV w:val="single" w:sz="4" w:color="B8C5D1"/></w:tblBorders>'
        paras.append('<w:tbl><w:tblPr><w:tblW w:w="5000" w:type="pct"/><w:tblLayout w:type="autofit"/>'+borders+'</w:tblPr>'+''.join(trs)+'</w:tbl>')
        continue
    if kind in ('h1','h2','h3'):
        if kind=='h1':
            paras.append(toc_field())
            i+=1
            continue
        style={'h1':'Title','h2':'Heading1','h3':'Heading2'}[kind]
        if kind=='h2':
            chapter+=1; section=0; text=f'{chapter}. {text}'
        elif kind=='h3':
            section+=1; text=f'{chapter}.{section}. {text}'
        pagebreak='<w:pageBreakBefore/>' if kind=='h2' else ''
        regular_chapter=kind=='h2' and chapter in (12,13)
        paras.append(f'<w:p><w:pPr><w:pStyle w:val="{style}"/>{pagebreak}</w:pPr>{run(text.upper(),not regular_chapter,regular_chapter)}</w:p>')
    elif kind=='row':
        paras.append(f'<w:p><w:pPr><w:spacing w:after="40"/></w:pPr>{run(text)}</w:p>')
    elif kind=='code':
        for line in text.splitlines():
            paras.append('<w:p><w:pPr><w:spacing w:after="0" w:line="300" w:lineRule="exact"/></w:pPr><w:r><w:rPr><w:rFonts w:ascii="Times New Roman" w:hAnsi="Times New Roman"/><w:color w:val="000000"/><w:sz w:val="28"/></w:rPr><w:t xml:space="preserve">'+escape(line or ' ')+'</w:t></w:r></w:p>')
    else:
        paras.append(f'<w:p>{run(text,kind=='li')}</w:p>')
    i+=1
cover_lines=[
('МИНИСТЕРСТВО ОБРАЗОВАНИЯ И НАУКИ РОССИЙСКОЙ ФЕДЕРАЦИИ','center',False,0),
('ФЕДЕРАЛЬНОЕ ГОСУДАРСТВЕННОЕ БЮДЖЕТНОЕ ОБРАЗОВАТЕЛЬНОЕ УЧРЕЖДЕНИЕ ВЫСШЕГО ОБРАЗОВАНИЯ','center',False,0),
('«УФИМСКИЙ ГОСУДАРСТВЕННЫЙ НЕФТЯНОЙ ТЕХНИЧЕСКИЙ УНИВЕРСИТЕТ»','center',False,0),
('Кафедра «Цифровых технологий и моделирования»','center',False,300),
('','center',False,1400),
('ОТЧЕТ','center',True,0),
('Курсовая работа','center',False,0),
('По дисциплине «Архитектура данных»','center',False,0),
('На тему:','center',False,0),
('«ПРОЕКТИРОВАНИЕ БАЗЫ ДАННЫХ»','center',False,0),
('','center',False,1200),
('Выполнил:','right',False,0),
('Студент группы МПИ10','right',False,0),
('Семенов Вячеслав Денисович','right',False,0),
('Проверил:','right',False,250),
('доцент, кандидат технических наук','right',False,0),
('Чиганова Наталья Викторовна','right',False,0),
('','center',False,1500),
('Уфа','center',False,0),
('2026 г.','center',False,0)]
cover=[]
for value,align,bold,after in cover_lines:
    cover.append('<w:p><w:pPr><w:jc w:val="'+align+'"/><w:spacing w:after="'+str(after)+'"/></w:pPr><w:r><w:rPr><w:rFonts w:ascii="Times New Roman" w:hAnsi="Times New Roman"/><w:color w:val="000000"/><w:sz w:val="28"/>'+('<w:b/>' if bold else '')+'</w:rPr><w:t xml:space="preserve">'+escape(value or ' ')+'</w:t></w:r></w:p>')
cover.append('<w:p><w:r><w:br w:type="page"/></w:r></w:p>')
document='''<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<w:document xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main"><w:body>'''+''.join(cover)+''.join(paras)+'''<w:sectPr><w:pgSz w:w="11906" w:h="16838" w:code="9"/><w:pgMar w:top="1134" w:right="851" w:bottom="1134" w:left="1701" w:header="709" w:footer="709" w:gutter="0"/></w:sectPr></w:body></w:document>'''
styles='''<?xml version="1.0" encoding="UTF-8" standalone="yes"?><w:styles xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main"><w:style w:type="paragraph" w:default="1" w:styleId="Normal"><w:name w:val="Normal"/><w:rPr><w:rFonts w:ascii="Times New Roman" w:hAnsi="Times New Roman"/><w:color w:val="000000"/><w:sz w:val="28"/></w:rPr></w:style><w:style w:type="paragraph" w:styleId="Title"><w:name w:val="Title"/><w:basedOn w:val="Normal"/><w:rPr><w:rFonts w:ascii="Times New Roman" w:hAnsi="Times New Roman"/><w:color w:val="000000"/><w:b/><w:sz w:val="28"/></w:rPr></w:style><w:style w:type="paragraph" w:styleId="Heading1"><w:name w:val="heading 1"/><w:basedOn w:val="Normal"/><w:pPr><w:keepNext/></w:pPr><w:rPr><w:rFonts w:ascii="Times New Roman" w:hAnsi="Times New Roman"/><w:color w:val="000000"/><w:b/><w:sz w:val="28"/></w:rPr></w:style><w:style w:type="paragraph" w:styleId="Heading2"><w:name w:val="heading 2"/><w:basedOn w:val="Normal"/><w:pPr><w:keepNext/></w:pPr><w:rPr><w:rFonts w:ascii="Times New Roman" w:hAnsi="Times New Roman"/><w:color w:val="000000"/><w:b/><w:sz w:val="28"/></w:rPr></w:style></w:styles>'''
rels='''<?xml version="1.0" encoding="UTF-8" standalone="yes"?><Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships"><Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/styles" Target="styles.xml"/><Relationship Id="rId2" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/settings" Target="settings.xml"/></Relationships>'''
content='''<?xml version="1.0" encoding="UTF-8" standalone="yes"?><Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types"><Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/><Default Extension="xml" ContentType="application/xml"/><Override PartName="/word/document.xml" ContentType="application/vnd.openxmlformats-officedocument.wordprocessingml.document.main+xml"/><Override PartName="/word/styles.xml" ContentType="application/vnd.openxmlformats-officedocument.wordprocessingml.styles+xml"/><Override PartName="/word/settings.xml" ContentType="application/vnd.openxmlformats-officedocument.wordprocessingml.settings+xml"/></Types>'''
with ZipFile(ROOT / 'data_description.docx','w',ZIP_DEFLATED) as z:
    z.writestr('[Content_Types].xml',content); z.writestr('_rels/.rels','''<?xml version="1.0" encoding="UTF-8" standalone="yes"?><Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships"><Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="word/document.xml"/></Relationships>''')
    z.writestr('word/document.xml',document); z.writestr('word/styles.xml',styles); z.writestr('word/_rels/document.xml.rels',rels)
    z.writestr('word/settings.xml','''<?xml version="1.0" encoding="UTF-8" standalone="yes"?><w:settings xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main"><w:updateFields w:val="true"/></w:settings>''')
