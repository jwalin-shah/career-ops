from fpdf import FPDF
import os

class ResumePDF(FPDF):
    def __init__(self):
        super().__init__('P', 'mm', 'Letter')
        self.set_auto_page_break(auto=True, margin=10)

    def header_block(self):
        self.set_font('Helvetica', 'B', 24)
        self.set_text_color(0, 0, 0)
        self.cell(0, 9, 'JWALIN SHAH', new_x="LMARGIN", new_y="NEXT", align='C')
        # bumped tagline
        self.set_font('Helvetica', '', 10.5)
        self.set_text_color(70, 70, 70)
        self.cell(0, 5.5, 'AI Systems Engineer  |  Physical AI  |  Edge Inference  |  VLMs  |  Gemma 4', new_x="LMARGIN", new_y="NEXT", align='C')
        self.set_font('Helvetica', '', 9.5)
        self.cell(0, 5, 'Fremont, CA  |  (408) 908-9659  |  jwalinshah13@gmail.com', new_x="LMARGIN", new_y="NEXT", align='C')
        self.cell(0, 5, 'github.com/jwalin-shah  |  linkedin.com/in/jwalin-shah', new_x="LMARGIN", new_y="NEXT", align='C')
        self.ln(1)

    def section_header(self, title):
        self.ln(1)
        self.set_font('Helvetica', 'B', 11.5)
        self.set_text_color(0, 0, 0)
        self.cell(0, 6, title.upper(), new_x="LMARGIN", new_y="NEXT")
        self.set_draw_color(0, 0, 0)
        self.set_line_width(0.5)
        self.line(self.l_margin, self.get_y(), self.w - self.r_margin, self.get_y())
        self.ln(2)

    def experience_row(self, role, company, location, dates):
        self.set_font('Helvetica', 'B', 10.5)
        self.set_text_color(0, 0, 0)
        left_text = f'{role}  |  {company}'
        self.set_font('Helvetica', '', 9)
        right_text = f'{location}  |  {dates}'
        right_w = self.get_string_width(right_text) + 2
        self.set_font('Helvetica', 'B', 10.5)
        avail = self.w - self.r_margin - self.l_margin - right_w
        self.cell(max(avail, 30), 5.5, left_text)
        self.set_font('Helvetica', '', 9)
        self.set_text_color(110, 110, 110)
        self.cell(right_w, 5.5, right_text, align='R')
        self.ln(6)

    def bullet(self, text):
        self.set_font('Helvetica', '', 9.5)
        self.set_text_color(45, 45, 45)
        x0 = self.l_margin
        indent = 4
        self.set_x(x0)
        self.cell(indent, 4.2, '-')
        self.multi_cell(self.w - self.r_margin - x0 - indent, 4.2, text)
        self.ln(0.3)

    def project_row(self, name, tech):
        self.set_font('Helvetica', 'B', 10.5)
        name_w = self.get_string_width(name)
        self.set_font('Helvetica', 'I', 9.5)
        tech_w = self.get_string_width(tech) + 3
        avail = self.w - self.r_margin - self.l_margin
        if name_w + tech_w <= avail:
            self.set_font('Helvetica', 'B', 10.5)
            self.set_text_color(0, 0, 0)
            self.cell(name_w + 2, 5.5, name)
            self.set_font('Helvetica', 'I', 9.5)
            self.set_text_color(120, 120, 120)
            self.cell(0, 5.5, tech, align='R')
            self.ln(6)
        else:
            self.set_font('Helvetica', 'B', 10.5)
            self.set_text_color(0, 0, 0)
            self.cell(0, 5.5, name, new_x="LMARGIN", new_y="NEXT")
            self.set_font('Helvetica', 'I', 9.5)
            self.set_text_color(120, 120, 120)
            self.cell(0, 4.5, tech, align='R', new_x="LMARGIN", new_y="NEXT")
            self.ln(1.5)


pdf = ResumePDF()
pdf.set_margins(14, 10, 14)
pdf.add_page()

# ===== HEADER =====
pdf.header_block()

# ===== EXPERIENCE =====
pdf.section_header('Experience')

# Skild AI
pdf.experience_row('Data Operations Lead (ML Systems & Reliability)', 'Skild AI', 'San Mateo, CA', 'Jul 2025 - Nov 2025')
pdf.bullet('Architected data validation, collection, and evaluation infrastructure across five humanoid robotic platforms. Authored Python automation pipelines that cut collection overhead by ~50% and boosted task success metrics by ~40%.')
pdf.bullet('Primary technical operator for 25+ live robot demos during a $1B Series C funding round, ensuring zero-failure execution under real-world constraints.')
pdf.bullet('Managed hiring and onboarding for a 30+ operator team; wrote training systems and runbooks that scaled fleet deployment across all platforms.')
pdf.ln(1)

# OpenHuman
pdf.experience_row('Core Open-Source Contributor', 'OpenHuman (tinyhumansai)', 'Remote', 'Mar 2026 - Present')
pdf.bullet('Owned the life_capture / curated_memory subsystem in the OpenHuman Rust core -- an on-device personal index ingesting iMessage, Gmail, Calendar, and Contacts into a structured agent-reasoned knowledge base.')
pdf.bullet('Shipped production streaming components (A1-A7): iMessage ingest controller, Composio-to-life_capture bridge, CNContactStore resolution, EventKit bridge, chronicle dispatcher, and persistent session manager.')
pdf.ln(1)

# Break the Web
pdf.experience_row('AI Systems Engineer', 'Break the Web / LiveLM', 'Remote', '2026')
pdf.bullet('Built retrieval and evaluation infra to ground LLMs with real-time external knowledge, minimizing token waste, API costs, and stale-answer risk.')
pdf.bullet('Developed benchmark datasets and intent-routing strategies for evidence selection accuracy and fallback behavior on high-velocity current-world queries.')
pdf.ln(1)

# ===== PROJECTS =====
pdf.section_header('Selected Projects & Research')

pdf.project_row('GemmaBot - Robot Vision & Multimodal Action Pipeline', 'Python, MobileSAM, Gemma 4, LeRobot, FastAPI')
pdf.bullet('End-to-end vision pipeline: MobileSAM segmentation, spatial bounding boxes, end-effector tracking with Gemma 4 reasoning for structured action generation.')
pdf.bullet('High-throughput inference via Cerebras/OpenRouter; benchmarked VLM trajectories against LeRobot human teleop data to isolate spatial error under camera-only perception.')
pdf.ln(1)

pdf.project_row('AGIHouse - Smart Glasses Ambient AI Runtime', 'Python, SSE, VAD/ASR, Edge Inference')
pdf.bullet('Low-latency ambient assistant for Even Realities G2 smart glasses; streams device audio to laptop processing layer over high-throughput connections.')
pdf.bullet('Real-time VAD and ASR pipelines extracting structured JSON actions, with verification safety gates before serving visual updates back to the lens over SSE.')
pdf.ln(1)

pdf.project_row('Physical Grounding Lab / RoboReplan - RL', 'PyTorch, GRPO, RL, Core Python')
pdf.bullet('Tabletop physical replanning benchmark navigating physical blockers, hardware failures, strict deadlines, and partial observability.')
pdf.bullet('Evidence-gated action selection via Group Relative Policy Optimization (GRPO) for short-horizon consequence prediction, driving success from 0% to 78%.')
pdf.ln(1)

pdf.project_row('OfficeQA Arena - Rigorous Evaluation Framework', 'Python, Evaluation Harnesses, SQL')
pdf.bullet('4,400+ evaluations across 12 architecture iterations on a grounded numerical QA system over large financial corpora.')
pdf.bullet('Achieved 75.0% task pass rate (184.5/246 tasks) at an optimized $1.71 total execution cost.')
pdf.ln(1)

# ===== EDUCATION =====
pdf.section_header('Education')

pdf.set_font('Helvetica', 'B', 10.5)
pdf.set_text_color(0, 0, 0)
school = 'University of Texas at Dallas'
detail = 'B.S. Computer Science  |  GPA: 3.67  |  Graduated Dec 2024'
avail = pdf.w - pdf.r_margin - pdf.l_margin
pdf.set_font('Helvetica', 'B', 10.5)
school_w = pdf.get_string_width(school)
pdf.set_font('Helvetica', '', 9.5)
detail_w = pdf.get_string_width(detail)
if school_w + detail_w + 12 <= avail:
    pdf.set_font('Helvetica', 'B', 10.5)
    pdf.cell(school_w + 4, 5.5, school)
    pdf.set_font('Helvetica', '', 9.5)
    pdf.set_text_color(80, 80, 80)
    pdf.cell(0, 5.5, detail, align='R')
else:
    pdf.set_font('Helvetica', 'B', 10.5)
    pdf.cell(0, 5.5, school, new_x="LMARGIN", new_y="NEXT")
    pdf.set_font('Helvetica', '', 9.5)
    pdf.set_text_color(80, 80, 80)
    pdf.cell(0, 5, detail, align='R')
pdf.ln(8)

# Save
output_path = '/Users/jwalinshah/Jwalin_Shah_Resume.pdf'
pdf.output(output_path)
print(f'PDF saved to {output_path}')
print(f'Size: {os.path.getsize(output_path)} bytes')
print(f'Pages: {pdf.pages_count}')
