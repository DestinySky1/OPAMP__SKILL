# Reference Material Index

## Existing user-provided materials
- 《第五章：基于跨导效率的模拟电路设计方法》：SPICE 设计曲线、gm/Id、ID/W、VDS 依赖和设计流程。
- 《第十四章：运算放大器设计实践》（11 页版）：两级 OTA 手算迭代、补偿和连续时间 CMFB。
- 《第十四章：运算放大器设计实践（新）》（50 页版）：全差分两级 OTA、增益/带宽/SR、Miller 补偿、SC-CMFB、AC/STB/Transient/Noise/Swing。

原始 PDF 未作为二进制文件提交；页码索引沿用仓库已有记录。用户应按许可自行加入原始文件。

## Added external references

### gm/Id
Silveira, Flandre, Jespers, “A gm/ID Based Methodology for the Design of CMOS Analog Circuits,” IEEE JSSC, 1996. https://doi.org/10.1109/4.535416

Jespers & Murmann, *Systematic Design of Analog CMOS Circuits Using Pre-Computed Lookup Tables*, 2017. https://doi.org/10.1017/9781108125840

### Rail-to-Rail and Folded Cascode
Ahmadi et al., “A New Architecture for Rail-to-Rail Input Constant-gm CMOS OTAs,” ISLPED 2003. https://www.cecs.uci.edu/~papers/compendium94-03/papers/2003/islped03/pdffiles/14_5.pdf

Choi et al., “Single-Stage CMOS OTAs: A Design Tutorial,” Electronics, 2023. https://doi.org/10.3390/electronics12183833

### Class-AB
Pereira-Rial et al., “Compact CMOS Class-AB Output Stage With Robust Behavior Against PVT Variations,” ICECS 2020. https://doi.org/10.1109/ICECS49266.2020.9294975

“Design of Two-Stage Class AB CMOS Buffers: A Systematic Approach,” ETRI Journal, 2011. https://doi.org/10.4218/etrij.11.0110.0465

Carrillo et al., “Rail-to-rail constant-gm operational amplifier for video applications,” 2004. https://doi.org/10.1016/j.vlsi.2003.09.003

## Provenance and limitations
- Literature numbers belong to the source process and topology; do not reuse as design guarantees.
- The Folded-Cascode and Class-AB modules are design-method documents, not PDK-validated circuits.
- Copyrighted PDFs are linked, not republished.
