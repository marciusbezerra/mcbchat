unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Mask, ScktComp;

type
  TForm1 = class(TForm)
    S: TServerSocket;
    C: TClientSocket;
    txtIP: TMaskEdit;
    Label1: TLabel;
    SpeedButton1: TSpeedButton;
    Memo1: TMemo;
    txtTexto: TEdit;
    send: TSpeedButton;
    lblStatus: TLabel;
    procedure SpeedButton1Click(Sender: TObject);
    procedure SClientConnect(Sender: TObject; Socket: TCustomWinSocket);
    procedure SClientDisconnect(Sender: TObject; Socket: TCustomWinSocket);
    procedure CConnect(Sender: TObject; Socket: TCustomWinSocket);
    procedure FormCreate(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure CWrite(Sender: TObject; Socket: TCustomWinSocket);
    procedure CDisconnect(Sender: TObject; Socket: TCustomWinSocket);
    procedure sendClick(Sender: TObject);
    procedure SClientRead(Sender: TObject; Socket: TCustomWinSocket);
    procedure CConnecting(Sender: TObject; Socket: TCustomWinSocket);
    procedure txtTextoChange(Sender: TObject);
    procedure txtTextoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure InsereTexto(Texto : string);
begin
        form1.Memo1.Lines.Add(Texto);
end;

procedure TForm1.SpeedButton1Click(Sender: TObject);
begin
        c.Host := txtIP.Text;
        c.Port := 101;
        c.Open;
end;

procedure TForm1.SClientConnect(Sender: TObject; Socket: TCustomWinSocket);
begin
        InsereTexto('Entrou '+ Socket.RemoteHost+'...');
        if not c.Active then
        begin
                txtIP.Text := Socket.RemoteAddress;
                c.Host := txtip.Text;
                c.Open;
        end;
end;

procedure TForm1.SClientDisconnect(Sender: TObject;
  Socket: TCustomWinSocket);
begin
        InsereTexto('Saiu '+ Socket.RemoteHost);
end;

procedure TForm1.CConnect(Sender: TObject; Socket: TCustomWinSocket);
begin
        send.Enabled:=true;
        lblStatus.Caption := 'Conectado!';
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
        s.Open;
end;

procedure TForm1.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
        c.Close;
        s.Close;
end;

procedure TForm1.CWrite(Sender: TObject; Socket: TCustomWinSocket);
begin
        InsereTexto(Socket.LocalHost + ' disse: ');
end;

procedure TForm1.CDisconnect(Sender: TObject; Socket: TCustomWinSocket);
begin
        send.Enabled:=false;
        lblStatus.Caption := 'Desconectado!';
end;

procedure TForm1.sendClick(Sender: TObject);
begin
        //if trim(txtTexto.Text)<>'' then
        c.Socket.SendText(txtTexto.Text);
        InsereTexto(s.Socket.LocalAddress + ' disse: '+txtTexto.Text);
end;

procedure TForm1.SClientRead(Sender: TObject; Socket: TCustomWinSocket);
begin
        InsereTexto(Socket.RemoteAddress + ' disse: '+Socket.ReceiveText);
end;

procedure TForm1.CConnecting(Sender: TObject; Socket: TCustomWinSocket);
begin
        lblStatus.Caption := 'Conectando...';
end;

procedure TForm1.txtTextoChange(Sender: TObject);
begin
        lblStatus.Caption := 'Escrevendo...';
end;

procedure TForm1.txtTextoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_Return) and (send.Enabled) then
        sendClick(Sender);
end;

end.
