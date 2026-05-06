      *>****************************************************************
      *> CURVE.cpy   OIS / projection curve nodes (per CCY).
      *>****************************************************************
       01  CURVE-REC.
           05  CV-CCY                  PIC X(3).
           05  CV-CURVE-TYPE           PIC X(4).
               88  CV-OIS              VALUE 'OIS '.
               88  CV-PROJ-3M          VALUE 'P3M '.
               88  CV-PROJ-6M          VALUE 'P6M '.
               88  CV-PROJ-1M          VALUE 'P1M '.
           05  CV-AS-OF                PIC 9(8).
           05  CV-NODE-COUNT           PIC 9(4) COMP.
           05  CV-NODES OCCURS 200 TIMES.
              10  CV-TENOR-DAYS        PIC 9(5) COMP.
              10  CV-DF                PIC S9(1)V9(11) COMP-3.
              10  CV-ZERO-RATE         PIC S9(3)V9(9) COMP-3.

       01  PAI-RATES.
           05  PAI-CCY                 PIC X(3).
           05  PAI-DATE                PIC 9(8).
           05  PAI-RATE                PIC S9(3)V9(7) COMP-3.
