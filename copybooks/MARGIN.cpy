      *>****************************************************************
      *> MARGIN.cpy   Margin calc / call working areas.
      *>****************************************************************
       01  IM-WORK.
           05  IMW-CM-ID                PIC X(11).
           05  IMW-AS-OF                PIC 9(8).
           05  IMW-CCY                  PIC X(3).
           05  IMW-LOOKBACK-DAYS        PIC 9(4) COMP VALUE 1260.
           05  IMW-MPOR-DAYS            PIC 9(2) COMP VALUE 5.
           05  IMW-CONFIDENCE           PIC S9(1)V9(4) COMP-3 VALUE +0.9970.
           05  IMW-PNL-COUNT            PIC 9(5) COMP.
           05  IMW-PNL-VECTOR OCCURS 1500 TIMES.
              10  IMW-PNL-DATE          PIC 9(8).
              10  IMW-PNL-VAL           PIC S9(15)V9(4) COMP-3.
           05  IMW-VAR                  PIC S9(15)V9(2) COMP-3.
           05  IMW-ES                   PIC S9(15)V9(2) COMP-3.
           05  IMW-STRESS-VAR           PIC S9(15)V9(2) COMP-3.
           05  IMW-IM-BASE              PIC S9(15)V9(2) COMP-3.
           05  IMW-IM-ADDON             PIC S9(15)V9(2) COMP-3.
           05  IMW-IM-FINAL             PIC S9(15)V9(2) COMP-3.

       01  VM-WORK.
           05  VMW-CM-ID                PIC X(11).
           05  VMW-CCY                  PIC X(3).
           05  VMW-PV-TODAY             PIC S9(15)V9(2) COMP-3.
           05  VMW-PV-PREV              PIC S9(15)V9(2) COMP-3.
           05  VMW-VM-DELTA             PIC S9(15)V9(2) COMP-3.
           05  VMW-PAI-RATE             PIC S9(3)V9(7) COMP-3.
           05  VMW-PAI-ACCR             PIC S9(13)V9(4) COMP-3.
           05  VMW-CASH-BAL             PIC S9(15)V9(2) COMP-3.

       01  MARG-CALL-REC.
           05  MC-CM-ID                 PIC X(11).
           05  MC-CALL-DATE             PIC 9(8).
           05  MC-CALL-TS               PIC 9(14).
           05  MC-CCY                   PIC X(3).
           05  MC-IM-DELTA              PIC S9(13)V9(2) COMP-3.
           05  MC-VM-DELTA              PIC S9(13)V9(2) COMP-3.
           05  MC-DF-DELTA              PIC S9(13)V9(2) COMP-3.
           05  MC-TOTAL                 PIC S9(13)V9(2) COMP-3.
           05  MC-DIRECTION             PIC X(1).
               88  MC-PAY-CCP           VALUE 'P'.
               88  MC-RECV-CCP          VALUE 'R'.
           05  MC-DEADLINE-TS           PIC 9(14).
           05  MC-MT202-REF             PIC X(16).
           05  MC-STATUS                PIC X(2).
