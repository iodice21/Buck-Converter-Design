# Buck-Converter-Design
Design and PLECS/MATLAB simulation of a 100 kHz Buck converter (15 V -> 9 V, 30 W): CCM, overload, and DCM analysis, ETD 29 magnetic core sizing, and Peak Current Mode closed-loop control with a Type II compensator (fc ≈ 600 Hz).
# Buck-Converter-Design-and-Control / Progettazione e Controllo Convertitore Buck

[English Version](#english-version) | [Versione Italiana](#versione-italiana)

---

<a name="english-version"></a>
## English Version

# Buck Converter Design, Magnetic Sizing, and Closed-Loop Control

Repository covering the design, PLECS simulation, magnetic component sizing, and closed-loop control of a DC-DC step-down (Buck) converter for the **Advanced Converter Drives and Power Converters Systems** course.

### Design Specifications and Sizing
* **Nominal Operating Point:** Vin = 15 V, Vo = 9 V (duty cycle D = 0.6), rated power Pn = 30 W (Io = 3.333 A, Rload = 2.7 Ohm), switching frequency fs = 100 kHz (Ts = 10 us), and normalized output voltage ripple <= 1% (0.09 V).
* **Passive Components:** Sized for boundary conduction mode (DCM threshold) at 10% of nominal power (Pb = 3 W, Iob = 0.333 A), yielding L = 54 uH and C = 9.26 uF.

### PLECS Simulations and Magnetic Design
* **Nominal (CCM), Overload, and Boundary (DCM):** Verifies nominal steady-state operation, evaluates overload stress at PMAX = 60 W (Rload = 1.35 Ohm, peak current up to 7 A), and analyzes DCM transition around Pn-bc = 3 W (Rload = 27 Ohm).
* **Magnetic Design (MATLAB):** Iterative core selection across ETD 29, ETD 34, and ETD 39 N87 ferrite cores (Bmax = 0.3 T, current density J = 5 A/mm^2, fill factor kfill = 0.4), selecting ETD 29 with N = 17 turns, total airgap lg_tot = 0.50 mm (0.25 mm per leg), and AWG 18 copper wire (0.823 mm^2).

### Closed-Loop Control (Peak Current Mode)
* **Open-Loop and Compensator Tuning:** Compares open-loop Voltage Mode and Peak Current Mode control (Iref = 3.668 A), identifies the plant pole around 6,062 Hz via PLECS AC/impulse analysis, and designs a Type II compensator (PI with kp = 0.0376, ki = 1432.1 plus a high-frequency pole at fs/2, omega_pc = 314,159 rad/s).
* **Loop Stability:** Achieves a crossover frequency fc of approximately 601.5 Hz (within the 500-700 Hz target), a phase margin of 89.25 deg (> 45 deg), and a gain margin around 24.8 dB (> 10 dB).

<a name="versione-italiana"></a>
## Versione Italiana

# Progettazione Convertitore Buck, Dimensionamento Magnetico e Controllo in Anello Chiuso

Repository relativa alla progettazione, simulazione in PLECS, dimensionamento dei componenti magnetici e controllo in anello chiuso di un convertitore DC-DC step-down (Buck) per il corso di **Advanced Converter Drives and Power Converters Systems**.

* **Candidato:** Antonio Iodice (Matricola: 381909)
* **Anno Accademico:** 2025/2026

### Specifiche di Progetto e Dimensionamento
* **Punto di Lavoro Nominale:** Vin = 15 V, Vo = 9 V (duty cycle D = 0.6), potenza nominale Pn = 30 W (Io = 3.333 A, Rload = 2.7 Ohm), frequenza di commutazione fs = 100 kHz (Ts = 10 us) e ripple normalizzato di tensione in uscita <= 1% (0.09 V).
* **Componenti Passivi:** Dimensionati per la condizione limite (DCM) al 10% della potenza nominale (Pb = 3 W, Iob = 0.333 A), ottenendo L = 54 uH e C = 9.26 uF.

### Simulazioni PLECS e Progettazione Magnetica
* **Regime Nominale (CCM), Sovraccarico e Condizione Limite (DCM):** Verifica il funzionamento nominale, valuta le sollecitazioni in sovraccarico a PMAX = 60 W (Rload = 1.35 Ohm, picco di corrente fino a 7 A) e analizza la transizione in DCM intorno a Pn-bc = 3 W (Rload = 27 Ohm).
* **Dimensionamento Magnetico (MATLAB):** Selezione iterativa tra nuclei in ferrite N87 ETD 29, ETD 34 ed ETD 39 (Bmax = 0.3 T, densità di corrente J = 5 A/mm^2, fattore di riempimento kfill = 0.4), individuando il nucleo ETD 29 con N = 17 spire, traferro totale di 0.50 mm (0.25 mm per gamba) e conduttore in rame AWG 18 (0.823 mm^2).

### Controllo in Anello Chiuso (Peak Current Mode)
* **Anello Aperto e Taratura del Compensatore:** Confronta il controllo in anello aperto in Voltage Mode e Peak Current Mode (Iref = 3.668 A), individua il polo dominante intorno a 6.062 Hz tramite analisi in PLECS e progetta un compensatore di Tipo II (PI con kp = 0.0376, ki = 1432.1 più polo ad alta frequenza a fs/2, omega_pc = 314.159 rad/s).
* **Stabilità del Loop:** Ottiene una frequenza di attraversamento fc di circa 601.5 Hz (nel range richiesto 500-700 Hz), margine di fase di 89.25 deg (> 45 deg) e margine di guadagno di circa 24.8 dB (> 10 dB).

### Struttura della Repository
```text
├── docs/                # Report di progettazione e controllo in anello chiuso
├── models/              # Modelli circuitali PLECS
├── scripts/             # Script MATLAB per il dimensionamento magnetico
└── README.md            # Documentazione del progetto

### Repository Structure
```text
├── docs/                # Design and closed-loop control reports
├── models/              # PLECS circuit models
├── scripts/             # MATLAB magnetic design script
└── README.md            # Project documentation
