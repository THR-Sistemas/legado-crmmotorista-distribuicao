unit udmConferencia;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Datasnap.Provider,
  Datasnap.DBClient, Data.SqlExpr, Vcl.ImgList, Vcl.Controls, cxGraphics;

type
  TdmConferencia = class(TDataModule)
    sqlConferencia: TSQLDataSet;
    cdsConferencia: TClientDataSet;
    dspConferencia: TDataSetProvider;
    dsConferencia: TDataSource;
    sqlConferenciaNUNOTA: TFMTBCDField;
    sqlConferenciaNUMNOTA: TFMTBCDField;
    sqlConferenciaNOMEPARC: TWideStringField;
    sqlConferenciaDATASEPARACAO: TSQLTimeStampField;
    sqlConferenciaSTATUS: TWideStringField;
    sqlConferenciaATRASO: TWideStringField;
    cdsConferenciaNUNOTA: TFMTBCDField;
    cdsConferenciaNUMNOTA: TFMTBCDField;
    cdsConferenciaNOMEPARC: TWideStringField;
    cdsConferenciaDATASEPARACAO: TSQLTimeStampField;
    cdsConferenciaSTATUS: TWideStringField;
    cdsConferenciaATRASO: TWideStringField;
    cdsConferenciaSEL: TIntegerField;
    imgList: TcxImageList;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmConferencia: TdmConferencia;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
