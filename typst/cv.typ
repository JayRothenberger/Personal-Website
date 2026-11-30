#import "template.typ": *

#show: doc-setup.with(
  title: "Curriculum Vitae — Jay Rothenberger",
  author: "Jay Rothenberger",
  compact: false,
)

#doc-header(
  name: "Jay Rothenberger",
  subtitle: "Advanced AI Engineer, Honeywell Aerospace · Ph.D. in Computer Science",
  contacts: (
    link("mailto:dr@jayrothenberger.com")[dr\@jayrothenberger.com],
    link("https://www.jayrothenberger.com")[jayrothenberger.com],
    link("https://github.com/JayRothenberger")[github.com/JayRothenberger],
    link("https://www.linkedin.com/in/jay-rothenberger/")[linkedin.com/in/jay-rothenberger],
  ),
)

#section("Education")

#entry(
  "University of Oklahoma",
  right: "Norman, OK",
  sub-left: "Ph.D. in Computer Science · GPA: 4.00",
  sub-right: "08/2021 – 05/2026",
  body: [
    _Relevant Coursework:_ Advanced Machine Learning, Cryptography, Data Mining, Computer Security, Artificial Intelligence, Parallel Distributed and Network Programming.
  ],
)

#entry(
  "University of Virginia",
  right: "Charlottesville, VA",
  sub-left: "B.S. in Computer Science and Mathematics · Major GPA: 3.66",
  sub-right: "08/2017 – 05/2021",
  body: [
    _Relevant Coursework:_ Computational Learning Theory, Machine Learning, Algorithms, Advanced Software Design, Advanced Linear Algebra, Real Analysis, Number Theory, Numerical Analysis, Abstract Algebra, Probability Theory.
  ],
)

#section("Work Experience")

#entry(
  "Honeywell Aerospace",
  right: "Minneapolis, MN",
  sub-left: "Advanced AI Engineer",
  sub-right: "03/2026 – Present",
  body: [
    - *Principal Investigator (PI)* on Honeywell's *QTIME* (Quality Test and Inspection Methods Expediency) project with *America Makes* (OSD ManTech), leading the development of rapid, cost-effective automated X-Ray non-destructive inspection (NDI) systems for large additive manufacturing parts, including fine-tuning vision-language models (VLMs) for defect detection.
    - Leading generative 3D modeling AI research and development for *automated Design for Manufacturability (DfM)* of aerospace engine parts, designing and training deep learning models for 3D geometry generation and design optimization.
  ],
)

#entry(
  "Honeywell Aerospace",
  right: "Minneapolis, MN",
  sub-left: "Ph.D. AI Intern",
  sub-right: "05/2025 – 03/2026",
  body: [
    - Trained 3D generative models for engine part design optimization.
    - Implemented and evaluated models to reduce latency for re-localization during GPS-denied navigation.
    - Participated in an intern hackathon prototyping solutions for autonomous navigation.
  ],
)

#entry(
  "LumenUs Scientific",
  right: "Oklahoma City, OK",
  sub-left: "Machine Learning Engineer Intern",
  sub-right: "05/2024 – 08/2024",
  body: [
    - Developed, implemented, and executed efficient data pipelines for data integration, compression, and AI-ready processing across 32+ TB of data.
    - Evaluated data storage and compression formats for large-scale datasets used during model training.
    - Developed and trained a foundation model for the Earth Surface Mineral Dust Source Investigation (EMIT) Imaging Spectrometer.
  ],
)

#entry(
  "Vaisala",
  right: "Louisville, CO",
  sub-left: "Machine Learning Intern",
  sub-right: "05/2023 – 08/2023",
  body: [
    - Developed and trained a new deep learning model for hail prediction achieving state-of-the-art nowcasting performance (+32% CSI over prior work), operationalized and deployed as a hail nowcasting product.
    - Designed, implemented, and applied explainable artificial intelligence (XAI) techniques including SHAP, PFI, and Integrated Gradients for high-dimensional observations in an HPC setting.
  ],
)

#entry(
  "University of Oklahoma (NSF AI2ES)",
  right: "Norman, OK",
  sub-left: "Graduate Research Assistant",
  sub-right: "08/2021 – 03/2026",
  body: [
    - Designed and developed an intrinsically interpretable deep vision model (CNN / Vision Transformer) for image classification capable of producing its own class activation maps as explanations several hundred times faster than comparable post-hoc methods.
    - Implemented parallel training strategies for the University of Oklahoma OSCER supercomputer to accelerate model training (decreasing training time by 87.5%) and enable model scaling for institutional members.
    - Conducted research in Semi-Supervised Learning, Representation Learning, and Explainable Artificial Intelligence (XAI) for Computer Vision.
  ],
)

#section("Publications")

#year-group("2026")[
  - #pub(
      "Predicting Forecast Error for the HRRR Using LSTM Neural Networks: A Comparative Study Using New York and Oklahoma State Mesonets",
      [D. Aaron Evans, *Jay C. Rothenberger*, Kara J. Sulia, Chris D. Thorncroft, Nick P. Bassill],
      venue: "Weather and Forecasting (Accepted, Nov. 2026)",
    )
  - #pub(
      "Machine learning detection of road surface conditions: a generalizable model using traffic cameras and weather data",
      [Carly Sutter, Kara J. Sulia, Nick P. Bassill, Christopher D. Wirz, Christopher D. Thorncroft, *Jay C. Rothenberger*, Vanessa Przybylo, Mariana G. Cains, Jacob Radford, David Aaron Evans],
      venue: "International Journal of Transportation Science and Technology (IJTST), Sept. 2026",
      url: "https://www.sciencedirect.com/journal/international-journal-of-transportation-science-and-technology",
      url-label: "Journal",
    )
]

#year-group("2025")[
  - #pub(
      "Meta Co-Training: Two Views are Better than One",
      [*Jay C. Rothenberger*, Dimitrios I. Diochnos],
      venue: "28th European Conference on Artificial Intelligence (ECAI 2025)",
      url: "https://arxiv.org/abs/2311.18083",
      url-label: "arXiv",
    )
  - #pub(
      "A Review of Pseudo-Labeling for Computer Vision",
      [*Jay C. Rothenberger*, Patrick Kage, Pavlos Andreadis, Dimitrios I. Diochnos],
      venue: "Journal of Artificial Intelligence Research (JAIR)",
    )
]

#year-group("Under Review / In Submission")[
  - #pub(
      "CLPIPS: Calibrating Perceptual Similarity to Human Judgments in Iterative Image Regeneration",
      [Khoi Trinh, *Jay C. Rothenberger*, Scott Seidenberger, Dimitrios I. Diochnos, Anindya Maiti],
      venue: "Transactions on Machine Learning Research (TMLR) — Under Review",
    )
  - #pub(
      "Road Surface Classification Using Co-Training Methods",
      [*Jay C. Rothenberger*, Tiffany Le, Carly Sutter, Dimitrios I. Diochnos],
      venue: "In Submission",
    )
]

#section("Grant Awards")

#entry(
  "University of Oklahoma Graduate College of Engineering Student Travel Award",
  right: "10/2025",
  body: [\$400],
)

#entry(
  "National AI Research Resource (NAIRR) Pilot",
  right: "10/2024",
  sub-left: "Training a Foundation Model for the EMIT Instrument",
  body: [12,000 GPU Hours],
)

#entry(
  "Oklahoma Center for the Advancement of Science & Technology (OCAST)",
  right: "05/2024",
  sub-left: "Machine Learning Algorithms for Oil and Gas Leak Detection and Operator Notification",
  body: [\$30,000],
)

#entry(
  "NSF Travel Grant",
  right: "11/2023",
  body: [\$1,500],
)

#section("Conference Presentations")

#year-group("2025")[
  - #pub(
      "Improving Road Surface Classification with Co-Training Algorithms",
      [*Jay C. Rothenberger*, Tiffany Le, Carly Sutter, Kara J. Sulia, Dimitrios I. Diochnos],
      venue: "American Meteorological Society (AMS)",
      note: "Best Student Presentation — Honorable Mention",
    )
  - #pub(
      "Predicting Forecast Error of Numerical Weather Prediction Models using an LSTM",
      [David Aaron Evans, Kara J. Sulia, Nick P. Bassill, Christopher D. Thorncroft, Lauriana Gaudet, *Jay C. Rothenberger*],
      venue: "American Meteorological Society (AMS)",
    )
]

#year-group("2024")[
  - #pub(
      "Two Views are Better than One: Meta Co-Training",
      [*Jay C. Rothenberger*, Dimitrios I. Diochnos],
      venue: "International Symposium on Artificial Intelligence and Mathematics (ISAIM)",
    )
  - #pub(
      "Explaining The Role of Lightning Data in Hail Nowcasting",
      [*Jay C. Rothenberger*, Eric P. Grimit, Martin J. Murphy, Robinson Wallace],
      venue: "American Meteorological Society (AMS)",
    )
  - #pub(
      "The Promise of Foundation Models for Improving Automated Detection of Methane Sources in Hyperspectral Imagers: A Case Study for the EMIT Instrument",
      [*Jay C. Rothenberger*, Sean Crowell, William Keely, Dan Cusworth, Kate Howell],
      venue: "American Geophysical Union (AGU)",
    )
]

#year-group("2023")[
  - #pub(
      "Classifying Road Surface Conditions with Self-Trained Artificial Intelligence",
      [Vincent Ferrera, *Jay C. Rothenberger*, Melissa Wilson Reyes, Carly Sutter, Andrew H. Fagg, Dimitrios I. Diochnos],
      venue: "American Meteorological Society (AMS)",
    )
]

#year-group("2022")[
  - #pub(
      "Classifying Road Surface Conditions with Self-Trained Artificial Intelligence",
      [Vincent Ferrera, *Jay C. Rothenberger*, Melissa Wilson Reyes, Carly Sutter, Andrew H. Fagg, Dimitrios I. Diochnos],
      venue: "New York State Mesonet AI Symposium",
    )
]

#section("Invited Talks")

#year-group("2024")[
  - _Best Practices for Effective and Visible Documentation_ — AI2ES
  - _Tuning Deep Learning Training & Evaluation Performance on the OU Supercomputer_ — AI2ES
]

#year-group("2023")[
  - _Introduction to Utilizing HPC Resources for AI_ — OU AI Club
  - _Two Views are Better than One: Meta Co-Training_ — Apple Computer Vision Team
  - _Explaining Machine Learning Predictions on Higher Dimensional Data_ — AI2ES
]

#section("Academic and Professional Service")

#year-group("2026")[
  - _AAAI Conference on Artificial Intelligence (AAAI 2027)_ — Program Committee Member
  - _Neural Information Processing Systems (NeurIPS 2026)_ — Reviewer
  - _International Conference on Machine Learning (ICML 2026)_ — Reviewer
]

#year-group("2024")[
  - _19th International Symposium on Artificial Intelligence and Mathematics (ISAIM)_ — Organizing Committee Member, Publications and Publicity Chair
  - _ACM SIGKDD Conference on Knowledge Discovery and Data Mining (KDD)_ — Program Committee Member
  - _International Conference on Machine Learning (ICML)_ — Sub-Reviewer
  - _American Meteorological Society — Artificial Intelligence for the Earth Systems (AIES)_ — Reviewer
]

#year-group("2023")[
  - _American Meteorological Society — Artificial Intelligence for the Earth Systems (AIES)_ — Reviewer
  - _Neural Information Processing Systems (NeurIPS)_ — Sub-Reviewer
]

#year-group("2022")[
  - _IEEE Conference on Artificial Intelligence (CAI)_ — Sub-Reviewer
]

#section("Mentorship")

#entry(
  "Luke Terry",
  right: "08/2024 – 05/2025",
  sub-left: "Undergraduate Research Mentee",
  body: [
    - Guided a year-long research experience in semi-supervised learning.
  ],
)

#entry(
  "Tiffany Le",
  right: "08/2023 – 05/2024",
  sub-left: "Undergraduate Research Mentee",
  body: [
    - Guided a year-long research experience in semi-supervised learning focusing on co-training methods.
    - Work performed as part of this experience appeared in the proceedings of the Annual Meeting of the American Meteorological Society (AMS) 2025.
  ],
)

#entry(
  "Alberto Liu",
  right: "08/2022 – 05/2023",
  sub-left: "Undergraduate Research Mentee",
  body: [
    - Guided a year-long research experience in semi-supervised learning focusing on co-training methods.
  ],
)

#entry(
  "Vincent Ferrera",
  right: "05/2022 – 08/2022",
  sub-left: "AI2ES Undergraduate Research Experience Mentee",
  body: [
    - Guided a three-month research experience in semi-supervised learning focusing on self-training methods.
    - Work performed as part of this experience appeared in the proceedings of the Annual Meeting of the American Meteorological Society (AMS) 2023.
  ],
)

#section("Leadership & Activities")

#entry(
  "Computer Science Graduate Student Association",
  right: "Norman, OK",
  sub-left: "President",
  sub-right: "01/2023 – 09/2025",
  body: [
    - Organized and hosted weekly club events including student research presentations, technical demonstrations, skill-building sessions, and tea time.
    - Delivered invited presentations to other student organizations on utilizing university HPC resources.
    - Served as the graduate student representative to the faculty by attending monthly faculty meetings and advocating for graduate peers.
  ],
)

#section("Skills & Interests")

#skill-line("Technical")[Python, PyTorch, TensorFlow, NumPy, Pandas, SciPy, Scikit-Learn, Transformers, Vision-Language Models (VLMs), 3D Generative Models, Graph Neural Networks, Convolutional Neural Networks, Big Data, Peta-Scale Compute]
#skill-line("Interests")[Deep Learning, Generative 3D Modeling, Semi-Supervised Learning, Parallel Distributed and Networked Programming, Model Compression]
