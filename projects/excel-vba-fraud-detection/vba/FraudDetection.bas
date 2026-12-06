Attribute VB_Name = "FraudDetection"
Option Explicit

' Portfolio demonstration only.
' Expected Transactions columns:
' A Transaction_ID, B Transaction_Date, C Amount, D Country,
' E Device_Changed, F Transactions_Last_Hour, G Account_Age_Days,
' H Failed_Attempts, I Known_Fraud_Label
'
' Macro writes:
' J Risk_Score, K Risk_Band, L Review_Alert
' Known_Fraud_Label is never used in the scoring calculation.

Public Sub RunFraudReview()
    Dim ws As Worksheet
    Dim lastRow As Long
    Dim r As Long
    Dim score As Long
    Dim amountThreshold As Double
    Dim highAlerts As Long
    Dim mediumAlerts As Long
    Dim lowAlerts As Long
    Dim highAmount As Double

    On Error GoTo CleanFail
    Set ws = ThisWorkbook.Worksheets("Transactions")

    lastRow = ws.Cells(ws.Rows.Count, "A").End(xlUp).Row
    If lastRow < 2 Then
        MsgBox "No transaction records found on the Transactions sheet.", vbExclamation
        Exit Sub
    End If

    amountThreshold = 1000

    ws.Range("J1").Value = "Risk_Score"
    ws.Range("K1").Value = "Risk_Band"
    ws.Range("L1").Value = "Review_Alert"

    highAlerts = 0
    mediumAlerts = 0
    lowAlerts = 0
    highAmount = 0

    For r = 2 To lastRow
        score = 0

        If IsNumeric(ws.Cells(r, "C").Value) Then
            If CDbl(ws.Cells(r, "C").Value) >= amountThreshold Then score = score + 25
        End If

        If IsNumeric(ws.Cells(r, "F").Value) Then
            If CLng(ws.Cells(r, "F").Value) >= 5 Then score = score + 20
        End If

        If UCase$(Trim$(CStr(ws.Cells(r, "E").Value))) = "YES" Then
            score = score + 20
        End If

        If IsNumeric(ws.Cells(r, "G").Value) Then
            If CLng(ws.Cells(r, "G").Value) < 30 Then score = score + 15
        End If

        If IsNumeric(ws.Cells(r, "H").Value) Then
            If CLng(ws.Cells(r, "H").Value) >= 3 Then score = score + 20
        End If

        ws.Cells(r, "J").Value = score

        Select Case score
            Case Is >= 60
                ws.Cells(r, "K").Value = "High"
                ws.Cells(r, "L").Value = "Review"
                highAlerts = highAlerts + 1
                If IsNumeric(ws.Cells(r, "C").Value) Then
                    highAmount = highAmount + CDbl(ws.Cells(r, "C").Value)
                End If
            Case Is >= 30
                ws.Cells(r, "K").Value = "Medium"
                ws.Cells(r, "L").Value = "Monitor"
                mediumAlerts = mediumAlerts + 1
            Case Else
                ws.Cells(r, "K").Value = "Low"
                ws.Cells(r, "L").Value = "No alert"
                lowAlerts = lowAlerts + 1
        End Select
    Next r

    BuildFraudSummary highAlerts, mediumAlerts, lowAlerts, highAmount, lastRow - 1
    ws.Columns("A:L").AutoFit
    MsgBox "Fraud review completed. High-risk records have been flagged for manual review.", vbInformation
    Exit Sub

CleanFail:
    MsgBox "The review could not be completed: " & Err.Description, vbCritical
End Sub

Private Sub BuildFraudSummary(ByVal highCount As Long, _
                              ByVal mediumCount As Long, _
                              ByVal lowCount As Long, _
                              ByVal highValue As Double, _
                              ByVal totalCount As Long)
    Dim report As Worksheet

    On Error Resume Next
    Set report = ThisWorkbook.Worksheets("Fraud_Summary")
    On Error GoTo 0

    If report Is Nothing Then
        Set report = ThisWorkbook.Worksheets.Add(After:=ThisWorkbook.Worksheets(ThisWorkbook.Worksheets.Count))
        report.Name = "Fraud_Summary"
    Else
        report.Cells.Clear
    End If

    report.Range("A1").Value = "Fraud Review Summary"
    report.Range("A2").Value = "Total transactions"
    report.Range("B2").Value = totalCount
    report.Range("A3").Value = "High-risk transactions"
    report.Range("B3").Value = highCount
    report.Range("A4").Value = "Medium-risk transactions"
    report.Range("B4").Value = mediumCount
    report.Range("A5").Value = "Low-risk transactions"
    report.Range("B5").Value = lowCount
    report.Range("A6").Value = "High-risk value (review queue)"
    report.Range("B6").Value = highValue
    report.Range("A7").Value = "High-risk review rate"
    If totalCount > 0 Then
        report.Range("B7").Value = highCount / totalCount
    Else
        report.Range("B7").Value = 0
    End If

    report.Range("B6").NumberFormat = "#,##0.00"
    report.Range("B7").NumberFormat = "0.0%"
    report.Range("A1:B1").Font.Bold = True
    report.Range("A2:A7").Font.Bold = True
    report.Columns("A:B").AutoFit
End Sub
