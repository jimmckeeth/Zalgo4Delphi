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
  FMX.Platform, FMX.Grid.Style, FMX.ScrollBox, FMX.Grid, FMX.Layouts, FMX.ListBox, Zalgo;

type
  TfrmZalgo = class(TForm)
    edtPlain: TEdit;
    lbAbove: TListBox;
    lbBelow: TListBox;
    tbAmount: TTrackBar;
    ckAbove: TCheckBox;
    ckBelow: TCheckBox;
    ckWithin: TCheckBox;
    Layout1: TLayout;
    lbWithin: TListBox;
    Label2: TLabel;
    lblZalgo: TLabel;
    Label1: TLabel;
    tbBelow: TTrackBar;
    tbWithin: TTrackBar;
    tbAbove: TTrackBar;
    procedure FormCreate(Sender: TObject);
    procedure tbAmountChange(Sender: TObject);
    procedure lblZalgoClick(Sender: TObject);
    procedure tbZoneChange(Sender: TObject);
    procedure lbZoneChangeCheck(Sender: TObject);
  private
    procedure UpdateZalgo;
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
    var idx := lbAbove.Items.Add('◌'+ZalgoCombiningAbove[Pred(i)]);
    lbAbove.ListItems[idx].StyledSettings := [];
    lbAbove.ListItems[idx].Font.Size := 20;
    lbAbove.ListItems[idx].IsChecked := True;
  end;

  for var i := 1 to Length(ZalgoCombiningWithin) do
  begin
    var idx := lbWithin.Items.Add('◌'+ZalgoCombiningWithin[Pred(i)]);
    lbWithin.ListItems[idx].StyledSettings := [];
    lbWithin.ListItems[idx].Font.Size := 20;
    lbWithin.ListItems[idx].IsChecked := True;
  end;

  lbBelow.ItemHeight := 30;
  for var i := 1 to Length(ZalgoCombiningBelow) do
  begin
    var idx := lbBelow.Items.Add('◌'+ZalgoCombiningBelow[Pred(i)]);
    lbBelow.ListItems[idx].StyledSettings := [];
    lbBelow.ListItems[idx].Font.Size := 20;
    lbBelow.ListItems[idx].IsChecked := True;
  end;

  lbAbove.ItemIndex := 0;
  lbWithin.ItemIndex := 0;
  lbBelow.ItemIndex := 0;

  UpdateZalgo;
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
  // Master slider: set all three zones to the same intensity
  tbAbove.Value := tbAmount.Value;
  tbWithin.Value := tbAmount.Value;
  tbBelow.Value := tbAmount.Value;
  UpdateZalgo;
end;

procedure TfrmZalgo.tbZoneChange(Sender: TObject);
begin
  // Individual zone slider, checkbox, or text changed
  UpdateZalgo;
end;

procedure TfrmZalgo.lbZoneChangeCheck(Sender: TObject);
begin
  // An individual mark was checked or unchecked
  UpdateZalgo;
end;

procedure TfrmZalgo.UpdateZalgo;

  // Returns the checked marks for a zone and its intensity. The zone is
  // off (intensity 0) when its checkbox is unchecked or no marks are checked.
  function Zone(Check: TCheckBox; List: TListBox; Track: TTrackBar;
    const AllChars: array of Char; out Chars: TArray<Char>): Integer;
  begin
    Chars := nil;
    if Check.IsChecked then
      for var i := 0 to Pred(List.Count) do
        if List.ListItems[i].IsChecked and (i < Length(AllChars)) then
          Chars := Chars + [AllChars[i]];

    List.Enabled := Check.IsChecked;
    Track.Enabled := Length(Chars) > 0;
    if Track.Enabled then
      Result := Trunc(Track.Value)
    else
      Result := 0;
  end;

begin
  var Above, Within, Below: TArray<Char>;
  var IntensityAbove := Zone(ckAbove, lbAbove, tbAbove, ZalgoCombiningAbove, Above);
  var IntensityWithin := Zone(ckWithin, lbWithin, tbWithin, ZalgoCombiningWithin, Within);
  var IntensityBelow := Zone(ckBelow, lbBelow, tbBelow, ZalgoCombiningBelow, Below);

  lblZalgo.Text := ZalgoText(edtPlain.Text,
    Above, IntensityAbove,
    Within, IntensityWithin,
    Below, IntensityBelow);
end;

end.
