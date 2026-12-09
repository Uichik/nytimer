object frmWidget: TfrmWidget
  Left = 331
  Top = 363
  BorderStyle = bsNone
  Caption = 'NewYearTimer'
  ClientHeight = 47
  ClientWidth = 264
  Color = clBlack
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  OnMouseDown = FormMouseDown
  PixelsPerInch = 96
  TextHeight = 13
  object lblCountDown: TLabel
    Left = 0
    Top = 0
    Width = 264
    Height = 23
    Align = alTop
    Alignment = taCenter
    Caption = #1044#1086' '#1053#1086#1074#1086#1075#1086' '#1075#1086#1076#1072
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -21
    Font.Name = 'Courier New'
    Font.Style = [fsBold]
    ParentFont = False
    OnMouseDown = lblCountDownMouseDown
  end
  object lblTime: TLabel
    Left = 0
    Top = 24
    Width = 264
    Height = 23
    Align = alBottom
    Alignment = taCenter
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -21
    Font.Name = 'Courier New'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object ImgHat: TImage
    Left = 232
    Top = 0
    Width = 28
    Height = 28
    Proportional = True
    Stretch = True
  end
  object ImgHat2: TImage
    Left = 4
    Top = 0
    Width = 28
    Height = 28
    Proportional = True
    Stretch = True
  end
  object Timer1: TTimer
    OnTimer = Timer1Timer
    Left = 104
    Top = 24
  end
end
