unit udmSeparacao;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Datasnap.Provider,
  Datasnap.DBClient, Data.SqlExpr, Vcl.ImgList, Vcl.Controls, cxGraphics;

type
  TdmSeparacao = class(TDataModule)
    sqlSeparacao: TSQLDataSet;
    cdsSeparacao: TClientDataSet;
    dspSeparacao: TDataSetProvider;
    dsSeparacao: TDataSource;
    sqlSeparacaoNUMNOTA: TFMTBCDField;
    sqlSeparacaoNOMEPARC: TWideStringField;
    sqlSeparacaoAPELIDO: TWideStringField;
    sqlSeparacaoNOMEREG: TWideStringField;
    cdsSeparacaoNUMNOTA: TFMTBCDField;
    cdsSeparacaoNOMEPARC: TWideStringField;
    cdsSeparacaoAPELIDO: TWideStringField;
    cdsSeparacaoNOMEREG: TWideStringField;
    cdsSeparacaoSEL: TIntegerField;
    sqlSeparacaoSETORA: TFMTBCDField;
    sqlSeparacaoSETORB: TFMTBCDField;
    sqlSeparacaoSETORC: TFMTBCDField;
    cdsSeparacaoSETORA: TFMTBCDField;
    cdsSeparacaoSETORB: TFMTBCDField;
    cdsSeparacaoSETORC: TFMTBCDField;
    sqlSeparacaoATRASO: TWideStringField;
    cdsSeparacaoATRASO: TWideStringField;
    imgList: TcxImageList;
    sqlSeparacaoNUNOTA: TFMTBCDField;
    cdsSeparacaoNUNOTA: TFMTBCDField;
    sqlSeparacaoDTMOV: TSQLTimeStampField;
    sqlSeparacaoHRENTSAI: TWideStringField;
    cdsSeparacaoDTMOV: TSQLTimeStampField;
    cdsSeparacaoHRENTSAI: TWideStringField;
    sqlSeparacaoSTATUS: TWideStringField;
    cdsSeparacaoSTATUS: TWideStringField;
    sqlSeparacaoHRMOV: TWideStringField;
    cdsSeparacaoHRMOV: TWideStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmSeparacao: TdmSeparacao;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses udmPrincipal;

{$R *.dfm}

end.
