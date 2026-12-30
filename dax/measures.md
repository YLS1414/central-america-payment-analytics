# DAX measures — v1.0

Source: Power BI DAX query export (INFO.VIEW.MEASURES), supplied as DAX_Measures_Export.xlsx. The 36 measures below were reconstructed from the spreadsheet rows because the clipboard split multiline formulas. Line breaks were restored; this is documentation, not a byte-for-byte model export. Excel may normalize number-format strings. The PBIX remains the authoritative implementation. All 36 export states were Valid.

The formulas are shown individually for reference, not a single executable DAX query. No model edits were made.

**Model notes:** Transactions and KPITargets are independent import tables. KPIID is a text key (e.g., KPI-03), not an integer. The four configured KPIs use decimal rates and the shared status calculation.

**Scope caution:** Approved Transactions, Declined Transactions, Technical Error Transactions and Approved Amount use direct CALCULATE status filters, which replace an existing filter on Transactions[Status]. Transaction Analysis uses total/attempted measures; do not repurpose these rates on a status-filtered page without checking filter semantics. The POS and contactless measures use KEEPFILTERS for their respective channel/entry-mode predicates.

**Placeholder:** Medida is BLANK() in the export; retained for traceability, not a business KPI. Do not remove it from the PBIX without checking dependencies.

## Transactions (17 measures)

### Approval Rate

Model state: Valid | Hidden: No  
Format string as captured: `0.00\ %;-0.00\ %;0.00\ %`

```dax
Approval Rate =
DIVIDE(
    [Approved Transactions],
    [Total Transactions],
    BLANK()
)
```

### Approved Amount

Model state: Valid | Hidden: No  
Format string as captured: `\$#,0.###############;(\$#,0.###############);\$#,0.###############`

```dax
Approved Amount =
COALESCE(
    CALCULATE(
        SUM(Transactions[Amount]),
        Transactions[Status] = "Approved"
    ),
0
)
```

### Approved Contactless Transactions

Model state: Valid | Hidden: No  
Format string as captured: `0`

```dax
Approved Contactless Transactions =
CALCULATE(
    [Approved POS Transactions],
    KEEPFILTERS(
        Transactions[EntryMode] = "Contactless"
    )
)
```

### Approved Non-Contactless Transactions

Model state: Valid | Hidden: No  
Format string as captured: `0`

```dax
Approved Non-Contactless Transactions =
COALESCE([Approved POS Transactions], 0)
    - COALESCE([Approved Contactless Transactions], 0)
```

### Approved POS Transactions

Model state: Valid | Hidden: No  
Format string as captured: `0`

```dax
Approved POS Transactions =
CALCULATE(
    [Approved Transactions],
    KEEPFILTERS(Transactions[Channel] = "POS")
)
```

### Approved Transactions

Model state: Valid | Hidden: No  
Format string as captured: `0`

```dax
Approved Transactions =
CALCULATE(
    [Total Transactions],
    Transactions[Status] = "Approved"
)
```

### Average Attempted Amount

Model state: Valid | Hidden: No  
Format string as captured: `(not specified in export)`

```dax
Average Attempted Amount =
DIVIDE(
    [Total Attempted Amount],
    [Total Transactions]
)
```

### Average Ticket

Model state: Valid | Hidden: No  
Format string as captured: `\$#,0.00;(\$#,0.00);\$#,0.00`

```dax
Average Ticket =
DIVIDE(
    [Approved Amount],
    [Approved Transactions],
    BLANK()
)
```

### Contactless Adoption Rate

Model state: Valid | Hidden: No  
Format string as captured: `0.00\ %;-0.00\ %;0.00\ %`

```dax
Contactless Adoption Rate =
DIVIDE(
    [Approved Contactless Transactions],
    [Approved POS Transactions],
    BLANK()
)
```

### Decline Rate

Model state: Valid | Hidden: No  
Format string as captured: `0.00\ %;-0.00\ %;0.00\ %`

```dax
Decline Rate =
DIVIDE(
    [Declined Transactions],
    [Total Transactions],
    BLANK()
)
```

### Declined Transactions

Model state: Valid | Hidden: No  
Format string as captured: `0`

```dax
Declined Transactions =
CALCULATE(
    [Total Transactions],
    Transactions[Status] = "Declined"
)
```

### Medida

Model state: Valid | Hidden: No  
Format string as captured: `(not specified in export)`

```dax
Medida =
BLANK()
```

### Technical Error Rate

Model state: Valid | Hidden: No  
Format string as captured: `0.00\ %;-0.00\ %;0.00\ %`

```dax
Technical Error Rate =
DIVIDE(
    [Technical Error Transactions],
    [Total Transactions],
    BLANK()
)
```

### Technical Error Transactions

Model state: Valid | Hidden: No  
Format string as captured: `0`

```dax
Technical Error Transactions =
CALCULATE(
    [Total Transactions],
    Transactions[Status] = "Technical Error"
)
```

### Total Attempted Amount

Model state: Valid | Hidden: No  
Format string as captured: `(not specified in export)`

```dax
Total Attempted Amount =
SUM(Transactions[Amount])
```

### Total Transactions

Model state: Valid | Hidden: No  
Format string as captured: `0`

```dax
Total Transactions =
COALESCE(COUNTROWS(Transactions), 0)
```

### Transaction Status Color

Model state: Valid | Hidden: No  
Format string as captured: `(not specified in export)`

```dax
Transaction Status Color =
SWITCH(
    SELECTEDVALUE(Transactions[Status]),
    "Approved", "#15803D",
    "Declined", "#B45309",
    "Technical Error", "#B91C1C",
    "#64748B"
)
```

## KPITargets (19 measures)

### Approval Rate Color

Model state: Valid | Hidden: No  
Format string as captured: `(not specified in export)`

```dax
Approval Rate Color =
SWITCH(
    [Approval Rate Status],
    "On Target", "#16A34A",
    "Warning", "#D97706",
    "Critical", "#DC2626",
    "Not Available", "#94A3B8",
    "#94A3B8"
)
```

### Approval Rate Reference

Model state: Valid | Hidden: No  
Format string as captured: `(not specified in export)`

```dax
Approval Rate Reference =
[Approval Rate Status] & " | Target: " &
IF(
    ISBLANK([Approval Rate Target]),
    "N/A",
    "≥ " & FORMAT([Approval Rate Target], "0.0%", "en-US")
)
```

### Approval Rate Status

Model state: Valid | Hidden: No  
Format string as captured: `(not specified in export)`

```dax
Approval Rate Status =
CALCULATE(
    [KPI Performance Status],
    KPITargets[KPIID] = "KPI-03"
)
```

### Approval Rate Target

Model state: Valid | Hidden: No  
Format string as captured: `(not specified in export)`

```dax
Approval Rate Target =
CALCULATE(
    SELECTEDVALUE(KPITargets[TargetValue]),
    KPITargets[KPIID] = "KPI-03",
    KPITargets[IsActive] = TRUE()
)
```

### Contactless Adoption Rate Color

Model state: Valid | Hidden: No  
Format string as captured: `(not specified in export)`

```dax
Contactless Adoption Rate Color =
SWITCH(
    [Contactless Adoption Rate Status],
    "On Target", "#16A34A",
    "Warning", "#D97706",
    "Critical", "#DC2626",
    "Not Available", "#94A3B8",
    "#94A3B8"
)
```

### Contactless Adoption Rate Reference

Model state: Valid | Hidden: No  
Format string as captured: `(not specified in export)`

```dax
Contactless Adoption Rate Reference =
[Contactless Adoption Rate Status] & " | Target: " &
IF(
    ISBLANK([Contactless Adoption Rate Target]),
    "N/A",
    "≥ " & FORMAT([Contactless Adoption Rate Target], "0.0%", "en-US")
)
```

### Contactless Adoption Rate Status

Model state: Valid | Hidden: No  
Format string as captured: `(not specified in export)`

```dax
Contactless Adoption Rate Status =
CALCULATE(
    [KPI Performance Status],
    KPITargets[KPIID] = "KPI-07"
)
```

### Contactless Adoption Rate Target

Model state: Valid | Hidden: No  
Format string as captured: `(not specified in export)`

```dax
Contactless Adoption Rate Target =
CALCULATE(
    SELECTEDVALUE(KPITargets[TargetValue]),
    KPITargets[KPIID] = "KPI-07",
    KPITargets[IsActive] = TRUE()
)
```

### Contactless Target Gap

Model state: Valid | Hidden: No  
Format string as captured: `+0.00 "pp";-0.00 "pp";0.00 "pp"`

```dax
Contactless Target Gap =
VAR ActualRate = [Contactless Adoption Rate]
VAR TargetRate = [Contactless Adoption Rate Target]
RETURN
    IF(
        ISBLANK(ActualRate) || ISBLANK(TargetRate),
        BLANK(),
        (ActualRate - TargetRate) * 100
    )
```

### Contactless Target Gap Reference

Model state: Valid | Hidden: No  
Format string as captured: `(not specified in export)`

```dax
Contactless Target Gap Reference =
IF(
    ISBLANK([Contactless Target Gap]),
    "Not Available",
    "Actual vs. Target"
)
```

### Decline Rate Color

Model state: Valid | Hidden: No  
Format string as captured: `(not specified in export)`

```dax
Decline Rate Color =
SWITCH(
    [Decline Rate Status],
    "On Target", "#16A34A",
    "Warning", "#D97706",
    "Critical", "#DC2626",
    "Not Available", "#94A3B8",
    "#94A3B8"
)
```

### Decline Rate Reference

Model state: Valid | Hidden: No  
Format string as captured: `(not specified in export)`

```dax
Decline Rate Reference =
[Decline Rate Status] & " | Target: " &
IF(
    ISBLANK([Decline Rate Target]),
    "N/A",
    "≤ " & FORMAT([Decline Rate Target], "0.0%", "en-US")
)
```

### Decline Rate Status

Model state: Valid | Hidden: No  
Format string as captured: `(not specified in export)`

```dax
Decline Rate Status =
CALCULATE(
    [KPI Performance Status],
    KPITargets[KPIID] = "KPI-04"
)
```

### Decline Rate Target

Model state: Valid | Hidden: No  
Format string as captured: `(not specified in export)`

```dax
Decline Rate Target =
CALCULATE(
    SELECTEDVALUE(KPITargets[TargetValue]),
    KPITargets[KPIID] = "KPI-04",
    KPITargets[IsActive] = TRUE()
)
```

### KPI Performance Status

Model state: Valid | Hidden: No  
Format string as captured: `(not specified in export)`

```dax
KPI Performance Status =
VAR KPIKey = SELECTEDVALUE(KPITargets[KPIID])
VAR ActualValue =
    SWITCH(
        KPIKey,
        "KPI-03", [Approval Rate],
        "KPI-04", [Decline Rate],
        "KPI-05", [Technical Error Rate],
        "KPI-07", [Contactless Adoption Rate],
        BLANK()
    )
VAR TargetValue = SELECTEDVALUE(KPITargets[TargetValue])
VAR WarningLimit = SELECTEDVALUE(KPITargets[WarningThreshold])
VAR KPIDirection = SELECTEDVALUE(KPITargets[Direction])
VAR ActiveKPI = SELECTEDVALUE(KPITargets[IsActive], FALSE())

RETURN
    SWITCH(
        TRUE(),
        ISBLANK(ActualValue) ||
        ISBLANK(TargetValue) ||
        ISBLANK(WarningLimit) ||
        NOT(ActiveKPI), "Not Available",

        KPIDirection = "Higher" &&
        ActualValue >= TargetValue, "On Target",

        KPIDirection = "Higher" &&
        ActualValue >= WarningLimit, "Warning",

        KPIDirection = "Lower" &&
        ActualValue <= TargetValue, "On Target",

        KPIDirection = "Lower" &&
        ActualValue <= WarningLimit, "Warning",

        "Critical"
    )
```

### Technical Error Rate Color

Model state: Valid | Hidden: No  
Format string as captured: `(not specified in export)`

```dax
Technical Error Rate Color =
SWITCH(
    [Technical Error Rate Status],
    "On Target", "#16A34A",
    "Warning", "#D97706",
    "Critical", "#DC2626",
    "Not Available", "#94A3B8",
    "#94A3B8"
)
```

### Technical Error Rate Reference

Model state: Valid | Hidden: No  
Format string as captured: `(not specified in export)`

```dax
Technical Error Rate Reference =
[Technical Error Rate Status] & " | Target: " &
IF(
    ISBLANK([Technical Error Rate Target]),
    "N/A",
    "≤ " & FORMAT([Technical Error Rate Target], "0.0%", "en-US")
)
```

### Technical Error Rate Status

Model state: Valid | Hidden: No  
Format string as captured: `(not specified in export)`

```dax
Technical Error Rate Status =
CALCULATE(
    [KPI Performance Status],
    KPITargets[KPIID] = "KPI-05"
)
```

### Technical Error Rate Target

Model state: Valid | Hidden: No  
Format string as captured: `(not specified in export)`

```dax
Technical Error Rate Target =
CALCULATE(
    SELECTEDVALUE(KPITargets[TargetValue]),
    KPITargets[KPIID] = "KPI-05",
    KPITargets[IsActive] = TRUE()
)
```

## Calculated column: Month Start

This is a calculated column, not part of the measure export. Formula confirmed from the user-supplied model screenshot.

```dax
Month Start =
DATE(
    YEAR(Transactions[TransactionDate]),
    MONTH(Transactions[TransactionDate]),
    1
)
```
