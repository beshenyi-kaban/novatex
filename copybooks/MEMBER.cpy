      *>****************************************************************
      *> MEMBER.cpy   Clearing member master + collateral aggregates.
      *>****************************************************************
       01  MEMBER-REC.
           05  MB-CM-ID                PIC X(11).
           05  MB-LEI                  PIC X(20).
           05  MB-NAME                 PIC X(60).
           05  MB-STATUS               PIC X(2).
               88  MB-ACTIVE           VALUE 'AC'.
               88  MB-WATCH            VALUE 'WL'.
               88  MB-DEFAULT          VALUE 'DF'.
               88  MB-SUSPEND          VALUE 'SU'.
           05  MB-TIER                 PIC X(1).
               88  MB-TIER-GCM         VALUE 'G'.
               88  MB-TIER-IDM         VALUE 'I'.
           05  MB-HOME-CCY             PIC X(3).
           05  MB-RATING               PIC X(4).
           05  MB-CSA-THRESHOLD        PIC S9(13)V9(2) COMP-3.
           05  MB-CSA-MTA              PIC S9(11)V9(2) COMP-3.

           05  MB-COLLATERAL.
              10  MB-CASH-USD          PIC S9(15)V9(2) COMP-3.
              10  MB-CASH-EUR          PIC S9(15)V9(2) COMP-3.
              10  MB-CASH-GBP          PIC S9(15)V9(2) COMP-3.
              10  MB-CASH-JPY          PIC S9(15)V9(2) COMP-3.
              10  MB-SECS-MV           PIC S9(15)V9(2) COMP-3.
              10  MB-SECS-HAIRCUT      PIC S9(15)V9(2) COMP-3.

           05  MB-MARGIN.
              10  MB-IM-REQ            PIC S9(15)V9(2) COMP-3.
              10  MB-IM-POSTED         PIC S9(15)V9(2) COMP-3.
              10  MB-VM-OPEN           PIC S9(15)V9(2) COMP-3.
              10  MB-DF-CONTRIB        PIC S9(13)V9(2) COMP-3.
              10  MB-DF-REQ            PIC S9(13)V9(2) COMP-3.

           05  MB-RISK.
              10  MB-PORT-PV           PIC S9(15)V9(2) COMP-3.
              10  MB-PORT-DV01         PIC S9(13)V9(4) COMP-3.
              10  MB-WORST-LOSS        PIC S9(15)V9(2) COMP-3.
              10  MB-LIMIT-UTIL        PIC S9(3)V9(4) COMP-3.

           05  MB-AUDIT.
              10  MB-LAST-CALL-TS      PIC 9(14).
              10  MB-LAST-CALL-AMT     PIC S9(13)V9(2) COMP-3.
              10  MB-LAST-DEFAULT-TS   PIC 9(14).
           05  FILLER                  PIC X(48).
