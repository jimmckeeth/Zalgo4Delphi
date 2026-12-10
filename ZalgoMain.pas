unit ZalgoMain;
{
https://en.wikipedia.org/wiki/Zalgo_text
https://en.wikipedia.org/wiki/Combining_Diacritical_Marks
https://en.wikipedia.org/wiki/Combining_Diacritical_Marks_Extended
https://en.wikipedia.org/wiki/Combining_Diacritical_Marks_Supplement
https://en.wikipedia.org/wiki/Combining_Diacritical_Marks_for_Symbols
https://en.wikipedia.org/wiki/Combining_Half_Marks
}
interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs,
  FMX.StdCtrls, FMX.Edit, FMX.Controls.Presentation, System.Rtti,
  FMX.Platform, FMX.Grid.Style, FMX.ScrollBox, FMX.Grid, FMX.Layouts, FMX.ListBox;

type
  TfrmZalgo = class(TForm)
    edtPlain: TEdit;
    ListBox1: TListBox;
    ListBox3: TListBox;
    tbAmount: TTrackBar;
    ckAbove: TCheckBox;
    ckBelow: TCheckBox;
    ckWithin: TCheckBox;
    Layout1: TLayout;
    ListBox2: TListBox;
    Label2: TLabel;
    lblZalgo: TLabel;
    Label1: TLabel;
    tbBelow: TTrackBar;
    tbWithin: TTrackBar;
    tbAbove: TTrackBar;
    procedure FormCreate(Sender: TObject);
    procedure tbAmountChange(Sender: TObject);
    procedure lblZalgoClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmZalgo: TfrmZalgo;

implementation

{$R *.fmx}

procedure TfrmZalgo.FormCreate(Sender: TObject);
begin
  for var i := 1 to Length(ZalgoCombiningAbove) do
  begin
    var idx := ListBox1.Items.Add('◌'+CombiningAbove[Pred(i)]);
    ListBox1.ListItems[idx].StyledSettings := [];
    ListBox1.ListItems[idx].Font.Size := 20;
    ListBox1.ListItems[idx].IsChecked := True;
  end;

  for var i := 1 to Length(ZalgoCombiningWithin) do
  begin
    var idx := ListBox2.Items.Add('◌'+CombiningWithin[Pred(i)]);
    ListBox2.ListItems[idx].StyledSettings := [];
    ListBox2.ListItems[idx].Font.Size := 20;
    ListBox2.ListItems[idx].IsChecked := True;
  end;

  ListBox3.ItemHeight := 30;
  for var i := 1 to Length(ZalgoCombiningBelow) do
  begin
    var idx := ListBox3.Items.Add('◌'+CombiningBelow[Pred(i)]);
    ListBox3.ListItems[idx].StyledSettings := [];
    ListBox3.ListItems[idx].Font.Size := 20;
    ListBox3.ListItems[idx].IsChecked := True;
  end;

  ListBox1.ItemIndex := 0;
  ListBox2.ItemIndex := 0;
  ListBox3.ItemIndex := 0;

  lblZalgo.Text := ZalgoText(edtPlain.Text, Trunc(tbAmount.Value));
end;

procedure CopyToClipboard(const Text: string);
var
  Svc: IFMXClipboardService;
begin
  if TPlatformServices.Current.SupportsPlatformService(
       IFMXClipboardService, Svc) then
    Svc.SetClipboard(Text);
end;

procedure TfrmZalgo.lblZalgoClick(Sender: TObject);
begin
  CopyToClipboard(lblZalgo.Text);
end;

procedure TfrmZalgo.tbAmountChange(Sender: TObject);
begin
  var levels: TGlitchType := [];
  if ckAbove.IsChecked then
    levels := [gtAbove];
  if ckBelow.IsChecked then
    levels := levels + [gtBelow];
  if ckWithin.IsChecked then
    levels := levels + [gtWithin];

  tbWithin.Value := tbAmount.Value;
  tbAbove.Value := tbAmount.Value;
  tbBelow.Value := tbAmount.Value;

  lblZalgo.Text := ZalgoText(edtPlain.Text, Trunc(tbAmount.Value), levels);
end;

end.
