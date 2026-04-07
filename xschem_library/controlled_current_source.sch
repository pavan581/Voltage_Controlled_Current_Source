v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 0 -150 240 -150 {
lab=VDD}
N -190 -30 -60 -30 {
lab=Vinp}
N -140 -0 -60 0 {
lab=FB}
N 0 220 240 220 {
lab=VSS}
N -140 -0 -140 90 {
lab=FB}
N -140 90 240 90 {
lab=FB}
N 80 0 200 0 {
lab=#net1}
N 240 -90 240 -30 {
lab=#net2}
N 240 0 250 -0 {
lab=FB}
N 250 -0 250 30 {
lab=FB}
N 240 30 250 30 {
lab=FB}
N 240 90 240 100 {
lab=FB}
N 240 160 240 220 {
lab=VSS}
N 0 -150 0 -50 {
lab=VDD}
N 0 50 0 220 {
lab=VSS}
N 240 30 240 90 {
lab=FB}
N -190 -150 0 -150 {lab=VDD}
N -190 220 -0 220 {lab=VSS}
N -190 40 -60 40 {lab=Ibias}
N -550 -60 -550 -40 {lab=GND}
N -550 -60 -520 -60 {lab=GND}
N -550 -70 -550 -60 {lab=GND}
C {vsource.sym} -550 -100 0 0 {name=VDD value=1.8 savecurrent=false}
C {vsource.sym} -550 -10 0 0 {name=VSS value=0 savecurrent=false}
C {vsource.sym} -550 110 0 0 {name=Vinp value="100m ac 1 pulse(0 100m 20n 50n 50n 200n 500n)" savecurrent=false
}
C {vsource.sym} 240 -120 0 0 {name=Viout value=0 savecurrent=true}
C {gnd.sym} -520 -60 0 0 {name=l1 lab=GND}
C {isource.sym} -550 220 0 0 {name=Ibias value=20u}
C {sg13g2_pr/sg13_lv_nmos.sym} 220 0 0 0 {name=M1
l=150n
w=200u
ng=1
m=1
model=sg13_lv_nmos
spiceprefix=X
}
C {res.sym} 240 130 0 0 {name=R0
value=25
footprint=1206
device=resistor
m=1}
C {devices/code_shown.sym} 340 -120 0 0 {name=MODEL only_toplevel=true
format="tcleval( @value )"
value=".lib cornerMOSlv.lib mos_tt
"}
C {devices/code_shown.sym} 350 20 0 0 {name=NGSPICE only_toplevel=true 
value="
.include controlled_current_source.save
.param temp=27
.control
save all 
op
write controlled_current_source.raw
set appendwrite
dc Vinp 0 100m 100u
write controlled_current_source.raw
set appendwrite
tran 100n 2u
write controlled_current_source.raw
loop
.endc
"}
C {lab_wire.sym} 160 90 0 0 {name=p2 sig_type=std_logic lab=FB}
C {xschem_library/Miller_OPA.sym} 0 0 0 0 {name=x1}
C {lab_pin.sym} -190 -30 0 0 {name=p3 sig_type=std_logic lab=Vinp}
C {lab_pin.sym} -190 -150 0 0 {name=p4 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -190 40 0 0 {name=p5 sig_type=std_logic lab=Ibias}
C {lab_pin.sym} -190 220 0 0 {name=p6 sig_type=std_logic lab=VSS}
C {lab_pin.sym} -550 20 0 0 {name=p7 sig_type=std_logic lab=VSS}
C {lab_pin.sym} -550 -130 0 0 {name=p8 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -550 80 0 0 {name=p9 sig_type=std_logic lab=Vinp}
C {lab_pin.sym} -550 190 0 0 {name=p10 sig_type=std_logic lab=Ibias}
C {gnd.sym} -550 140 0 0 {name=l2 lab=GND}
C {gnd.sym} -550 250 0 0 {name=l3 lab=GND}
