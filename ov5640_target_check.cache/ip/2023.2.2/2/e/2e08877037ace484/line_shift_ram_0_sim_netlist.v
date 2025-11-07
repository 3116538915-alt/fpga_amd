// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.2.2 (win64) Build 4126759 Thu Feb  8 23:53:51 MST 2024
// Date        : Sat Oct 11 18:54:58 2025
// Host        : wow- running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ line_shift_ram_0_sim_netlist.v
// Design      : line_shift_ram_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a100tfgg484-2
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "line_shift_ram_0,c_shift_ram_v12_0_16,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "c_shift_ram_v12_0_16,Vivado 2023.2.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (D,
    CLK,
    CE,
    Q);
  (* x_interface_info = "xilinx.com:signal:data:1.0 d_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME d_intf, LAYERED_METADATA undef" *) input [0:0]D;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk_intf CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME clk_intf, ASSOCIATED_BUSIF q_intf:sinit_intf:sset_intf:d_intf:a_intf, ASSOCIATED_RESET SCLR, ASSOCIATED_CLKEN CE, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0" *) input CLK;
  (* x_interface_info = "xilinx.com:signal:clockenable:1.0 ce_intf CE" *) (* x_interface_parameter = "XIL_INTERFACENAME ce_intf, POLARITY ACTIVE_HIGH" *) input CE;
  (* x_interface_info = "xilinx.com:signal:data:1.0 q_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME q_intf, LAYERED_METADATA undef" *) output [0:0]Q;

  wire CE;
  wire CLK;
  wire [0:0]D;
  wire [0:0]Q;

  (* c_addr_width = "4" *) 
  (* c_ainit_val = "0" *) 
  (* c_default_data = "0" *) 
  (* c_depth = "16" *) 
  (* c_elaboration_dir = "./" *) 
  (* c_has_a = "0" *) 
  (* c_has_ce = "1" *) 
  (* c_has_sclr = "0" *) 
  (* c_has_sinit = "0" *) 
  (* c_has_sset = "0" *) 
  (* c_mem_init_file = "no_coe_file_loaded" *) 
  (* c_opt_goal = "0" *) 
  (* c_parser_type = "0" *) 
  (* c_read_mif = "0" *) 
  (* c_reg_last_bit = "1" *) 
  (* c_shift_type = "0" *) 
  (* c_sinit_val = "0" *) 
  (* c_sync_enable = "0" *) 
  (* c_sync_priority = "1" *) 
  (* c_verbosity = "0" *) 
  (* c_width = "1" *) 
  (* c_xdevicefamily = "artix7" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_c_shift_ram_v12_0_16 U0
       (.A({1'b0,1'b0,1'b0,1'b0}),
        .CE(CE),
        .CLK(CLK),
        .D(D),
        .Q(Q),
        .SCLR(1'b0),
        .SINIT(1'b0),
        .SSET(1'b0));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2023.2.2"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
no1mrIzZ2hdPTgVANn/eWXSiYSSdGvcsURNfK87RbSDWaE4JIOfEGL3MFxacwadkmkZDyoITwpw7
z4/aYAsaDt31p4aXKQsP++iXOi7a9Xxmnli+SU1ysPPjXA35KGxujYb4RU3Sg8rELZwEsaW/yRaA
DqW2ydA5/3jsKL18jwM=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
AOovuCHGLyVSueLZcdwYXK3gPoeJqvs7Ww5YjhI6f/yWSfMlrWPNi+mVDy7xT/HVv7n+TLj2nkT1
gUVsdQ1gqA+tGfHxTaraFnHC9D6kisIYGpgRp/14OEr16aKrjNmoJ2UrhC4rQKFT2TM9bkq3PpZE
qhg8k7KuXHshlpOEqBQiGnej3HrggwYT+kF9Apn3wt7vJ7VALAEkbstGeZXf7eVN9hygnjd0K3Du
+251mrchZzzC6JuCiqMSJFNoSWZDrSiNfN6CAZYeu/JMQWi54SAHk6J/41QMaS1xjV1hGZo10s7v
BCR+9LVbTqQgYJSyL5IuBfMM2Rg9lXnm0P5sqQ==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
pN3SIkH5f7Ii2FXmG/To9zlan1cpojxWqsoMpfD85uHXKtYyWth0/Z4+6LMobg1DePSWvvP+bRBN
2Ci0Vy7enXRjRkbnHd10yv7l1oI6vDLcOCritDua2kVJrRFKuhsSAm7ikjMeGUJaogk+F9KzTsuK
2TnRxVUSjC5yn1tc7C0=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
VgueADE5GRF6Dk93pXYcGLXdvdLhoL+eLXqPO2qK5OId+qrP+FeX/oxx/eJQdF7huOLCH2ax1U2w
FZgrNVPP/InwIMXsy4qKBl0rtYA0GqKNbvX9j5VDedOLoI1eR6FU/n9wJYz5scGklNkbLBuatGjn
hxcxXjN/7x4ZPRsGG6WevD1FQ4bVRNX4gs3uPbf9kdaxw+wO23plarilKOM6tPubeX4eJQOXz6eD
9IjciALEDGmWl28b4Qiy2BoXGrww1QipA+e88W27uJ6ttMwCXTl6H+TNoEGv+eD3mrXGV8POpeJN
9M3Zoc0rPh6jCYfCUIzOPAzL0AXSYNrx1Jz/uw==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
HHyqoKqoGAJ2hFOFZ4fV8t2pXNhJNLFLLdsO95NJyqal4v2Kknqxa22cU3u7sC5QguIn6gcXebN7
NSLnLre0IbCHB6DCc2SmhQOobNANwJAbpW3bo3GzqP6v9Cpwk5dznAId5eEc0CxEjcjODUCsgiNR
TmRuSWNek/dsoa06ZuUizchQqZjhVStHp2ClJZ1CB2+sfsJ92+lxnxo3w08NCZpf9eX8ug/4KO5h
/OIJ1yMGbFGdsS3bA/wUxL83FMr5BEwfsMoljiGPJOvsWiRyUGq0NXGeVkqHjYk/ACOPe8huaK2i
BYCfRzn4nkIA3H2XbLZpBoar6pKp9dwQKewpNg==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2022_10", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
IkiQJQDJySgOyUr1qD7z1oeHG6QTz9wG4z86+do3zQyr6QRAp+qBDEysoVgmgTIVAD4lp6+M7/mx
0D+gjMohg7UXrTUKOqOruYR+BauqWIT6aYuwSeK99u9nmDmWK2l2WFYN2ngqv2WITi/g5pr0WkRE
SA+fNrHVUc3TkCtiAMRd5rhv9tVMdKtrQ9Zpj7Cu/ovqznedH4UiwU7isQnVG+tIY3Txso73tJ15
ZCefp1a8oqHF2MTluuSY4L0V9qKNF0PYqYhxKYJergABd1IVgLpdyS2ATxfALh+f7a5GCOEZHkRg
xqCrsUSZ/QWGM6Af23Q8djEB/KtEK7u2NwPutQ==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
U070vJBBVikuk3DhpB1mFtXnUB6Pi5n7QqyVSunBxnLx0XHMKZ09yYTLj4RDsLEnYP/laNs6QbHF
zuzFbAqCZgl5N0CG7ESAkWqMPyTMOXMFaozm7qY8C7JSBgt9rCJyAMsZ9vhSUpRkbY24Cdb3MRXx
IykKkYOohgqV/WWVHgPyG06T8pY1HRk6nvCvcfe1qmosDKoVTlTDY7u09fB/d/iJw8XMHyqsC6F9
ynG3ohXotyGYBAI5C7rXEb9If+g7tGexGJwCyFY53TF/9kOeEo/fjoaq234llN2qdYkA7GrN2aK2
/RkIauX/YL5Ks1oZdK86s7Kq2fYaAnQk/tCuNA==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
CHuioVo62Cx4KrH7UBC5/dg7xpQfvesb5QUhOJu16Vi/J8YlMpne7TvGQBso/nJXfYjhQ30DzXBN
YIqf4TICCZpMuPAQSyel9SrRImqEgz1S/bzEwox1UryKns0YSS4Rzd2UZVBySQ0P5LI78R3p+C7n
0ZGojasJYqk6qg33kVQOgRlyO91jnPb0jUkPjDwHUJfC0PPsPPAsmw7Td+TlkP3fi301WvGxZ13m
5WlielJ4C8De0+jA8dP/6ZnEjC1yiQWI4/5rpe+o7XKV0QxmojopSfp3hrIx4SpDqdd1qcPmZFM4
MurqtbzX0u5vDHLHUQjIF72gGNkJbzPFiGwTUQzykcTxX+atNxIWxkSeRVrNkgE+QGHj10GybBzl
cy7vBGiHAzr+Jv4VLuGgbTUFQRzNzF90E29J6NR7PQUY5c7rom3p9tgDJyFuXHAYjnPcjc5gRm68
XBTPcuy1p34lODrYrEsA9IT3snTZa6UO6JS+MyqjL4OOZAXIU/uWrqhY

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
egLDlU3phbwpiPm4lVAerJ9+o+HEyx9BHKcv7mIGqHJ6MnsTj7mS3hJ+fgwgAQjsvjhyqIrW2u7E
rCNLCd5/fXCwNXGVr4ZVpUPX5A8GnnxBou6ormgh1zkX7z+vfVjkY+RuZqy3VPvMN+nbuzxAeO9L
1enRHn5OKGgPX/FJNwaw2z2fdL3WZI45oLSshNt8m/jngo7XCF9x701UsK6IB1ffYoZ9NDITDSto
i4vB+N1jgWSArAXiInwJdU0aEJ4+I+DFKBdfOzWoInS8phubZSmXQPPtgVeNPzyBu/HvukfFdJE+
n1MBvFL+07wrta1g1mgT/Vq0ai78+ENFKLhZRA==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 2096)
`pragma protect data_block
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
`pragma protect end_protected
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2023.2.2"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
no1mrIzZ2hdPTgVANn/eWXSiYSSdGvcsURNfK87RbSDWaE4JIOfEGL3MFxacwadkmkZDyoITwpw7
z4/aYAsaDt31p4aXKQsP++iXOi7a9Xxmnli+SU1ysPPjXA35KGxujYb4RU3Sg8rELZwEsaW/yRaA
DqW2ydA5/3jsKL18jwM=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
AOovuCHGLyVSueLZcdwYXK3gPoeJqvs7Ww5YjhI6f/yWSfMlrWPNi+mVDy7xT/HVv7n+TLj2nkT1
gUVsdQ1gqA+tGfHxTaraFnHC9D6kisIYGpgRp/14OEr16aKrjNmoJ2UrhC4rQKFT2TM9bkq3PpZE
qhg8k7KuXHshlpOEqBQiGnej3HrggwYT+kF9Apn3wt7vJ7VALAEkbstGeZXf7eVN9hygnjd0K3Du
+251mrchZzzC6JuCiqMSJFNoSWZDrSiNfN6CAZYeu/JMQWi54SAHk6J/41QMaS1xjV1hGZo10s7v
BCR+9LVbTqQgYJSyL5IuBfMM2Rg9lXnm0P5sqQ==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
pN3SIkH5f7Ii2FXmG/To9zlan1cpojxWqsoMpfD85uHXKtYyWth0/Z4+6LMobg1DePSWvvP+bRBN
2Ci0Vy7enXRjRkbnHd10yv7l1oI6vDLcOCritDua2kVJrRFKuhsSAm7ikjMeGUJaogk+F9KzTsuK
2TnRxVUSjC5yn1tc7C0=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
VgueADE5GRF6Dk93pXYcGLXdvdLhoL+eLXqPO2qK5OId+qrP+FeX/oxx/eJQdF7huOLCH2ax1U2w
FZgrNVPP/InwIMXsy4qKBl0rtYA0GqKNbvX9j5VDedOLoI1eR6FU/n9wJYz5scGklNkbLBuatGjn
hxcxXjN/7x4ZPRsGG6WevD1FQ4bVRNX4gs3uPbf9kdaxw+wO23plarilKOM6tPubeX4eJQOXz6eD
9IjciALEDGmWl28b4Qiy2BoXGrww1QipA+e88W27uJ6ttMwCXTl6H+TNoEGv+eD3mrXGV8POpeJN
9M3Zoc0rPh6jCYfCUIzOPAzL0AXSYNrx1Jz/uw==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
HHyqoKqoGAJ2hFOFZ4fV8t2pXNhJNLFLLdsO95NJyqal4v2Kknqxa22cU3u7sC5QguIn6gcXebN7
NSLnLre0IbCHB6DCc2SmhQOobNANwJAbpW3bo3GzqP6v9Cpwk5dznAId5eEc0CxEjcjODUCsgiNR
TmRuSWNek/dsoa06ZuUizchQqZjhVStHp2ClJZ1CB2+sfsJ92+lxnxo3w08NCZpf9eX8ug/4KO5h
/OIJ1yMGbFGdsS3bA/wUxL83FMr5BEwfsMoljiGPJOvsWiRyUGq0NXGeVkqHjYk/ACOPe8huaK2i
BYCfRzn4nkIA3H2XbLZpBoar6pKp9dwQKewpNg==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2022_10", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
IkiQJQDJySgOyUr1qD7z1oeHG6QTz9wG4z86+do3zQyr6QRAp+qBDEysoVgmgTIVAD4lp6+M7/mx
0D+gjMohg7UXrTUKOqOruYR+BauqWIT6aYuwSeK99u9nmDmWK2l2WFYN2ngqv2WITi/g5pr0WkRE
SA+fNrHVUc3TkCtiAMRd5rhv9tVMdKtrQ9Zpj7Cu/ovqznedH4UiwU7isQnVG+tIY3Txso73tJ15
ZCefp1a8oqHF2MTluuSY4L0V9qKNF0PYqYhxKYJergABd1IVgLpdyS2ATxfALh+f7a5GCOEZHkRg
xqCrsUSZ/QWGM6Af23Q8djEB/KtEK7u2NwPutQ==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
U070vJBBVikuk3DhpB1mFtXnUB6Pi5n7QqyVSunBxnLx0XHMKZ09yYTLj4RDsLEnYP/laNs6QbHF
zuzFbAqCZgl5N0CG7ESAkWqMPyTMOXMFaozm7qY8C7JSBgt9rCJyAMsZ9vhSUpRkbY24Cdb3MRXx
IykKkYOohgqV/WWVHgPyG06T8pY1HRk6nvCvcfe1qmosDKoVTlTDY7u09fB/d/iJw8XMHyqsC6F9
ynG3ohXotyGYBAI5C7rXEb9If+g7tGexGJwCyFY53TF/9kOeEo/fjoaq234llN2qdYkA7GrN2aK2
/RkIauX/YL5Ks1oZdK86s7Kq2fYaAnQk/tCuNA==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
CHuioVo62Cx4KrH7UBC5/dg7xpQfvesb5QUhOJu16Vi/J8YlMpne7TvGQBso/nJXfYjhQ30DzXBN
YIqf4TICCZpMuPAQSyel9SrRImqEgz1S/bzEwox1UryKns0YSS4Rzd2UZVBySQ0P5LI78R3p+C7n
0ZGojasJYqk6qg33kVQOgRlyO91jnPb0jUkPjDwHUJfC0PPsPPAsmw7Td+TlkP3fi301WvGxZ13m
5WlielJ4C8De0+jA8dP/6ZnEjC1yiQWI4/5rpe+o7XKV0QxmojopSfp3hrIx4SpDqdd1qcPmZFM4
MurqtbzX0u5vDHLHUQjIF72gGNkJbzPFiGwTUQzykcTxX+atNxIWxkSeRVrNkgE+QGHj10GybBzl
cy7vBGiHAzr+Jv4VLuGgbTUFQRzNzF90E29J6NR7PQUY5c7rom3p9tgDJyFuXHAYjnPcjc5gRm68
XBTPcuy1p34lODrYrEsA9IT3snTZa6UO6JS+MyqjL4OOZAXIU/uWrqhY

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
egLDlU3phbwpiPm4lVAerJ9+o+HEyx9BHKcv7mIGqHJ6MnsTj7mS3hJ+fgwgAQjsvjhyqIrW2u7E
rCNLCd5/fXCwNXGVr4ZVpUPX5A8GnnxBou6ormgh1zkX7z+vfVjkY+RuZqy3VPvMN+nbuzxAeO9L
1enRHn5OKGgPX/FJNwaw2z2fdL3WZI45oLSshNt8m/jngo7XCF9x701UsK6IB1ffYoZ9NDITDSto
i4vB+N1jgWSArAXiInwJdU0aEJ4+I+DFKBdfOzWoInS8phubZSmXQPPtgVeNPzyBu/HvukfFdJE+
n1MBvFL+07wrta1g1mgT/Vq0ai78+ENFKLhZRA==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
dVDjzam9vKap5jEKgNg3LAcUlEIRokQ+Ly8zxP8z7WdtWgK89lIhfbk3SW7mqJ5pLa0WfxEkVewW
79PCoxKPCZkFPVsr2dWRRZN0uPPM9AVJlKK312GSHIZdSLB+yaXS/+ypO8p3opqa7j+XZqQSuQwC
fxrOEns1RKj9WMsJtbq01Sj+RINPVo686TNe6H/8wkHNIvJqDrRsFZlcpNk1yIhr84teiv7a4+TS
9qivMmM9kyaLZkdzSypwTBdtr/E7/vSv0ffAumnaoDmFe/x2r6TjjyNVfftiwucNidMBWpcD9HEu
lBojbAVOK9VIfP9gQXrmK65CbHW+hbnnXdJkkQ==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
6s55jsOj9m/sYR+LyXVOSAGjLtyYIs0RgA6yCVOYOls8DvUCdDl+GZNguW/o9ELEo3kMlVoFpI3G
6YZLzXC64L8W/xmmssyc2R1uGBTnxqMMHCR+Dd6zqMnppqVU7gWFLnwe2n2jx5O0Z9igUvwMISPA
E3e/u6evXIqP0/1glEUsj02tu0r6Ke1HZtIle4iiPqzTYeOGe4MZLSSPqK9Nja9O6koIkIWbwCZV
kQ7pP6qeFhEUBOP0W69UtEpiypjyCV2E3mU0QCxsJTsypMXApQIuTNY/DmiFAdzBTFNZzd/T1vH+
TcwXkgRT1zNNCwAdyqNgEBf/WUUsnejD0n7r/A==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 4720)
`pragma protect data_block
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
`pragma protect end_protected
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
