/PROG  HELLO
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
      10:  ! Stroke 1: pen up ;
      11:  L P[4] 100mm/sec FINE ;
      12:  ! Stroke 2: move above start ;
      13:  L P[5] 100mm/sec CNT10 ;
      14:  ! Stroke 2: pen down ;
      15:  L P[6] 20mm/sec FINE ;
      16:  ! Stroke 2: vertex 2 ;
      17:  L P[7] 20mm/sec CNT10 ;
      18:  ! Stroke 2: pen up ;
      19:  L P[8] 100mm/sec FINE ;
      20:  ! Stroke 3: move above start ;
      21:  L P[9] 100mm/sec CNT10 ;
      22:  ! Stroke 3: pen down ;
      23:  L P[10] 20mm/sec FINE ;
      24:  ! Stroke 3: vertex 2 ;
      25:  L P[11] 20mm/sec CNT10 ;
      26:  ! Stroke 3: pen up ;
      27:  L P[12] 100mm/sec FINE ;
      28:  ! Stroke 4: move above start ;
      29:  L P[13] 100mm/sec CNT10 ;
      30:  ! Stroke 4: pen down ;
      31:  L P[14] 20mm/sec FINE ;
      32:  ! Stroke 4: vertex 2 ;
      33:  L P[15] 20mm/sec CNT10 ;
      34:  ! Stroke 4: vertex 3 ;
      35:  L P[16] 20mm/sec CNT10 ;
      36:  ! Stroke 4: vertex 4 ;
      37:  L P[17] 20mm/sec CNT10 ;
      38:  ! Stroke 4: pen up ;
      39:  L P[18] 100mm/sec FINE ;
      40:  ! Stroke 5: move above start ;
      41:  L P[19] 100mm/sec CNT10 ;
      42:  ! Stroke 5: pen down ;
      43:  L P[20] 20mm/sec FINE ;
      44:  ! Stroke 5: vertex 2 ;
      45:  L P[21] 20mm/sec CNT10 ;
      46:  ! Stroke 5: pen up ;
      47:  L P[22] 100mm/sec FINE ;
      48:  ! Stroke 6: move above start ;
      49:  L P[23] 100mm/sec CNT10 ;
      50:  ! Stroke 6: pen down ;
      51:  L P[24] 20mm/sec FINE ;
      52:  ! Stroke 6: vertex 2 ;
      53:  L P[25] 20mm/sec CNT10 ;
      54:  ! Stroke 6: vertex 3 ;
      55:  L P[26] 20mm/sec CNT10 ;
      56:  ! Stroke 6: pen up ;
      57:  L P[27] 100mm/sec FINE ;
      58:  ! Stroke 7: move above start ;
      59:  L P[28] 100mm/sec CNT10 ;
      60:  ! Stroke 7: pen down ;
      61:  L P[29] 20mm/sec FINE ;
      62:  ! Stroke 7: vertex 2 ;
      63:  L P[30] 20mm/sec CNT10 ;
      64:  ! Stroke 7: vertex 3 ;
      65:  L P[31] 20mm/sec CNT10 ;
      66:  ! Stroke 7: pen up ;
      67:  L P[32] 100mm/sec FINE ;
      68:  ! Stroke 8: move above start ;
      69:  L P[33] 100mm/sec CNT10 ;
      70:  ! Stroke 8: pen down ;
      71:  L P[34] 20mm/sec FINE ;
      72:  ! Stroke 8: vertex 2 ;
      73:  L P[35] 20mm/sec CNT10 ;
      74:  ! Stroke 8: vertex 3 ;
      75:  L P[36] 20mm/sec CNT10 ;
      76:  ! Stroke 8: vertex 4 ;
      77:  L P[37] 20mm/sec CNT10 ;
      78:  ! Stroke 8: vertex 5 ;
      79:  L P[38] 20mm/sec CNT10 ;
      80:  ! Stroke 8: vertex 6 ;
      81:  L P[39] 20mm/sec CNT10 ;
      82:  ! Stroke 8: vertex 7 ;
      83:  L P[40] 20mm/sec CNT10 ;
      84:  ! Stroke 8: vertex 8 ;
      85:  L P[41] 20mm/sec CNT10 ;
      86:  ! Stroke 8: vertex 9 ;
      87:  L P[42] 20mm/sec CNT10 ;
      88:  ! Stroke 8: pen up ;
      89:  L P[43] 100mm/sec FINE ;
/POS
P[1]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   250.000 mm, Y =   150.000 mm, Z =    85.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[2]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   250.000 mm, Y =   150.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[3]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   250.000 mm, Y =   138.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[4]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   250.000 mm, Y =   138.000 mm, Z =    85.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[5]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   260.560 mm, Y =   150.000 mm, Z =    85.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[6]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   260.560 mm, Y =   150.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[7]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   260.560 mm, Y =   138.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[8]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   260.560 mm, Y =   138.000 mm, Z =    85.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[9]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   250.000 mm, Y =   144.000 mm, Z =    85.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[10]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   250.000 mm, Y =   144.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[11]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   260.560 mm, Y =   144.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[12]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   260.560 mm, Y =   144.000 mm, Z =    85.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[13]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   275.920 mm, Y =   150.000 mm, Z =    85.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[14]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   275.920 mm, Y =   150.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[15]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   266.560 mm, Y =   150.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[16]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   266.560 mm, Y =   138.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[17]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   275.920 mm, Y =   138.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[18]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   275.920 mm, Y =   138.000 mm, Z =    85.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[19]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   266.560 mm, Y =   144.000 mm, Z =    85.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[20]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   266.560 mm, Y =   144.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[21]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   274.000 mm, Y =   144.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[22]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   274.000 mm, Y =   144.000 mm, Z =    85.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[23]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   282.400 mm, Y =   150.000 mm, Z =    85.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[24]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   282.400 mm, Y =   150.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[25]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   282.400 mm, Y =   138.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[26]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   291.520 mm, Y =   138.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[27]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   291.520 mm, Y =   138.000 mm, Z =    85.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[28]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   297.760 mm, Y =   150.000 mm, Z =    85.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[29]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   297.760 mm, Y =   150.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[30]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   297.760 mm, Y =   138.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[31]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   306.880 mm, Y =   138.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[32]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   306.880 mm, Y =   138.000 mm, Z =    85.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[33]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   316.000 mm, Y =   150.000 mm, Z =    85.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[34]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   316.000 mm, Y =   150.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[35]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   321.520 mm, Y =   150.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[36]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   324.400 mm, Y =   147.120 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[37]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   324.400 mm, Y =   140.880 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[38]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   321.520 mm, Y =   138.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[39]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   316.000 mm, Y =   138.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[40]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   313.120 mm, Y =   140.880 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[41]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   313.120 mm, Y =   147.120 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[42]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   316.000 mm, Y =   150.000 mm, Z =    75.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
P[43]{
   GP1:
    UF : 1, UT : 1,        CONFIG : 'N U T, 0, 0, 0',
    X =   316.000 mm, Y =   150.000 mm, Z =    85.000 mm,
    W =   180.000 deg, P =     0.000 deg, R =     0.000 deg
};
/END
