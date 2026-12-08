/PROG  FURKAN
/ATTR
OWNER       = MNEDITOR;
COMMENT     = "Auto Generated";
PROG_SIZE   = 0;
CREATE      = DATE 26-01-01  TIME 00:00:00;
MODIFIED    = DATE 26-01-01  TIME 00:00:00;
FILE_NAME   = ;
VERSION     = 0;
LINE_COUNT  = 0;
MEMORY_SIZE = 0;
PROTECT     = READ_WRITE;
TCD:  STACK_SIZE    = 0,
      TASK_PRIORITY = 50,
      TIME_SLICE    = 0,
      BUSY_LAMP_OFF = 0,
      ABORT_REQUEST = 0,
      PAUSE_REQUEST = 0;
DEFAULT_GROUP = 1,*,*,*,*;
CONTROL_CODE  = 00000000 00000000;
/APPL
/MN
      1:  ! AUTOMATIC TEXT ;
      2:  UFRAME_NUM=1 ;
      3:  UTOOL_NUM=1 ;
      4:  ! Stroke 1: move above start ;
      5:  L P[1] 100mm/sec CNT10 ;
      6:  ! Stroke 1: pen down ;
      7:  L P[2] 20mm/sec FINE ;
      8:  ! Stroke 1: vertex 2 ;
      9:  L P[3] 20mm/sec CNT10 ;
      10:  ! Stroke 1: vertex 3 ;
      11:  L P[4] 20mm/sec CNT10 ;
      12:  ! Stroke 1: pen up ;
      13:  L P[5] 100mm/sec FINE ;
      14:  ! Stroke 2: move above start ;
      15:  L P[6] 100mm/sec CNT10 ;
      16:  ! Stroke 2: pen down ;
      17:  L P[7] 20mm/sec FINE ;
      18:  ! Stroke 2: vertex 2 ;
      19:  L P[8] 20mm/sec CNT10 ;
      20:  ! Stroke 2: pen up ;
      21:  L P[9] 100mm/sec FINE ;
      22:  ! Stroke 3: move above start ;
      23:  L P[10] 100mm/sec CNT10 ;
      24:  ! Stroke 3: pen down ;
      25:  L P[11] 20mm/sec FINE ;
      26:  ! Stroke 3: vertex 2 ;
      27:  L P[12] 20mm/sec CNT10 ;
      28:  ! Stroke 3: vertex 3 ;
      29:  L P[13] 20mm/sec CNT10 ;
      30:  ! Stroke 3: vertex 4 ;
      31:  L P[14] 20mm/sec CNT10 ;
      32:  ! Stroke 3: vertex 5 ;
      33:  L P[15] 20mm/sec CNT10 ;
      34:  ! Stroke 3: vertex 6 ;
      35:  L P[16] 20mm/sec CNT10 ;
      36:  ! Stroke 3: pen up ;
      37:  L P[17] 100mm/sec FINE ;
      38:  ! Stroke 4: move above start ;
      39:  L P[18] 100mm/sec CNT10 ;
      40:  ! Stroke 4: pen down ;
      41:  L P[19] 20mm/sec FINE ;
      42:  ! Stroke 4: vertex 2 ;
      43:  L P[20] 20mm/sec CNT10 ;
      44:  ! Stroke 4: vertex 3 ;
      45:  L P[21] 20mm/sec CNT10 ;
      46:  ! Stroke 4: vertex 4 ;
      47:  L P[22] 20mm/sec CNT10 ;
      48:  ! Stroke 4: vertex 5 ;
      49:  L P[23] 20mm/sec CNT10 ;
      50:  ! Stroke 4: vertex 6 ;
      51:  L P[24] 20mm/sec CNT10 ;
      52:  ! Stroke 4: vertex 7 ;
      53:  L P[25] 20mm/sec CNT10 ;
      54:  ! Stroke 4: pen up ;
      55:  L P[26] 100mm/sec FINE ;
      56:  ! Stroke 5: move above start ;
      57:  L P[27] 100mm/sec CNT10 ;
      58:  ! Stroke 5: pen down ;
      59:  L P[28] 20mm/sec FINE ;
      60:  ! Stroke 5: vertex 2 ;
      61:  L P[29] 20mm/sec CNT10 ;
      62:  ! Stroke 5: pen up ;
      63:  L P[30] 100mm/sec FINE ;
      64:  ! Stroke 6: move above start ;
      65:  L P[31] 100mm/sec CNT10 ;
      66:  ! Stroke 6: pen down ;
      67:  L P[32] 20mm/sec FINE ;
      68:  ! Stroke 6: vertex 2 ;
      69:  L P[33] 20mm/sec CNT10 ;
      70:  ! Stroke 6: pen up ;
      71:  L P[34] 100mm/sec FINE ;
      72:  ! Stroke 7: move above start ;
      73:  L P[35] 100mm/sec CNT10 ;
      74:  ! Stroke 7: pen down ;
      75:  L P[36] 20mm/sec FINE ;
      76:  ! Stroke 7: vertex 2 ;
      77:  L P[37] 20mm/sec CNT10 ;
      78:  ! Stroke 7: vertex 3 ;
      79:  L P[38] 20mm/sec CNT10 ;
      80:  ! Stroke 7: pen up ;
      81:  L P[39] 100mm/sec FINE ;
      82:  ! Stroke 8: move above start ;
      83:  L P[40] 100mm/sec CNT10 ;
      84:  ! Stroke 8: pen down ;
      85:  L P[41] 20mm/sec FINE ;
      86:  ! Stroke 8: vertex 2 ;
      87:  L P[42] 20mm/sec CNT10 ;
      88:  ! Stroke 8: vertex 3 ;
      89:  L P[43] 20mm/sec CNT10 ;
      90:  ! Stroke 8: pen up ;
      91:  L P[44] 100mm/sec FINE ;
      92:  ! Stroke 9: move above start ;
      93:  L P[45] 100mm/sec CNT10 ;
      94:  ! Stroke 9: pen down ;
      95:  L P[46] 20mm/sec FINE ;
      96:  ! Stroke 9: vertex 2 ;
      97:  L P[47] 20mm/sec CNT10 ;
      98:  ! Stroke 9: pen up ;
      99:  L P[48] 100mm/sec FINE ;
      100:  ! Stroke 10: move above start ;
      101:  L P[49] 100mm/sec CNT10 ;
      102:  ! Stroke 10: pen down ;
      103:  L P[50] 20mm/sec FINE ;
      104:  ! Stroke 10: vertex 2 ;
      105:  L P[51] 20mm/sec CNT10 ;
      106:  ! Stroke 10: vertex 3 ;
      107:  L P[52] 20mm/sec CNT10 ;
      108:  ! Stroke 10: vertex 4 ;
      109:  L P[53] 20mm/sec CNT10 ;
      110:  ! Stroke 10: pen up ;
      111:  L P[54] 100mm/sec FINE ;
/POS
P[1]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   250.000 mm, Y =   138.000 mm, Z =    85.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[2]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   250.000 mm, Y =   138.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[3]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   250.000 mm, Y =   150.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[4]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   259.360 mm, Y =   150.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[5]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   259.360 mm, Y =   150.000 mm, Z =    85.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[6]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   250.000 mm, Y =   144.000 mm, Z =    85.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[7]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   250.000 mm, Y =   144.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[8]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   257.440 mm, Y =   144.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[9]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   257.440 mm, Y =   144.000 mm, Z =    85.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[10]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   265.600 mm, Y =   150.000 mm, Z =    85.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[11]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   265.600 mm, Y =   150.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[12]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   265.600 mm, Y =   141.360 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[13]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   267.760 mm, Y =   138.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[14]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   274.240 mm, Y =   138.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[15]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   276.400 mm, Y =   141.360 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[16]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   276.400 mm, Y =   150.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[17]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   276.400 mm, Y =   150.000 mm, Z =    85.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[18]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   282.400 mm, Y =   138.000 mm, Z =    85.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[19]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   282.400 mm, Y =   138.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[20]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   282.400 mm, Y =   150.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[21]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   288.640 mm, Y =   150.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[22]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   292.000 mm, Y =   147.840 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[23]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   292.000 mm, Y =   145.200 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[24]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   288.640 mm, Y =   143.520 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[25]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   282.400 mm, Y =   143.520 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[26]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   282.400 mm, Y =   143.520 mm, Z =    85.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[27]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   288.160 mm, Y =   143.520 mm, Z =    85.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[28]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   288.160 mm, Y =   143.520 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[29]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   292.960 mm, Y =   138.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[30]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   292.960 mm, Y =   138.000 mm, Z =    85.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[31]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   298.960 mm, Y =   150.000 mm, Z =    85.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[32]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   298.960 mm, Y =   150.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[33]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   298.960 mm, Y =   138.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[34]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   298.960 mm, Y =   138.000 mm, Z =    85.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[35]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   309.040 mm, Y =   150.000 mm, Z =    85.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[36]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   309.040 mm, Y =   150.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[37]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   298.960 mm, Y =   143.280 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[38]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   309.520 mm, Y =   138.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[39]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   309.520 mm, Y =   138.000 mm, Z =    85.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[40]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   315.520 mm, Y =   138.000 mm, Z =    85.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[41]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   315.520 mm, Y =   138.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[42]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   320.920 mm, Y =   150.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[43]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   326.320 mm, Y =   138.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[44]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   326.320 mm, Y =   138.000 mm, Z =    85.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[45]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   317.920 mm, Y =   143.040 mm, Z =    85.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[46]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   317.920 mm, Y =   143.040 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[47]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   323.920 mm, Y =   143.040 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[48]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   323.920 mm, Y =   143.040 mm, Z =    85.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[49]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   332.320 mm, Y =   138.000 mm, Z =    85.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[50]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   332.320 mm, Y =   138.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[51]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   332.320 mm, Y =   150.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[52]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   343.600 mm, Y =   138.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[53]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   343.600 mm, Y =   150.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[54]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   343.600 mm, Y =   150.000 mm, Z =    85.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
/END
