      *>****************************************************************
      *> TRADE.cpy   Cleared OTC IRS trade record (post-novation).
      *>             Fixed length 512 bytes; binary numerics where noted.
      *>****************************************************************
       01  TRADE-REC.
           05  TR-HEADER.
              10  TR-TRADE-ID         PIC X(20).
              10  TR-USI              PIC X(52).
              10  TR-UTI              PIC X(52).
              10  TR-PARENT-ID        PIC X(20).
              10  TR-VERSION          PIC 9(4) COMP.
           05  TR-LIFECYCLE.
              10  TR-EVENT-TYPE       PIC X(4).
                  88  TR-NEW          VALUE 'NEW '.
                  88  TR-AMEND        VALUE 'AMND'.
                  88  TR-TERM         VALUE 'TERM'.
                  88  TR-NOVA         VALUE 'NOVA'.
                  88  TR-COMP         VALUE 'COMP'.
              10  TR-STATUS           PIC X(2).
              10  TR-TRADE-DATE       PIC 9(8).
              10  TR-EFFECTIVE        PIC 9(8).
              10  TR-MATURITY         PIC 9(8).
              10  TR-CLEARED-TS       PIC 9(14).

           05  TR-PARTIES.
              10  TR-CCP-ID           PIC X(11).
              10  TR-CM-A             PIC X(11).
              10  TR-CM-B             PIC X(11).
              10  TR-PORTFOLIO-A      PIC X(16).
              10  TR-PORTFOLIO-B      PIC X(16).

           05  TR-ECON.
              10  TR-CCY              PIC X(3).
              10  TR-NOTIONAL         PIC S9(15)V9(2) COMP-3.
              10  TR-PAY-RECV         PIC X(1).
                  88  TR-PAY-FIXED    VALUE 'P'.
                  88  TR-RECV-FIXED   VALUE 'R'.
              10  TR-FIXED-RATE       PIC S9(3)V9(7) COMP-3.
              10  TR-FLOAT-INDEX      PIC X(12).
              10  TR-FLOAT-SPREAD     PIC S9(3)V9(7) COMP-3.
              10  TR-FIX-FREQ         PIC X(2).
              10  TR-FLT-FREQ         PIC X(2).
              10  TR-FIX-DCC          PIC X(8).
              10  TR-FLT-DCC          PIC X(8).
              10  TR-BUS-CAL          PIC X(8).
              10  TR-ROLL-CONV        PIC X(4).

           05  TR-RISK.
              10  TR-DV01             PIC S9(11)V9(4) COMP-3.
              10  TR-PV               PIC S9(15)V9(2) COMP-3.
              10  TR-PV-PREV          PIC S9(15)V9(2) COMP-3.
              10  TR-VM-DAILY         PIC S9(15)V9(2) COMP-3.
              10  TR-PAI-ACCR         PIC S9(13)V9(4) COMP-3.

           05  TR-AUDIT.
              10  TR-CREATED-BY       PIC X(8).
              10  TR-CREATED-TS       PIC 9(14).
              10  TR-LAST-UPD-TS      PIC 9(14).
              10  TR-CHKSUM           PIC 9(8) COMP.
           05  FILLER                 PIC X(32).
