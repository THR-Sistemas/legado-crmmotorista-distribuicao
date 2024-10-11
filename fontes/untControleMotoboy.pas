unit untControleMotoboy;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseVisao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinSilver,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  Data.DB, cxDBData, Vcl.StdCtrls, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  Vcl.ComCtrls, dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons, JvLabel,
  Vcl.ExtCtrls, cxImageComboBox, Vcl.Mask, Vcl.DBCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxContainer, cxTextEdit, cxMaskEdit,
  cxSpinEdit, cxTimeEdit, cxDBEdit, SQLExpr, Vcl.Grids, Vcl.DBGrids;

type
  TfrmControleMotoboy = class(TfrmBaseVisao)
    Panel4: TPanel;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    Panel5: TPanel;
    btnChegada: TJvXPButton;
    btnSaida: TJvXPButton;
    cxGrid1DBTableView1NOMEPARC: TcxGridDBColumn;
    cxGrid1DBTableView1STATUS: TcxGridDBColumn;
    pnlSaida: TJvCaptionPanel;
    Label2: TLabel;
    edttKmSaida: TDBEdit;
    Label3: TLabel;
    DBEdit3: TDBEdit;
    Label4: TLabel;
    btnOKSaida: TJvXPButton;
    btnSairSaida: TJvXPButton;
    pnlChegada: TJvCaptionPanel;
    Label5: TLabel;
    Label6: TLabel;
    edtKMChegada: TDBEdit;
    btnOKChegada: TJvXPButton;
    btnSairChegada: TJvXPButton;
    cxDBTimeEdit1: TcxDBTimeEdit;
    cxDBTimeEdit2: TcxDBTimeEdit;
    cxGridDBTableView1KMSAIDA: TcxGridDBColumn;
    cxGridDBTableView1KMCHEGADA: TcxGridDBColumn;
    cxGridDBTableView1IDROMANEIO: TcxGridDBColumn;
    cxGridDBTableView1TEMPO: TcxGridDBColumn;
    cxGridDBTableView1PERCURSO: TcxGridDBColumn;
    cxGridDBTableView1HORASAIDADESC: TcxGridDBColumn;
    cxGridDBTableView1HORACHEGADADESC: TcxGridDBColumn;
    Timer1: TTimer;
    JvXPButton2: TJvXPButton;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnAdicionarClick(Sender: TObject);
    procedure cxGrid1DBTableView1STATUSGetCellHint(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      ACellViewInfo: TcxGridTableDataCellViewInfo; const AMousePos: TPoint;
      var AHintText: TCaption; var AIsHintMultiLine: Boolean;
      var AHintTextRect: TRect);
    procedure btnSaidaClick(Sender: TObject);
    procedure btnSairSaidaClick(Sender: TObject);
    procedure btnOKSaidaClick(Sender: TObject);
    procedure btnChegadaClick(Sender: TObject);
    procedure btnSairChegadaClick(Sender: TObject);
    procedure btnOKChegadaClick(Sender: TObject);
    procedure cxGrid1DBTableView1DblClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure cxGridDBTableView1STATUSGetCellHint(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      ACellViewInfo: TcxGridTableDataCellViewInfo; const AMousePos: TPoint;
      var AHintText: TCaption; var AIsHintMultiLine: Boolean;
      var AHintTextRect: TRect);
    procedure JvXPButton2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure pSetaDireitos; override;
    procedure pRefresh; override;
    function BuscaOrdem :Integer;
  end;

var
  frmControleMotoboy: TfrmControleMotoboy;

implementation

{$R *.dfm}

uses udmControleMotoboy,untFuncoes,untLogin,udmPrincipal;

{ TfrmControleMotoboy }

procedure TfrmControleMotoboy.btnAdicionarClick(Sender: TObject);
var result :integer;
    sCodParc :String;
begin
  Application.CreateForm(TfrmLogin,frmLogin);
  result := frmLogin.ShowModal;

  if result = 6 then
  begin
    sCodParc := dmPrincipal.cdsUsuario.FieldByName('CODPARC').AsString;

    if sCodParc = '' then
    begin
      Application.MessageBox('Não Existe Motorista Relacionado a este Usuário.','SANKHYA',MB_OK + MB_ICONERROR);
      Abort;
    end
    else
    if dmControleMotoboy.cdsMotoboy.Locate('CODPARC',sCodParc,[]) then
    begin
      if  dmControleMotoboy.cdsMotoboySTATUS.AsString = 'U' then
      begin
        dmControleMotoboy.cdsMotoboy.Edit;
        dmControleMotoboy.cdsMotoboySTATUS.AsString := 'A';
        dmControleMotoboy.cdsMotoboyORDEM.AsInteger := BuscaOrdem;
        dmControleMotoboy.cdsMotoboy.Post;
        dmControleMotoboy.cdsMotoboy.ApplyUpdates(0);
        btnAtualizarClick(nil);
      end
      else
        Application.MessageBox('Usuário já Logado.','SANKHYA',MB_OK + MB_ICONWARNING);
    end
    else
    begin
      With dmControleMotoboy do
      begin
        cdsMotoboy.Append;
        cdsMotoboyCODEMP.AsInteger := fGetColigada;
        cdsMotoboyIDCONTROLE.AsInteger := GeraCodigo('IDCONTROLE');
        cdsMotoboyCODPARC.AsString := sCodParc;
        cdsMotoboyDATA.AsDateTime := Date;
        cdsMotoboySTATUS.AsString := 'A';
        cdsMotoboyORDEM.AsInteger := BuscaOrdem;
        cdsMotoboy.Post;
        cdsMotoboy.ApplyUpdates(0);
      end;
       btnAtualizarClick(nil);
    end;
  end;
end;

procedure TfrmControleMotoboy.cxGrid1DBTableView1DblClick(Sender: TObject);
begin
 // inherited;

end;

procedure TfrmControleMotoboy.cxGrid1DBTableView1STATUSGetCellHint(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  ACellViewInfo: TcxGridTableDataCellViewInfo; const AMousePos: TPoint;
  var AHintText: TCaption; var AIsHintMultiLine: Boolean;
  var AHintTextRect: TRect);
begin
  inherited;
  AHintText := VarToStr(ARecord.DisplayTexts[Sender.Index]);
  AIsHintMultiLine := True;
end;

procedure TfrmControleMotoboy.cxGridDBTableView1STATUSGetCellHint(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  ACellViewInfo: TcxGridTableDataCellViewInfo; const AMousePos: TPoint;
  var AHintText: TCaption; var AIsHintMultiLine: Boolean;
  var AHintTextRect: TRect);
begin
  inherited;
  AHintText := VarToStr(ARecord.DisplayTexts[Sender.Index]);
  AIsHintMultiLine := True;
end;

procedure TfrmControleMotoboy.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  frmControleMotoboy := nil;
  FreeAndNil(dmControleMotoboy);
end;

procedure TfrmControleMotoboy.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmControleMotoboy,dmControleMotoboy);
  cdsPad := dmControleMotoboy.cdsMotoboy;
  sqlPad := dmControleMotoboy.sqlMotoboy;
  Tabela := 'CRMCONTROLEMOTOBOY';

end;

procedure TfrmControleMotoboy.FormShow(Sender: TObject);
begin
  inherited;
  pRefresh;
  Timer1.Enabled := True;
end;

procedure TfrmControleMotoboy.JvXPButton2Click(Sender: TObject);
var
  result :integer;
  sCodParc :String;
  qAux :TSQLQuery;
  KMChegada :Double;
begin
  inherited;
  Application.CreateForm(TfrmLogin,frmLogin);
  result := frmLogin.ShowModal;

  if result = 6 then
  begin
    sCodParc := dmPrincipal.cdsUsuario.FieldByName('CODPARC').AsString;
    if sCodParc = '' then
    begin
      Application.MessageBox('Não Existe Motorista Relacionado a este Usuário.','SANKHYA',MB_OK + MB_ICONERROR);
      Abort;
    end;

    if not dmControleMotoboy.cdsMotoboy.Locate('CODPARC',sCodParc,[]) then
    begin
      Application.MessageBox('Usuário Não Logado.','SANKHYA',MB_OK + MB_ICONWARNING);
      Abort;
    end;

    if dmControleMotoboy.cdsMotoboySTATUS.AsString <> 'A' then
    begin
      Application.MessageBox('Status Inválido para Ausentar-se.','SANKHYA',MB_OK + MB_ICONWARNING);
      Abort;
    end;

    if dmControleMotoboy.cdsMotoboy.State <> dsEdit then
      dmControleMotoboy.cdsMotoboy.Edit;

    dmControleMotoboy.cdsMotoboySTATUS.AsString := 'U';
    dmControleMotoboy.cdsMotoboy.Post;
    dmControleMotoboy.cdsMotoboy.ApplyUpdates(0);
    btnAtualizarClick(nil);
  end;

end;

procedure TfrmControleMotoboy.btnSaidaClick(Sender: TObject);
var
  result :integer;
  sCodParc :String;
  qAux :TSQLQuery;
  KMChegada :Double;
begin
  inherited;
  Application.CreateForm(TfrmLogin,frmLogin);
  result := frmLogin.ShowModal;

  if result = 6 then
  begin
    sCodParc := dmPrincipal.cdsUsuario.FieldByName('CODPARC').AsString;
    if sCodParc = '' then
    begin
      Application.MessageBox('Não Existe Motorista Relacionado a este Usuário.','SANKHYA',MB_OK + MB_ICONERROR);
      Abort;
    end;

    if not dmControleMotoboy.cdsMotoboy.Locate('CODPARC',sCodParc,[]) then
    begin
      Application.MessageBox('É necessário Logar no Sistema antes de Registrar uma Saída.','SANKHYA',MB_OK + MB_ICONWARNING);
      Abort;
    end;

    if dmControleMotoboy.cdsMotoboySTATUS.AsString = 'U' then
    begin
      Application.MessageBox('Motorista Ausente.','SANKHYA',MB_OK + MB_ICONWARNING);
      Abort;
    end;

    if dmControleMotoboy.cdsMotoboySTATUS.AsString = 'T' then
    begin
      Application.MessageBox('Motorista já encontra-se em Trânsito','SANKHYA',MB_OK + MB_ICONWARNING);
      Abort;
    end;

    if not dmControleMotoboy.cdsPercurso.Locate('STATUS','A',[]) then
    begin
      Application.MessageBox('Aguarde a Liberação do Romaneio para Saída.','SANKHYA',MB_OK + MB_ICONWARNING);
      Abort;
    end;

    AlinharPanel(frmControleMotoboy,pnlSaida,True);
    pnlSaida.Visible := True;
    dmControleMotoboy.cdsPercurso.Edit;

    if not dmControleMotoboy.cdsPercurso.IsEmpty then
    begin
      CriaQuery(qAux);
      qAux.SQL.Add('SELECT KMCHEGADA FROM CRMPERCURSOMOTOBOY WHERE IDCONTROLE = :IDCONTROLE ');
      qAux.SQL.Add(' AND IDPERCURSO = :IDPERCURSO AND CODEMP = :CODEMP ');
      qAux.Params[0].AsInteger := dmControleMotoboy.cdsMotoboyIDCONTROLE.AsInteger;
      qAux.Params[1].AsInteger := dmControleMotoboy.cdsPercursoIDPERCURSO.AsInteger - 1;
      qAux.Params[2].AsInteger := fGetColigada;
      qAux.Open;

      KMChegada := qAux.Fields[0].AsFloat;
      FreeAndNil(qAux);
    end;

    dmControleMotoboy.cdsPercursoHORASAIDA.AsDateTime := now;
    dmControleMotoboy.cdsPercursoKMSAIDA.AsFloat := KMChegada;
  end;
end;

procedure TfrmControleMotoboy.btnChegadaClick(Sender: TObject);
var
  result :Integer;
  sCodParc :String;
begin
  inherited;

   Application.CreateForm(TfrmLogin,frmLogin);
   result := frmLogin.ShowModal;

  if result = 6 then
  begin
    sCodParc := dmPrincipal.cdsUsuario.FieldByName('CODPARC').AsString;
    if sCodParc = '' then
    begin
      Application.MessageBox('Não Existe Motorista Relacionado a este Usuário.','SANKHYA',MB_OK + MB_ICONERROR);
      Abort;
    end;

    if not dmControleMotoboy.cdsMotoboy.Locate('CODPARC',sCodParc,[]) then
    begin
      Application.MessageBox('É necessário Logar no Sistema antes de Registrar uma Entrada.','SANKHYA',MB_OK + MB_ICONWARNING);
      Abort;
    end;

    if dmControleMotoboy.cdsMotoboySTATUS.AsString = 'U' then
    begin
      Application.MessageBox('Motorista Ausente.','SANKHYA',MB_OK + MB_ICONWARNING);
      Abort;
    end;

    if dmControleMotoboy.cdsMotoboySTATUS.AsString <> 'T' then
    begin
      Application.MessageBox('Motorista ainda não se Encontra em Trânsito','SANKHYA',MB_OK + MB_ICONWARNING);
      Abort;
    end;

    dmControleMotoboy.cdsPercurso.First;
    dmControleMotoboy.cdsPercurso.Edit;
    dmControleMotoboy.cdsPercursoHORACHEGADA.AsDateTime := now;
    dmControleMotoboy.cdsPercursoKMCHEGADA.Value := dmControleMotoboy.cdsPercursoKMSAIDA.Value;
    AlinharPanel(frmControleMotoboy,pnlChegada,True);
    pnlChegada.Visible := True;
  end;
end;

procedure TfrmControleMotoboy.btnOKChegadaClick(Sender: TObject);
var
 sSQL :String;
 qAux :TSQLQuery;
 IdRomaneio :Integer;
begin
  inherited;

  if edtKmChegada.Text = '' then
  begin
    Application.MessageBox('Informe o KM de Saída !','SANKYA',mb_ok + MB_ICONWARNING);
    Exit;
  end;

  sSQL := ' UPDATE CRMROMANEIO SET STATUS = ''F'', DATAFECHAMENTO = To_Date(' + QuotedStr(FormatDateTime('DD/MM/YYYY HH:MM:SS',now)) +
          ',''DD/MM/YYYY HH24:MI:SS'')  WHERE IDROMANEIO = ' + dmControleMotoboy.cdsPercursoIDROMANEIO.AsString +
          ' AND CODEMP = ' + IntToStr(fGetColigada);

  SQLExecute(sSQL);

  IdRomaneio := dmControleMotoboy.cdsPercursoIDROMANEIO.AsInteger;
  dmControleMotoboy.cdsPercursoSTATUS.AsString := 'F';
  dmControleMotoboy.cdsPercurso.Post;
  dmControleMotoboy.cdsPercurso.ApplyUpdates(0);
  dmControleMotoboy.cdsMotoboy.Edit;
  dmControleMotoboy.cdsMotoboySTATUS.AsString := 'A';
  dmControleMotoboy.cdsMotoboyORDEM.AsInteger := BuscaOrdem;
  dmControleMotoboy.cdsMotoboy.Post;
  dmControleMotoboy.cdsMotoboy.ApplyUpdates(0);

  CriaQuery(qAux);
  qAux.SQL.Add(' SELECT NUNOTA FROM CRMITENSROMANEIO WHERE IDROMANEIO = :IDROMANEIO');
  qAux.SQL.Add(' AND CODEMP = :CODEMP ');
  qAux.Params[0].AsInteger := IdRomaneio;
  qAux.Params[1].AsInteger := fGetColigada;
  qAux.Open;

  while not qAux.Eof do
  begin
    AtualizaStatusPedido(qAux.Fields[0].AsInteger,'Entregue');
    qAux.Next;
  end;

  FreeAndNil(qAux);

  pnlChegada.Visible := False;
  btnAtualizarClick(nil);
end;

procedure TfrmControleMotoboy.btnOKSaidaClick(Sender: TObject);
var
  qAux :TSQLQuery;
  IdRomaneio :Integer;
begin
  inherited;

  if edttKmSaida.Text = '' then
  begin
    Application.MessageBox('Informe o KM de Saída !','SANKYA',mb_ok + MB_ICONWARNING);
    Exit;
  end;

  IdRomaneio := dmControleMotoboy.cdsPercursoIDROMANEIO.AsInteger;
  dmControleMotoboy.cdsPercurso.Post;
  dmControleMotoboy.cdsPercurso.ApplyUpdates(0);

  dmControleMotoboy.cdsMotoboy.Edit;
  dmControleMotoboy.cdsMotoboySTATUS.AsString := 'T';
  dmControleMotoboy.cdsMotoboy.Post;
  dmControleMotoboy.cdsMotoboy.ApplyUpdates(0);

  CriaQuery(qAux);
  qAux.SQL.Add(' SELECT NUNOTA FROM CRMITENSROMANEIO WHERE IDROMANEIO = :IDROMANEIO');
  qAux.SQL.Add(' AND CODEMP = :CODEMP ');
  qAux.Params[0].AsInteger := IdRomaneio;
  qAux.Params[1].AsInteger := fGetColigada;
  qAux.Open;

  while not qAux.Eof do
  begin
    AtualizaStatusPedido(qAux.Fields[0].AsInteger,'Trânsito');
    qAux.Next;
  end;

  FreeAndNil(qAux);


  pnlSaida.Visible := False;
  btnAtualizarClick(nil);
end;

procedure TfrmControleMotoboy.btnSairChegadaClick(Sender: TObject);
begin
  inherited;
  if dmControleMotoboy.cdsPercurso.State in [dsInsert,dsEdit] then
    dmControleMotoboy.cdsPercurso.Cancel;
  pnlChegada.Visible := False;
end;

procedure TfrmControleMotoboy.btnSairSaidaClick(Sender: TObject);
begin
  inherited;
  if dmControleMotoboy.cdsPercurso.State in [dsInsert,dsEdit] then
    dmControleMotoboy.cdsPercurso.Cancel;

  pnlSaida.Visible := False;
end;

function TfrmControleMotoboy.BuscaOrdem: Integer;
var
  qAux :TSQLQuery;
begin
  CriaQuery(qAux);
  qAux.SQL.Add('SELECT NVL(MAX(ORDEM),0) + 1  FROM CRMCONTROLEMOTOBOY ');
  qAux.SQL.Add(' WHERE DATA = TO_CHAR(SYSDATE,''DD/MM/YY'') ');
  qAux.Open;

  Result := qAux.Fields[0].AsInteger;
  FreeAndNil(qAux);
end;

procedure TfrmControleMotoboy.Button1Click(Sender: TObject);
begin
  inherited;
  dmControleMotoboy.cdsPercurso.Close;
  dmControleMotoboy.cdsPercurso.Open;
end;

procedure TfrmControleMotoboy.pRefresh;
var
  chv :Integer;
begin
  inherited;
  chv := -1;
  with dmControleMotoboy.cdsMotoboy do
  begin
    if Active then
      chv := FieldByName('IDCONTROLE').AsInteger;

    Close;
    Params[0].AsInteger := fGetColigada;
    Open;
    if (chv > -1) then
      Locate('IDCONTROLE', chv, []);
  end;
  pRegistros;
end;

procedure TfrmControleMotoboy.pSetaDireitos;
begin
  inherited;

end;

procedure TfrmControleMotoboy.Timer1Timer(Sender: TObject);
begin
  inherited;
  if not(pnlSaida.Visible) and not(pnlChegada.Visible) then
    btnAtualizarClick(nil);
end;

end.
