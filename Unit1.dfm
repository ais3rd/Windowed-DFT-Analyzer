object Form1: TForm1
  Left = 0
  Top = 27
  Caption = 'Form1'
  ClientHeight = 579
  ClientWidth = 952
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poDesigned
  TextHeight = 15
  object GroupBox1: TGroupBox
    Left = 8
    Top = 8
    Width = 241
    Height = 409
    Caption = 'Menu'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -14
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Edit1: TEdit
      Left = 108
      Top = 36
      Width = 121
      Height = 27
      TabOrder = 0
      Text = '5'
    end
    object Edit2: TEdit
      Left = 108
      Top = 80
      Width = 121
      Height = 27
      TabOrder = 1
      Text = '10'
    end
    object Edit3: TEdit
      Left = 108
      Top = 119
      Width = 121
      Height = 27
      TabOrder = 2
      Text = '5'
    end
    object Edit4: TEdit
      Left = 108
      Top = 159
      Width = 121
      Height = 27
      TabOrder = 3
      Text = '20'
    end
    object Edit5: TEdit
      Left = 50
      Top = 207
      Width = 121
      Height = 27
      TabOrder = 4
      Text = '210'
    end
    object Edit6: TEdit
      Left = 50
      Top = 240
      Width = 121
      Height = 27
      TabOrder = 5
      Text = '250'
    end
    object Button1: TButton
      Left = 144
      Top = 288
      Width = 75
      Height = 25
      Caption = 'Plot'
      TabOrder = 6
      OnClick = Button1Click
    end
    object Button2: TButton
      Left = 23
      Top = 367
      Width = 75
      Height = 25
      Caption = 'Win'
      TabOrder = 7
      OnClick = Button2Click
    end
    object Button3: TButton
      Left = 128
      Top = 367
      Width = 75
      Height = 25
      Caption = 'DFT'
      TabOrder = 8
      OnClick = Button3Click
    end
    object StaticText1: TStaticText
      Left = 16
      Top = 40
      Width = 86
      Height = 23
      Caption = 'Amplitude 1 :'
      TabOrder = 9
    end
    object StaticText3: TStaticText
      Left = 16
      Top = 119
      Width = 86
      Height = 23
      Caption = 'Frequency 1 :'
      TabOrder = 10
    end
    object StaticText2: TStaticText
      Left = 16
      Top = 80
      Width = 86
      Height = 23
      Caption = 'Amplitude 2 :'
      TabOrder = 11
    end
    object StaticText4: TStaticText
      Left = 16
      Top = 163
      Width = 86
      Height = 23
      Caption = 'Frequency 2 :'
      TabOrder = 12
    end
    object StaticText5: TStaticText
      Left = 23
      Top = 211
      Width = 21
      Height = 23
      Caption = 'N :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -14
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 13
    end
    object StaticText6: TStaticText
      Left = 23
      Top = 244
      Width = 21
      Height = 23
      Caption = 'fs :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -14
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 14
    end
    object StaticText7: TStaticText
      Left = 26
      Top = 297
      Width = 61
      Height = 23
      Caption = 'Window :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -14
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 15
    end
    object ComboBox1: TComboBox
      Left = 26
      Top = 326
      Width = 145
      Height = 27
      Style = csDropDownList
      ItemIndex = 1
      TabOrder = 16
      Text = 'Triangular'
      Items.Strings = (
        'Rectangular'
        'Triangular'
        'Hanning'
        'Hamming'
        'Blackman')
    end
  end
  object Chart2: TChart
    Left = 270
    Top = 335
    Width = 674
    Height = 236
    Title.Text.Strings = (
      'DFT')
    BottomAxis.Title.Caption = 'Frequency (Hz)'
    LeftAxis.Title.Caption = 'Magnitude'
    View3D = False
    TabOrder = 1
    DefaultCanvas = 'TGDIPlusCanvas'
    ColorPaletteIndex = 13
    object Series4: TBarSeries
      Marks.Visible = False
      Marks.OnTop = True
      SeriesColor = 4194304
      BarStyle = bsBevel
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Bar'
      YValues.Order = loNone
    end
  end
  object Chart1: TChart
    Left = 270
    Top = 24
    Width = 674
    Height = 305
    Legend.CheckBoxes = True
    Title.Text.Strings = (
      'Signal and Window')
    BottomAxis.Title.Caption = 'Time (s)'
    LeftAxis.Title.Caption = 'Amplitude'
    View3D = False
    TabOrder = 2
    DefaultCanvas = 'TGDIPlusCanvas'
    ColorPaletteIndex = 13
    object Series1: TLineSeries
      Legend.Text = 'x[n]'
      LegendTitle = 'x[n]'
      Brush.BackColor = clDefault
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
    object Series2: TLineSeries
      Legend.Text = 'w[n]'
      LegendTitle = 'w[n]'
      Brush.BackColor = clDefault
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
    object Series3: TLineSeries
      Legend.Text = 'x[n] * w[n]'
      LegendTitle = 'x[n] * w[n]'
      Brush.BackColor = clDefault
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
  end
end
