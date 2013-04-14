object Form1: TForm1
  Left = 192
  Top = 107
  Width = 696
  Height = 577
  Caption = 'MCB Chat Delphi'
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Arial'
  Font.Style = []
  OldCreateOrder = False
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 14
  object Label1: TLabel
    Left = 16
    Top = 8
    Width = 72
    Height = 14
    Caption = 'Digite o IP aqui:'
  end
  object SpeedButton1: TSpeedButton
    Left = 176
    Top = 22
    Width = 81
    Height = 25
    Caption = 'Conectar!'
    Flat = True
    Glyph.Data = {
      EE000000424DEE000000000000007600000028000000100000000F0000000100
      04000000000078000000CE0E0000C40E00001000000000000000000000000000
      80000080000000808000800000008000800080800000C0C0C000808080000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
      7777777770000777777777700BFBF0077777770FBFBFBFB07777770BFBFCFBF0
      777770BFBFCCCFBF077770FBFCCCCBFB077770BFCCCCCCBF077770FBCCFBCCCB
      0777770FBFBFBCCC7777770BFBFBFBCC777777700FBFB00CC777777770000777
      CC777777777777777CC7777777777777777C}
    OnClick = SpeedButton1Click
  end
  object send: TSpeedButton
    Left = 608
    Top = 510
    Width = 66
    Height = 25
    Caption = 'Vai!'
    Enabled = False
    Flat = True
    Glyph.Data = {
      F6000000424DF600000000000000760000002800000010000000100000000100
      04000000000080000000CE0E0000C40E00001000000000000000000000000000
      80000080000000808000800000008000800080800000C0C0C000808080000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00707777777777
      7777070777777777777770707777777777777707077007777777777070077077
      77777777007787077777777707787F0077777770F787F07707777770F77F0778
      707777770FF07787F0777777700F787F07777777770F77F0077777777770FF00
      7077777777770077070777777777777770707777777777777707}
    OnClick = sendClick
  end
  object lblStatus: TLabel
    Left = 280
    Top = 32
    Width = 385
    Height = 14
    Alignment = taCenter
    AutoSize = False
    Caption = '...'
    Font.Charset = ANSI_CHARSET
    Font.Color = clRed
    Font.Height = -11
    Font.Name = 'Arial'
    Font.Style = []
    ParentFont = False
  end
  object txtIP: TMaskEdit
    Left = 16
    Top = 24
    Width = 153
    Height = 22
    TabOrder = 0
  end
  object Memo1: TMemo
    Left = 16
    Top = 56
    Width = 657
    Height = 449
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Courier New'
    Font.Style = []
    ParentFont = False
    ReadOnly = True
    ScrollBars = ssVertical
    TabOrder = 1
  end
  object txtTexto: TEdit
    Left = 16
    Top = 512
    Width = 585
    Height = 22
    TabOrder = 2
    OnChange = txtTextoChange
    OnKeyDown = txtTextoKeyDown
  end
  object S: TServerSocket
    Active = False
    Port = 101
    ServerType = stNonBlocking
    OnClientConnect = SClientConnect
    OnClientDisconnect = SClientDisconnect
    OnClientRead = SClientRead
    Left = 200
    Top = 152
  end
  object C: TClientSocket
    Active = False
    ClientType = ctNonBlocking
    Port = 0
    OnConnecting = CConnecting
    OnConnect = CConnect
    OnDisconnect = CDisconnect
    OnWrite = CWrite
    Left = 96
    Top = 152
  end
end
