#import "template.typ": *

#show: doc-setup.with(
  title: "Resume — Jay Rothenberger",
  author: "Jay Rothenberger",
  compact: true,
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
  compact: true,
)

#section("Education", compact: true)

#entry(
  "The University of Oklahoma",
  right: "Norman, OK",
  sub-left: "Ph.D. in Computer Science · GPA: 4.00",
  sub-right: "08/2021 – 05/2026",
  compact: true,
)

#entry(
  "The University of Virginia",
  right: "Charlottesville, VA",
  sub-left: "B.S. in Computer Science and Mathematics",
  sub-right: "08/2017 – 05/2021",
  compact: true,
)

#section("Work Experience", compact: true)

#entry(
  "Honeywell Aerospace",
  right: "Torrance, CA",
  sub-left: "Advanced AI Engineer",
  sub-right: "03/2026 – Present",
  compact: true,
  body: [
    - *Principal Investigator (PI)* on Honeywell's *QTIME* (Quality Test and Inspection Methods Expediency) project with *America Makes* (OSD ManTech), leading the development of rapid, cost-effective *automated X-Ray non-destructive inspection (NDI)* pipelines and fine-tuned VLMs for large additive manufacturing parts.
    - Leading generative 3D modeling AI research and development for *automated Design for Manufacturability (DfM)* of aerospace engine parts, designing and training deep learning models for 3D geometry generation and design optimization.
    - Co-inventor on 1 pending U.S. patent application (Honeywell Aerospace, 2026).
  ],
)

#entry(
  "Honeywell Aerospace",
  right: "Minneapolis, MN",
  sub-left: "Ph.D. AI Intern",
  sub-right: "05/2025 – 03/2026",
  compact: true,
  body: [
    - Trained 3D generative models for engine part design optimization and implemented low-latency models for re-localization during GPS-denied navigation.
  ],
)

#entry(
  "LumenUs Scientific",
  right: "Norman, OK",
  sub-left: "Machine Learning Engineer Intern",
  sub-right: "05/2024 – 08/2024",
  compact: true,
  body: [
    - Built and executed scalable data integration, compression, and AI-ready pipelines across 32+ TB of data, and trained a foundation model for NASA's EMIT Imaging Spectrometer.
  ],
)

#entry(
  "Vaisala",
  right: "Boulder, CO",
  sub-left: "Machine Learning Intern",
  sub-right: "05/2023 – 08/2023",
  compact: true,
  body: [
    - Developed and operationalized a deep learning hail nowcasting model (+32% CSI over prior work) and applied XAI methods (SHAP, PFI, Integrated Gradients) for high-dimensional HPC observations.
  ],
)

#entry(
  "NSF AI Institute for Research on Trustworthy AI (AI2ES), University of Oklahoma",
  right: "Norman, OK",
  sub-left: "Graduate Research Assistant",
  sub-right: "08/2021 – 03/2026",
  compact: true,
  body: [
    - Developed an intrinsically interpretable Vision Transformer producing class activation maps hundreds of times faster than post-hoc methods; implemented distributed training on the OU OSCER supercomputer cutting training time by 87.5%.
    - Mentored 4 undergraduate researchers leading to conference presentations at the AMS Annual Meeting.
  ],
)

#section("Selected Publications", compact: true)

- #pub(
    "Predicting Forecast Error for the HRRR Using LSTM Neural Networks: A Comparative Study Using New York and Oklahoma State Mesonets",
    [D. A. Evans, *J. C. Rothenberger*, K. J. Sulia, C. D. Thorncroft, N. P. Bassill],
    venue: "Weather and Forecasting (Accepted, Nov. 2026)",
  )
- #pub(
    "Machine learning detection of road surface conditions: a generalizable model using traffic cameras and weather data",
    [C. Sutter, K. J. Sulia, N. P. Bassill, C. D. Wirz, C. D. Thorncroft, *J. C. Rothenberger*, et al.],
    venue: "International Journal of Transportation Science and Technology (IJTST), Sept. 2026",
    url: "https://www.sciencedirect.com/journal/international-journal-of-transportation-science-and-technology",
    url-label: "Journal",
  )
- #pub(
    "Meta Co-Training: Two Views are Better than One",
    [*J. C. Rothenberger*, D. I. Diochnos],
    venue: "ECAI 2025",
    url: "https://arxiv.org/abs/2311.18083",
    url-label: "arXiv",
  )
- #pub(
    "A Review of Pseudo-Labeling for Computer Vision",
    [*J. C. Rothenberger*, P. Kage, P. Andreadis, D. I. Diochnos],
    venue: "Journal of Artificial Intelligence Research (JAIR), 2025",
  )
- #pub(
    "CLPIPS: Calibrating Perceptual Similarity to Human Judgments in Iterative Image Regeneration",
    [K. Trinh, *J. C. Rothenberger*, S. Seidenberger, D. I. Diochnos, A. Maiti],
    venue: "TMLR (Under Review)",
  )

#section("Selected Projects", compact: true)

#entry(
  "Few-Shot Road Surface Condition Classification (NYSDOT)",
  compact: true,
  body: [
    - Leveraged hundreds of millions of unlabeled camera frames via semi-supervised co-training, improving unseen generalization by 54% while reducing labeled training data by 95%.
  ],
)

#entry(
  "Global Precipitation Forecasting Model (NCAR)",
  compact: true,
  body: [
    - Built a distributed multi-node training pipeline across hundreds of GPUs to train on hundreds of terabytes of reanalysis data.
  ],
)

#section("Service", compact: true)

- *19th International Symposium on AI and Mathematics (ISAIM)* — Organizing Committee Member, Publications and Publicity Chair.
- *Program Committee & Reviewer* for top AI conferences and journals, including NeurIPS, ICML, AAAI, KDD, and AMS AIES.

#section("Technical Skills", compact: true)

#skill-line("Languages")[Python (9+ yrs), C, C++, SQL, R, Java, LaTeX, Typst]
#skill-line("ML & Frameworks")[PyTorch (9+ yrs), TensorFlow (9+ yrs), Keras, Scikit-Learn, XGBoost, NumPy, Matplotlib, Git/GitHub]
#skill-line("Domains")[Generative 3D Modeling, Vision-Language Models (VLMs), Computer Vision, Automated NDI & DfM, Semi-Supervised Learning, Distributed ML / HPC, Explainable AI]
