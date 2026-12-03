unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, VCLTee.Series,
  VCLTee.TeEngine, Vcl.ExtCtrls, VCLTee.TeeProcs, VCLTee.Chart;

type
  TForm1 = class(TForm)
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    Edit4: TEdit;
    Edit5: TEdit;
    Edit6: TEdit;
    GroupBox1: TGroupBox;
    StaticText1: TStaticText;
    StaticText2: TStaticText;
    StaticText3: TStaticText;
    StaticText4: TStaticText;
    StaticText5: TStaticText;
    StaticText6: TStaticText;
    StaticText7: TStaticText;
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    Chart1: TChart;
    Chart2: TChart;
    Series1: TLineSeries;
    Series2: TLineSeries;
    Series3: TLineSeries;
    Series4: TBarSeries;
    ComboBox1: TComboBox;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;
  Data, Win: array of double;
  freq1, freq2, amp1, amp2, fs, Re_Xk, Im_Xk, Mag: double;
  i, k, N: integer;

implementation

{$R *.dfm}

procedure TForm1.Button1Click(Sender: TObject);
begin
  amp1  := StrToFloat(Edit1.Text);
  amp2  := StrToFloat(Edit2.Text);
  freq1 := StrToFloat(Edit3.Text);
  freq2 := StrToFloat(Edit4.Text);
  N     := StrToInt(Edit5.Text);
  fs    := StrToFloat(Edit6.Text);

  SetLength(Data, N);
  SetLength(Win, N);

  Series1.Clear;
  Series2.Clear;

  for i := 0 to N - 1 do
  begin
    Data[i] := amp1 * sin(2 * pi * freq1 * i / fs)
             + amp2 * sin(2 * pi * freq2 * i / fs);

    if ComboBox1.ItemIndex = 0 then
      Win[i] := 1
    else if ComboBox1.ItemIndex = 1 then
      Win[i] := 1 - (Abs((2 * i) - (N - 1)) / (N - 1))
    else if ComboBox1.ItemIndex = 2 then
      Win[i] := 0.5 - (0.5 * Cos((2 * i * Pi) / (N - 1)))
    else if ComboBox1.ItemIndex = 3 then
      Win[i] := 0.54 - (0.46 * Cos((2 * i * Pi) / (N - 1)))
    else if ComboBox1.ItemIndex = 4 then
      Win[i] := 0.42 - (0.5 * Cos((2 * i * Pi) / (N - 1)))
                      + (0.08 * Cos((4 * i * Pi) / (N - 1)));

    Series1.AddXY(i / fs, Data[i]);
    Series2.AddXY(i / fs, Win[i]);
  end;
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
  Series3.Clear;

  for i := 0 to N - 1 do
    Series3.AddXY(i / fs, Data[i] * Win[i]);
end;

procedure TForm1.Button3Click(Sender: TObject);
begin
  Series4.Clear;

  for k := 0 to (N div 2) do
  begin
    Re_Xk := 0;
    Im_Xk := 0;

    for i := 0 to N - 1 do
    begin
      Re_Xk := Re_Xk + (Data[i] * Win[i]) * cos((2 * pi * k * i) / N);
      Im_Xk := Im_Xk - (Data[i] * Win[i]) * sin((2 * pi * k * i) / N);
    end;

    if (k = 0) or (k = (N div 2)) then
      Mag := sqrt(sqr(Re_Xk) + sqr(Im_Xk)) / N
    else
      Mag := sqrt(sqr(Re_Xk) + sqr(Im_Xk)) / (N / 2);

    Series4.AddXY(k * fs / N, Mag);
  end;
end;

end.
