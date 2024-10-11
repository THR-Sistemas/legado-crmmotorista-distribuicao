unit udmPrincipal;

interface

uses
  SysUtils, Classes, WideStrings, DB, SqlExpr, DBXMsSQL, ImgList, Controls,
  cxGraphics, cxStyles, cxLookAndFeels, dxSkinsForm, cxLocalization, FMTBcd,
  Provider, DBClient, JvComponentBase, JvCipher, dxSkinsCore,dxSkinTheAsphaltWorld,
  cxClasses, System.Actions, Vcl.ActnList,Windows,Vcl.RibbonLunaStyleActnCtrls,
  Vcl.ActnMan, SimpleDS,dxSkiniMaginary, Data.DBXOracle, dxSkinSilver,
  dxSkinOffice2013White;

type
  TdmPrincipal = class(TDataModule)
    imgGeral: TcxImageList;
    cxStyleGeral: TcxStyleRepository;
    cxGridLinhaImpar: TcxStyle;
    cxGridLinhaPar: TcxStyle;
    cxGridCabecalho: TcxStyle;
    cxGridRodape: TcxStyle;
    cxGridFundo: TcxStyle;
    BalloonHint1: TBalloonHint;
    imgHelp: TImageList;
    dxSkinController1: TdxSkinController;
    cxLocalizer1: TcxLocalizer;
    cdsLocalizar: TClientDataSet;
    dtsLocalizar: TDataSource;
    dspLocalizar: TDataSetProvider;
    sqlLocalizar: TSQLDataSet;
    sqlAux1: TSQLDataSet;
    cxGridGrupoColuna: TcxStyle;
    cxGridFiltro: TcxStyle;
    Cipher: TJvVigenereCipher;
    cdsEmpresa: TClientDataSet;
    dtsEmpresa: TDataSource;
    dspEmpresa: TDataSetProvider;
    sqlEmpresa: TSQLDataSet;
    cdsUsuario: TClientDataSet;
    dtsUsuario: TDataSource;
    dspUsuario: TDataSetProvider;
    sqlUsuario: TSQLDataSet;
    cdsVersao: TClientDataSet;
    dtsVersao: TDataSource;
    dspVersao: TDataSetProvider;
    sqlVersao: TSQLDataSet;
    SQLMonitor1: TSQLMonitor;
    cdsGrid: TClientDataSet;
    dtsGrid: TDataSource;
    dspGrid: TDataSetProvider;
    sqlGrid: TSQLDataSet;
    cdsDireitos: TClientDataSet;
    dtsDireitos: TDataSource;
    dspDireitos: TDataSetProvider;
    sqlDireitos: TSQLDataSet;
    Conn: TSQLConnection;
    dtsParametros: TDataSource;
    dspParametros: TDataSetProvider;
    cdsParametros: TClientDataSet;
    sqlParametros: TSQLDataSet;
    imgList: TcxImageList;
    sqlGridCODCOLIGADA: TFMTBCDField;
    sqlGridIDCRMUSUARIO: TFMTBCDField;
    sqlGridNOMEGRID: TWideStringField;
    sqlGridLAYOUT: TMemoField;
    sqlGridFILTRO: TMemoField;
    cdsGridCODCOLIGADA: TFMTBCDField;
    cdsGridIDCRMUSUARIO: TFMTBCDField;
    cdsGridNOMEGRID: TWideStringField;
    cdsGridLAYOUT: TMemoField;
    cdsGridFILTRO: TMemoField;
    procedure DataModuleCreate(Sender: TObject);
    procedure cdsParametrosNewRecord(DataSet: TDataSet);
    procedure cdsParametrosAfterPost(DataSet: TDataSet);
    procedure dspGridBeforeApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure ConnAfterConnect(Sender: TObject);
    procedure upCeramicaNeedVersion(Sender: TObject; var DeployVersion: string);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure pAbreFormAtrasados;
    procedure pAbreFormPedProg;
  end;

var
  dmPrincipal: TdmPrincipal;

implementation

uses
  Dialogs, Forms, untPrincipal, untLogin, untSetaEmpresa, untFuncoes;

{$R *.dfm}

procedure TdmPrincipal.cdsParametrosAfterPost(DataSet: TDataSet);
begin
  cdsParametros.ApplyUpdates(0);
end;

procedure TdmPrincipal.cdsParametrosNewRecord(DataSet: TDataSet);
begin
  cdsParametros.fieldbyname('CODCOLIGADA').Value := fgetColigada;
  cdsParametros.fieldbyname('ENTERCOMOTAB').Value := 0;
  cdsParametros.fieldbyname('USARFILTROANTES').Value := 0;
end;

procedure TdmPrincipal.ConnAfterConnect(Sender: TObject);
//const
 // SQL = 'ALTER SESSION SET NLS_NUMERIC_CHARACTERS=''.,''';
begin
 // Conn.ExecuteDirect(SQL);
end;

procedure TdmPrincipal.DataModuleCreate(Sender: TObject);
var
  result :integer;
  qAux :TSQLQuery;
begin
  cdsEmpresa.close;
  cdsUsuario.Close;
  //

  cxLocalizer1.Active := false;
  cxLocalizer1.FileName := ExtractFilePath(ParamStr(0))+'DevGrid_PTBR.ini';
  cxLocalizer1.Active := true;
  cxLocalizer1.LanguageIndex := 1;
  //
  Application.CreateForm(TfrmPrincipal, frmPrincipal);
  frmLogin := TfrmLogin.Create(Self);
  result := frmLogin.ShowModal;

  if result = 7 then
    try
      frmLogin.Close;
      Application.Terminate;
    except
    end
  else
  begin
    frmLogin.close;
    frmPrincipal.Show;

    frmPrincipal.trocandoEmpresa := false;
  {  if dmPrincipal.cdsUsuario.FieldByName('SKIN').AsString <> '' then
    begin
      dmPrincipal.dxSkinController1.SkinName := dmPrincipal.cdsUsuario.FieldByName('SKIN').AsString;
      frmPrincipal.ribMenu.ColorSchemeName := dmPrincipal.dxSkinController1.SkinName;
    end;      }


//    Application.CreateForm(TfrmSetaEmpresa, frmSetaEmpresa);
//    frmSetaEmpresa.ShowModal;

    cdsEmpresa.Close;
    sqlEmpresa.Params[0].AsInteger := cdsUsuario.FieldByName('CODCOLIGADA').AsInteger;
    cdsEmpresa.Open;


    cdsParametros.Close;
    cdsParametros.Params[0].Value := fGetColigada;
    cdsParametros.Open;

    frmPrincipal.pSetaAmbiente;
//    frmPrincipal.dxBarLookupCombo3.KeyValue := cdsUsuario.FieldByName('SKIN').AsString;
  end;
end;

procedure TdmPrincipal.dspGridBeforeApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  Conn.CloseDataSets;
end;

procedure TdmPrincipal.pAbreFormAtrasados;
begin

end;

procedure TdmPrincipal.pAbreFormPedProg;
begin


end;

procedure TdmPrincipal.upCeramicaNeedVersion(Sender: TObject;
  var DeployVersion: string);
var
  qAux :TSQLQuery;
begin
  CriaQuery(qAux);
  qAux.Close;
  qAux.SQL.Clear;
  qAux.SQL.Add( ' SELECT VERSAOSIS FROM CRMVERSAO ' );
  qAux.Open;

  IF NOT qAux.IsEmpty THEN
     DeployVersion := qAux.FieldByName( 'VERSAOSIS' ).AsString
  ELSE
     DeployVersion := '0.0.0.0' ;
  FreeAndNil(qAux);
end;
end.
