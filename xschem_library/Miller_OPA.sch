v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -0 -330 -0 -220 {
lab=source}
N -150 -220 -150 -190 {
lab=source}
N -150 -220 0 -220 {
lab=source}
N 100 -220 100 -190 {
lab=source}
N -0 -220 100 -220 {
lab=source}
N 100 -50 100 -10 {
lab=#net1}
N -150 -40 -150 -10 {
lab=#net2}
N -150 60 -150 90 {
lab=VSS}
N 100 60 100 90 {
lab=VSS}
N -150 90 100 90 {
lab=VSS}
N -80 20 60 20 {
lab=#net2}
N -150 -40 -80 -40 {
lab=#net2}
N -150 -130 -150 -40 {
lab=#net2}
N -80 -40 -80 20 {
lab=#net2}
N -110 20 -80 20 {
lab=#net2}
N -160 20 -150 20 {
lab=VSS}
N -160 20 -160 60 {
lab=VSS}
N -160 60 -150 60 {
lab=VSS}
N -150 50 -150 60 {
lab=VSS}
N 100 20 110 20 {
lab=VSS}
N 110 20 110 60 {
lab=VSS}
N 100 60 110 60 {
lab=VSS}
N 100 50 100 60 {
lab=VSS}
N -310 -160 -190 -160 {
lab=INM}
N 140 -160 280 -160 {
lab=INM}
N -300 -330 -300 -310 {
lab=ibias}
N 280 -360 280 -310 {
lab=ibias}
N 280 -360 300 -360 {
lab=ibias}
N 0 -440 340 -440 {
lab=VDD}
N 340 -440 340 -390 {
lab=VDD}
N -300 -440 -300 -390 {
lab=VDD}
N -440 -440 -300 -440 {
lab=VDD}
N 0 -440 0 -390 {
lab=VDD}
N -300 -440 0 -440 {
lab=VDD}
N -440 -310 -300 -310 {
lab=ibias}
N -440 90 -150 90 {
lab=VSS}
N 340 -220 340 -80 {
lab=OUT}
N 100 -50 300 -50 {
lab=#net1}
N 100 -130 100 -50 {
lab=#net1}
N 340 -10 340 90 {
lab=VSS}
N 100 90 340 90 {
lab=VSS}
N 340 -50 350 -50 {
lab=VSS}
N 350 -50 350 -10 {
lab=VSS}
N 340 -10 350 -10 {
lab=VSS}
N 340 -20 340 -10 {
lab=VSS}
N 340 -220 450 -220 {
lab=OUT}
N 340 -330 340 -220 {
lab=OUT}
N -310 -360 -300 -360 {
lab=VDD}
N -310 -390 -310 -360 {
lab=VDD}
N -310 -390 -300 -390 {
lab=VDD}
N 0 -360 10 -360 {
lab=VDD}
N 0 -390 10 -390 {
lab=VDD}
N 10 -390 10 -360 {
lab=VDD}
N 340 -360 350 -360 {
lab=VDD}
N 350 -390 350 -360 {
lab=VDD}
N 340 -390 350 -390 {
lab=VDD}
N 10 -160 100 -160 {
lab=VDD}
N 10 -360 10 -160 {
lab=VDD}
N -150 -160 10 -160 {
lab=VDD}
N -60 -310 280 -310 {
lab=ibias}
N -240 -310 -60 -310 {
lab=ibias}
N -60 -360 -40 -360 {lab=ibias}
N -60 -360 -60 -310 {lab=ibias}
N -260 -360 -240 -360 {lab=ibias}
N -240 -360 -240 -310 {lab=ibias}
N -300 -310 -240 -310 {
lab=ibias}
C {sg13g2_pr/sg13_lv_nmos.sym} -130 20 0 1 {name=M1
l=500n
w=48u
ng=16
m=1
model=sg13_lv_nmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_pmos.sym} -170 -160 0 0 {name=M2
l=600n
w=6u
ng=2
m=4
model=sg13_lv_pmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_pmos.sym} 120 -160 0 1 {name=M3
l=600n
w=6u
ng=2
m=4
model=sg13_lv_pmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_nmos.sym} 80 20 0 0 {name=M4
l=500n
w=48u
ng=16
m=1
model=sg13_lv_nmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_pmos.sym} -20 -360 0 0 {name=M5
l=150n
w=24u
ng=8
m=1
model=sg13_lv_pmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_pmos.sym} -280 -360 0 1 {name=M6
l=150n
w=6u
ng=2
m=1
model=sg13_lv_pmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_pmos.sym} 320 -360 0 0 {name=M7
l=150n
w=24u
ng=8
m=1
model=sg13_lv_pmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_nmos.sym} 320 -50 0 0 {name=M8
l=500n
w=48u
ng=16
m=1
model=sg13_lv_nmos
spiceprefix=X
}
C {ipin.sym} -440 -310 0 0 {name=p3 sig_type=std_logic lab=ibias}
C {ipin.sym} -440 -440 0 0 {name=p4 sig_type=std_logic lab=VDD}
C {ipin.sym} -310 -160 0 0 {name=p1 lab=INM}
C {ipin.sym} -440 90 0 0 {name=p2 lab=VSS}
C {ipin.sym} 280 -160 0 1 {name=p5 lab=INP}
C {opin.sym} 450 -220 0 0 {name=p6 lab=OUT}
C {lab_wire.sym} -80 -220 0 0 {name=p7 sig_type=std_logic lab=source
}
