<!DOCTYPE html>
<html lang="th">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>ระบบรวมศูนย์ฝ่ายจัดการทรัพยากรสารสนเทศ | KU Library</title>
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
  <link href="https://fonts.googleapis.com/css2?family=IBM+Plex+Sans+Thai:wght@300;400;500;600&family=IBM+Plex+Mono:wght@400;500&display=swap" rel="stylesheet">
  <style>
    *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

    :root {
      --bg:            #F7F8FA;
      --surface:       #FFFFFF;
      --surface-hover: #F0F4F3;
      --border:        #E2E8E6;
      --teal-dark:     #085041;
      --teal-mid:      #0F6E56;
      --teal-light:    #1D9E75;
      --teal-pale:     #E1F5EE;
      --teal-faint:    #F3FAF7;
      --gold:          #BA7517;
      --gold-pale:     #FAEEDA;
      --text-primary:  #1A2926;
      --text-secondary:#4A6260;
      --text-muted:    #7A9490;
      --font:          'IBM Plex Sans Thai', sans-serif;
      --mono:          'IBM Plex Mono', monospace;
    }

    html, body {
      height: 100%;
      font-family: var(--font);
      background: var(--bg);
      color: var(--text-primary);
      -webkit-font-smoothing: antialiased;
    }

    /* ── Sticky Search ── */
    .search-wrap {
      background: var(--surface);
      border-bottom: 1px solid var(--border);
      padding: 12px 20px;
      display: flex;
      align-items: center;
      gap: 10px;
      position: sticky;
      top: 0;
      z-index: 200;
    }
    .search-wrap i.icon { color: var(--text-muted); font-size: 14px; }
    .search-wrap input {
      flex: 1;
      border: none;
      outline: none;
      font-family: var(--font);
      font-size: 14px;
      color: var(--text-primary);
      background: transparent;
    }
    .search-wrap input::placeholder { color: var(--text-muted); }
    .search-count {
      font-size: 12px;
      color: var(--text-muted);
      font-family: var(--mono);
      white-space: nowrap;
    }

    /* ── Header ── */
    .portal-header {
      padding: 28px 24px 22px;
      border-bottom: 1px solid var(--border);
      background: var(--surface);
    }
    .portal-header .kicker {
      font-size: 11px;
      font-weight: 500;
      color: var(--teal-mid);
      text-transform: uppercase;
      letter-spacing: 1.5px;
      display: flex;
      align-items: center;
      gap: 6px;
      margin-bottom: 8px;
    }
    .portal-header h1 {
      font-size: 20px;
      font-weight: 600;
      color: var(--text-primary);
      line-height: 1.35;
    }
    .portal-header .sub {
      font-size: 13px;
      color: var(--text-muted);
      margin-top: 5px;
    }

    /* ── Grid ── */
    .grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
      gap: 1px;
      background: var(--border);
      border-top: 1px solid var(--border);
    }

    /* ── Card ── */
    .card {
      background: var(--surface);
      padding: 22px 20px;
      transition: background 0.15s ease;
    }
    .card:hover { background: var(--teal-faint); }
    .card.card-hidden { display: none; }

    .card-head {
      display: flex;
      align-items: center;
      gap: 12px;
      margin-bottom: 16px;
    }
    .card-icon {
      width: 36px; height: 36px;
      background: var(--teal-pale);
      border-radius: 8px;
      display: flex; align-items: center; justify-content: center;
      flex-shrink: 0;
    }
    .card-icon i { color: var(--teal-mid); font-size: 15px; }
    .card-title {
      font-size: 14px;
      font-weight: 600;
      color: var(--text-primary);
      line-height: 1.35;
    }
    .card-count {
      margin-left: auto;
      font-size: 11px;
      font-family: var(--mono);
      color: var(--text-muted);
      background: var(--bg);
      border: 1px solid var(--border);
      border-radius: 4px;
      padding: 2px 6px;
      flex-shrink: 0;
    }

    /* ── Section label ── */
    .section-label {
      font-size: 10px;
      font-weight: 600;
      text-transform: uppercase;
      letter-spacing: 1px;
      color: var(--text-muted);
      margin: 16px 0 8px;
      display: flex;
      align-items: center;
      gap: 8px;
    }
    .section-label::after {
      content: '';
      flex: 1;
      height: 1px;
      background: var(--border);
    }

    /* ── Links ── */
    ul.links { list-style: none; }
    ul.links li { margin-bottom: 2px; }
    ul.links li.link-hidden { display: none; }

    ul.links a {
      display: flex;
      align-items: center;
      gap: 9px;
      font-size: 13px;
      color: var(--text-secondary);
      text-decoration: none;
      padding: 7px 8px;
      border-radius: 6px;
      transition: all 0.12s ease;
      line-height: 1.4;
    }
    ul.links a .dot {
      width: 5px; height: 5px;
      background: var(--teal-mid);
      border-radius: 50%;
      flex-shrink: 0;
      opacity: 0.35;
      transition: opacity 0.12s;
    }
    ul.links a .lbl { flex: 1; }
    ul.links a .ext {
      font-size: 10px;
      color: var(--text-muted);
      opacity: 0;
      transition: opacity 0.12s;
      flex-shrink: 0;
    }
    ul.links a:hover {
      background: var(--teal-pale);
      color: var(--teal-dark);
      padding-left: 13px;
    }
    ul.links a:hover .dot { opacity: 1; }
    ul.links a:hover .ext { opacity: 1; }

    /* ── No results ── */
    .no-results {
      display: none;
      padding: 48px 20px;
      text-align: center;
      color: var(--text-muted);
      font-size: 14px;
      background: var(--surface);
    }
    .no-results i { font-size: 28px; margin-bottom: 12px; display: block; color: var(--border); }

    /* ── Footer ── */
    .portal-footer {
      background: var(--surface);
      border-top: 1px solid var(--border);
      padding: 16px 24px;
      display: flex;
      justify-content: space-between;
      align-items: center;
      flex-wrap: wrap;
      gap: 12px;
    }
    .portal-footer .copy {
      font-size: 12px;
      color: var(--text-muted);
    }
    .portal-footer .copy span {
      font-family: var(--mono);
      color: var(--teal-mid);
    }
    .portal-footer a.btn {
      font-size: 12px;
      font-weight: 500;
      color: var(--teal-mid);
      text-decoration: none;
      border: 1px solid var(--teal-mid);
      padding: 7px 15px;
      border-radius: 6px;
      display: inline-flex;
      align-items: center;
      gap: 7px;
      transition: all 0.15s;
    }
    .portal-footer a.btn:hover {
      background: var(--teal-mid);
      color: #fff;
    }

    /* ── Responsive ── */
    @media (max-width: 640px) {
      .portal-header h1 { font-size: 17px; }
      .grid { grid-template-columns: 1fr; }
      .portal-footer { flex-direction: column; text-align: center; }
    }
  </style>
</head>
<body>

  <!-- Search -->
  <div class="search-wrap">
    <i class="fas fa-magnifying-glass icon"></i>
    <input type="text" id="searchInput" placeholder="ค้นหาลิงค์ เครื่องมือ หรือคีย์เวิร์ด..." autocomplete="off" aria-label="ค้นหา">
    <span class="search-count" id="searchCount" aria-live="polite"></span>
  </div>

  <!-- Header -->
  <header class="portal-header">
    <div class="kicker">
      <i class="fas fa-circle" style="font-size:5px" aria-hidden="true"></i>
      KU Library — Resource Management Division
    </div>
    <h1>ระบบรวมศูนย์และเครื่องมือสำหรับปฏิบัติงาน</h1>
    <p class="sub">ฝ่ายจัดการทรัพยากรสารสนเทศ &nbsp;·&nbsp; สำนักหอสมุด มหาวิทยาลัยเกษตรศาสตร์</p>
  </header>

  <!-- Grid -->
  <main class="grid" id="cardGrid">

    <!-- 1. AI Catalog -->
    <div class="card" data-card>
      <div class="card-head">
        <div class="card-icon"><i class="fas fa-microchip" aria-hidden="true"></i></div>
        <span class="card-title">AI ช่วยงาน Catalog</span>
        <span class="card-count">7</span>
      </div>
      <ul class="links">
        <li><a href="https://gemini.google.com/gem/1Z2061GkZ4wxRdZBA12lyjnLO0M-U8VY1?usp=sharing" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">Gemini-Catalog-วิทยานิพนธ์</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
        <li><a href="https://chatgpt.com/g/g-67a182e7df708191981a74f3eb1824e7-cataloging-theses" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">MyGPT-Catalog-วิทยานิพนธ์ / หนังสือ</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
        <li><a href="https://chatgpt.com/g/g-3qqbJEPLn-lngraaykaarwithyaaniphnth-prebib" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">MyGPT-ลงรายการเบื้องต้น-วิทยานิพนธ์</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
        <li><a href="https://chatgpt.com/g/g-6940eb67873081919208fbb5b7286d73-catalog-open-access-english" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">MyGPT-Catalog-Open access-ภาษาอังกฤษ</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
        <li><a href="https://chatgpt.com/g/g-673ef18508d0819190eda4f65eaff0ff-catalog-open-access-thai" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">MyGPT-Catalog-Open access-ภาษาไทย</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
        <li><a href="https://chatgpt.com/g/g-6a1010840940819197a413f2a9e00e12-691-993-related" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">MyGPT-691-993 ความเชื่อมโยง</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
        <li><a href="http://smartsubject.library.tu.ac.th/" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">TU - Smart Subject Suggester</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
      </ul>
    </div>

    <!-- 2. Cataloging Tools -->
    <div class="card" data-card>
      <div class="card-head">
        <div class="card-icon"><i class="fas fa-swatchbook" aria-hidden="true"></i></div>
        <span class="card-title">Cataloging Tools (LC &amp; NLM)</span>
        <span class="card-count">17</span>
      </div>
      <div class="section-label">Standard LC Tools</div>
      <ul class="links">
        <li><a href="https://classweb.org/Menu/" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">ClassWeb Plus Main Menu</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
        <li><a href="https://webhost2.car.chula.ac.th/thaiccweb/main.php?action=login" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">Thai Subject Heading Database</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
        <li><a href="https://catalog.loc.gov/" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">LC Catalog</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
        <li><a href="https://www.loc.gov/cds/" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">Cataloging Distribution Service (LC)</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
        <li><a href="https://search.library.ohio.gov/discovery/search?vid=01OHIOLINK_SLO:SLO" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">State Library of Ohio Catalog</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
        <li><a href="https://catalogue.bl.uk/nde/home?vid=44BL_MAIN:BLL01_NDE&lang=en" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">British Library</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
        <li><a href="https://uc.thailis.or.th/index" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">UC-TAL | สหบรรณานุกรมไทย</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
        <li><a href="https://catalogingcalculator.com/" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">Cataloging Calculator</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
        <li><a href="https://jfk.oas.psu.ac.th/thai_author.html" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">เลขคัตเตอร์ภาษาไทย</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
        <li><a href="https://dict.longdo.com/" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">พจนานุกรม Longdo Dictionary</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
        <li><a href="https://id.loc.gov/" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">Linked Data Service (LOC)</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
        <li><a href="https://intanin.lib.ku.ac.th:63100/sierra/sierraweb/" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">Sierra on Web</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
        <li><a href="https://search.worldcat.org/" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">WorldCat</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
        <li><a href="https://docs.google.com/spreadsheets/d/16UOP8vk9nswIJoemz78eyeYcyLaRICx7/edit?usp=sharing" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">ข้อมูล Tag 993</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
      </ul>
      <div class="section-label">Standard NLM Tools</div>
      <ul class="links">
        <li><a href="https://classification.nlm.nih.gov/schedules/QS" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">เลขหมู่ทางการแพทย์ (NLM Schedules)</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
        <li><a href="https://www.ncbi.nlm.nih.gov/mesh" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">หัวเรื่องทางการแพทย์ (MeSH)</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
        <li><a href="https://catalog.nlm.nih.gov/discovery/search?vid=01NLM_INST:01NLM_INST" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">NLM-OPAC</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
      </ul>
    </div>

    <!-- 3. OPAC -->
    <div class="card" data-card>
      <div class="card-head">
        <div class="card-icon"><i class="fas fa-university" aria-hidden="true"></i></div>
        <span class="card-title">OPAC สถาบันอื่น ๆ</span>
        <span class="card-count">5</span>
      </div>
      <ul class="links">
        <li><a href="https://www.car.chula.ac.th/" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">Chulalongkorn University</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
        <li><a href="https://mahidol.primo.exlibrisgroup.com/nde/home?vid=66MU_INST:MU&lang=th" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">Mahidol University</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
        <li><a href="https://library.lib.ru.ac.th/screens/mainmenu_thx.html" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">Ramkhamhaeng University</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
        <li><a href="https://opac.kku.ac.th/home" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">Khon Kaen University</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
        <li><a href="https://cmul.primo.exlibrisgroup.com/discovery/search?vid=66CMU_INST:cmul&lang=en" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">Chiang Mai University</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
      </ul>
    </div>

    <!-- 4. KU Library Links -->
    <div class="card" data-card>
      <div class="card-head">
        <div class="card-icon"><i class="fas fa-link" aria-hidden="true"></i></div>
        <span class="card-title">ลิงค์ของสำนักหอสมุดและมหาวิทยาลัย</span>
        <span class="card-count">6</span>
      </div>
      <ul class="links">
        <li><a href="https://kusmartp.ku.ac.th/login" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">KU Smart P</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
        <li><a href="https://eoffice.lib.ku.ac.th/eoffice/" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">KULC e-Office</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
        <li><a href="https://kulc.lib.ku.ac.th/e-wfh/" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">Time Attendance (WFH)</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
        <li><a href="https://sites.google.com/ku.th/kulinet/home" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">KULinet Portal</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
        <li><a href="https://www.office.com/" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">Microsoft 365 (KU)</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
        <li><a href="https://webmail.ku.ac.th/" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">KU Webmail</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
      </ul>
    </div>

    <!-- 5. Drive -->
    <div class="card" data-card>
      <div class="card-head">
        <div class="card-icon"><i class="fas fa-folder-open" aria-hidden="true"></i></div>
        <span class="card-title">Drive งานของฝ่ายจัดการฯ</span>
        <span class="card-count">5</span>
      </div>
      <ul class="links">
        <li><a href="https://drive.google.com/drive/folders/198ksRPW4eSpnEro5EMgSiPbXF9YOPCwZ" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">คู่มือการปฏิบัติงาน</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
        <li><a href="https://docs.google.com/spreadsheets/d/1dFMzZkLoPNSU9jeFgQd5Sl_7BpCkxXOj/edit" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">รายงานความผิดพลาด</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
        <li><a href="https://docs.google.com/spreadsheets/d/1nW6lQeTk3Zucxsd9Q53ZaYraPdOXTI8OngpJnSG6xfY/edit" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">ตารางการส่งต่องานของฝ่ายจัดการ</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
        <li><a href="https://docs.google.com/spreadsheets/d/1WEsh6-HaJU7PDZ9_GqIKM5hQBRJtuhTk/edit" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">รายงานผลตามแผนของฝ่ายจัดการฯ</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
        <li><a href="https://www.lib.ku.ac.th/brequest/2024/login.php" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">ระบบเสนอแนะทรัพยากรสารสนเทศ</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
      </ul>
    </div>

    <!-- 6. TDC -->
    <div class="card" data-card>
      <div class="card-head">
        <div class="card-icon"><i class="fas fa-database" aria-hidden="true"></i></div>
        <span class="card-title">งาน TDC</span>
        <span class="card-count">5</span>
      </div>
      <ul class="links">
        <li><a href="http://202.28.199.150/dcupload_/login.html" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">ลิงค์เข้าปฏิบัติงาน TDC-OT</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
        <li><a href="https://drive.google.com/file/d/1DRt9kdbDuRYtEkcdUVZ8AgcsrdZQnpKv/view" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">คู่มือ TDC</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
        <li><a href="https://www.thailis.or.th/tdc/basic.php" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">ThaiLis</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
        <li><a href="https://www.lib.ku.ac.th/filemanager2/index.php?p=KUthesis%2F2567" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">KU E-Thesis Server</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
        <li><a href="#" target="_blank" rel="noopener"><span class="dot"></span><span class="lbl">TDC 2026</span><i class="fas fa-arrow-up-right-from-square ext" aria-hidden="true"></i></a></li>
      </ul>
    </div>

  </main>

  <!-- No results -->
  <div class="no-results" id="noResults">
    <i class="fas fa-magnifying-glass" aria-hidden="true"></i>
    ไม่พบผลการค้นหา
  </div>

  <!-- Footer -->
  <footer class="portal-footer">
    <p class="copy">&copy; 2026 Resource Management Division &nbsp;&middot;&nbsp; <span>KU Library</span></p>
    <a href="https://sites.google.com/view/catgroupdirectory" target="_blank" rel="noopener" class="btn">
      <i class="fas fa-address-book" aria-hidden="true"></i> คณะทำงานฝ่ายวิเคราะห์ฯ
    </a>
  </footer>

  <script>
    const searchInput = document.getElementById('searchInput');
    const searchCount = document.getElementById('searchCount');
    const noResults   = document.getElementById('noResults');
    const grid        = document.getElementById('cardGrid');

    searchInput.addEventListener('input', () => {
      const q = searchInput.value.trim().toLowerCase();
      const cards = document.querySelectorAll('[data-card]');
      let visible = 0;

      cards.forEach(card => {
        const items = card.querySelectorAll('ul.links li');
        let cardVisible = false;
        items.forEach(li => {
          const text = li.textContent.toLowerCase();
          const show = !q || text.includes(q);
          li.classList.toggle('link-hidden', !show);
          if (show) { cardVisible = true; if (q) visible++; }
        });
        card.classList.toggle('card-hidden', q && !cardVisible);
      });

      searchCount.textContent = q ? visible + ' ผลลัพธ์' : '';
      grid.style.display      = (q && visible === 0) ? 'none' : '';
      noResults.style.display = (q && visible === 0) ? 'block' : 'none';
    });
  </script>
</body>
</html>
