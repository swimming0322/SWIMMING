<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Kim Soo Young - Creative Portfolio</title>
    <style>
        /* * Design Concept: Creative Storyteller & Action-Driven PD
         * Tone & Manner: Dark Mode, Bold Typography, Modern
         * Source Reference: Website Design Proposal [cite: 149]
         */
        
        :root {
            --bg-color: #121212;
            --text-color: #ffffff;
            --accent-color: #FF4D4D; /* Red accent for Jim Beam energy */
            --secondary-text: #a0a0a0;
            --card-bg: #1e1e1e;
            --font-main: 'Helvetica Neue', 'Apple SD Gothic Neo', sans-serif;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: var(--font-main);
            background-color: var(--bg-color);
            color: var(--text-color);
            line-height: 1.6;
            overflow-x: hidden;
        }

        a { text-decoration: none; color: inherit; transition: 0.3s; }
        ul { list-style: none; }

        /* Container */
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
        }

        /* A. Global Navigation Bar (GNB) [cite: 151] */
        header {
            position: fixed;
            top: 0;
            width: 100%;
            background: rgba(18, 18, 18, 0.9);
            backdrop-filter: blur(10px);
            z-index: 1000;
            padding: 20px 0;
            border-bottom: 1px solid #333;
        }

        nav {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .logo {
            font-size: 1.5rem;
            font-weight: 800;
            letter-spacing: 1px;
        }

        .nav-links {
            display: flex;
            gap: 30px;
        }

        .nav-links a {
            font-weight: 500;
            font-size: 0.95rem;
        }

        .nav-links a:hover {
            color: var(--accent-color);
        }

        .btn-resume {
            padding: 8px 16px;
            border: 1px solid #fff;
            border-radius: 20px;
            font-size: 0.85rem;
        }

        .btn-resume:hover {
            background: #fff;
            color: #000;
        }

        /* Section Styling */
        section {
            padding: 100px 0;
        }

        .section-title {
            font-size: 2.5rem;
            font-weight: 800;
            margin-bottom: 50px;
            text-align: center;
            text-transform: uppercase;
        }

        /* B. Home (Hero Section) [cite: 152, 153] */
        #home {
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            position: relative;
            background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)), url('https://via.placeholder.com/1920x1080?text=Background+Video+Reel') no-repeat center center/cover;
        }

        .hero-content h1 {
            font-size: 3.5rem;
            font-weight: 900;
            margin-bottom: 20px;
            line-height: 1.2;
        }

        .hero-content p {
            font-size: 1.2rem;
            color: #ddd;
            margin-bottom: 40px;
        }

        .btn-cta {
            padding: 15px 30px;
            background: var(--accent-color);
            color: #fff;
            font-weight: 700;
            border-radius: 30px;
            font-size: 1rem;
        }

        .btn-cta:hover {
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(255, 77, 77, 0.4);
        }

        /* Awards Ticker */
        .awards-banner {
            background: var(--accent-color);
            padding: 15px 0;
            overflow: hidden;
            white-space: nowrap;
        }

        .awards-track {
            display: inline-block;
            animation: scroll 20s linear infinite;
            font-weight: 700;
            font-size: 1rem;
        }

        @keyframes scroll {
            0% { transform: translateX(100%); }
            100% { transform: translateX(-100%); }
        }

        /* C. About Section [cite: 154, 155] */
        .about-grid {
            display: grid;
            grid-template-columns: 1fr 1.5fr;
            gap: 50px;
            align-items: start;
        }

        .profile-img {
            width: 100%;
            height: auto;
            border-radius: 10px;
            background-color: #333;
            min-height: 400px; /* Placeholder */
            display: flex;
            align-items: center;
            justify-content: center;
            color: #555;
        }

        .about-text h3 {
            font-size: 1.8rem;
            margin-bottom: 20px;
            color: var(--accent-color);
        }

        .philosophy {
            font-size: 1.2rem;
            font-style: italic;
            margin-bottom: 30px;
            border-left: 4px solid #fff;
            padding-left: 20px;
        }

        .timeline-item {
            margin-bottom: 20px;
            padding-left: 20px;
            border-left: 1px solid #555;
        }

        .timeline-date {
            font-weight: 700;
            color: var(--accent-color);
        }

        /* Skills Infographic */
        .skills-container {
            margin-top: 30px;
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 20px;
        }

        .skill-bar {
            background: #333;
            height: 10px;
            border-radius: 5px;
            overflow: hidden;
            margin-top: 5px;
        }

        .skill-progress {
            height: 100%;
            background: var(--accent-color);
        }

        /* D. Projects (Portfolio) [cite: 170-173] */
        .filter-nav {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-bottom: 40px;
        }

        .filter-btn {
            background: none;
            border: none;
            color: var(--secondary-text);
            font-size: 1rem;
            cursor: pointer;
            font-weight: 600;
        }

        .filter-btn.active, .filter-btn:hover {
            color: #fff;
            text-decoration: underline;
            text-underline-offset: 5px;
        }

        .project-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 30px;
        }

        .project-card {
            background: var(--card-bg);
            border-radius: 10px;
            overflow: hidden;
            transition: transform 0.3s;
            cursor: pointer;
        }

        .project-card:hover {
            transform: translateY(-10px);
        }

        .card-thumb {
            height: 200px;
            background-color: #333;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #777;
        }

        .card-body {
            padding: 20px;
        }

        .card-tag {
            font-size: 0.8rem;
            color: var(--accent-color);
            margin-bottom: 10px;
            display: block;
            text-transform: uppercase;
            font-weight: 700;
        }

        .card-title {
            font-size: 1.2rem;
            margin-bottom: 10px;
        }

        .card-desc {
            font-size: 0.9rem;
            color: var(--secondary-text);
            margin-bottom: 15px;
        }

        .card-stats {
            font-size: 0.85rem;
            border-top: 1px solid #333;
            padding-top: 10px;
        }

        /* E. Services [cite: 174, 186] */
        .services-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 30px;
            text-align: center;
        }

        .service-card {
            padding: 40px 20px;
            border: 1px solid #333;
            border-radius: 10px;
        }

        .service-icon {
            font-size: 2rem;
            margin-bottom: 20px;
        }

        .service-card h4 {
            font-size: 1.3rem;
            margin-bottom: 15px;
        }

        .service-card p {
            font-size: 0.9rem;
            color: var(--secondary-text);
        }

        /* G. Contact [cite: 188, 189] */
        .contact-container {
            text-align: center;
            max-width: 600px;
            margin: 0 auto;
        }

        .contact-info p {
            font-size: 1.2rem;
            margin: 10px 0;
        }

        .contact-form {
            margin-top: 40px;
            display: flex;
            flex-direction: column;
            gap: 15px;
        }

        .contact-form input, .contact-form textarea {
            padding: 15px;
            background: #222;
            border: 1px solid #444;
            color: #fff;
            border-radius: 5px;
        }

        .contact-form button {
            padding: 15px;
            background: #fff;
            color: #000;
            font-weight: 700;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        /* Footer */
        footer {
            text-align: center;
            padding: 50px 0;
            background: #000;
            color: #555;
            font-size: 0.8rem;
        }

        @media (max-width: 768px) {
            .about-grid, .services-grid {
                grid-template-columns: 1fr;
            }
            .hero-content h1 {
                font-size: 2.5rem;
            }
            .nav-links {
                display: none; /* Simple mobile hide */
            }
        }
    </style>
</head>
<body>

    <header>
        <div class="container">
            <nav>
                <div class="logo">KIM SOO YOUNG</div>
                <ul class="nav-links">
                    <li><a href="#home">Home</a></li>
                    <li><a href="#about">About</a></li>
                    <li><a href="#projects">Projects</a></li>
                    <li><a href="#services">Services</a></li>
                    <li><a href="#contact">Contact</a></li>
                </ul>
                <a href="#" class="btn-resume">Resume Download</a>
            </nav>
        </div>
    </header>

    <section id="home">
        <div class="container hero-content">
            <h1>Happy Swimming Day!<br>다양한 색깔을 지닌 크리에이터,<br>김수영입니다.</h1>
            <p>스토리텔링을 기반으로 브랜드의 메시지를 세상에 전합니다. #광고기획 #콘텐츠연출 #카피라이팅</p>
            <a href="#projects" class="btn-cta">View Selected Works</a>
        </div>
    </section>

    <div class="awards-banner">
        <div class="container">
            <div class="awards-track">
                 🏆 2023 대한민국 디지털 광고대상 동상 (핀다) &nbsp;&nbsp;&nbsp; 🏆 2023 &Awards 핀테크 부문 WINNER &nbsp;&nbsp;&nbsp; 🏆 2024 유튜브 웍스 어워즈 파이널리스트 (미니게임천국)
            </div>
        </div>
    </div>

    <section id="about">
        <div class="container">
            <h2 class="section-title">About Me</h2>
            <div class="about-grid">
                <div class="profile-img">
                    [Profile Image Placeholder]
                </div>
                <div class="about-text">
                    <h3>Creative Storyteller & Action-Driven PD</h3>
                    <div class="philosophy">
                        "책임감 있게 일하며 유쾌하고 배려 있는 성격으로 긍정적인 에너지를 전달합니다."
                    </div>
                    <p style="margin-bottom: 20px;">
                        작가부터 PD, 광고 제작자까지 다양한 분야에서 경험을 쌓으며 저만의 강점인 크리에이티브함을 키워왔습니다.
                    </p>
                    
                    <h4>Experience</h4>
                    <div class="timeline-item">
                        <div class="timeline-date">2022.03 ~ Current</div>
                        <div>파괴연구소 광고크리에이티브cell PD</div>
                    </div>
                    <div class="timeline-item">
                        <div class="timeline-date">2020.03 ~ 2021.08</div>
                        <div>와이낫미디어 콘텐츠개발1팀 PD</div>
                    </div>
                    <div class="timeline-item">
                        <div class="timeline-date">2019.04 ~ 2019.11</div>
                        <div>CJ ENM 브랜디드 콘텐츠 기획팀 작가</div>
                    </div>

                    <h4>Skills</h4>
                    <div class="skills-container">
                        <div>
                            <span>Storytelling & Planning</span>
                            <div class="skill-bar"><div class="skill-progress" style="width: 90%"></div></div>
                        </div>
                        <div>
                            <span>Video Editing (Premiere)</span>
                            <div class="skill-bar"><div class="skill-progress" style="width: 90%"></div></div>
                        </div>
                        <div>
                            <span>Copywriting</span>
                            <div class="skill-bar"><div class="skill-progress" style="width: 85%"></div></div>
                        </div>
                        <div>
                            <span>Communication</span>
                            <div class="skill-bar"><div class="skill-progress" style="width: 95%"></div></div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section id="projects">
        <div class="container">
            <h2 class="section-title">Selected Works</h2>
            
            <div class="filter-nav">
                <button class="filter-btn active" onclick="filterProjects('all')">All</button>
                <button class="filter-btn" onclick="filterProjects('advertising')">Advertising</button>
                <button class="filter-btn" onclick="filterProjects('web-contents')">Web Contents</button>
                <button class="filter-btn" onclick="filterProjects('writing')">Writing</button>
            </div>

            <div class="project-grid">
                <div class="project-card" data-category="advertising">
                    <div class="card-thumb">[Jim Beam PAGFY]</div>
                    <div class="card-body">
                        <span class="card-tag">Global Campaign</span>
                        <h3 class="card-title">Jim Beam PAGFY Global Campaign</h3>
                        <p class="card-desc">아시아 GenZ 타겟 '즐겨봐, 우리대로' 캠페인 기획 및 총괄</p>
                        <div class="card-stats">오가닉 뷰 755만 회, 랜딩페이지 유입 18.4만</div>
                    </div>
                </div>

                <div class="project-card" data-category="advertising">
                    <div class="card-thumb">[Jim Beam RTD]</div>
                    <div class="card-body">
                        <span class="card-tag">TVC / Digital</span>
                        <h3 class="card-title">짐빔 하이볼 RTD 런칭</h3>
                        <p class="card-desc">Key Copy: "(간편하게/제대로) 즐길 짐빔 됐어?"</p>
                        <div class="card-stats">조회수 3200만 회, 6개월 만에 930만 캔 판매</div>
                    </div>
                </div>

                <div class="project-card" data-category="advertising">
                    <div class="card-thumb">[Minigame Heaven]</div>
                    <div class="card-body">
                        <span class="card-tag">Digital / Storytelling</span>
                        <h3 class="card-title">컴투스 미니게임천국 재런칭</h3>
                        <p class="card-desc">2008년 황은정 캐릭터 활용, K-디토 감성 스토리텔링</p>
                        <div class="card-stats">사전예약 KPI 달성, 출시 당일 서버 다운</div>
                    </div>
                </div>

                <div class="project-card" data-category="advertising">
                    <div class="card-thumb">[Finda Campaign]</div>
                    <div class="card-body">
                        <span class="card-tag">Digital Campaign</span>
                        <h3 class="card-title">핀다(Finda) '핀다 클리닝'</h3>
                        <p class="card-desc">서비스 의인화 세계관 구축 ('대출 주도권을 당신에게로')</p>
                        <div class="card-stats">🏆 대한민국 디지털 광고대상 동상</div>
                    </div>
                </div>

                <div class="project-card" data-category="web-contents">
                    <div class="card-thumb">[Real Time Love 3]</div>
                    <div class="card-body">
                        <span class="card-tag">Web Drama</span>
                        <h3 class="card-title">웹시트콤 '리얼타임러브 파트3'</h3>
                        <p class="card-desc">조연출 및 비하인드/PPL 콘텐츠 기획 및 제작</p>
                        <div class="card-stats">비하인드 평균 조회수 20만 회</div>
                    </div>
                </div>

                 <div class="project-card" data-category="web-contents">
                    <div class="card-thumb">[Creator Campus]</div>
                    <div class="card-body">
                        <span class="card-tag">Branded Content</span>
                        <h3 class="card-title">올리브영 '크리에이터 캠퍼스'</h3>
                        <p class="card-desc">웹드라마 배우들의 리얼 청춘 예능 기획</p>
                        <div class="card-stats">최고 조회수 110만 회, 채널 구독자 2배 상승</div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section id="services" style="background: #191919;">
        <div class="container">
            <h2 class="section-title">What I Do</h2>
            <div class="services-grid">
                <div class="service-card">
                    <div class="service-icon">💡</div>
                    <h4>Campaign Planning</h4>
                    <p>브랜드 메시지 도출 및 크리에이티브 전략 수립<br>TVC, 디지털, 글로벌 캠페인 총괄</p>
                </div>
                <div class="service-card">
                    <div class="service-icon">🎬</div>
                    <h4>Content Production</h4>
                    <p>웹드라마/예능 연출 및 조연출<br>영상 촬영 및 편집 (Premiere Pro)</p>
                </div>
                <div class="service-card">
                    <div class="service-icon">✍️</div>
                    <h4>Copywriting</h4>
                    <p>광고 시나리오 작성<br>캐치프레이즈 및 슬로건 도출<br>DA 배너 카피라이팅</p>
                </div>
            </div>
        </div>
    </section>

    <section id="contact">
        <div class="container">
            <h2 class="section-title">Contact</h2>
            <div class="contact-container">
                <p>함께 즐거운 프로젝트를 만들고 싶다면 언제든 연락주세요.</p>
                <div class="contact-info">
                    <p>📧 crown0964@naver.com</p>
                    <p>📞 010-9684-0322</p>
                </div>
                
                <form class="contact-form">
                    <input type="text" placeholder="Name" required>
                    <input type="email" placeholder="Email" required>
                    <textarea rows="5" placeholder="Project Details / Message" required></textarea>
                    <button type="submit">Send Message</button>
                </form>
            </div>
        </div>
    </section>

    <footer>
        <div class="container">
            <p>&copy; 2026 Kim Soo Young. All Rights Reserved.</p>
        </div>
    </footer>

    <script>
        // Simple Filter Script for Projects
        function filterProjects(category) {
            const cards = document.querySelectorAll('.project-card');
            const buttons = document.querySelectorAll('.filter-btn');

            // Button Active State
            buttons.forEach(btn => {
                btn.classList.remove('active');
                if(btn.innerText.toLowerCase().replace(' ', '-') === category || (category === 'all' && btn.innerText === 'All')) {
                    btn.classList.add('active');
                }
            });

            // Filter Logic
            cards.forEach(card => {
                if (category === 'all') {
                    card.style.display = 'block';
                } else {
                    if (card.getAttribute('data-category') === category) {
                        card.style.display = 'block';
                    } else {
                        card.style.display = 'none';
                    }
                }
            });
        }
    </script>
</body>
</html>
