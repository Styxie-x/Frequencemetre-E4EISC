# Fréquencemètre Numérique sur FPGA (Nexys A7-100T)

Conception et implémentation en **VHDL** d'un fréquencemètre numérique multi-chiffres sur la carte de développement **Digilent Nexys A7-100T** (Xilinx Artix-7), réalisé sous **Vivado**.

---

## Objectif du projet
Générer une fréquence de test à partir des interrupteurs de la carte Nexys A7-100T, la mesurer en temps réel et afficher le résultat sur les **8 afficheurs 7 segments** :
1. **Comptage BCD synchrone** sur 8 décades (`00000000` à `99999999`) pendant une fenêtre de mesure d'une seconde.
2. **Mémorisation synchrone** des chiffres à la fin de la fenêtre.
3. **Multiplexage temporel** des 8 anodes et des 7 segments.

---

## État d'avancement & Répartition

### Génération du signal de test
* **`clk_div.vhd`** : générateur interne carré à partir de l'horloge système `100 MHz`.
* **`freq_sel.vhd`** : convertit la valeur binaire des switches en demi-période.
* **Tous les compteurs et registres** sont cadencés par `clk100mhz`. Le front montant du signal généré sert uniquement de validation (`clock enable`), évitant une horloge dérivée pour le comptage BCD.

### Sélection de la source et de la fréquence

Les 16 switches forment un entier binaire non signé : **SW0 est le LSB** et **SW15 le MSB**. Le code `D = unsigned(SW)` règle le demi-période à `N = D + 1` cycles d'horloge ; le signal carré généré vaut donc `50 MHz / N`. La plage interne est d'environ **762,94 Hz à 50 MHz**, avec 65 536 réglages discrets. Elle ne permet pas de générer 1 Hz ni chaque fréquence entière jusqu'à 99 999 999 Hz ; atteindre ces fréquences nécessite une source externe ou une autre architecture. Les switches sont synchronisés sur l'horloge système avant usage.

---

## Architecture matérielle (Blocs VHDL)

```text
SW[15:0] ─► synchroniseur ─► freq_sel ─► clk_div ─► tick
                                                     │
clk100mhz ─► meas_window ─► gate ────────────────────┴─► bcd_counter
                       └─► capture/clear ─► data_latch ─► display
BTNC/reset ─────────────────────────────────────────────
```

---

## Spécifications techniques

* **Carte cible** : Digilent Nexys A7-100T (`xc7a100tcsg324-1`)
* **Horloge système** : `100 MHz`
* **Outil de synthèse & simulation** : Xilinx Vivado
* **Génération interne** : signal carré de `50 MHz / (unsigned(SW) + 1)`
* **Affichage** : 8 afficheurs 7 segments multiplexés (comptage jusqu'à `99 999 999`)

---

## Arborescence du dépôt

<!-- Tree Start -->
```bash
Frequencemetre-E4ESIC-
└── FrequenceMetre
    ├── FrequenceMetre.cache
    │   ├── compile_simlib
    │   │   ├── activehdl
    │   │   ├── modelsim
    │   │   ├── questa
    │   │   ├── riviera
    │   │   ├── vcs
    │   │   └── xcelium
    │   ├── ip
    │   │   └── 2026.1
    │   ├── sim
    │   ├── telemetry
    │   └── wt
    ├── FrequenceMetre.hw
    │   └── hw_1
    │       └── wave
    ├── FrequenceMetre.ip_user_files
    ├── FrequenceMetre.runs
    │   ├── impl_1
    │   └── synth_1
    ├── FrequenceMetre.sim
    │   └── sim_1
    │       └── behav
    │           └── xsim
    │               └── xsim.dir
    │                   ├── bcd_counter_tb_behav
    │                   ├── clk_div_tb_behav
    │                   ├── data_latch_tb_behav
    │                   ├── display_mux_tb_behav
    │                   ├── freq_sel_tb_behav
    │                   ├── latch_main_tb_behav
    │                   ├── meas_window_tb_behav
    │                   ├── top_frequency_meter_tb_behav
    │                   └── xil_defaultlib
    └── FrequenceMetre.srcs
        ├── constrs_1
        │   └── new
        ├── sim_1
        │   └── new
        └── sources_1
            ├── bd
            │   └── design_1
            │       └── ui
            └── new

46 directories
```
<!-- Tree End -->
