unit Zalgo;

interface

const
  ZalgoCombiningAbove: array of Char = [
  #$030d, #$030e, { ÌŽ } #$0304, { Ì„ } #$0305, { Ì… }
  #$033f, #$0311, { Ì‘ } #$0306, { Ì† } #$0310, { Ì  }
  #$0352, #$0357, { Í— } #$0351, { Í‘ } #$0307, { Ì‡ }
  #$0308, #$030a, { ÌŠ } #$0342, { Í‚ } #$0343, { Ì“ }
  #$0344, #$034a, { ÍŠ } #$034b, { Í‹ } #$034c, { ÍŒ }
  #$0303, #$0302, { Ì‚ } #$030c, { ÌŒ } #$0350, { Í  }
  #$0300, #$0301, { Ì  } #$030b, { Ì‹ } #$030f, { Ì  }
  #$0312, #$0313, { Ì“ } #$0314, { Ì” } #$033d, { Ì½ }
  #$0309, #$0363, { Í£ } #$0364, { Í¤ } #$0365, { Í¥ }
  #$0366, #$0367, { Í§ } #$0368, { Í¨ } #$0369, { Í© }
  #$036a, #$036b, { Í« } #$036c, { Í¬ } #$036d, { Í­ }
  #$036e, #$036f, { Í¯ } #$033e, { Ì¾ } #$035b, { Í› }
  #$0346, #$031a  { Ìš }];
  ZalgoCombiningBelow: array of Char = [
  #$0316, #$0317, { Ì— }  #$0318, { Ì˜ } #$0319, { Ì™ }
  #$031c, #$031d, { Ì  }  #$031e, { Ìž } #$031f, { ÌŸ }
  #$0320, #$0324, { Ì¤ }  #$0325, { Ì¥ } #$0326, { Ì¦ }
  #$0329, #$032a, { Ìª }  #$032b, { Ì« } #$032c, { Ì¬ }
  #$032d, #$032e, { Ì® }  #$032f, { Ì¯ } #$0330, { Ì° }
  #$0331, #$0332, { Ì² }  #$0333, { Ì³ } #$0339, { Ì¹ }
  #$033a, #$033b, { Ì» }  #$033c, { Ì¼ } #$0345, { Í… }
  #$0347, #$0348, { Íˆ }  #$0349, { Í‰ } #$034d, { Í  }
  #$034e, #$0353, { Í“ }  #$0354, { Í” } #$0355, { Í• }
  #$0356, #$0359, { Í™ }  #$035a, { Íš } #$0323  { Ì£ }];
  ZalgoCombiningWithin: array of Char = [
  #$0315, #$031b, #$0340,  #$0341,
  #$0358, #$0321, #$0322,  #$0327,
  #$0328, #$0334, #$0335,  #$0336,
  #$034f, #$035c, #$035d,  #$035e,
  #$035f, #$0360, #$0362,  #$0338,
  #$0337, #$0361, #$0489 ];

function ZalgoText(const InputText: string; Intensity: Integer): string; overload;
function ZalgoText(const InputText: string; IntensityAbove, IntensityWithin, IntensityBelow: Integer): string; overload;


implementation

var
  FSeed: Integer;

function ZalgoText(const InputText: string; Intensity: Integer): string;
begin
  Result := ZalgoText(InputText, Intensity, Intensity, Intensity);
end;


function ZalgoText(const InputText: string; IntensityAbove, IntensityWithin, IntensityBelow: Integer): string;
begin
  Result := InputText + ' ';
  RandSeed := FSeed;
  var Offset := 0;

  for var i := 1 to Length(Result) do
  begin
    var CharsToAdd := '';
    if gtAbove in GlitchType then
      for var j := 1 to (Intensity) do
        CharsToAdd := CharsToAdd + ZalgoCombiningAbove[Random(Length(CombiningAbove))];

    if gtBelow in GlitchType then
      for var j := 1 to (Intensity) do
        CharsToAdd := CharsToAdd + ZalgoCombiningBelow[Random(Length(CombiningBelow))];

    if gtWithin in GlitchType then
      for var j := 1 to Intensity do
        CharsToAdd := CharsToAdd + ZalgoCombiningWithin[Random(Length(CombiningWithin))];

    Insert(CharsToAdd, Result, i + Offset);
    Inc(Offset, Length(CharsToAdd));  // Adjust offset for each insertion
  end;
end;



end.
