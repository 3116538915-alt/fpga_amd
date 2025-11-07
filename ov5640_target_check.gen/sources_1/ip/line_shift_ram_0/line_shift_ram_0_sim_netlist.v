// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.2.2 (win64) Build 4126759 Thu Feb  8 23:53:51 MST 2024
// Date        : Sat Oct 11 18:55:00 2025
// Host        : wow- running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               d:/xwechat_files/wxid_58jwl1ijem5t22_2917/msg/file/2025-10/100T_HDMI/100T_HDMI/ov5640_target_check/ov5640_target_check.gen/sources_1/ip/line_shift_ram_0/line_shift_ram_0_sim_netlist.v
// Design      : line_shift_ram_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a100tfgg484-2
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "line_shift_ram_0,c_shift_ram_v12_0_16,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "c_shift_ram_v12_0_16,Vivado 2023.2.2" *) 
(* NotValidForBitStream *)
module line_shift_ram_0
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
  line_shift_ram_0_c_shift_ram_v12_0_16 U0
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
IJAofUdKlnxEbkprDehPKGA/YuV15Aq146VmPW00nx0MLQsRigqAo8G2OhNwocXo1KLIUlaEvMub
ofuoqq8SYfbn5pC1hlzpyh39QAQHK3sl0p7k7effOlhqxZY2HvDcw8s25MnD/UnVBAQekSwG8i2D
q59nV6+a4OgPjOSzGjRj73IwoFs5a5685y5LGv238Ah9BUnwJcq5xv6GC02DtTq0/8rI+m2L9smj
Eik8/VohAmDGxK1vHgqwFgqgsHzreZCpn1ZNI8ymx9ad1SOe4HbJfMyjq6jmkiyWykXQWcpwozwk
TfMb396qE3ULGvbakTHYanPoLwHbHOTbzp1VJg==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
yJy51vno1pZkDCBs6TAK1Sho1v5tWJalMD65/Y3kAElSsjQNPoWIH/lh5oQPD/73RP6LPcx45vaU
sLwmrnhspUUN0PALfXAtKP+Xd/e/7k91EpWLCNJRMQ2xRjb2VP8r5M/v3G/E1+jnnH0+bSFNhzkR
+TRiYBiv4b1d81xaJ3kCij5VL/IeAlbAOxDKxiMuG5NLDmlgalBT7jZ+kUVUl7+D8JyxltSByeaT
V2INYSn2JaINkaptUL0cXOVb59ERQ9fZRj+rHLzC38M8CTK7osWEJNtt5waca4I5wRSLygiWJARp
5oiRpWWHj28sieEinBKLjWXv426jFTmmDsrIPg==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 4736)
`pragma protect data_block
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
s8FvSjQ=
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
