unit udmRomaneio;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Datasnap.Provider,
  Datasnap.DBClient, Data.SqlExpr, SimpleDS, Vcl.ImgList, Vcl.Controls,
  cxGraphics,forms,Windows,StrUtils, frxClass, frxDBSet, Data.DBXOracle;

type
  TdmRomaneio = class(TDataModule)
    sqlPedidos: TSQLDataSet;
    cdsPedidos: TClientDataSet;
    dspPedidos: TDataSetProvider;
    dsPedidos: TDataSource;
    sqlPedidosNUNOTA: TFMTBCDField;
    sqlPedidosNUMNOTA: TFMTBCDField;
    sqlPedidosNOMEPARC: TWideStringField;
    sqlPedidosDTMOV: TSQLTimeStampField;
    sqlPedidosNOMEREG: TWideStringField;
    cdsPedidosNUNOTA: TFMTBCDField;
    cdsPedidosNUMNOTA: TFMTBCDField;
    cdsPedidosNOMEPARC: TWideStringField;
    cdsPedidosDTMOV: TSQLTimeStampField;
    cdsPedidosNOMEREG: TWideStringField;
    sqlItensRomaneio: TSQLDataSet;
    cdsItensRomaneio: TClientDataSet;
    dspItensRomaneio: TDataSetProvider;
    dsItensRomaneio: TDataSource;
    sqlItensRomaneioNUMNOTA: TFMTBCDField;
    sqlItensRomaneioNOMEPARC: TWideStringField;
    sqlItensRomaneioNOMEREG: TWideStringField;
    sqlItensRomaneioTEMPO: TFMTBCDField;
    cdsItensRomaneioNUMNOTA: TFMTBCDField;
    cdsItensRomaneioNOMEPARC: TWideStringField;
    cdsItensRomaneioNOMEREG: TWideStringField;
    cdsItensRomaneioTEMPO: TFMTBCDField;
    sqlItensRomaneioNUNOTA: TFMTBCDField;
    cdsItensRomaneioNUNOTA: TFMTBCDField;
    sqlRomaneio: TSQLDataSet;
    cdsRomaneio: TClientDataSet;
    dspRomaneio: TDataSetProvider;
    dsRomaneio: TDataSource;
    sqlRomaneioIDROMANEIO: TFMTBCDField;
    sqlRomaneioNOMEPARC: TWideStringField;
    sqlRomaneioTIPO: TWideStringField;
    cdsRomaneioIDROMANEIO: TFMTBCDField;
    cdsRomaneioNOMEPARC: TWideStringField;
    cdsRomaneioTIPO: TWideStringField;
    sqlRomaneioDATACRIACAO: TSQLTimeStampField;
    cdsRomaneioDATACRIACAO: TSQLTimeStampField;
    sqlRomaneioCODPARC: TFMTBCDField;
    cdsRomaneioCODPARC: TFMTBCDField;
    sqlRomaneioCODEMP: TFMTBCDField;
    sqlRomaneioUSUARIOCRIACAO: TWideStringField;
    cdsRomaneioCODEMP: TFMTBCDField;
    cdsRomaneioUSUARIOCRIACAO: TWideStringField;
    sqlItensRomaneioIDROMANEIO: TFMTBCDField;
    sqlItensRomaneioCODEMP: TFMTBCDField;
    cdsItensRomaneioIDROMANEIO: TFMTBCDField;
    cdsItensRomaneioCODEMP: TFMTBCDField;
    sqlPedidosSTATUS: TWideStringField;
    cdsPedidosSTATUS: TWideStringField;
    imgList: TcxImageList;
    cdsPedidosTEMPO: TFMTBCDField;
    sqlPedidosTEMPO: TFMTBCDField;
    sqlRomaneioSTATUS: TWideStringField;
    cdsRomaneioSTATUS: TWideStringField;
    sqlRomaneioDATAROTEIRIZACAO: TSQLTimeStampField;
    cdsRomaneioDATAROTEIRIZACAO: TSQLTimeStampField;
    sqlPedidosAD_LOJA: TWideStringField;
    cdsPedidosAD_LOJA: TWideStringField;
    sqlPedidosCLIENTE: TWideStringField;
    cdsPedidosCLIENTE: TWideStringField;
    sdsMotoboy: TSimpleDataSet;
    dsMotoboy: TDataSource;
    dsCliente: TDataSource;
    dsLoja: TDataSource;
    sqlItensRomaneioCODPARC: TFMTBCDField;
    cdsItensRomaneioCODPARC: TFMTBCDField;
    sqlItensRomaneioCODREG: TFMTBCDField;
    cdsItensRomaneioCODREG: TFMTBCDField;
    sdsCliente: TSimpleDataSet;
    sdsClienteCODPARC: TFMTBCDField;
    sdsClienteNOMEPARC: TWideStringField;
    sdsClienteCODREG: TFMTBCDField;
    sdsClienteNOMEREG: TWideStringField;
    sqlPedidosCODREG: TFMTBCDField;
    sqlPedidosCODPARC: TFMTBCDField;
    cdsPedidosCODREG: TFMTBCDField;
    cdsPedidosCODPARC: TFMTBCDField;
    sqlRomaneioCLILOJA: TWideStringField;
    cdsRomaneioCLILOJA: TWideStringField;
    sdsLoja: TSimpleDataSet;
    sdsLojaCODPARC: TFMTBCDField;
    sdsLojaNOMEPARC: TWideStringField;
    sdsLojaCODREG: TFMTBCDField;
    sdsLojaNOMEREG: TWideStringField;
    sdsMotoboyCODPARC: TFMTBCDField;
    sdsMotoboyNOMEPARC: TWideStringField;
    sdsMotoboyIDCONTROLE: TFMTBCDField;
    sqlRomaneioDATAFECHAMENTO: TSQLTimeStampField;
    cdsRomaneioDATAFECHAMENTO: TSQLTimeStampField;
    frxRel: TfrxReport;
    frxItensRomaneio: TfrxDBDataset;
    frxRomaneio: TfrxDBDataset;
    sqlRomaneioENTREGADOR: TWideStringField;
    sqlItensRomaneioPEDIDOREL: TWideStringField;
    cdsItensRomaneioPEDIDOREL: TWideStringField;
    cdsRomaneioENTREGADOR: TWideStringField;
    cdsItensRomaneioTOTALREG: TAggregateField;
    sdsMotorista: TSimpleDataSet;
    dsMotorista: TDataSource;
    sdsMotoristaCODPARC: TFMTBCDField;
    sdsMotoristaNOMEPARC: TWideStringField;
    sqlRomaneioTIPOMOTORISTA: TFMTBCDField;
    cdsRomaneioTIPOMOTORISTA: TFMTBCDField;
    sqlItensRomaneioOBSERVACOES: TWideStringField;
    cdsItensRomaneioOBSERVACOES: TWideStringField;
    sqlPedidosCODTIPOPER: TFMTBCDField;
    cdsPedidosCODTIPOPER: TFMTBCDField;
    procedure cdsRomaneioAfterScroll(DataSet: TDataSet);
    procedure cdsRomaneioNewRecord(DataSet: TDataSet);
    procedure cdsRomaneioBeforePost(DataSet: TDataSet);
    procedure cdsRomaneioAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure dsRomaneioStateChange(Sender: TObject);
    procedure cdsRomaneioBeforeEdit(DataSet: TDataSet);
    procedure cdsItensRomaneioBeforeEdit(DataSet: TDataSet);
    procedure cdsItensRomaneioAfterDelete(DataSet: TDataSet);
    procedure cdsItensRomaneioAfterPost(DataSet: TDataSet);
    procedure cdsRomaneioBeforeDelete(DataSet: TDataSet);
    procedure cdsRomaneioSTATUSGetText(Sender: TField; var Text: string;
      DisplayText: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmRomaneio: TdmRomaneio;

implementation

uses untFuncoes, untCadRomaneio;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TdmRomaneio.cdsItensRomaneioAfterDelete(DataSet: TDataSet);
begin
 if frmCadRomaneio <> nil then
   frmCadRomaneio.rgCliLoja.Enabled := cdsItensRomaneio.IsEmpty;
end;

procedure TdmRomaneio.cdsItensRomaneioAfterPost(DataSet: TDataSet);
begin
  if frmCadRomaneio <> nil then
   frmCadRomaneio.rgCliLoja.Enabled := cdsItensRomaneio.IsEmpty;
end;

procedure TdmRomaneio.cdsItensRomaneioBeforeEdit(DataSet: TDataSet);
begin
  if cdsRomaneioSTATUS.AsString <> 'A' then
  begin
    Application.MessageBox('Não é Possível Alterar um Romaneio já Roteirizado!!','SANKHYA', mb_ok + mb_iconerror);
    Abort;
  end;
end;

procedure TdmRomaneio.cdsRomaneioAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  cdsItensRomaneio.ApplyUpdates(0);
end;

procedure TdmRomaneio.cdsRomaneioAfterScroll(DataSet: TDataSet);
begin
  if not DataSet.ControlsDisabled then
  begin
    cdsItensRomaneio.Close;
    sqlItensRomaneio.ParamByName('CODEMP').AsInteger := fGetColigada;
    sqlItensRomaneio.ParamByName('IDROMANEIO').AsInteger := cdsRomaneioIDROMANEIO.AsInteger;
    cdsItensRomaneio.Open;

    if frmCadRomaneio <> nil then
    begin
      frmCadRomaneio.btnRoteirizar.visible := cdsRomaneioSTATUS.AsString = 'A';
      frmCadRomaneio.pnlPedReal.Visible :=  cdsRomaneioSTATUS.AsString = 'A';
      frmCadRomaneio.pnlSel.Visible :=  cdsRomaneioSTATUS.AsString = 'A';
      frmCadRomaneio.btnImprimir.Visible :=  cdsRomaneioSTATUS.AsString = 'R';
      frmCadRomaneio.rgCliLoja.Enabled := cdsItensRomaneio.IsEmpty;
    end;
  end;
end;

procedure TdmRomaneio.cdsRomaneioBeforeDelete(DataSet: TDataSet);
begin
  if cdsRomaneioSTATUS.AsString <> 'A'  then
  begin
    Application.MessageBox('Não é possível Excluir um Romaneio ja Roteirizado!!','SANKHYA', mb_ok + mb_iconerror);
    Abort;
  end;
end;

procedure TdmRomaneio.cdsRomaneioBeforeEdit(DataSet: TDataSet);
begin
  if cdsRomaneioSTATUS.AsString <> 'A' then
  begin
    Application.MessageBox('Não é possível Alterar um Romaneio ja Roteirizado!!','SANKHYA', mb_ok + mb_iconerror);
    Abort;
  end;
end;

procedure TdmRomaneio.cdsRomaneioBeforePost(DataSet: TDataSet);
begin
  if cdsRomaneio.State = dsInsert then
  begin
    cdsRomaneioCODEMP.AsInteger := fGetColigada;
    cdsRomaneioDATACRIACAO.AsDateTime := now;
    cdsRomaneioUSUARIOCRIACAO.AsString := fGetNomeUsuario;
  end;
end;

procedure TdmRomaneio.cdsRomaneioNewRecord(DataSet: TDataSet);
begin
  cdsRomaneioIDROMANEIO.AsInteger := GeraCodigo('IDROMANEIO');
  cdsRomaneioTIPO.AsString := 'ENTREGA';
  cdsRomaneioSTATUS.AsString := 'A';
  cdsRomaneioCLILOJA.AsString := 'C';
  cdsRomaneioTIPOMOTORISTA.AsInteger := 0;
  sdsMotoboy.Close;
  sdsMotoboy.Open;

  if sdsMotoboy.FieldByName('CODPARC').AsInteger > 0 then
    cdsRomaneioCODPARC.AsInteger := sdsMotoboy.FieldByName('CODPARC').AsInteger;
end;

procedure TdmRomaneio.cdsRomaneioSTATUSGetText(Sender: TField; var Text: string;
  DisplayText: Boolean);
begin
  if DisplayText and not(Sender.IsNull) then
  begin
    case AnsiIndexStr(UpperCase(Sender.Value), ['A', 'R','F']) of
      0: Text := 'ABERTO';
      1: Text := 'ROTEIRIZADO';
      2: Text := 'FINALIZADO';
    end;
  end;
end;

procedure TdmRomaneio.dsRomaneioStateChange(Sender: TObject);
begin
  if dsRomaneio.State = dsEdit then
    if (frmCadRomaneio <> nil) then
      frmCadRomaneio.PageControl1.ActivePageIndex := 1;
end;

end.
