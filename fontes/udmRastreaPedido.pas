unit udmRastreaPedido;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.Provider, Datasnap.DBClient;

type
  TdmRastreaPedido = class(TDataModule)
    dsPedido: TDataSource;
    cdsPedido: TClientDataSet;
    dspPedido: TDataSetProvider;
    sqlPedido: TSQLDataSet;
    sqlPedidoNUMNOTA: TFMTBCDField;
    sqlPedidoSITUACAO: TWideStringField;
    cdsPedidoNUMNOTA: TFMTBCDField;
    cdsPedidoSITUACAO: TWideStringField;
    sqlPedidoNUNOTA: TFMTBCDField;
    sqlPedidoNOMEPARC: TWideStringField;
    sqlPedidoDTMOV: TSQLTimeStampField;
    cdsPedidoNUNOTA: TFMTBCDField;
    cdsPedidoNOMEPARC: TWideStringField;
    cdsPedidoDTMOV: TSQLTimeStampField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmRastreaPedido: TdmRastreaPedido;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
